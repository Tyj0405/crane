import 'package:flutter/material.dart';
import '../administration/action_dialog.dart';
import '../api/harbour_api.dart';
import '../gen/harbour/tenant/v1/service.pb.dart' as tenant;
import '../gen/harbour/tenant/v1/register_tenant.pb.dart' as tenant;
import '../gen/harbour/user/v1/register_user.pb.dart' as user;

class TenantRegistrationDialog extends StatefulWidget {
  const TenantRegistrationDialog({
    super.key,
    required this.server,
    this.register,
  });
  final String server;
  final Future<void> Function(tenant.RegisterTenantRequest)? register;
  @override
  State<TenantRegistrationDialog> createState() =>
      _TenantRegistrationDialogState();
}

class _TenantRegistrationDialogState extends State<TenantRegistrationDialog> {
  final _identifier = TextEditingController(),
      _name = TextEditingController(),
      _username = TextEditingController();
  final _email = TextEditingController(),
      _password = TextEditingController(),
      _confirm = TextEditingController();
  @override
  void dispose() {
    for (final c in [
      _identifier,
      _name,
      _username,
      _email,
      _password,
      _confirm,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ActionDialog(
    title: 'Register a tenant',
    submitLabel: 'Register tenant',
    fields: [
      Text('Server: ${widget.server}'),
      TextFormField(
        controller: _identifier,
        decoration: const InputDecoration(labelText: 'Tenant identifier'),
        validator: usernameValidation,
      ),
      TextFormField(
        controller: _name,
        maxLength: 50,
        decoration: const InputDecoration(labelText: 'Tenant name'),
        validator: requiredText,
      ),
      TextFormField(
        controller: _username,
        decoration: const InputDecoration(labelText: 'Administrator username'),
        validator: usernameValidation,
      ),
      TextFormField(
        controller: _email,
        decoration: const InputDecoration(labelText: 'Administrator email'),
        validator: emailValidation,
      ),
      TextFormField(
        controller: _password,
        obscureText: true,
        decoration: const InputDecoration(labelText: 'Password'),
        validator: (v) => (v?.length ?? 0) >= 15 && (v?.length ?? 0) <= 200
            ? null
            : 'Use 15–200 characters.',
      ),
      TextFormField(
        controller: _confirm,
        obscureText: true,
        decoration: const InputDecoration(labelText: 'Confirm password'),
        validator: (v) =>
            v == _password.text ? null : 'Passwords do not match.',
      ),
    ],
    submit: () async {
      final request = tenant.RegisterTenantRequest(
        tenant: tenant.RegisterTenantInformation(
          identifier: _identifier.text,
          name: _name.text,
        ),
        rootUser: user.RegisterUser(
          username: _username.text,
          email: _email.text,
          password: _password.text,
        ),
      );
      if (widget.register case final register?) {
        await register(request);
      } else {
        await HarbourApi(widget.server).registerTenant(request);
      }
    },
  );
}
