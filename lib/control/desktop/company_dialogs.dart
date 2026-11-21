import 'package:flutter/material.dart';
import 'package:fixnum/fixnum.dart';

import '../../api/harbour_api.dart';
import '../../gen/harbour/types/v1/company.pb.dart' as pb;
import '../../gen/harbour/types/v1/address.pb.dart' as pb;

String formatCompanyAddress(pb.Address address) => [
  address.unitNo,
  address.address1,
  address.address2,
  address.address3,
  address.city,
  address.state,
  address.postcode,
  address.countryCode,
].where((s) => s.isNotEmpty).join(', ');

class CompanyEditDialog extends StatefulWidget {
  const CompanyEditDialog({super.key, this.company, required this.onSave});
  final pb.Company? company;
  final Future<void> Function(pb.Company) onSave;
  @override
  State<CompanyEditDialog> createState() => _CompanyEditDialogState();
}

class _CompanyEditDialogState extends State<CompanyEditDialog> {
  final _form = GlobalKey<FormState>();
  late final _draft = widget.company?.deepCopy() ?? pb.Company();
  bool _saving = false;
  String? _error;

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(_draft);
      if (mounted) Navigator.pop(context, true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = HarbourApiException.from(error).message;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: Text(widget.company == null ? 'Create company' : 'Edit company'),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  initialValue: _draft.name,
                  enabled: !_saving,
                  decoration: const InputDecoration(labelText: 'Company name'),
                  onChanged: (v) => _draft.name = v,
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Enter the company name.'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: _draft.registrationCode,
                  enabled: !_saving,
                  decoration: const InputDecoration(
                    labelText: 'Registration code',
                  ),
                  onChanged: (v) => _draft.registrationCode = v,
                  validator: (v) => (v?.trim().length ?? 0) < 2
                      ? 'Enter at least 2 characters.'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: _draft.email,
                  enabled: !_saving,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Email'),
                  onChanged: (v) => _draft.email = v,
                  validator: (v) =>
                      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v ?? '')
                      ? null
                      : 'Enter a valid email address.',
                ),
                const SizedBox(height: 12),
                TextFormField(
                  initialValue: _draft.phoneNumber,
                  enabled: !_saving,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone number',
                    helperText: 'Include country code, e.g. +60123456789',
                  ),
                  onChanged: (v) => _draft.phoneNumber = v,
                  validator: (v) =>
                      RegExp(r'^\+[1-9]\d{1,14}$').hasMatch(v ?? '')
                      ? null
                      : 'Use + followed by country code and digits.',
                ),
                const SizedBox(height: 12),
                const Text(
                  'Use Manage addresses after saving to add or edit company addresses.',
                ),
                if (_error != null)
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(_saving ? 'Saving…' : 'Save company'),
        ),
      ],
    ),
  );
}

class CompanyConfirmDialog extends StatefulWidget {
  const CompanyConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onConfirm,
  });
  final String title, message, actionLabel;
  final Future<void> Function() onConfirm;
  @override
  State<CompanyConfirmDialog> createState() => _CompanyConfirmDialogState();
}

class _CompanyConfirmDialogState extends State<CompanyConfirmDialog> {
  bool _busy = false;
  String? _error;
  Future<void> _confirm() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.onConfirm();
      if (mounted) Navigator.pop(context, true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = HarbourApiException.from(error).message;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.message),
          if (_error != null)
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _busy ? null : _confirm,
          child: Text(_busy ? 'Saving…' : widget.actionLabel),
        ),
      ],
    ),
  );
}

class CompanyAddressesDialog extends StatefulWidget {
  const CompanyAddressesDialog({
    super.key,
    required this.company,
    required this.gateway,
  });
  final pb.Company company;
  final CompanyGateway gateway;
  @override
  State<CompanyAddressesDialog> createState() => _CompanyAddressesDialogState();
}

class _CompanyAddressesDialogState extends State<CompanyAddressesDialog> {
  late pb.Company _company = widget.company.deepCopy();
  bool _busy = false;
  bool _changed = false;
  String? _error;

