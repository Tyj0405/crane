import 'package:flutter/material.dart';

import '../control_common.dart';
import '../control_models.dart';

enum AccessView { users, roles, policies }

class ControlAccessPage extends StatefulWidget {
  const ControlAccessPage({
    super.key,
    required this.users,
    required this.roles,
    this.initialView = AccessView.users,
    this.showSwitcher = true,
  });

  final List<UserAccountRecord> users;
  final List<RoleRecord> roles;
  final AccessView initialView;
  final bool showSwitcher;

  @override
  State<ControlAccessPage> createState() => _ControlAccessPageState();
}

class _ControlAccessPageState extends State<ControlAccessPage> {
  late AccessView _view;

  @override
  void initState() {
    super.initState();
    _view = widget.initialView;
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(
      children: [
        if (widget.showSwitcher) ...[
          Align(
            alignment: Alignment.centerLeft,
            child: SegmentedButton<AccessView>(
              segments: const [
                ButtonSegment(
                  value: AccessView.users,
                  icon: Icon(Icons.manage_accounts_outlined),
                  label: Text('Users'),
                ),
                ButtonSegment(
                  value: AccessView.roles,
                  icon: Icon(Icons.shield_outlined),
                  label: Text('Roles'),
                ),
                ButtonSegment(
                  value: AccessView.policies,
                  icon: Icon(Icons.policy_outlined),
                  label: Text('Policies'),
                ),
              ],
              selected: {_view},
              onSelectionChanged: (value) =>
                  setState(() => _view = value.first),
            ),
          ),
          const SizedBox(height: 16),
        ],
        switch (_view) {
          AccessView.users => _users(context),
          AccessView.roles => _roles(context),
          AccessView.policies => _policies(context),
        },
      ],
    ),
  );

