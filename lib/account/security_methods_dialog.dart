import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../api/account_security_api.dart';
import '../api/harbour_api.dart';
import '../gen/harbour/account/v1/service.pb.dart' as account;
import '../administration/action_dialog.dart';

String newAuthenticatorSecret() {
  const alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';
  final random = Random.secure();
  return List.generate(32, (_) => alphabet[random.nextInt(32)]).join();
}

enum SecurityMethod { email, authenticator }

class SecurityMethodsDialog extends StatefulWidget {
  const SecurityMethodsDialog({super.key, required this.gateway, this.method});
  final SecurityMethod? method;
  final AccountSecurityGateway gateway;
  @override
  State<SecurityMethodsDialog> createState() => _SecurityMethodsDialogState();
}

class _SecurityMethodsDialogState extends State<SecurityMethodsDialog> {
  final _password = TextEditingController();
  account.ViewAccountTwoFactorResponse? _methods;
  String? _error;
  bool _busy = false;
  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_password.text.isEmpty || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.gateway.reauthenticate(_password.text);
      final methods = await widget.gateway.viewMethods();
      if (mounted) {
        setState(() {
          _methods = methods;
          _password.clear();
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() => _error = HarbourApiException.from(error).message);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _change(String kind, bool enabled) async {
    final code = TextEditingController(),
        name = TextEditingController(text: 'Authenticator app');
    final secret = !enabled && kind == 'Authenticator app'
        ? newAuthenticatorSecret()
        : '';
    var sent = false;
    final changed = await showDialog<bool>(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, update) => ActionDialog(
          title: '${enabled ? 'Disable' : 'Enable'} $kind',
          controllers: [code, name],
          submitLabel: enabled ? 'Disable' : 'Enable',
          fields: [
            if (enabled)
              Text('Disable $kind for your account?')
            else if (kind == 'Email') ...[
              Text(
                sent
                    ? 'A verification code was sent to your account email.'
                    : 'Send a verification code to your account email.',
              ),
              _SendCodeButton(
                send: () async {
                  await widget.gateway.sendEmailCode();
                  if (context.mounted) update(() => sent = true);
                },
              ),
              TextFormField(
                controller: code,
                decoration: const InputDecoration(
                  labelText: 'Email verification code',
                ),
                validator: requiredText,
              ),
            ] else ...[
              const Text(
                'In your authenticator app, add an account using this setup key. Select time-based codes (6 digits, 30 seconds).',
              ),
              SelectableText(secret),
              TextButton.icon(
                onPressed: () => Clipboard.setData(ClipboardData(text: secret)),
                icon: const Icon(Icons.copy),
                label: const Text('Copy setup key'),
              ),
              TextFormField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'Authenticator name',
                ),
                validator: requiredText,
              ),
              TextFormField(
                controller: code,
                decoration: const InputDecoration(
                  labelText: '6-digit verification code',
                ),
                keyboardType: TextInputType.number,
                validator: (v) => RegExp(r'^\d{6}$').hasMatch(v ?? '')
                    ? null
                    : 'Enter the 6-digit code from your app.',
              ),
            ],
          ],
          submit: () async {
            if (kind == 'Email') {
              if (enabled) {
                await widget.gateway.disableEmail();
              } else {
                await widget.gateway.enableEmail(code.text);
              }
            } else {
              if (enabled) {
                await widget.gateway.disableTotp();
              } else {
                await widget.gateway.enableTotp(
                  name: name.text,
                  secret: secret,
                  code: code.text,
                );
              }
            }
          },
        ),
      ),
    );
    if (changed == true && mounted) {
      setState(() {
        _busy = true;
        _error = null;
        _methods = null;
      });
      try {
        final methods = await widget.gateway.viewMethods();
        if (mounted) setState(() => _methods = methods);
      } catch (error) {
        if (mounted) {
          setState(() => _error = HarbourApiException.from(error).message);
        }
      } finally {
        if (mounted) setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: AlertDialog(
      title: Text(switch (widget.method) {
        SecurityMethod.email => 'Manage email verification',
        SecurityMethod.authenticator => 'Manage authenticator app',
        null => 'Two-factor authentication',
      }),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_methods == null) ...[
                const Text(
                  'Confirm your password to view or change your security methods.',
                ),
                TextField(
                  controller: _password,
                  obscureText: true,
                  enabled: !_busy,
                  decoration: const InputDecoration(
                    labelText: 'Current password',
                  ),
                  onSubmitted: (_) => _verify(),
                ),
                FilledButton(
                  onPressed: _busy ? null : _verify,
                  child: const Text('Verify identity'),
                ),
              ] else ...[
                if (widget.method != SecurityMethod.authenticator)
                  _method('Email', _methods!.hasEmail()),
                if (widget.method != SecurityMethod.email) ...[
                  _method('Authenticator app', _methods!.hasTotp()),
                  if (_methods!.hasTotp())
                    Text('Authenticator: ${_methods!.totp.name}'),
                ],
              ],
              if (_busy) const LinearProgressIndicator(),
              if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    ),
  );
  Widget _method(String name, bool enabled) => ListTile(
    title: Text(name),
    subtitle: Text(enabled ? 'Enabled' : 'Not enabled'),
    trailing: OutlinedButton(
      onPressed: _busy ? null : () => _change(name, enabled),
      child: Text(enabled ? 'Disable' : 'Enable'),
    ),
  );
}

class _SendCodeButton extends StatefulWidget {
  const _SendCodeButton({required this.send});
  final Future<void> Function() send;
  @override
  State<_SendCodeButton> createState() => _SendCodeButtonState();
}

class _SendCodeButtonState extends State<_SendCodeButton> {
  bool _busy = false;
  String? _error;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      OutlinedButton(
        onPressed: _busy
            ? null
            : () async {
                setState(() {
                  _busy = true;
                  _error = null;
                });
                try {
                  await widget.send();
                } catch (error) {
                  if (mounted) {
                    setState(
                      () => _error = HarbourApiException.from(error).message,
                    );
                  }
                } finally {
                  if (mounted) setState(() => _busy = false);
                }
              },
        child: Text(_busy ? 'Sending…' : 'Send code'),
      ),
      if (_error != null) Text(_error!),
    ],
  );
}
