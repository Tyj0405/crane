//
//  Generated code. Do not modify.
//  source: harbour/dashboard/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourdashboardv1service;

abstract final class UserDashboardService {
  /// Fully-qualified name of the UserDashboardService service.
  static const name = 'harbour.dashboard.v1.UserDashboardService';

  /// Returns the current operational statistics and recent activities displayed
  /// by the dashboard UI.
  static const getOperationalOverview = connect.Spec(
    '/$name/GetOperationalOverview',
    connect.StreamType.unary,
    harbourdashboardv1service.GetOperationalOverviewRequest.new,
    harbourdashboardv1service.GetOperationalOverviewResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Adds or removes a dashboard from the authenticated user's preferences.
  static const setMyDashboardPreference = connect.Spec(
    '/$name/SetMyDashboardPreference',
    connect.StreamType.unary,
    harbourdashboardv1service.SetMyDashboardPreferenceRequest.new,
    harbourdashboardv1service.SetMyDashboardPreferenceResponse.new,
  );
}
abstract final class DashboardService {
  /// Fully-qualified name of the DashboardService service.
  static const name = 'harbour.dashboard.v1.DashboardService';

  /// Returns dashboards available for one port.
  static const listDashboards = connect.Spec(
    '/$name/ListDashboards',
    connect.StreamType.unary,
    harbourdashboardv1service.ListDashboardsRequest.new,
    harbourdashboardv1service.ListDashboardsResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Returns one dashboard and its ordered layout components.
  static const getDashboard = connect.Spec(
    '/$name/GetDashboard',
    connect.StreamType.unary,
    harbourdashboardv1service.GetDashboardRequest.new,
    harbourdashboardv1service.GetDashboardResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );

  /// Creates a dashboard and its initial layout for the authenticated user.
  static const createDashboard = connect.Spec(
    '/$name/CreateDashboard',
    connect.StreamType.unary,
    harbourdashboardv1service.CreateDashboardRequest.new,
    harbourdashboardv1service.CreateDashboardResponse.new,
  );

  /// Updates the dashboard name and replaces its complete layout.
  static const updateDashboard = connect.Spec(
    '/$name/UpdateDashboard',
    connect.StreamType.unary,
    harbourdashboardv1service.UpdateDashboardRequest.new,
    harbourdashboardv1service.UpdateDashboardResponse.new,
  );

  /// Administrator operations for dashboards shared by default for a port.
  static const setPortDefaultDashboardPreference = connect.Spec(
    '/$name/SetPortDefaultDashboardPreference',
    connect.StreamType.unary,
    harbourdashboardv1service.SetPortDefaultDashboardPreferenceRequest.new,
    harbourdashboardv1service.SetPortDefaultDashboardPreferenceResponse.new,
  );
}
