//
//  Generated code. Do not modify.
//  source: harbour/dashboard/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourdashboardv1service;
import "service.connect.spec.dart" as specs;

extension type UserDashboardServiceClient (connect.Transport _transport) {
  /// Returns the current operational statistics and recent activities displayed
  /// by the dashboard UI.
  Future<harbourdashboardv1service.GetOperationalOverviewResponse> getOperationalOverview(
    harbourdashboardv1service.GetOperationalOverviewRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.UserDashboardService.getOperationalOverview,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Adds or removes a dashboard from the authenticated user's preferences.
  Future<harbourdashboardv1service.SetMyDashboardPreferenceResponse> setMyDashboardPreference(
    harbourdashboardv1service.SetMyDashboardPreferenceRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.UserDashboardService.setMyDashboardPreference,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
extension type DashboardServiceClient (connect.Transport _transport) {
  /// Returns dashboards available for one port.
  Future<harbourdashboardv1service.ListDashboardsResponse> listDashboards(
    harbourdashboardv1service.ListDashboardsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.DashboardService.listDashboards,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Returns one dashboard and its ordered layout components.
  Future<harbourdashboardv1service.GetDashboardResponse> getDashboard(
    harbourdashboardv1service.GetDashboardRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.DashboardService.getDashboard,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Creates a dashboard and its initial layout for the authenticated user.
  Future<harbourdashboardv1service.CreateDashboardResponse> createDashboard(
    harbourdashboardv1service.CreateDashboardRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.DashboardService.createDashboard,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Updates the dashboard name and replaces its complete layout.
  Future<harbourdashboardv1service.UpdateDashboardResponse> updateDashboard(
    harbourdashboardv1service.UpdateDashboardRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.DashboardService.updateDashboard,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// Administrator operations for dashboards shared by default for a port.
  Future<harbourdashboardv1service.SetPortDefaultDashboardPreferenceResponse> setPortDefaultDashboardPreference(
    harbourdashboardv1service.SetPortDefaultDashboardPreferenceRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.DashboardService.setPortDefaultDashboardPreference,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
