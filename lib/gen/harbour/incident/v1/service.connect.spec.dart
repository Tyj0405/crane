//
//  Generated code. Do not modify.
//  source: harbour/incident/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourincidentv1service;

abstract final class IncidentService {
  /// Fully-qualified name of the IncidentService service.
  static const name = 'harbour.incident.v1.IncidentService';

  /// Returns incidents for the administrator list and staff mobile list.
  static const listIncidents = connect.Spec(
    '/$name/ListIncidents',
    connect.StreamType.unary,
    harbourincidentv1service.ListIncidentsRequest.new,
    harbourincidentv1service.ListIncidentsResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Returns one incident together with its complete status-log history.
  static const getIncident = connect.Spec(
    '/$name/GetIncident',
    connect.StreamType.unary,
    harbourincidentv1service.GetIncidentRequest.new,
    harbourincidentv1service.GetIncidentResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Creates an incident and its initial Open log for the authenticated user.
  static const createIncident = connect.Spec(
    '/$name/CreateIncident',
    connect.StreamType.unary,
    harbourincidentv1service.CreateIncidentRequest.new,
    harbourincidentv1service.CreateIncidentResponse.new,
  );

  static const updateIncident = connect.Spec(
    '/$name/UpdateIncident',
    connect.StreamType.unary,
    harbourincidentv1service.UpdateIncidentRequest.new,
    harbourincidentv1service.UpdateIncidentResponse.new,
  );

  static const deleteIncident = connect.Spec(
    '/$name/DeleteIncident',
    connect.StreamType.unary,
    harbourincidentv1service.DeleteIncidentRequest.new,
    harbourincidentv1service.DeleteIncidentResponse.new,
  );

  /// Adds a new status log. The newest log becomes the latest incident status.
  static const appendIncidentLog = connect.Spec(
    '/$name/AppendIncidentLog',
    connect.StreamType.unary,
    harbourincidentv1service.AppendIncidentLogRequest.new,
    harbourincidentv1service.AppendIncidentLogResponse.new,
  );

  static const updateIncidentLog = connect.Spec(
    '/$name/UpdateIncidentLog',
    connect.StreamType.unary,
    harbourincidentv1service.UpdateIncidentLogRequest.new,
    harbourincidentv1service.UpdateIncidentLogResponse.new,
  );

  static const removeIncidentLog = connect.Spec(
    '/$name/RemoveIncidentLog',
    connect.StreamType.unary,
    harbourincidentv1service.RemoveIncidentLogRequest.new,
    harbourincidentv1service.RemoveIncidentLogResponse.new,
  );
}