  Widget _users(BuildContext context) => ControlSectionCard(
    title: 'Tenant users',
    subtitle:
        'users + tenant_users with configured sign-in and multifactor methods',
    action: FilledButton.icon(
      onPressed: () => _userDialog(context),
      icon: const Icon(Icons.person_add_alt_1_rounded, size: 17),
      label: const Text('Create user'),
    ),
    child: Column(
      children: [
        ControlTableWrapper(
          table: DataTable(
            columns: const [
              DataColumn(label: Text('USER')),
              DataColumn(label: Text('CONTACT')),
              DataColumn(label: Text('ROLES')),
              DataColumn(label: Text('SIGN-IN METHODS')),
              DataColumn(label: Text('2FA')),
              DataColumn(label: Text('ACTIONS')),
            ],
            rows: widget.users
                .map(
                  (user) => DataRow(
                    cells: [
                      DataCell(
                        Text(
                          user.username,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      DataCell(Text('${user.email}\n${user.phoneNumber}')),
                      DataCell(Text(user.roleNames.join(', '))),
                      DataCell(
                        SizedBox(
                          width: 210,
                          child: Text(user.authMethods.join(', ')),
                        ),
                      ),
                      DataCell(
                        ControlStatusChip(
                          label: user.twoFactorRequired
                              ? 'Required'
                              : 'Optional',
                          color: user.twoFactorRequired
                              ? const Color(0xFF16836E)
                              : const Color(0xFF7D8995),
                        ),
                      ),
                      DataCell(
                        PopupMenuButton<String>(
                          tooltip: 'User actions',
                          onSelected: (action) => showMockAction(
                            context,
                            '$action opened for ${user.username}.',
                          ),
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'Edit user',
                              child: Text('Edit user'),
                            ),
                            PopupMenuItem(
                              value: 'Assign role',
                              child: Text('Assign role'),
                            ),
                            PopupMenuItem(
                              value: 'Reset password',
                              child: Text('Reset password'),
                            ),
                            PopupMenuItem(
                              value: 'Manage sign-in methods',
                              child: Text('Manage sign-in methods'),
                            ),
                            PopupMenuItem(
                              value: 'Remove user',
                              child: Text('Remove user'),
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
        const SizedBox(height: 12),
        const SchemaGapNotice(
          message:
              'The supplied schema defines roles and tenant users but does not define a direct user-role assignment table. Role badges are mock UI until that relationship is confirmed.',
        ),
      ],
    ),
  );

  Widget _roles(BuildContext context) => ControlSectionCard(
    title: 'Roles and resource policies',
    subtitle: 'roles + resources + resource_policies + roles_policies',
    action: FilledButton.icon(
      onPressed: () => _roleDialog(context),
      icon: const Icon(Icons.add_moderator_outlined, size: 17),
      label: const Text('Create role'),
    ),
    child: Wrap(
      spacing: 14,
      runSpacing: 14,
      children: widget.roles
          .map(
            (role) => SizedBox(
              width: 330,
              child: Card(
                color: const Color(0xFFF8FAFC),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.shield_outlined,
                            color: Color(0xFF0B737A),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              role.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Text(
                            '${role.userCount} users',
                            style: const TextStyle(
                              color: Color(0xFF7D8995),
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      Text(
                        role.remarks,
                        style: const TextStyle(
                          color: Color(0xFF687986),
                          fontSize: 10,
                        ),
                      ),
                      const Divider(height: 22),
                      Row(
                        children: [
                          const Icon(
                            Icons.policy_outlined,
                            size: 16,
                            color: Color(0xFF16836E),
                          ),
                          const SizedBox(width: 7),
                          Text(
                            '${role.policies.length} assigned policies',
                            style: const TextStyle(
                              color: Color(0xFF687986),
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => showMockAction(
                            context,
                            'Role editor opened for ${role.name}.',
                          ),
                          icon: const Icon(Icons.edit_outlined, size: 16),
                          label: const Text('Manage role'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
          .toList(),
    ),
  );

  Widget _policies(BuildContext context) {
    final assignments = <String, List<String>>{};
    for (final role in widget.roles) {
      for (final policy in role.policies) {
        assignments.putIfAbsent(policy, () => []).add(role.name);
      }
    }
    final policies = assignments.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return ControlSectionCard(
      title: 'Resource policies',
      subtitle: 'resources + resource_policies + roles_policies',
      action: FilledButton.icon(
        onPressed: () =>
            showMockAction(context, 'Create policy form opened locally.'),
        icon: const Icon(Icons.add_moderator_outlined, size: 17),
        label: const Text('Create policy'),
      ),
      child: ControlTableWrapper(
        table: DataTable(
          columns: const [
            DataColumn(label: Text('POLICY')),
            DataColumn(label: Text('ASSIGNED ROLES')),
            DataColumn(label: Text('ACTIONS')),
          ],
          rows: policies
              .map(
                (policy) => DataRow(
                  cells: [
                    DataCell(
                      SizedBox(
                        width: 330,
                        child: Text(
                          policy.key,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    DataCell(Text(policy.value.join(', '))),
                    DataCell(
                      Row(
                        children: [
                          IconButton(
                            tooltip: 'Edit policy',
                            onPressed: () => showMockAction(
                              context,
                              'Policy editor opened for ${policy.key}.',
                            ),
                            icon: const Icon(Icons.edit_outlined),
                          ),
                          IconButton(
                            tooltip: 'Remove policy',
                            onPressed: () => showMockAction(
                              context,
                              'Policy removal confirmation opened.',
                            ),
                            icon: const Icon(Icons.delete_outline_rounded),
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
    );
  }

  Future<void> _userDialog(BuildContext context) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Create tenant user'),
      content: const SizedBox(
        width: 470,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'Username')),
            SizedBox(height: 12),
            TextField(decoration: InputDecoration(labelText: 'Email')),
            SizedBox(height: 12),
            TextField(decoration: InputDecoration(labelText: 'Phone number')),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(context);
            showMockAction(context, 'Tenant user created locally.');
          },
          child: const Text('Create mock user'),
        ),
      ],
    ),
  );

  Future<void> _roleDialog(BuildContext context) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Create role'),
      content: const SizedBox(
        width: 470,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'Role name')),
            SizedBox(height: 12),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(labelText: 'Remarks'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(context);
            showMockAction(context, 'Role created locally.');
          },
          child: const Text('Create mock role'),
        ),
      ],
    ),
  );
}
