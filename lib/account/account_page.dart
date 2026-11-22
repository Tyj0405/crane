import '../auth/auth_flow.dart';
import '../api/account_security_api.dart';
import 'security_methods_dialog.dart';
import 'package:flutter/material.dart';

import '../api/harbour_api.dart';
import 'account_models.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key, required this.gateway});

  final AccountGateway? gateway;

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  AccountSnapshot? _snapshot;
  String? _error;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant AccountPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.gateway, widget.gateway)) _load();
  }

  Future<void> _load() async {
    final gateway = widget.gateway;
    if (gateway == null) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final snapshot = await gateway.loadAccount();
      if (!mounted || !identical(gateway, widget.gateway)) return;
      setState(() => _snapshot = snapshot);
    } catch (error) {
      if (!mounted || !identical(gateway, widget.gateway)) return;
      setState(() => _error = error.toString());
    } finally {
      if (mounted && identical(gateway, widget.gateway)) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _editProfile() async {
    final profile = _snapshot?.profile;
    final gateway = widget.gateway;
    if (profile == null || gateway == null) return;
    final updated = await showDialog<AccountProfile>(
      context: context,
      builder: (context) => _EditAccountDialog(profile: profile),
    );
    if (updated == null) return;
    try {
      await gateway.updateAccount(updated);
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Account details updated.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.toString())));
      }
    }
  }

  Future<void> _changePassword() async {
    final gateway = widget.gateway;
    if (gateway == null) return;
    final password = await showDialog<String>(
      context: context,
      builder: (context) => const _ChangePasswordDialog(),
    );
    if (password == null) return;
    try {
      await gateway.updatePassword(password);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password updated successfully.')),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(error.toString())));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.gateway == null) {
      return const Center(child: Text('Sign in to view your account.'));
    }
    if (_loading && _snapshot == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_snapshot == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error ?? 'Could not load your account.'),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _load,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    final snapshot = _snapshot!;
    final profile = snapshot.profile;
    final impersonating =
        HarbourAuthScope.maybeOf(context)?.actingUserId != null;
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1050),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_error != null) ...[
                    MaterialBanner(
                      content: Text(_error!),
                      actions: [
                        TextButton(
                          onPressed: _load,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 28,
                                backgroundColor: const Color(0xFFDCEFED),
                                child: Text(
                                  _initials(profile),
                                  style: const TextStyle(
                                    color: Color(0xFF0B737A),
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      profile.displayName ?? profile.username,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                    Text(
                                      '@${profile.username} · User ${profile.id}',
                                    ),
                                  ],
                                ),
                              ),
                              FilledButton.icon(
                                onPressed: impersonating ? null : _editProfile,
                                icon: const Icon(Icons.edit_outlined, size: 18),
                                label: const Text('Edit profile'),
                              ),
                            ],
                          ),
                          const Divider(height: 32),
                          Wrap(
                            spacing: 24,
                            runSpacing: 14,
                            children: [
                              _AccountValue(
                                label: 'Email',
                                value: profile.email,
                              ),
                              _AccountValue(
                                label: 'Phone number',
                                value: profile.phoneNumber ?? 'Not provided',
                              ),
                              _AccountValue(
                                label: 'Created',
                                value: _formatDateTime(profile.createdAt),
                              ),
                              _AccountValue(
                                label: 'Last login',
                                value: profile.lastLoggedIn == null
                                    ? 'No login recorded'
                                    : _formatDateTime(profile.lastLoggedIn!),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final security = _SecurityCard(
                        status: snapshot.twoFactor,
                        known: snapshot.twoFactorKnown,
                        onManage:
                            !impersonating &&
                                widget.gateway is AccountSecuritySource
                            ? () async {
                                await showDialog<void>(
                                  context: context,
                                  builder: (_) => SecurityMethodsDialog(
                                    gateway:
                                        (widget.gateway
                                                as AccountSecuritySource)
                                            .security,
                                  ),
                                );
                                if (mounted) await _load();
                              }
                            : null,
                        onChangePassword: impersonating
                            ? null
                            : _changePassword,
                      );
                      final history = _LoginHistoryCard(
                        history: snapshot.loginHistory,
                      );
                      if (constraints.maxWidth < 760) {
                        return Column(
                          children: [
                            security,
                            const SizedBox(height: 16),
                            history,
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: security),
                          const SizedBox(width: 16),
                          Expanded(child: history),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountValue extends StatelessWidget {
  const _AccountValue({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 210,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xFF75838F), fontSize: 11),
        ),
        const SizedBox(height: 3),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    ),
  );
}

class _SecurityCard extends StatelessWidget {
  const _SecurityCard({
    required this.status,
    required this.onChangePassword,
    required this.known,
    this.onManage,
  });

  final bool known;
  final VoidCallback? onManage;

  final AccountTwoFactorStatus status;
  final VoidCallback? onChangePassword;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Security',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          if (!known)
            const Text('Verify your identity to view your 2FA methods.'),
          if (known) _method('Email verification', status.emailEnabled),
          if (known)
            _method(
              status.authenticatorName == null
                  ? 'Authenticator app'
                  : 'Authenticator · ${status.authenticatorName}',
              status.authenticatorEnabled,
            ),
          if (known) _method('SMS verification', status.smsEnabled),
          if (onManage != null)
            OutlinedButton.icon(
              onPressed: onManage,
              icon: const Icon(Icons.security),
              label: const Text('Manage 2FA methods'),
            ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: onChangePassword,
            icon: const Icon(Icons.password_rounded, size: 18),
            label: const Text('Change password'),
          ),
        ],
      ),
    ),
  );

  Widget _method(String label, bool enabled) => ListTile(
    dense: true,
    contentPadding: EdgeInsets.zero,
    leading: Icon(
      enabled ? Icons.verified_user_outlined : Icons.shield_outlined,
      color: enabled ? const Color(0xFF16836E) : const Color(0xFF8A96A0),
    ),
    title: Text(label),
    trailing: Text(enabled ? 'Enabled' : 'Not enabled'),
  );
}

