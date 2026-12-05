import 'package:flutter/material.dart';
import '../api/administration_api.dart';
import '../api/harbour_api.dart';
import '../gen/harbour/user/v1/service.pb.dart' as users;
import '../gen/harbour/user/v1/get_user.pb.dart' as users;
import '../gen/harbour/user/v1/register_user.pb.dart' as users;
import '../gen/harbour/types/v1/roles.pb.dart' as types;
import '../gen/harbour/types/v1/user.pb.dart' as types;
import '../gen/harbour/types/v1/policy.pbenum.dart';
import 'action_dialog.dart';
import '../control/control_common.dart';

String policyLabel(ResourcePolicy policy) => policy.name
    .replaceFirst('RESOURCE_POLICY_', '')
    .replaceAll('_', ' ')
    .toLowerCase();

String policyDescription(ResourcePolicy policy) {
  final label = policyLabel(policy);
  return '${label[0].toUpperCase()}${label.substring(1)}';
}

class UsersPage extends StatefulWidget {
  const UsersPage({
    super.key,
    required this.gateway,
    this.onImpersonate,
    this.currentUserId,
  });
  final AdministrationGateway? gateway;
  final Future<void> Function(int)? onImpersonate;
  final int? currentUserId;
  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(20),
        child: SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 0, label: Text('Users')),
            ButtonSegment(value: 1, label: Text('Roles & Policies')),
          ],
          selected: {_tab},
          onSelectionChanged: (value) => setState(() => _tab = value.first),
        ),
      ),
      Expanded(
        child: _tab == 0
            ? widget.gateway == null
                  ? const Center(child: Text('Sign in to manage users.'))
                  : UserList(
                      gateway: widget.gateway!,
                      currentUserId: widget.currentUserId,
                      onImpersonate: widget.onImpersonate,
                    )
            : LayoutBuilder(
                builder: (context, constraints) {
                  final roles = widget.gateway == null
                      ? const SectionCard(
                          title: 'Roles',
                          child: Text('Sign in to manage roles.'),
                        )
                      : _RolesList(
                          gateway: widget.gateway!,
                          onImpersonate: widget.onImpersonate,
                          currentUserId: widget.currentUserId,
                        );
                  final policies = SectionCard(
                    title: 'Available policies',
                    subtitle:
                        'Roles determine whether each policy is allowed or denied.',
                    child: HorizontalTable(
                      table: DataTable(
                        columns: const [
                          DataColumn(label: Text('ID')),
                          DataColumn(label: Text('POLICY')),
                          DataColumn(label: Text('REFERENCE')),
                        ],
                        rows: ResourcePolicy.values
                            .where((p) => p.value != 0)
                            .map(
                              (policy) => DataRow(
                                cells: [
                                  DataCell(Text('${policy.value}')),
                                  DataCell(Text(policyDescription(policy))),
                                  DataCell(Text(policy.name)),
                                ],
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  );
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: constraints.maxWidth >= 900
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: roles),
                              const SizedBox(width: 20),
                              Expanded(child: policies),
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              roles,
                              const SizedBox(height: 20),
                              policies,
                            ],
                          ),
                  );
                },
              ),
      ),
    ],
  );
}

