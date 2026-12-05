import 'package:connectrpc/connect.dart' as connect;
import 'package:fixnum/fixnum.dart';
import 'package:protobuf/well_known_types/google/protobuf/field_mask.pb.dart';
import '../gen/harbour/user/v1/service.connect.client.dart';
import '../gen/harbour/user/v1/service.pb.dart' as users;
import '../gen/harbour/user/v1/get_user.pb.dart' as users;
import '../gen/harbour/user/v1/register_user.pb.dart' as users;
import '../gen/harbour/role/v1/service.connect.client.dart';
import '../gen/harbour/role/v1/service.pb.dart' as roles;
import '../gen/harbour/types/v1/roles.pb.dart' as types;
import '../gen/harbour/types/v1/user.pb.dart' as types;
import '../gen/harbour/types/v1/pagination.pb.dart' as types;

abstract interface class AdministrationGateway {
  Future<users.ListUsersResponse> listUsers({
    String query = '',
    int? roleId,
    int page = 1,
  });
  Future<users.UserDetails> getUser(int id);
  Future<void> updateUserPassword(int id, String password);
  Future<void> createUser(users.RegisterUser info);
  Future<void> updateUser(types.User info);
  Future<void> deleteUser(int id);
  Future<void> updateUserRoles(int id, List<int> roleIds);
  Future<List<types.Role>> listRoles();
  Future<types.Role> getRole(int id);
  Future<void> createRole(types.RoleCreate info);
  Future<void> updateRole(types.Role info, {bool updatePolicies = true});
  Future<void> deleteRole(int id);
  Future<List<types.BriefRolePolicy>> getSelfPolicies();
}

final class ConnectAdministrationGateway implements AdministrationGateway {
  ConnectAdministrationGateway(connect.Transport transport)
    : _users = UserServiceClient(transport),
      _roles = RoleServiceClient(transport);
  final UserServiceClient _users;
  final RoleServiceClient _roles;

  @override
  Future<users.ListUsersResponse> listUsers({
    String query = '',
    int? roleId,
    int page = 1,
  }) => _users.listUsers(
    users.ListUsersRequest(
      query: query.isEmpty ? null : query,
      roleIds: roleId == null ? [] : [Int64(roleId)],
      pagination: types.PaginationRequest(page: page, pageSize: 20),
    ),
  );
  @override
  Future<users.UserDetails> getUser(int id) async =>
      (await _users.getUser(users.GetUserRequest(id: Int64(id)))).info;
  @override
  Future<void> updateUserPassword(int id, String password) async {
    await _users.updateUserPassword(
      users.UpdateUserPasswordRequest(userId: Int64(id), password: password),
    );
  }

  @override
  Future<void> createUser(users.RegisterUser info) async {
    await _users.createUser(users.CreateUserRequest(info: info));
  }

  @override
  Future<void> updateUser(types.User info) async {
    await _users.updateUser(
      users.UpdateUserRequest(
        info: info,
        updateMask: FieldMask(
          paths: ['username', 'email', 'display_name', 'phone_number'],
        ),
      ),
    );
  }

  @override
  Future<void> deleteUser(int id) async {
    await _users.deleteUser(users.DeleteUserRequest(id: Int64(id)));
  }

  @override
  Future<void> updateUserRoles(int id, List<int> roleIds) async {
    await _users.updateUserRoles(
      users.UpdateUserRolesRequest(
        userId: Int64(id),
        roleIds: roleIds.map(Int64.new),
      ),
    );
  }

  @override
  Future<List<types.Role>> listRoles() async {
    final result = <types.Role>[];
    for (var page = 1; ; page++) {
      final response = await _roles.listRoles(
        roles.ListRolesRequest(
          pagination: types.PaginationRequest(page: page, pageSize: 200),
        ),
      );
      result.addAll(response.results);
      if (response.results.isEmpty || page >= response.pagination.totalPage) {
        return result;
      }
    }
  }

  @override
  Future<types.Role> getRole(int id) async =>
      (await _roles.getRole(roles.GetRoleRequest(id: Int64(id)))).info;
  @override
  Future<void> createRole(types.RoleCreate info) async {
    await _roles.createRole(roles.CreateRoleRequest(info: info));
  }

  @override
  Future<void> updateRole(types.Role info, {bool updatePolicies = true}) async {
    await _roles.updateRole(
      roles.UpdateRoleRequest(
        info: info,
        updateMask: FieldMask(
          paths: ['name', 'remark', if (updatePolicies) 'policies'],
        ),
      ),
    );
  }

  @override
  Future<List<types.BriefRolePolicy>> getSelfPolicies() async =>
      (await _roles.getSelfPolicies(roles.GetSelfPoliciesRequest())).policies;

  @override
  Future<void> deleteRole(int id) async {
    await _roles.deleteRole(roles.DeleteRoleRequest(id: Int64(id)));
  }
}
