import 'package:flutter/material.dart';

import '../../api/harbour_api.dart';
import '../../gen/harbour/types/v1/company.pb.dart' as pb;
import '../control_common.dart';
import 'company_dialogs.dart';

class ControlOrganizationPage extends StatefulWidget {
  const ControlOrganizationPage({super.key, this.gateway, this.onChanged});
  final CompanyGateway? gateway;
  final Future<void> Function()? onChanged;

  @override
  State<ControlOrganizationPage> createState() =>
      _ControlOrganizationPageState();
}

class _ControlOrganizationPageState extends State<ControlOrganizationPage> {
  List<pb.Company> _companies = [];
  String _query = '';
  String? _error;
  bool _loading = false;
  bool _busy = false;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant ControlOrganizationPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.gateway, widget.gateway)) {
      _companies = [];
      _load();
    }
  }

  Future<void> _load() async {
    final generation = ++_generation;
    final api = widget.gateway;
    if (api == null) {
      setState(() {
        _error = 'Sign in to load company records.';
        _loading = false;
      });
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final companies = await api.listCompanies();
      if (!mounted || generation != _generation) return;
      setState(() {
        _companies = companies;
      });
    } catch (error) {
      if (!mounted || generation != _generation) return;
      setState(() {
        _error = HarbourApiException.from(error).message;
      });
    } finally {
      if (mounted && generation == _generation) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Future<void> _open({
    pb.Company? company,
    bool addresses = false,
    bool remove = false,
  }) async {
    final api = widget.gateway;
    if (api == null || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final latest = company == null
          ? null
          : await api.getCompany(company.id.toInt());
      if (!mounted || !identical(api, widget.gateway)) return;
      final changed = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => remove
            ? CompanyConfirmDialog(
                title: 'Delete company?',
                message: 'Remove ${latest!.name} from active company records?',
                actionLabel: 'Delete company',
                onConfirm: () => api.deleteCompany(latest.id.toInt()),
              )
            : addresses
            ? CompanyAddressesDialog(company: latest!, gateway: api)
            : CompanyEditDialog(
                company: latest,
                onSave: (value) async {
                  if (latest == null) {
                    await api.createCompany(
                      pb.CompanyCreate(
                        name: value.name,
                        registrationCode: value.registrationCode,
                        email: value.email,
                        phoneNumber: value.phoneNumber,
                      ),
                    );
                  } else {
                    await api.updateCompany(value);
                  }
                },
              ),
      );
      if (changed == true && mounted && identical(api, widget.gateway)) {
        await _load();
        await widget.onChanged?.call();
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

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final companies = _companies
        .where(
          (c) => '${c.name} ${c.registrationCode} ${c.email}'
              .toLowerCase()
              .contains(query),
        )
        .toList();
    final disabled = _busy || _loading || widget.gateway == null;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: SectionCard(
        title: 'Companies',
        subtitle: 'Manage company details and addresses.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                      hintText: 'Search company, registration or email',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                  ),
                ),
                FilledButton.icon(
                  onPressed: disabled ? null : () => _open(),
                  icon: const Icon(Icons.add_business),
                  label: const Text('Create company'),
                ),
                IconButton.filledTonal(
                  tooltip: 'Refresh companies',
                  onPressed: disabled ? null : _load,
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ],
            ),
            if (_loading) const LinearProgressIndicator(),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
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
                      onPressed: disabled ? null : _load,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            if (companies.isEmpty && !_loading && _error == null)
              const Text('No companies found.'),
            HorizontalTable(
              table: DataTable(
                dataRowMinHeight: 64,
                dataRowMaxHeight: double.infinity,
                columns: const [
                  DataColumn(label: Text('COMPANY')),
                  DataColumn(label: Text('REGISTRATION')),
                  DataColumn(label: Text('CONTACT')),
                  DataColumn(label: Text('ADDRESSES')),
                  DataColumn(label: Text('ACTIONS')),
                ],
                rows: companies
                    .map(
                      (c) => DataRow(
                        cells: [
                          DataCell(Text(c.name)),
                          DataCell(Text(c.registrationCode)),
                          DataCell(Text('${c.email}\n${c.phoneNumber}')),
                          DataCell(
                            SizedBox(
                              width: 340,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                child: Text(
                                  c.addresses.isEmpty
                                      ? 'No addresses'
                                      : c.addresses
                                            .map(formatCompanyAddress)
                                            .join('\n\n'),
                                  softWrap: true,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  tooltip: 'Edit company',
                                  onPressed: disabled
                                      ? null
                                      : () => _open(company: c),
                                  icon: const Icon(Icons.edit_outlined),
                                ),
                                IconButton(
                                  tooltip: 'Manage addresses',
                                  onPressed: disabled
                                      ? null
                                      : () =>
                                            _open(company: c, addresses: true),
                                  icon: const Icon(Icons.location_on_outlined),
                                ),
                                IconButton(
                                  tooltip: 'Delete company',
                                  onPressed: disabled
                                      ? null
                                      : () => _open(company: c, remove: true),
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
      ),
    );
  }
}
