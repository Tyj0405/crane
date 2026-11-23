import 'package:flutter/material.dart';
import '../api/harbour_api.dart';
import 'models.dart';

class IncidentLogEditDialog extends StatefulWidget {
  const IncidentLogEditDialog({
    super.key,
    required this.log,
    required this.gateway,
  });
  final IncidentLog log;
  final IncidentGateway gateway;
  @override
  State<IncidentLogEditDialog> createState() => _IncidentLogEditDialogState();
}

class _IncidentLogEditDialogState extends State<IncidentLogEditDialog> {
  final _form = GlobalKey<FormState>();
  late final _description = TextEditingController(text: widget.log.description);
  late final _remarks = TextEditingController(text: widget.log.remarks ?? '');
  late IncidentStatus _status = widget.log.status;
  bool _saving = false;
  String? _error;
  @override
  void dispose() {
    _description.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.gateway.updateIncidentLog(
        IncidentLog(
          id: widget.log.id,
          status: _status,
          description: _description.text.trim(),
          remarks: _remarks.text.trim(),
          createdAt: widget.log.createdAt,
          images: widget.log.images,
        ),
      );
      if (mounted) Navigator.pop(context, true);
    } catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = HarbourApiException.from(error).message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: const Text('Edit incident log'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<IncidentStatus>(
                  initialValue: _status,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: IncidentStatus.values
                      .map(
                        (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                      )
                      .toList(),
                  onChanged: _saving
                      ? null
                      : (value) => setState(() {
                          _status = value!;
                        }),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _description,
                  enabled: !_saving,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Log description',
                  ),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Description is required.'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _remarks,
                  enabled: !_saving,
                  decoration: const InputDecoration(
                    labelText: 'Remarks (optional)',
                  ),
                ),
                if (_error != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      _error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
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
          child: Text(_saving ? 'Saving…' : 'Save changes'),
        ),
      ],
    ),
  );
}
