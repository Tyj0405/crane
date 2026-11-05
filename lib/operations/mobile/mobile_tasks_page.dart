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
  final void Function(PortTask, TaskLog) onAddLog;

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
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _TaskProgressSheet(task: task, nextId: maxId + 1),
    );
    if (log == null) return;
    widget.onAddLog(task, log);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Task progress updated locally.')),
    );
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
                      onTap: () => _update(task),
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
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () => _update(task),
                                icon: const Icon(
                                  Icons.edit_note_rounded,
                                  size: 18,
                                ),
                                label: const Text('Update task progress'),
                              ),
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

class _TaskProgressSheet extends StatefulWidget {
  const _TaskProgressSheet({required this.task, required this.nextId});
  final PortTask task;
  final int nextId;

  @override
  State<_TaskProgressSheet> createState() => _TaskProgressSheetState();
}

class _TaskProgressSheetState extends State<_TaskProgressSheet> {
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

  void _submit() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(
      context,
      TaskLog(
        id: widget.nextId,
        status: _status,
        description: _description.text.trim(),
        remarks: _remarks.text.trim().isEmpty ? null : _remarks.text.trim(),
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Padding(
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
            const Text(
              'Update task progress',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 5),
            Text(
              'TSK-${widget.task.id} · ${widget.task.name}',
              style: const TextStyle(color: Color(0xFF6F7F8B), fontSize: 11),
            ),
            const SizedBox(height: 16),
            const MobileMockNotice(
              message:
                  'The current schema stores task status through task_logs. It has no progress percentage field.',
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<TaskStatus>(
              initialValue: _status,
              decoration: const InputDecoration(labelText: 'New task status'),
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
            const SizedBox(height: 12),
            const MobileEvidencePlaceholder(),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check_circle_outline_rounded),
                label: const Text('Submit progress update'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
