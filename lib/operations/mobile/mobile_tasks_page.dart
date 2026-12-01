import '../../api/harbour_api.dart';

import 'package:flutter/material.dart';

import '../models.dart';
import 'mobile_common.dart';

class MobileTasksPage extends StatefulWidget {
  const MobileTasksPage({
    super.key,
    required this.staffId,
    required this.tasks,
    required this.onAddLog,
  });

  final int staffId;
  final List<PortTask> tasks;
  final Future<void> Function(PortTask, TaskLog) onAddLog;

  @override
  State<MobileTasksPage> createState() => _MobileTasksPageState();
}

class _MobileTasksPageState extends State<MobileTasksPage> {
  TaskStatus? _filter;

  List<PortTask> get _tasks {
    final result = widget.tasks
        .where(
          (item) =>
              item.userId == widget.staffId &&
              (_filter == null || item.currentStatus == _filter),
        )
        .toList();
    return result..sort((a, b) => a.endAt.compareTo(b.endAt));
  }

  Future<void> _update(PortTask task) async {
    final maxId = widget.tasks
        .expand((item) => item.logs)
        .fold<int>(0, (max, log) => log.id > max ? log.id : max);
    final log = await showModalBottomSheet<TaskLog>(
      context: context,
      isDismissible: false,
      enableDrag: false,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _TaskProgressSheet(
        task: task,
        nextId: maxId + 1,
        onSubmit: (log) => widget.onAddLog(task, log),
      ),
    );
    if (log == null) return;
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Task progress submitted.')));
  }

  Future<void> _details(PortTask task) async {
    final update = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _TaskDetailsSheet(task: task),
    );
    if (update == true && mounted) await _update(task);
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SizedBox(
        height: 54,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          scrollDirection: Axis.horizontal,
          children: [
            ChoiceChip(
              label: const Text('All'),
              selected: _filter == null,
              onSelected: (_) => setState(() => _filter = null),
            ),
            const SizedBox(width: 7),
            ...TaskStatus.values.expand(
              (status) => [
                ChoiceChip(
                  label: Text(status.label),
                  selected: _filter == status,
                  onSelected: (_) => setState(() => _filter = status),
                ),
                const SizedBox(width: 7),
              ],
            ),
          ],
        ),
      ),
      Expanded(
        child: _tasks.isEmpty
            ? const Center(child: Text('No assigned tasks for this filter.'))
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                itemCount: _tasks.length,
                separatorBuilder: (_, _) => const SizedBox(height: 11),
                itemBuilder: (context, index) {
                  final task = _tasks[index];
                  return Card(
                    child: InkWell(
                      onTap: () => _details(task),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'TSK-${task.id}',
                                    style: const TextStyle(
                                      color: Color(0xFF0B737A),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                MobileStatusPill(
                                  label: task.currentStatus.label,
                                  color: task.currentStatus.color,
                                ),
                              ],
                            ),
                            const SizedBox(height: 7),
                            Text(
                              task.name,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              task.description,
                              style: const TextStyle(
                                color: Color(0xFF637481),
                                fontSize: 11,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 15,
                                  color: Color(0xFF72828E),
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    task.portName,
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                ),
                                const Icon(
                                  Icons.schedule_rounded,
                                  size: 14,
                                  color: Color(0xFFE05A5A),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  formatDateTime(task.endAt),
                                  style: const TextStyle(
                                    color: Color(0xFFE05A5A),
                                    fontSize: 9,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () => _details(task),
                                    icon: const Icon(
                                      Icons.visibility_outlined,
                                      size: 18,
                                    ),
                                    label: const Text('View details'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: FilledButton.icon(
                                    onPressed: () => _update(task),
                                    icon: const Icon(
                                      Icons.edit_note_rounded,
                                      size: 18,
                                    ),
                                    label: const Text('Update'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    ],
  );
}

class _TaskDetailsSheet extends StatelessWidget {
  const _TaskDetailsSheet({required this.task});

  final PortTask task;

  @override
  Widget build(BuildContext context) {
    final logs = [...task.logs]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return Padding(
      padding: EdgeInsets.fromLTRB(
        18,
        0,
        18,
        MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.88,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            task.name,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        MobileStatusPill(
                          label: task.currentStatus.label,
                          color: task.currentStatus.color,
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'TSK-${task.id} · ${task.portName}',
                      style: const TextStyle(
                        color: Color(0xFF6F7F8B),
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(task.description),
                    const SizedBox(height: 6),
                    Text(
                      'Assigned to ${task.assigneeName} · Due ${formatDateTime(task.endAt)}',
                      style: const TextStyle(
                        color: Color(0xFF6F7F8B),
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Task log history',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 10),
                    ...logs.map(
                      (log) => Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: const Color(0xFFE0E7EC)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                MobileStatusPill(
                                  label: log.status.label,
                                  color: log.status.color,
                                ),
                                const Spacer(),
                                Text(
                                  formatDateTime(log.createdAt),
                                  style: const TextStyle(
                                    color: Color(0xFF7E8C97),
                                    fontSize: 8,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(log.description),
                            if (log.remarks case final String remarks) ...[
                              const SizedBox(height: 5),
                              Text(
                                remarks,
                                style: const TextStyle(
                                  color: Color(0xFF6F7F8B),
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.pop(context, true),
                icon: const Icon(Icons.edit_note_rounded),
                label: const Text('Update task progress'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskProgressSheet extends StatefulWidget {
  const _TaskProgressSheet({
    required this.onSubmit,
    required this.task,
    required this.nextId,
  });
  final PortTask task;
  final int nextId;

  final Future<void> Function(TaskLog) onSubmit;

  @override
  State<_TaskProgressSheet> createState() => _TaskProgressSheetState();
}

class _TaskProgressSheetState extends State<_TaskProgressSheet> {
  bool _saving = false;
  String? _submitError;

  final _form = GlobalKey<FormState>();
  final _description = TextEditingController();
  final _remarks = TextEditingController();
  late TaskStatus _status = widget.task.currentStatus;

  @override
  void dispose() {
    _description.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving) return;
    if (!_form.currentState!.validate()) return;
    await _persist(
      TaskLog(
        id: widget.nextId,
        status: _status,
        description: _description.text.trim(),
        remarks: _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
        createdAt: DateTime.now(),
      ),
    );
  }

  Future<void> _persist(TaskLog value) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _saving = true;
      _submitError = null;
    });
    try {
      await widget.onSubmit(value);
      if (mounted) Navigator.pop(context, value);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _submitError = HarbourApiException.from(error).message;
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AbsorbPointer(
      absorbing: _saving,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          18,
          0,
          18,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_saving) const LinearProgressIndicator(),
                if (_submitError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      _submitError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),

                const Text(
                  'Update task progress',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 5),
                Text(
                  'TSK-${widget.task.id} · ${widget.task.name}',
                  style: const TextStyle(
                    color: Color(0xFF6F7F8B),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 16),
                const MobileMockNotice(
                  message:
                      'The current schema stores task status through task_logs. It has no progress percentage field.',
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<TaskStatus>(
                  initialValue: _status,
                  decoration: const InputDecoration(
                    labelText: 'New task status',
                  ),
                  items: TaskStatus.values
                      .map(
                        (status) => DropdownMenuItem(
                          value: status,
                          child: Text(status.label),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => _status = value!),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _description,
                  decoration: const InputDecoration(
                    labelText: 'Progress description',
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Progress description is required.'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _remarks,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Remarks (optional)',
                  ),
                ),
                const SizedBox(height: 15),
                TextButton(
                  onPressed: _saving ? null : () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _saving ? null : _submit,
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: const Text('Submit progress update'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