  Future<void> _reload() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final company = await widget.gateway.getCompany(_company.id.toInt());
      if (mounted) {
        setState(() {
          _company = company;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = HarbourApiException.from(error).message;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  Future<void> _edit([pb.Address? address]) async {
    int? createdId;
    final changed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => CompanyAddressEditDialog(
        address: address,
        onSave: (value) async {
          if (address != null) {
            await widget.gateway.updateAddress(value);
            return;
          }
          if (createdId == null) {
            createdId = await widget.gateway.createAddress(
              pb.AddressCreate(
                unitNo: value.unitNo,
                address1: value.address1,
                address2: value.hasAddress2() ? value.address2 : null,
                address3: value.hasAddress3() ? value.address3 : null,
                city: value.city,
                state: value.state,
                postcode: value.postcode,
                countryCode: value.countryCode,
              ),
            );
          } else {
            value.id = Int64(createdId!);
            await widget.gateway.updateAddress(value);
          }
          value.id = Int64(createdId!);
          // Retain the created ID on a linking failure so retry cannot create a duplicate.
          final company = await widget.gateway.getCompany(_company.id.toInt());
          if (!company.addresses.any((a) => a.id == value.id)) {
            company.addresses.add(value);
          }
          await widget.gateway.setCompanyAddresses(company);
        },
      ),
    );
    if (changed == true && mounted) {
      _changed = true;
      await _reload();
    }
  }

  Future<void> _remove(pb.Address address) async {
    final changed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => CompanyConfirmDialog(
        title: 'Remove address?',
        message:
            'Unlink this address from ${_company.name}? Other records using the address will be kept.',
        actionLabel: 'Remove address',
        onConfirm: () async {
          final company = await widget.gateway.getCompany(_company.id.toInt());
          company.addresses.removeWhere((a) => a.id == address.id);
          await widget.gateway.setCompanyAddresses(company);
        },
      ),
    );
    if (changed == true && mounted) {
      _changed = true;
      await _reload();
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    child: AlertDialog(
      title: Text('Addresses · ${_company.name}'),
      content: SizedBox(
        width: 600,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_busy) const LinearProgressIndicator(),
              if (_error != null)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _error!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _busy ? null : _reload,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              if (_company.addresses.isEmpty)
                const Text('No addresses registered.'),
              for (final address in _company.addresses)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(formatCompanyAddress(address)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Edit address',
                        onPressed: _busy ? null : () => _edit(address),
                        icon: const Icon(Icons.edit_outlined),
                      ),
                      IconButton(
                        tooltip: 'Remove address',
                        onPressed: _busy ? null : () => _remove(address),
                        icon: const Icon(Icons.link_off),
                      ),
                    ],
                  ),
                ),
              TextButton.icon(
                onPressed: _busy ? null : () => _edit(),
                icon: const Icon(Icons.add_location_alt_outlined),
                label: const Text('Add address'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.pop(context, _changed),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}

class CompanyAddressEditDialog extends StatefulWidget {
  const CompanyAddressEditDialog({
    super.key,
    this.address,
    required this.onSave,
  });
  final pb.Address? address;
  final Future<void> Function(pb.Address) onSave;
  @override
  State<CompanyAddressEditDialog> createState() =>
      _CompanyAddressEditDialogState();
}

class _CompanyAddressEditDialogState extends State<CompanyAddressEditDialog> {
  final _form = GlobalKey<FormState>();
  late final _draft = widget.address?.deepCopy() ?? pb.Address();
  bool _saving = false;
  String? _error;
  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(_draft);
      if (mounted) Navigator.pop(context, true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _error = HarbourApiException.from(error).message;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  Widget _field(
    String label,
    String value,
    ValueChanged<String> change, {
    bool optional = false,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: TextFormField(
      initialValue: value,
      enabled: !_saving,
      decoration: InputDecoration(labelText: label),
      onChanged: change,
      validator: (v) =>
          !optional && (v == null || v.trim().isEmpty) ? 'Enter $label.' : null,
    ),
  );
  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: Text(widget.address == null ? 'Add address' : 'Edit address'),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.address != null)
                  const Text(
                    'Changes also apply to other records using this address.',
                  ),
                _field('Unit number', _draft.unitNo, (v) => _draft.unitNo = v),
                _field(
                  'Address line 1',
                  _draft.address1,
                  (v) => _draft.address1 = v,
                ),
                _field('Address line 2 (optional)', _draft.address2, (v) {
                  if (v.isEmpty) {
                    _draft.clearAddress2();
                  } else {
                    _draft.address2 = v;
                  }
                }, optional: true),
                _field('Address line 3 (optional)', _draft.address3, (v) {
                  if (v.isEmpty) {
                    _draft.clearAddress3();
                  } else {
                    _draft.address3 = v;
                  }
                }, optional: true),
                _field('City', _draft.city, (v) => _draft.city = v),
                _field('State', _draft.state, (v) => _draft.state = v),
                _field('Postcode', _draft.postcode, (v) => _draft.postcode = v),
                _field(
                  'Country code',
                  _draft.countryCode,
                  (v) => _draft.countryCode = v,
                ),
                if (_error != null)
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(_saving ? 'Saving…' : 'Save address'),
        ),
      ],
    ),
  );
}
