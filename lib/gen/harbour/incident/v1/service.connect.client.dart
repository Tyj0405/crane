//
//  Generated code. Do not modify.
//  source: harbour/incident/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourincidentv1service;
import "service.connect.spec.dart" as specs;

extension type IncidentServiceClient (connect.Transport _transport) {
  /// Returns incidents for the administrator list and staff mobile list.
  Future<harbourincidentv1service.ListIncidentsResponse> listIncidents(
    harbourincidentv1service.ListIncidentsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.IncidentService.listIncidents,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Returns one incident together with its complete status-log history.
  Future<harbourincidentv1service.GetIncidentResponse> getIncident(
    harbourincidentv1service.GetIncidentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.IncidentService.getIncident,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Creates an incident and its initial Open log for the authenticated user.
  Future<harbourincidentv1service.CreateIncidentResponse> createIncident(
    harbourincidentv1service.CreateIncidentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.IncidentService.createIncident,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourincidentv1service.UpdateIncidentResponse> updateIncident(
    harbourincidentv1service.UpdateIncidentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.IncidentService.updateIncident,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourincidentv1service.DeleteIncidentResponse> deleteIncident(
    harbourincidentv1service.DeleteIncidentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.IncidentService.deleteIncident,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Adds a new status log. The newest log becomes the latest incident status.
  Future<harbourincidentv1service.AppendIncidentLogResponse> appendIncidentLog(
    harbourincidentv1service.AppendIncidentLogRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.IncidentService.appendIncidentLog,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourincidentv1service.UpdateIncidentLogResponse> updateIncidentLog(
    harbourincidentv1service.UpdateIncidentLogRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.IncidentService.updateIncidentLog,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<harbourincidentv1service.RemoveIncidentLogResponse> removeIncidentLog(
    harbourincidentv1service.RemoveIncidentLogRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.IncidentService.removeIncidentLog,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
