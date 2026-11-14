import 'dart:typed_data';

import 'package:connectrpc/connect.dart' as connect;
import 'package:connectrpc/http2.dart' as http2;
import 'package:connectrpc/protobuf.dart' as connect_protobuf;
import 'package:connectrpc/protocol/connect.dart' as connect_protocol;
import 'package:fixnum/fixnum.dart' as fixnum;

import '../gen/harbour/auth/v1/service.connect.client.dart';
import '../gen/harbour/auth/v1/service.pb.dart' as authv1;
import '../gen/harbour/auth/v1/two_factor.pb.dart' as authv1;
import '../gen/harbour/file/v1/service.connect.client.dart';
import '../gen/harbour/file/v1/service.pb.dart' as filev1;
import '../gen/harbour/file/v1/upload_file.pb.dart' as filev1;
import '../gen/harbour/incident/v1/append_incident_log.pb.dart' as incidentv1;
import '../gen/harbour/incident/v1/create_incident.pb.dart' as incidentv1;
import '../gen/harbour/incident/v1/service.connect.client.dart';
import '../gen/harbour/incident/v1/service.pb.dart' as incidentv1;
import '../gen/harbour/incident/v1/update_incident.pb.dart' as incidentv1;
import '../gen/harbour/types/v1/file.pb.dart' as typesv1;
import '../gen/harbour/types/v1/incident.pb.dart' as typesv1;
import '../gen/harbour/types/v1/pagination.pb.dart' as typesv1;
import '../operations/models.dart';

typedef HarbourGatewayFactory = HarbourGateway Function(String serverAddress);

class LoginResult {
  const LoginResult({required this.requiresTwoFactor});

  final bool requiresTwoFactor;
}

abstract interface class HarbourGateway {
  String get baseUrl;
  IncidentGateway get incidents;

  Future<LoginResult> login({
    required String tenantId,
    required String username,
    required String password,
  });

  Future<void> sendEmailCode(String email);
  Future<void> submitEmailCode({required String email, required String code});
  Future<void> submitAuthenticatorCode(String code);
  Future<void> logout();
}

abstract interface class IncidentGateway {
  Future<List<Incident>> listIncidents();
  Future<Incident> getIncident(int incidentId);
  Future<int> createIncident(Incident incident);
  Future<void> updateIncident(IncidentEdit update);
  Future<int> appendIncidentLog(Incident incident, IncidentLog log);
  Future<Uint8List> viewFile(int fileId);
}

final class HarbourApi implements HarbourGateway {
  HarbourApi(String serverAddress)
    : baseUrl = normalizeHarbourServerAddress(serverAddress) {
    _transport = connect_protocol.Transport(
      baseUrl: baseUrl,
      codec: const connect_protobuf.ProtoCodec(),
      httpClient: http2.createHttpClient(),
      interceptors: [_authorizationInterceptor()],
    );
    _authClient = AuthServiceClient(_transport);
    _fileClient = FileServiceClient(_transport);
    incidents = ConnectIncidentGateway(
      IncidentServiceClient(_transport),
      _fileClient,
    );
  }

  @override
  final String baseUrl;

  late final connect.Transport _transport;
  late final AuthServiceClient _authClient;
  late final FileServiceClient _fileClient;

  String? _accessToken;
  String? _refreshToken;

  @override
  late final IncidentGateway incidents;

  connect.Interceptor _authorizationInterceptor() {
    return <I extends Object, O extends Object>(connect.AnyFn<I, O> next) {
      return (connect.Request<I, O> request) {
        final token = _accessToken;
        if (token != null && token.isNotEmpty) {
          request.headers['Authorization'] = 'Bearer $token';
        }
        return next(request);
      };
    };
  }

