import 'package:flutter/material.dart';

import '../models.dart';

class EditShippingLabelDialog extends StatefulWidget {
  const EditShippingLabelDialog({
    super.key,
    required this.label,
    required this.loadOptions,
    required this.onSave,
  });

  final ShippingLabel label;
  final Future<ShippingFormOptions> Function() loadOptions;
  final Future<void> Function(int labelId, ShippingLabelEdit edit) onSave;

  @override
  State<EditShippingLabelDialog> createState() =>
      _EditShippingLabelDialogState();
}

class _EditShippingLabelDialogState extends State<EditShippingLabelDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _remarks = TextEditingController(text: widget.label.remarks);
  late int _companyId = widget.label.companyId;
  late int _shippingCompanyId = widget.label.shippingCompanyId;
  late Future<ShippingFormOptions> _options = widget.loadOptions();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || _formKey.currentState?.validate() != true) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave(widget.label.id, (
        companyId: _companyId,
        shippingCompanyId: _shippingCompanyId,
        remarks: _remarks.text.trim(),
      ));
      if (mounted) Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = error.toString();
      });
    }
  }

  Widget _companyField(
    String label,
    int selectedId,
    Map<int, String> companies,
    ValueChanged<int> onChanged,
  ) => DropdownButtonFormField<int>(
    initialValue: selectedId,
    isExpanded: true,
    decoration: InputDecoration(labelText: label),
    items: [
      for (final company in companies.entries)
        DropdownMenuItem(
          value: company.key,
          child: Text(company.value, overflow: TextOverflow.ellipsis),
        ),
    ],
    onChanged: _saving
        ? null
        : (value) {
            if (value != null) setState(() => onChanged(value));
          },
  );

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: FutureBuilder<ShippingFormOptions>(
      future: _options,
      builder: (context, snapshot) {
        final ready =
            snapshot.connectionState == ConnectionState.done &&
            snapshot.hasData;
        final companies = {
          widget.label.companyId: widget.label.companyName,
          widget.label.shippingCompanyId: widget.label.shippingCompanyName,
          ...?snapshot.data?.companies,
        };
        return AlertDialog(
          title: Text('Edit shipping label SHP-${widget.label.id}'),
          scrollable: true,
          content: SizedBox(
            width: 460,
            child: ready
                ? Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _companyField(
                          'Owner company',
                          _companyId,
                          companies,
                          (id) => _companyId = id,
                        ),
                        const SizedBox(height: 12),
                        _companyField(
                          'Shipping company',
                          _shippingCompanyId,
                          companies,
                          (id) => _shippingCompanyId = id,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _remarks,
                          enabled: !_saving,
                          minLines: 2,
                          maxLines: 4,
                          maxLength: 2000,
                          decoration: const InputDecoration(
                            labelText: 'Remarks',
                          ),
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
                  )
                : snapshot.hasError
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Could not load companies: ${snapshot.error}'),
                      TextButton(
                        onPressed: () =>
                            setState(() => _options = widget.loadOptions()),
                        child: const Text('Retry'),
                      ),
                    ],
                  )
                : const LinearProgressIndicator(),
          ),
          actions: [
            TextButton(
              onPressed: _saving ? null : () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: ready && !_saving ? _save : null,
              child: Text(_saving ? 'Saving…' : 'Save'),
            ),
          ],
        );
      },
    ),
  );
}
