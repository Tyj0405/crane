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

String policyLabel(ResourcePolicy policy) => policy.name
    .replaceFirst('RESOURCE_POLICY_', '')
    .replaceAll('_', ' ')
    .toLowerCase();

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
            ButtonSegment(value: 1, label: Text('Roles')),
            ButtonSegment(value: 2, label: Text('Policies')),
          ],
          selected: {_tab},
          onSelectionChanged: (value) => setState(() => _tab = value.first),
        ),
      ),
      Expanded(
        child: _tab == 2
            ? ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  const Text(
                    'Available policies',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'These are the policies supported by this app version. Roles determine whether each is allowed or denied.',
                  ),
                  for (final policy in ResourcePolicy.values.where(
                    (item) => item.value != 0,
                  ))
                    ListTile(
                      title: Text(policyLabel(policy)),
                      subtitle: Text(policy.name),
                      leading: Text('${policy.value}'),
                    ),
                ],
              )
            : widget.gateway == null
            ? const Center(child: Text('Sign in to manage users.'))
            : _tab == 0
            ? UserList(
                gateway: widget.gateway!,
                currentUserId: widget.currentUserId,
                onImpersonate: widget.onImpersonate,
              )
            : _RolesList(
                gateway: widget.gateway!,
                onImpersonate: widget.onImpersonate,
                currentUserId: widget.currentUserId,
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
  int _page = 1, _generation = 0;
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

  Future<void> _load({int page = 1}) async {
    final generation = ++_generation;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final response = await widget.gateway.listUsers(
        query: _search.text.trim(),
        roleId: widget.roleId,
        page: page,
      );
      if (!mounted || generation != _generation) return;
      setState(() {
        _response = response;
        _page = response.pagination.currentPage;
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
    if (mounted) await _load(page: _page);
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _search,
                onSubmitted: (_) => _load(),
                decoration: const InputDecoration(
                  labelText: 'Search by name or email',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              onPressed: _busy ? null : () => _load(),
              child: const Text('Search'),
            ),
            if (widget.roleId == null) ...[
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: () async {
                  final saved = await editUserDialog(context, widget.gateway);
                  if (saved && mounted) await _load();
                },
                child: const Text('Create user'),
              ),
            ],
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
                onPressed: _busy ? null : () => _load(page: _page),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      Expanded(
        child: _response == null
            ? const SizedBox.shrink()
            : _response!.results.isEmpty
            ? const Center(child: Text('No matching users.'))
            : ListView(
                children: [
                  for (final summary in _response!.results)
                    ListTile(
                      key: ValueKey('user-${summary.user.id}'),
                      title: Text(
                        summary.user.hasDisplayName()
                            ? '${summary.user.displayName} (@${summary.user.username})'
                            : summary.user.username,
                      ),
                      subtitle: Text(
                        '${summary.user.email}\n${summary.roles.map((role) => role.name).join(', ')}',
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _details(summary.user.id.toInt()),
                    ),
                ],
              ),
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            tooltip: 'Previous page',
            onPressed: !_busy && _page > 1
                ? () => _load(page: _page - 1)
                : null,
            icon: const Icon(Icons.chevron_left),
          ),
          Text('Page $_page'),
          IconButton(
            tooltip: 'Next page',
            onPressed:
                !_busy &&
                    (_response?.results.length ?? 0) == 20 &&
                    _page < (_response?.pagination.totalPage ?? 0)
                ? () => _load(page: _page + 1)
                : null,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    ],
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
  @override
  Widget build(BuildContext context) => FutureBuilder<List<types.Role>>(
    future: _future,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(HarbourApiException.from(snapshot.error!).message),
              TextButton(
                onPressed: () => setState(() {
                  _future = widget.gateway.listRoles();
                }),
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }
      if (!snapshot.hasData) {
        return const Center(child: CircularProgressIndicator());
      }
      if (snapshot.data!.isEmpty) {
        return const Center(child: Text('No roles available.'));
      }
      return ListView(
        children: snapshot.data!
            .map(
              (role) => ListTile(
                title: Text(role.name),
                subtitle: Text(role.remark),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showDialog<void>(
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
                          const Padding(
                            padding: EdgeInsets.all(12),
                            child: Text('Related users'),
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
                ),
              ),
            )
            .toList(),
      );
    },
  );
}
