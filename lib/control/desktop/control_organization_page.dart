import 'package:flutter/material.dart';

import '../control_common.dart';
import '../control_models.dart';

class ControlOrganizationPage extends StatefulWidget {
  const ControlOrganizationPage({
    super.key,
    required this.tenants,
    required this.companies,
  });

  final List<TenantRecord> tenants;
  final List<CompanyRecord> companies;

  @override
  State<ControlOrganizationPage> createState() =>
      _ControlOrganizationPageState();
}

class _ControlOrganizationPageState extends State<ControlOrganizationPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = _query.toLowerCase().trim();
    final companies = widget.companies
        .where(
          (item) =>
              query.isEmpty ||
              item.name.toLowerCase().contains(query) ||
              item.registrationCode.toLowerCase().contains(query),
        )
        .toList();
    final tenant = widget.tenants.first;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          ControlSectionCard(
            title: 'Tenant account',
            subtitle: 'Mapped to tenants and the root user relationship',
            action: OutlinedButton.icon(
              onPressed: () => _showTerminationDialog(context, tenant),
              icon: const Icon(Icons.cancel_outlined, size: 17),
              label: const Text('Request termination'),
            ),
            child: Wrap(
              spacing: 28,
              runSpacing: 14,
              children: [
                _TenantFact(label: 'Tenant ID', value: 'TNT-${tenant.id}'),
                _TenantFact(label: 'Tenant name', value: tenant.name),
                _TenantFact(label: 'Company', value: tenant.companyName),
                _TenantFact(label: 'Root user', value: tenant.rootUser),
                _TenantFact(
                  label: 'Created',
                  value: formatControlDateTime(tenant.createdAt),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SchemaGapNotice(
            message:
                'The Project I report requires company access links and tenant termination requests, but the supplied schema has no dedicated tables for these records. Buttons remain mock UI until the team defines those entities.',
          ),
          const SizedBox(height: 16),
          ControlSectionCard(
            title: 'Company profiles',
            subtitle: 'companies + company_addresses + company_profile_images',
            action: FilledButton.icon(
              onPressed: () => _showCompanyDialog(context),
              icon: const Icon(Icons.add_business_rounded, size: 17),
              label: const Text('Create company'),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 380,
                  child: TextField(
                    onChanged: (value) => setState(() => _query = value),
                    decoration: const InputDecoration(
                      hintText: 'Search company or registration code',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ControlTableWrapper(
                  table: DataTable(
                    columns: const [
                      DataColumn(label: Text('COMPANY')),
                      DataColumn(label: Text('REGISTRATION')),
                      DataColumn(label: Text('CONTACT')),
                      DataColumn(label: Text('ADDRESS')),
                      DataColumn(label: Text('PROFILE IMAGE')),
                      DataColumn(label: Text('ACTIONS')),
                    ],
                    rows: companies
                        .map(
                          (company) => DataRow(
                            cells: [
                              DataCell(
                                Text(
                                  company.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              DataCell(Text(company.registrationCode)),
                              DataCell(
                                Text(
                                  '${company.email}\n${company.phoneNumber}',
                                ),
                              ),
                              DataCell(
                                SizedBox(
                                  width: 210,
                                  child: Text(company.address),
                                ),
                              ),
                              DataCell(Text(company.profileImageName)),
                              DataCell(
                                Row(
                                  children: [
                                    IconButton(
                                      tooltip: 'Edit company',
                                      onPressed: () =>
                                          _showCompanyDialog(context),
                                      icon: const Icon(Icons.edit_outlined),
                                    ),
                                    IconButton(
                                      tooltip: 'Create access link',
                                      onPressed: () => showMockAction(
                                        context,
                                        'Company access link prepared.',
                                      ),
                                      icon: const Icon(Icons.link_rounded),
                                    ),
                                    IconButton(
                                      tooltip: 'Remove company',
                                      onPressed: () => showMockAction(
                                        context,
                                        'Company removal confirmation opened.',
                                      ),
                                      icon: const Icon(
                                        Icons.delete_outline_rounded,
                                      ),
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
        ],
      ),
    );
  }

  Future<void> _showCompanyDialog(BuildContext context) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Company profile'),
      content: const SizedBox(
        width: 500,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: InputDecoration(labelText: 'Company name')),
            SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(labelText: 'Registration code'),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Email'),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Phone number'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            TextField(
              maxLines: 2,
              decoration: InputDecoration(labelText: 'Address'),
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
            showMockAction(context, 'Company profile saved locally.');
          },
          child: const Text('Save mock'),
        ),
      ],
    ),
  );

  Future<void> _showTerminationDialog(
    BuildContext context,
    TenantRecord tenant,
  ) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Request tenant termination'),
      content: Text(
        'This creates a mock termination request for ${tenant.name}. No account will be removed.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(context);
            showMockAction(context, 'Tenant termination request recorded.');
          },
          child: const Text('Submit mock request'),
        ),
      ],
    ),
  );
}

class _TenantFact extends StatelessWidget {
  const _TenantFact({required this.label, required this.value});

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
          style: const TextStyle(color: Color(0xFF7E8C97), fontSize: 10),
        ),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    ),
  );
}