  @override
  Future<LoginResult> login({
    required String tenantId,
    required String username,
    required String password,
  }) async {
    try {
      final response = await _authClient.login(
        authv1.LoginRequest(
          tenantId: tenantId,
          username: username,
          password: password,
        ),
      );
      _accessToken = response.accessToken;
      _refreshToken = response.refreshToken;
      return LoginResult(requiresTwoFactor: response.twoFactor);
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<void> sendEmailCode(String email) async {
    try {
      await _authClient.sendEmailCode(
        authv1.SendEmailCodeRequest(email: email),
      );
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<void> submitEmailCode({
    required String email,
    required String code,
  }) async {
    try {
      final response = await _authClient.submitTwoFactor(
        authv1.SubmitTwoFactorRequest(
          email: authv1.EmailCodeLogin(email: email, code: code),
        ),
      );
      _accessToken = response.accessToken;
      _refreshToken = response.refreshToken;
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<void> submitAuthenticatorCode(String code) async {
    try {
      final response = await _authClient.submitTwoFactor(
        authv1.SubmitTwoFactorRequest(
          totp: authv1.AuthenticatorAppLogin(code: code),
        ),
      );
      _accessToken = response.accessToken;
      _refreshToken = response.refreshToken;
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<void> logout() async {
    final refreshToken = _refreshToken;
    try {
      if (_accessToken != null && refreshToken != null) {
        await _authClient.logout(
          authv1.LogoutRequest(refreshToken: refreshToken),
        );
      }
    } catch (_) {
      // Local sign-out must still succeed when the server is unreachable.
    } finally {
      _accessToken = null;
      _refreshToken = null;
    }
  }
}

final class ConnectIncidentGateway implements IncidentGateway {
  ConnectIncidentGateway(this._client, this._fileClient);

  final IncidentServiceClient _client;
  final FileServiceClient _fileClient;

  static const _uploadChunkSize = 64 * 1024;

  @override
  Future<List<Incident>> listIncidents() async {
    try {
      final response = await _client.listIncidents(
        incidentv1.ListIncidentsRequest(
          pagination: typesv1.PaginationRequest(page: 1, pageSize: 100),
        ),
      );

      // The list RPC intentionally returns summaries. Fetching the details here
      // keeps the existing desktop and mobile timelines accurate while only the
      // Incident module is being migrated away from mock data.
      return await Future.wait(
        response.results.map((summary) async {
          final details = await getIncident(summary.info.id.toInt());
          return details.copyWith(serverEvidenceCount: summary.evidenceCount);
        }),
      );
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<Incident> getIncident(int incidentId) async {
    try {
      final response = await _client.getIncident(
        incidentv1.GetIncidentRequest(id: fixnum.Int64(incidentId)),
      );
      return _incidentFromProto(response.details.info, response.details.logs);
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<int> createIncident(Incident incident) async {
    try {
      final info = incidentv1.CreateIncident(
        description: incident.description,
        portId: fixnum.Int64(incident.portId),
        images: await _uploadEvidence(incident.pendingImages),
      );
      if (incident.berthId case final int id) {
        info.berthId = fixnum.Int64(id);
      } else if (incident.wharfId case final int id) {
        info.wharfId = fixnum.Int64(id);
      } else if (incident.terminalId case final int id) {
        info.terminalId = fixnum.Int64(id);
      }

      final response = await _client.createIncident(
        incidentv1.CreateIncidentRequest(info: info),
      );
      return response.createdId.toInt();
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<void> updateIncident(IncidentEdit update) async {
    try {
      final info = incidentv1.UpdateIncident(
        description: update.description,
        portId: fixnum.Int64(update.portId),
      );
      switch (update.locationType) {
        case IncidentLocationType.portOnly:
          info.clearSpecificLocation = true;
          break;
        case IncidentLocationType.berth:
          info.berthId = fixnum.Int64(update.specificLocationId!);
          break;
        case IncidentLocationType.wharf:
          info.wharfId = fixnum.Int64(update.specificLocationId!);
          break;
        case IncidentLocationType.terminal:
          info.terminalId = fixnum.Int64(update.specificLocationId!);
          break;
      }

      await _client.updateIncident(
        incidentv1.UpdateIncidentRequest(
          id: fixnum.Int64(update.incidentId),
          info: info,
        ),
      );
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<int> appendIncidentLog(Incident incident, IncidentLog log) async {
    try {
      final response = await _client.appendIncidentLog(
        incidentv1.AppendIncidentLogRequest(
          id: fixnum.Int64(incident.id),
          info: incidentv1.AppendIncidentLog(
            status: _statusToProto(log.status),
            description: log.description,
            remarks: log.remarks,
            images: await _uploadEvidence(log.pendingImages),
          ),
        ),
      );
      return response.createdId.toInt();
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  @override
  Future<Uint8List> viewFile(int fileId) async {
    try {
      final content = BytesBuilder(copy: false);
      await for (final response in _fileClient.viewFile(
        filev1.ViewFileRequest(
          fileId: fixnum.Int64(fileId),
          chunkSizeKb: fixnum.Int64(64),
        ),
      )) {
        content.add(response.content);
      }
      return content.takeBytes();
    } catch (error) {
      throw HarbourApiException.from(error);
    }
  }

  Future<List<typesv1.ImageEvidenceAttachment>> _uploadEvidence(
    List<IncidentEvidenceUpload> images,
  ) async {
    final attachments = <typesv1.ImageEvidenceAttachment>[];
    for (final image in images) {
      final fileId = await _uploadFile(image);
      attachments.add(
        typesv1.ImageEvidenceAttachment(fileId: fixnum.Int64(fileId)),
      );
    }
    return attachments;
  }

  Future<int> _uploadFile(IncidentEvidenceUpload image) async {
    int? createdId;
    await for (final response in _fileClient.uploadFile(
      _uploadRequests(image),
    )) {
      if (response.hasCreatedId()) {
        createdId = response.createdId.toInt();
      }
    }
    if (createdId == null || createdId <= 0) {
      throw const HarbourApiException(
        'The server did not return an ID for the uploaded photo.',
      );
    }
    return createdId;
  }

  Stream<filev1.UploadFileRequest> _uploadRequests(
    IncidentEvidenceUpload image,
  ) async* {
    yield filev1.UploadFileRequest(
      info: filev1.UploadFileInfo(
        filename: image.filename,
        mimetype: image.mimetype,
      ),
    );
    for (
      var offset = 0;
      offset < image.bytes.length;
      offset += _uploadChunkSize
    ) {
      final end = (offset + _uploadChunkSize).clamp(0, image.bytes.length);
      yield filev1.UploadFileRequest(content: image.bytes.sublist(offset, end));
    }
  }
}

Incident _incidentFromProto(
  typesv1.Incident info,
  Iterable<typesv1.IncidentLog> protoLogs,
) {
  int? berthId;
  int? wharfId;
  int? terminalId;
  String? berthName;
  String? wharfName;
  String? terminalName;

  switch (info.whichSpecificLocation()) {
    case typesv1.Incident_SpecificLocation.berth:
      berthId = info.berth.id.toInt();
      berthName = info.berth.name;
    case typesv1.Incident_SpecificLocation.wharf:
      wharfId = info.wharf.id.toInt();
      wharfName = info.wharf.name;
    case typesv1.Incident_SpecificLocation.terminal:
      terminalId = info.terminal.id.toInt();
      terminalName = info.terminal.name;
    case typesv1.Incident_SpecificLocation.notSet:
      break;
  }

  final logs = protoLogs.map(_incidentLogFromProto).toList();
  return Incident(
    id: info.id.toInt(),
    description: info.description,
    berthId: berthId,
    berthName: berthName,
    wharfId: wharfId,
    wharfName: wharfName,
    terminalId: terminalId,
    terminalName: terminalName,
    portId: info.port.id.toInt(),
    portName: info.port.name,
    createdBy: info.createdBy.id.toInt(),
    createdByName: info.createdBy.username,
    createdAt: info.createdAt.toDateTime().toLocal(),
    latestStatus: logs.isEmpty ? IncidentStatus.open : null,
    logs: logs,
  );
}

IncidentLog _incidentLogFromProto(typesv1.IncidentLog log) => IncidentLog(
  id: log.id.toInt(),
  status: _statusFromProto(log.status),
  description: log.description,
  remarks: log.hasRemarks() ? log.remarks : null,
  createdAt: log.createdAt.toDateTime().toLocal(),
  images: log.images
      .map(
        (image) => RecordImage(
          file: SchemaFile(
            id: image.file.id.toInt(),
            filename: image.file.filename,
            url: image.file.url,
            sizeKb: image.file.sizeKb,
            mimetype: image.file.mimetype,
            uploaderId: 0,
          ),
          remarks: image.hasRemarks() ? image.remarks : null,
        ),
      )
      .toList(),
);

IncidentStatus _statusFromProto(
  typesv1.IncidentStatus status,
) => switch (status) {
  typesv1.IncidentStatus.INCIDENT_STATUS_OPEN => IncidentStatus.open,
  typesv1.IncidentStatus.INCIDENT_STATUS_INVESTIGATING =>
    IncidentStatus.investigating,
  typesv1.IncidentStatus.INCIDENT_STATUS_RESOLVING => IncidentStatus.resolving,
  typesv1.IncidentStatus.INCIDENT_STATUS_RESOLVED => IncidentStatus.resolved,
  typesv1.IncidentStatus.INCIDENT_STATUS_NOT_PLANNED =>
    IncidentStatus.notPlanned,
  _ => IncidentStatus.open,
};

typesv1.IncidentStatus _statusToProto(
  IncidentStatus status,
) => switch (status) {
  IncidentStatus.open => typesv1.IncidentStatus.INCIDENT_STATUS_OPEN,
  IncidentStatus.investigating =>
    typesv1.IncidentStatus.INCIDENT_STATUS_INVESTIGATING,
  IncidentStatus.resolving => typesv1.IncidentStatus.INCIDENT_STATUS_RESOLVING,
  IncidentStatus.resolved => typesv1.IncidentStatus.INCIDENT_STATUS_RESOLVED,
  IncidentStatus.notPlanned =>
    typesv1.IncidentStatus.INCIDENT_STATUS_NOT_PLANNED,
};

String normalizeHarbourServerAddress(String value) {
  var normalized = value.trim();
  if (!normalized.contains('://')) {
    normalized = 'http://$normalized';
  }
  final uri = Uri.tryParse(normalized);
  if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
    throw const HarbourApiException('Enter a valid server IP or URL.');
  }
  return normalized.replaceFirst(RegExp(r'/+$'), '');
}

final class HarbourApiException implements Exception {
  const HarbourApiException(this.message);

  factory HarbourApiException.from(Object error) {
    if (error is HarbourApiException) return error;
    if (error is connect.ConnectException) {
      final message = switch (error.code) {
        connect.Code.unauthenticated =>
          'Sign-in details or verification code are incorrect.',
        connect.Code.permissionDenied =>
          'Your account is not allowed to perform this action.',
        connect.Code.invalidArgument =>
          error.message.isEmpty
              ? 'The server rejected the supplied data.'
              : error.message,
        connect.Code.notFound =>
          error.message.isEmpty
              ? 'The requested record was not found.'
              : error.message,
        connect.Code.unavailable =>
          'Cannot reach the Harbour server. Check the server address and network.',
        connect.Code.unimplemented =>
          'This server function has not been implemented yet.',
        _ =>
          error.message.isEmpty
              ? 'The Harbour server returned ${error.code.name}.'
              : error.message,
      };
      return HarbourApiException(message);
    }
    return HarbourApiException('Connection failed: $error');
  }

  final String message;

  @override
  String toString() => message;
}