class _LoginHistoryCard extends StatelessWidget {
  const _LoginHistoryCard({required this.history});

  final List<AccountLoginRecord> history;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent sign-ins',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          if (history.isEmpty)
            const Text('No login history is available.')
          else
            ...history
                .take(8)
                .map(
                  (item) => ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.login_rounded),
                    title: Text(_formatDateTime(item.loggedInAt)),
                    subtitle: Text(item.ipAddress),
                  ),
                ),
        ],
      ),
    ),
  );
}

class _EditAccountDialog extends StatefulWidget {
  const _EditAccountDialog({required this.profile});

  final AccountProfile profile;

  @override
  State<_EditAccountDialog> createState() => _EditAccountDialogState();
}

class _EditAccountDialogState extends State<_EditAccountDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _username = TextEditingController(text: widget.profile.username);
  late final _displayName = TextEditingController(
    text: widget.profile.displayName,
  );
  late final _email = TextEditingController(text: widget.profile.email);
  late final _phone = TextEditingController(text: widget.profile.phoneNumber);

  @override
  void dispose() {
    _username.dispose();
    _displayName.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Edit my account'),
    content: SizedBox(
      width: 500,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _username,
              decoration: const InputDecoration(labelText: 'Username'),
              validator: (value) =>
                  RegExp(r'^[a-z0-9-_]+$').hasMatch(value ?? '')
                  ? null
                  : 'Use lowercase letters, numbers, dash or underscore.',
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _displayName,
              decoration: const InputDecoration(labelText: 'Display name'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: (value) =>
                  (value ?? '').contains('@') ? null : 'Enter a valid email.',
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone number (E.164)',
              ),
              validator: (value) {
                final text = value?.trim() ?? '';
                if (text.isEmpty ||
                    RegExp(r'^\+[1-9]\d{1,14}$').hasMatch(text)) {
                  return null;
                }
                return 'Use international format, for example +60123456789.';
              },
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () {
          if (!_formKey.currentState!.validate()) return;
          Navigator.pop(
            context,
            AccountProfile(
              id: widget.profile.id,
              username: _username.text.trim(),
              email: _email.text.trim(),
              displayName: _nullIfEmpty(_displayName.text),
              phoneNumber: _nullIfEmpty(_phone.text),
              createdAt: widget.profile.createdAt,
              lastLoggedIn: widget.profile.lastLoggedIn,
            ),
          );
        },
        child: const Text('Save'),
      ),
    ],
  );
}

class _ChangePasswordDialog extends StatefulWidget {
  const _ChangePasswordDialog();

  @override
  State<_ChangePasswordDialog> createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<_ChangePasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Change password'),
    content: SizedBox(
      width: 460,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _password,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'New password'),
              validator: (value) => (value?.length ?? 0) < 15
                  ? 'Password must contain at least 15 characters.'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _confirm,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Confirm password'),
              validator: (value) =>
                  value == _password.text ? null : 'Passwords do not match.',
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            Navigator.pop(context, _password.text);
          }
        },
        child: const Text('Update password'),
      ),
    ],
  );
}

String _initials(AccountProfile profile) {
  final source = profile.displayName?.trim().isNotEmpty == true
      ? profile.displayName!
      : profile.username;
  final parts = source.trim().split(RegExp(r'\s+'));
  return parts.take(2).map((part) => part.substring(0, 1).toUpperCase()).join();
}

String _formatDateTime(DateTime value) {
  final local = value.toLocal();
  String two(int number) => number.toString().padLeft(2, '0');
  return '${two(local.day)}/${two(local.month)}/${local.year} ${two(local.hour)}:${two(local.minute)}';
}

String? _nullIfEmpty(String value) {
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}
