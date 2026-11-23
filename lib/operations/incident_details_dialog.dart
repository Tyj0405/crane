import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../api/harbour_api.dart';
import 'models.dart';
import 'desktop/common.dart';
import 'incident_log_edit_dialog.dart';

class IncidentDetailsDialog extends StatefulWidget {
  const IncidentDetailsDialog({
    super.key,
    required this.incident,
    this.onEdit,
    this.gateway,
    this.onChanged,
    required this.onAppendLog,
    required this.onViewFile,
  });
  final Incident incident;
  final ValueChanged<Incident>? onEdit;
  final ValueChanged<Incident> onAppendLog;
  final IncidentGateway? gateway;
  final Future<void> Function()? onChanged;
  final Future<Uint8List> Function(int fileId) onViewFile;

  @override
  State<IncidentDetailsDialog> createState() => _IncidentDetailsDialogState();
}

class _IncidentDetailsDialogState extends State<IncidentDetailsDialog> {
  late Incident _incident = widget.incident;
  bool _busy = false;
  bool _needsRefresh = false;
  String? _error;

  Future<bool> _confirm(String title, String message) async =>
      await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Delete'),
            ),
          ],
        ),
      ) ??
      false;

  Future<void> _reload() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final fresh = await widget.gateway!.getIncident(_incident.id);
      if (!mounted) return;
      setState(() {
        _incident = fresh;
        _needsRefresh = false;
      });
    } catch (error) {
      if (mounted) {
        setState(() {
          _needsRefresh = true;
          _error =
              'Could not refresh incident: ${HarbourApiException.from(error).message}';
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

  Future<void> _deleteIncident() async {
    if (!await _confirm(
      'Delete incident?',
      'INC-${_incident.id} will be removed from active lists.',
    )) {
      return;
    }
    if (!mounted) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.gateway!.deleteIncident(_incident.id);
    } catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = HarbourApiException.from(error).message;
        });
      }
      return;
    }
    if (mounted) Navigator.pop(context);
    await widget.onChanged?.call();
  }

  Future<void> _removeLog(IncidentLog log) async {
    if (!await _confirm(
      'Delete log?',
      'Remove this status entry and its attachment links? The latest remaining log determines the incident status.',
    )) {
      return;
    }
    if (!mounted) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.gateway!.removeIncidentLog(log.id);
    } catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = HarbourApiException.from(error).message;
        });
      }
      return;
    }
    if (mounted) await _reload();
    await widget.onChanged?.call();
  }

  Future<void> _editLog(IncidentLog log) async {
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => IncidentLogEditDialog(log: log, gateway: widget.gateway!),
    );
    if (saved != true) return;
    if (mounted) await _reload();
    await widget.onChanged?.call();
  }

  final Map<int, Uint8List> _fileContent = {};
  int? _expandedFileId;
  int? _loadingFileId;
  int? _errorFileId;
  String? _fileError;

  Future<void> _toggleImage(RecordImage image) async {
    final fileId = image.file.id;
    if (_expandedFileId == fileId) {
      setState(() => _expandedFileId = null);
      return;
    }

    setState(() {
      _expandedFileId = fileId;
      _errorFileId = null;
      _fileError = null;
    });
    if (_fileContent.containsKey(fileId)) return;

    setState(() => _loadingFileId = fileId);
    try {
      final bytes = await widget.onViewFile(fileId);
      if (!mounted) return;
      _fileContent[fileId] = bytes;
      if (_expandedFileId == fileId) {
        setState(() => _loadingFileId = null);
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loadingFileId = null;
        _errorFileId = fileId;
        _fileError = error.toString();
      });
    }
  }

  Widget _attachments(IncidentLog log) {
    RecordImage? expandedImage;
    for (final image in log.images) {
      if (image.file.id == _expandedFileId) {
        expandedImage = image;
        break;
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 0, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: log.images.map((image) {
              final selected = image.file.id == _expandedFileId;
              return Tooltip(
                message: selected
                    ? 'Hide attached image'
                    : 'View attached image',
                child: ActionChip(
                  avatar: Icon(
                    selected ? Icons.expand_less_rounded : Icons.image_outlined,
                    size: 17,
                  ),
                  label: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Text(
                      'File #${image.file.id} · ${image.file.filename} · ${image.file.sizeKb} KB',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  onPressed: () => _toggleImage(image),
                ),
              );
            }).toList(),
          ),
          if (expandedImage != null) ...[
            const SizedBox(height: 10),
            _imagePreview(expandedImage),
          ],
        ],
      ),
    );
  }

  Widget _imagePreview(RecordImage image) {
    final fileId = image.file.id;
    if (_loadingFileId == fileId && !_fileContent.containsKey(fileId)) {
      return const SizedBox(
        height: 110,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_errorFileId == fileId) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1F0),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          _fileError ?? 'Unable to load File #$fileId.',
          style: const TextStyle(color: Color(0xFFB42318)),
        ),
      );
    }

    final bytes = _fileContent[fileId];
    if (bytes == null) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F8FA),
        border: Border.all(color: const Color(0xFFD7E0E5)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'File reference #$fileId',
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(7),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 380),
              child: Image.memory(
                bytes,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const SizedBox(
                  height: 100,
                  child: Center(child: Text('Unable to decode this image.')),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final incident = _incident;
    final logs = [...incident.logs]
      ..sort((a, b) {
        final time = b.createdAt.compareTo(a.createdAt);
        return time == 0 ? b.id.compareTo(a.id) : time;
      });
    return PopScope(
      canPop: !_busy,
      child: AlertDialog(
        title: Row(
          children: [
            Expanded(child: Text('INC-${incident.id} · ${incident.location}')),
            StatusChip(
              label: incident.currentStatus.label,
              color: incident.currentStatus.color,
            ),
          ],
        ),
        content: SizedBox(
          width: 620,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_busy) const LinearProgressIndicator(),
                if (_error != null)
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                if (_needsRefresh)
                  TextButton(
                    onPressed: _busy ? null : _reload,
                    child: const Text('Retry refresh'),
                  ),
                Text(incident.description),
                const SizedBox(height: 8),
                Text(
                  'Reported by ${incident.createdByName} · ${formatDateTime(incident.createdAt)}',
                  style: const TextStyle(
                    color: Color(0xFF758391),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Incident log history',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                ...logs.map(
                  (log) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TimelineEntry(
                        color: log.status.color,
                        title: log.status.label,
                        description: log.description,
                        remarks: log.remarks,
                        time: formatDateTime(log.createdAt),
                      ),
                      if (log.images.isNotEmpty) _attachments(log),
                      if (widget.gateway != null)
                        Wrap(
                          children: [
                            TextButton.icon(
                              key: ValueKey('edit-incident-log-${log.id}'),
                              onPressed: _busy || _needsRefresh
                                  ? null
                                  : () => _editLog(log),
                              icon: const Icon(Icons.edit_outlined),
                              label: const Text('Edit log'),
                            ),
                            TextButton.icon(
                              key: ValueKey('delete-incident-log-${log.id}'),
                              onPressed:
                                  _busy || _needsRefresh || logs.length <= 1
                                  ? null
                                  : () => _removeLog(log),
                              icon: const Icon(Icons.delete_outline),
                              label: const Text('Delete log'),
                            ),
                          ],
                        ),
                    ],
                  ),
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
          if (widget.gateway != null)
            TextButton.icon(
              onPressed: _busy || _needsRefresh ? null : _deleteIncident,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete incident'),
            ),
          if (widget.onEdit != null)
            OutlinedButton.icon(
              onPressed: _busy || _needsRefresh
                  ? null
                  : () {
                      Navigator.pop(context);
                      widget.onEdit!(incident);
                    },
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Edit incident'),
            ),
          FilledButton.icon(
            onPressed: _busy || _needsRefresh
                ? null
                : () {
                    Navigator.pop(context);
                    widget.onAppendLog(incident);
                  },
            icon: const Icon(Icons.add_comment_outlined),
            label: const Text('Append log'),
          ),
        ],
      ),
    );
  }
}