class UserList extends StatefulWidget {
  const UserList({
    super.key,
    required this.gateway,
    this.roleId,
    this.currentUserId,
    this.onImpersonate,
  });
  final AdministrationGateway gateway;
  final int? roleId;
  final int? currentUserId;
  final Future<void> Function(int)? onImpersonate;
  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  final _search = TextEditingController();
  users.ListUsersResponse? _response;
  bool _busy = false;
  String? _error;
  int _generation = 0;
  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final generation = ++_generation;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final results = <users.UserSummary>[];
      final query = _search.text.trim();
      for (var page = 1; ; page++) {
        final response = await widget.gateway.listUsers(
          query: query,
          roleId: widget.roleId,
          page: page,
        );
        if (!mounted || generation != _generation) return;
        results.addAll(response.results);
        if (response.results.isEmpty || page >= response.pagination.totalPage) {
          break;
        }
      }
      if (!mounted || generation != _generation) return;
      setState(() {
        _response = users.ListUsersResponse(results: results);
      });
    } catch (error) {
      if (mounted && generation == _generation) {
        setState(() => _error = HarbourApiException.from(error).message);
      }
    } finally {
      if (mounted && generation == _generation) setState(() => _busy = false);
    }
  }

  Future<void> _details(int id) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _UserDetailsDialog(
        gateway: widget.gateway,
        id: id,
        currentUserId: widget.currentUserId,
        onImpersonate: widget.onImpersonate,
      ),
    );
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: SectionCard(
      title: widget.roleId == null ? 'User records' : 'Related users',
      subtitle: '${_response?.results.length ?? 0} user(s)',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 340,
                  child: TextField(
                    controller: _search,
                    onSubmitted: (_) => _load(),
                    decoration: const InputDecoration(
                      hintText: 'Search by name or email',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                FilledButton(
                  onPressed: _busy ? null : () => _load(),
                  child: const Text('Search'),
                ),
                if (widget.roleId == null) ...[
                  OutlinedButton(
                    onPressed: () async {
                      final saved = await editUserDialog(
                        context,
                        widget.gateway,
                      );
                      if (saved && mounted) await _load();
                    },
                    child: const Text('Create user'),
                  ),
                ],
                IconButton.filledTonal(
                  tooltip: 'Refresh users',
                  onPressed: _busy ? null : _load,
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ],
            ),
          ),
          if (_busy) const LinearProgressIndicator(),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(child: Text(_error!)),
                  TextButton(
                    onPressed: _busy ? null : () => _load(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          if (_response != null && _response!.results.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('No matching users.'),
            ),
          if (_response != null)
            HorizontalTable(
              key: ValueKey('${_search.text.trim()}-${widget.roleId}'),
              table: DataTable(
                showCheckboxColumn: false,
                columns: const [
                  DataColumn(label: Text('USER ID')),
                  DataColumn(label: Text('NAME / USERNAME')),
                  DataColumn(label: Text('EMAIL')),
                  DataColumn(label: Text('ROLES')),
                  DataColumn(label: Text('ACTION')),
                ],
                rows: _response!.results
                    .map(
                      (summary) => DataRow(
                        onSelectChanged: (_) =>
                            _details(summary.user.id.toInt()),
                        cells: [
                          DataCell(Text('${summary.user.id}')),
                          DataCell(
                            Text(
                              summary.user.hasDisplayName()
                                  ? '${summary.user.displayName} (@${summary.user.username})'
                                  : summary.user.username,
                              key: ValueKey('user-${summary.user.id}'),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          DataCell(Text(summary.user.email)),
                          DataCell(
                            SizedBox(
                              width: 190,
                              child: Text(
                                summary.roles.map((r) => r.name).join(', '),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          DataCell(
                            IconButton(
                              tooltip: 'View user',
                              icon: const Icon(Icons.visibility_outlined),
                              onPressed: () =>
                                  _details(summary.user.id.toInt()),
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
    ),
  );
}

Future<bool> editUserDialog(
  BuildContext context,
  AdministrationGateway gateway, [
  types.User? user,
]) async {
  final username = TextEditingController(text: user?.username),
      email = TextEditingController(text: user?.email);
  final display = TextEditingController(text: user?.displayName),
      phone = TextEditingController(text: user?.phoneNumber);
  final password = TextEditingController(), confirm = TextEditingController();
  return await showDialog<bool>(
        context: context,
        builder: (_) => ActionDialog(
          title: user == null ? 'Create user' : 'Edit user',
          controllers: [username, email, display, phone, password, confirm],
          fields: [
            TextFormField(
              controller: username,
              decoration: const InputDecoration(labelText: 'Username'),
              validator: usernameValidation,
            ),
            TextFormField(
              controller: email,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: emailValidation,
            ),
            if (user != null) ...[
              TextFormField(
                controller: display,
                maxLength: 50,
                decoration: const InputDecoration(
                  labelText: 'Display name (optional)',
                ),
              ),
              TextFormField(
                controller: phone,
                decoration: const InputDecoration(
                  labelText: 'Phone number (optional)',
                ),
                validator: (v) =>
                    v == null ||
                        v.isEmpty ||
                        RegExp(r'^\+[1-9]\d{1,14}$').hasMatch(v)
                    ? null
                    : 'Use international format, e.g. +60123456789.',
              ),
            ] else ...[
              TextFormField(
                controller: password,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
                validator: (v) =>
                    (v?.length ?? 0) >= 15 && (v?.length ?? 0) <= 200
                    ? null
                    : 'Use 15–200 characters.',
              ),
              TextFormField(
                controller: confirm,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm password',
                ),
                validator: (v) =>
                    v == password.text ? null : 'Passwords do not match.',
              ),
            ],
          ],
          submit: () async {
            if (user == null) {
              await gateway.createUser(
                users.RegisterUser(
                  username: username.text,
                  email: email.text,
                  password: password.text,
                ),
              );
            } else {
              final info = types.User.fromBuffer(user.writeToBuffer());
              info.username = username.text;
              info.email = email.text;
              if (display.text.isEmpty) {
                info.clearDisplayName();
              } else {
                info.displayName = display.text;
              }
              if (phone.text.isEmpty) {
                info.clearPhoneNumber();
              } else {
                info.phoneNumber = phone.text;
              }
              await gateway.updateUser(info);
            }
          },
        ),
      ) ??
      false;
}

class _UserDetailsDialog extends StatefulWidget {
  const _UserDetailsDialog({
    required this.gateway,
    required this.id,
    this.currentUserId,
    this.onImpersonate,
  });
  final AdministrationGateway gateway;
  final int id;
  final int? currentUserId;
  final Future<void> Function(int)? onImpersonate;
  @override
  State<_UserDetailsDialog> createState() => _UserDetailsDialogState();
}

class _UserDetailsDialogState extends State<_UserDetailsDialog> {
  late Future<users.UserDetails> _future = widget.gateway.getUser(widget.id);
  Future<void> _password() async {
    final password = TextEditingController(), confirm = TextEditingController();
    await showDialog<bool>(
      context: context,
      builder: (_) => ActionDialog(
        title: 'Change password · User ${widget.id}',
        controllers: [password, confirm],
        fields: [
          TextFormField(
            controller: password,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'New password'),
            validator: (v) =>
                (v?.length ?? 0) >= 15 ? null : 'Use at least 15 characters.',
          ),
          TextFormField(
            controller: confirm,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Confirm password'),
            validator: (v) =>
                v == password.text ? null : 'Passwords do not match.',
          ),
        ],
        submit: () =>
            widget.gateway.updateUserPassword(widget.id, password.text),
      ),
    );
  }

  Future<void> _roles(users.UserDetails details) async {
    final selected = details.roles.map((role) => role.id.toInt()).toSet();
    final future = widget.gateway.listRoles();
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, update) => ActionDialog(
          title: 'Assign roles',
          fields: [
            FutureBuilder<List<types.Role>>(
              future: future,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text(
                    HarbourApiException.from(snapshot.error!).message,
                  );
                }
                if (!snapshot.hasData) return const LinearProgressIndicator();
                return Column(
                  children: snapshot.data!
                      .map(
                        (role) => CheckboxListTile(
                          title: Text(role.name),
                          value: selected.contains(role.id.toInt()),
                          onChanged: (value) => update(() {
                            if (value == true) {
                              selected.add(role.id.toInt());
                            } else {
                              selected.remove(role.id.toInt());
                            }
                          }),
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ],
          submit: () async {
            await future;
            await widget.gateway.updateUserRoles(widget.id, selected.toList());
          },
        ),
      ),
    );
    if (saved == true && mounted) {
      setState(() {
        _future = widget.gateway.getUser(widget.id);
      });
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('User details'),
    content: SizedBox(
      width: 600,
      child: FutureBuilder<users.UserDetails>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(HarbourApiException.from(snapshot.error!).message),
                TextButton(
                  onPressed: () => setState(() {
                    _future = widget.gateway.getUser(widget.id);
                  }),
                  child: const Text('Retry'),
                ),
              ],
            );
          }
          if (!snapshot.hasData) {
            return const SizedBox(
              height: 80,
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final details = snapshot.data!, user = details.user;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SelectableText(
                  'User ${user.id}\nUsername: ${user.username}\nName: ${user.displayName}\nEmail: ${user.email}\nPhone: ${user.phoneNumber}\nCreated: ${user.createdAt.toDateTime().toLocal()}\n2FA: ${details.twoFactorNeeded ? 'Enabled' : 'Not enabled'}\nRoles: ${details.roles.map((r) => r.name).join(', ')}',
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: () async {
                        if (await editUserDialog(
                              context,
                              widget.gateway,
                              user,
                            ) &&
                            mounted) {
                          setState(() {
                            _future = widget.gateway.getUser(widget.id);
                          });
                        }
                      },
                      child: const Text('Edit user'),
                    ),
                    OutlinedButton(
                      onPressed: () => _roles(details),
                      child: const Text('Assign roles'),
                    ),
                    OutlinedButton(
                      onPressed: _password,
                      child: const Text('Change password'),
                    ),
                    if (widget.onImpersonate != null &&
                        widget.id != widget.currentUserId)
                      OutlinedButton(
                        onPressed: () => showDialog<bool>(
                          context: context,
                          builder: (_) => ActionDialog(
                            title: 'Act as ${user.username}?',
                            fields: const [
                              Text(
                                'Requests will run with this user’s permissions. Use Return to my account to stop.',
                              ),
                            ],
                            submitLabel: 'Start impersonation',
                            submit: () => widget.onImpersonate!(widget.id),
                          ),
                        ),
                        child: const Text('Impersonate'),
                      ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Close'),
      ),
    ],
  );
}

class _RolesList extends StatefulWidget {
  const _RolesList({
    required this.gateway,
    this.onImpersonate,
    this.currentUserId,
  });
  final AdministrationGateway gateway;
  final Future<void> Function(int)? onImpersonate;
  final int? currentUserId;
  @override
  State<_RolesList> createState() => _RolesListState();
}

class _RolesListState extends State<_RolesList> {
  late Future<List<types.Role>> _future = widget.gateway.listRoles();
  String _query = '';

  void _reload() {
    final request = widget.gateway.listRoles();
    setState(() {
      _future = request;
    });
  }

  bool _openingRole = false;

  Future<void> _editRole(types.Role role) async {
    if (_openingRole) return;
    setState(() => _openingRole = true);
    try {
      final current = await widget.gateway.getRole(role.id.toInt());
      if (!mounted) return;
      setState(() => _openingRole = false);
      await _roleForm(existing: current);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(HarbourApiException.from(error).message)),
        );
      }
    } finally {
      if (mounted) setState(() => _openingRole = false);
    }
  }

  Future<void> _roleForm({types.Role? existing}) async {
    if (_openingRole) return;
    setState(() => _openingRole = true);
    final List<types.BriefRolePolicy> assigned;
    try {
      assigned = await widget.gateway.getSelfPolicies();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(HarbourApiException.from(error).message)),
        );
      }
      return;
    } finally {
      if (mounted) setState(() => _openingRole = false);
    }
    if (!mounted) return;
    final allowed =
        assigned
            .where((rule) => rule.action == PolicyAction.POLICY_ACTION_ALLOW)
            .map((rule) => rule.resource)
            .toSet()
          ..removeAll(
            assigned
                .where((rule) => rule.action == PolicyAction.POLICY_ACTION_DENY)
                .map((rule) => rule.resource),
          );
    if (assigned.any(
      (rule) =>
          rule.resource == ResourcePolicy.RESOURCE_POLICY_ADMIN &&
          rule.action == PolicyAction.POLICY_ACTION_ALLOW,
    )) {
      allowed.addAll(ResourcePolicy.values.where((p) => p.value != 0));
    }
    final name = TextEditingController(text: existing?.name ?? '');
    final remark = TextEditingController(text: existing?.remark ?? '');
    final policies = <ResourcePolicy>{
      for (final rule in existing?.policies ?? <types.RolePolicy>[])
        if (rule.action == PolicyAction.POLICY_ACTION_ALLOW &&
            allowed.contains(rule.resource))
          rule.resource,
    };
    // Preserve rules the current user cannot manage, as well as existing denies.
    final retainedRules = <ResourcePolicy, types.RolePolicy>{
      for (final rule in existing?.policies ?? <types.RolePolicy>[])
        if (rule.action != PolicyAction.POLICY_ACTION_ALLOW ||
            !allowed.contains(rule.resource))
          rule.resource: rule.deepCopy(),
    };
    final groups = <String, List<ResourcePolicy>>{};
    for (final policy in ResourcePolicy.values.where(
      (p) => p.value != 0 && allowed.contains(p),
    )) {
      final group = policy.name.endsWith('_USER')
          ? 'Users'
          : policy.name.endsWith('_TENANT')
          ? 'Tenants'
          : policy.name.endsWith('_COMPANY')
          ? 'Companies'
          : 'Other permissions';
      groups.putIfAbsent(group, () => []).add(policy);
    }
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => ActionDialog(
        title: existing == null ? 'Create role' : 'Edit role',
        submitLabel: existing == null ? 'Create role' : 'Save changes',
        controllers: [name, remark],
        fields: [
          TextFormField(
            controller: name,
            decoration: const InputDecoration(labelText: 'Role name'),
            validator: requiredText,
          ),
          TextFormField(
            controller: remark,
            decoration: const InputDecoration(labelText: 'Remarks (optional)'),
            maxLines: 2,
          ),
          StatefulBuilder(
            builder: (context, update) {
              final colors = Theme.of(context).colorScheme;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Permissions',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      StatusChip(
                        label: '${policies.length} selected',
                        color: colors.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'You can only grant permissions assigned to your account.',
                    style: TextStyle(color: Color(0xFF667788), fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  if (groups.isEmpty)
                    const Text('No permissions available to grant.'),
                  for (final group in groups.entries) ...[
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: ExpansionTile(
                        key: ValueKey('role-policy-group-${group.key}'),
                        initiallyExpanded: group.key == groups.keys.first,
                        maintainState: true,
                        shape: const Border(),
                        collapsedShape: const Border(),
                        tilePadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 2,
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                        leading: Icon(switch (group.key) {
                          'Users' => Icons.people_outline,
                          'Tenants' => Icons.domain_outlined,
                          'Companies' => Icons.business_outlined,
                          _ => Icons.shield_outlined,
                        }, color: colors.primary),
                        title: Text(
                          group.key,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          '${group.value.where(policies.contains).length} of ${group.value.length} selected',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF667788),
                          ),
                        ),
                        children: [
                          for (final policy in group.value)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: CheckboxListTile(
                                key: ValueKey('role-policy-${policy.value}'),
                                value: policies.contains(policy),
                                subtitle: retainedRules.containsKey(policy)
                                    ? Text(
                                        'Existing rule: ${retainedRules[policy]!.action.name.replaceFirst('POLICY_ACTION_', '').toLowerCase()}',
                                      )
                                    : null,
                                secondary: retainedRules.containsKey(policy)
                                    ? IconButton(
                                        tooltip: 'Remove explicit policy rule',
                                        onPressed: () => update(
                                          () => retainedRules.remove(policy),
                                        ),
                                        icon: const Icon(
                                          Icons.remove_circle_outline,
                                        ),
                                      )
                                    : null,
                                onChanged: (checked) => update(() {
                                  retainedRules.remove(policy);
                                  if (checked == true) {
                                    policies.add(policy);
                                  } else {
                                    policies.remove(policy);
                                  }
                                }),
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                dense: true,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                tileColor: policies.contains(policy)
                                    ? colors.primary.withValues(alpha: 0.07)
                                    : const Color(0xFFF7F9FC),
                                title: Text(
                                  policyDescription(policy),
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              );
            },
          ),
        ],
        submit: () async {
          final rules = [
            ...retainedRules.values,
            ...policies.map(
              (policy) => types.RolePolicy(
                resource: policy,
                action: PolicyAction.POLICY_ACTION_ALLOW,
              ),
            ),
          ];
          if (existing == null) {
            await widget.gateway.createRole(
              types.RoleCreate(
                name: name.text.trim(),
                remark: remark.text.trim().isEmpty ? null : remark.text.trim(),
                policies: rules,
              ),
            );
          } else {
            final updated = existing.deepCopy()
              ..name = name.text.trim()
              ..remark = remark.text.trim();
            updated.policies
              ..clear()
              ..addAll(rules);
            final original = {
              for (final p in existing.policies) p.resource: p.action,
            };
            final changed =
                rules.length != original.length ||
                rules.any((p) => original[p.resource] != p.action);
            if (changed &&
                rules.any(
                  (p) =>
                      p.action == PolicyAction.POLICY_ACTION_ALLOW &&
                      !allowed.contains(p.resource),
                )) {
              throw const HarbourApiException(
                'This role includes permissions you do not hold. You can update its name and remarks, but cannot replace its policies.',
              );
            }
            await widget.gateway.updateRole(updated, updatePolicies: changed);
          }
        },
      ),
    );
    if (saved == true && mounted) _reload();
  }

  Future<void> _deleteRole(types.Role role) async {
    final deleted = await showDialog<bool>(
      context: context,
      builder: (_) => ActionDialog(
        title: 'Delete role?',
        submitLabel: 'Delete role',
        fields: [
          Text(
            'Delete "${role.name}"? Users assigned to this role will lose its permissions.',
          ),
        ],
        submit: () => widget.gateway.deleteRole(role.id.toInt()),
      ),
    );
    if (deleted == true && mounted) _reload();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<List<types.Role>>(
    future: _future,
    builder: (context, snapshot) {
      final loading = snapshot.connectionState == ConnectionState.waiting;
      final roles = (snapshot.data ?? <types.Role>[])
          .where(
            (role) => '${role.name} ${role.remark}'.toLowerCase().contains(
              _query.trim().toLowerCase(),
            ),
          )
          .toList();
      void openRole(types.Role role) {
        showDialog<void>(
          context: context,
          builder: (_) => Dialog(
            child: SizedBox(
              width: 850,
              height: 650,
              child: Column(
                children: [
                  ListTile(
                    title: Text(role.name),
                    subtitle: Text(role.remark),
                    trailing: IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 150),
                    child: SingleChildScrollView(
                      child: Wrap(
                        spacing: 8,
                        children: role.policies
                            .map(
                              (p) => Chip(
                                label: Text(
                                  '${policyLabel(p.resource)} · ${p.action.name.replaceFirst('POLICY_ACTION_', '')}',
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),

                  Expanded(
                    child: UserList(
                      gateway: widget.gateway,
                      roleId: role.id.toInt(),
                      onImpersonate: widget.onImpersonate,
                      currentUserId: widget.currentUserId,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }

      return SectionCard(
        title: 'Roles',
        subtitle: '${roles.length} role(s)',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 360,
                  child: TextField(
                    onChanged: (value) => setState(() => _query = value),
                    decoration: const InputDecoration(
                      hintText: 'Search role or remarks',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                  ),
                ),
                FilledButton.icon(
                  onPressed: loading || _openingRole ? null : () => _roleForm(),
                  icon: const Icon(Icons.add),
                  label: const Text('Create role'),
                ),
                IconButton.filledTonal(
                  tooltip: 'Refresh roles',
                  onPressed: loading ? null : _reload,
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (loading || _openingRole) const LinearProgressIndicator(),
            if (snapshot.hasError) ...[
              Text(HarbourApiException.from(snapshot.error!).message),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: loading ? null : _reload,
                  child: const Text('Retry'),
                ),
              ),
            ],
            if (!loading && !snapshot.hasError && roles.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No roles available.'),
              ),
            HorizontalTable(
              table: DataTable(
                showCheckboxColumn: false,
                columns: const [
                  DataColumn(label: Text('ROLE ID')),
                  DataColumn(label: Text('NAME')),
                  DataColumn(label: Text('REMARKS')),
                  DataColumn(label: Text('POLICIES')),
                  DataColumn(label: Text('ACTION')),
                ],
                rows: roles
                    .map(
                      (role) => DataRow(
                        onSelectChanged: (_) => openRole(role),
                        cells: [
                          DataCell(Text('${role.id}')),
                          DataCell(
                            Text(
                              role.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          DataCell(
                            SizedBox(
                              width: 240,
                              child: Text(
                                role.remark,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          DataCell(Text('${role.policies.length}')),
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  tooltip: 'View role',
                                  icon: const Icon(Icons.visibility_outlined),
                                  onPressed: () => openRole(role),
                                ),
                                IconButton(
                                  tooltip: 'Edit role',
                                  onPressed: loading || _openingRole
                                      ? null
                                      : () => _editRole(role),
                                  icon: const Icon(Icons.edit_outlined),
                                ),
                                IconButton(
                                  tooltip: 'Delete role',
                                  onPressed: loading || _openingRole
                                      ? null
                                      : () => _deleteRole(role),
                                  icon: const Icon(Icons.delete_outline),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      );
    },
  );
}
