import 'package:flutter/material.dart';

import '../models.dart';
import 'common.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({
    super.key,
    required this.tasks,
    required this.onCreate,
    required this.onAddLog,
  });

  final List<PortTask> tasks;
  final ValueChanged<PortTask> onCreate;
  final void Function(PortTask, TaskLog) onAddLog;

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  String _query = '';
  TaskStatus? _status;

  List<PortTask> get _filtered {
    final query = _query.toLowerCase().trim();
    final items = widget.tasks.where((task) {
      final statusMatch = _status == null || task.currentStatus == _status;
      final queryMatch =
          query.isEmpty ||
          task.name.toLowerCase().contains(query) ||
          task.description.toLowerCase().contains(query) ||
          task.assigneeName.toLowerCase().contains(query) ||
          task.id.toString().contains(query);
      return statusMatch && queryMatch;
    }).toList();
    return items..sort((a, b) => a.endAt.compareTo(b.endAt));
  }

  Future<void> _create() async {
    final maxId = widget.tasks.fold<int>(
      0,
      (max, item) => item.id > max ? item.id : max,
    );
    final task = await showDialog<PortTask>(
      context: context,
      builder: (_) => _TaskForm(nextId: maxId + 1),
    );
    if (task != null) widget.onCreate(task);
  }

  Future<void> _appendLog(PortTask task) async {
    final maxId = widget.tasks
        .expand((item) => item.logs)
        .fold<int>(0, (max, log) => log.id > max ? log.id : max);
    final log = await showDialog<TaskLog>(
      context: context,
      builder: (_) => _TaskLogForm(task: task, nextId: maxId + 1),
    );
    if (log != null) widget.onAddLog(task, log);
  }

  void _details(PortTask task) => showDialog<void>(
    context: context,
    builder: (_) => _TaskDetails(
      task: task,
      onUpdate: () {
        Navigator.pop(context);
        _appendLog(task);
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: SizedBox(
              width: 1280,
              child: LayoutBuilder(
                builder: (context, constraints) => Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: constraints.maxWidth < 700
                          ? constraints.maxWidth
                          : 360,
                      child: TextField(
                        onChanged: (value) => setState(() => _query = value),
                        decoration: const InputDecoration(
                          hintText: 'Search task, description or assignee',
                          prefixIcon: Icon(Icons.search_rounded),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 190,
                      child: DropdownButtonFormField<TaskStatus?>(
                        initialValue: _status,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.filter_list),
                        ),
                        items: [
                          const DropdownMenuItem<TaskStatus?>(
                            value: null,
                            child: Text('All statuses'),
                          ),
                          ...TaskStatus.values.map(
                            (status) => DropdownMenuItem(
                              value: status,
                              child: Text(status.label),
                            ),
                          ),
                        ],
                        onChanged: (value) => setState(() => _status = value),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: _create,
                      icon: const Icon(Icons.add_task_rounded),
                      label: const Text('Create task'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Center(
              child: SizedBox(
                width: 1280,
                child: Card(
                  child: Column(
                    children: [
                      TableSummary(
                        count: items.length,
                        label: 'task records',
                        note: 'Current status = newest task_logs.created_at',
                      ),
                      Expanded(
                        child: items.isEmpty
                            ? const EmptyState(
                                icon: Icons.assignment_late_outlined,
                                title: 'No tasks found',
                                message: 'Try another search or status filter.',
                              )
                            : SingleChildScrollView(
                                child: HorizontalTable(
                                  table: DataTable(
                                    showCheckboxColumn: false,
                                    dataRowMinHeight: 58,
                                    dataRowMaxHeight: 68,
                                    columns: const [
                                      DataColumn(label: Text('TASK ID')),
                                      DataColumn(label: Text('TASK')),
                                      DataColumn(label: Text('ASSIGNEE')),
                                      DataColumn(label: Text('START')),
                                      DataColumn(label: Text('DUE')),
                                      DataColumn(label: Text('CURRENT STATUS')),
                                      DataColumn(label: Text('ACTION')),
                                    ],
                                    rows: items
                                        .map(
                                          (task) => DataRow(
                                            onSelectChanged: (_) =>
                                                _details(task),
                                            cells: [
                                              DataCell(
                                                Text(
                                                  'TSK-${task.id}',
                                                  style: const TextStyle(
                                                    color: Color(0xFF0B6E75),
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                              ),
                                              DataCell(
                                                SizedBox(
                                                  width: 240,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        task.name,
                                                        style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                      Text(
                                                        task.description,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                          fontSize: 11,
                                                          color: Color(
                                                            0xFF7C8995,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              DataCell(Text(task.assigneeName)),
                                              DataCell(
                                                Text(
                                                  task.startAt == null
                                                      ? '—'
                                                      : formatDateTime(
                                                          task.startAt!,
                                                        ),
                                                ),
                                              ),
                                              DataCell(
                                                Text(
                                                  formatDateTime(task.endAt),
                                                ),
                                              ),
                                              DataCell(
                                                StatusChip(
                                                  label:
                                                      task.currentStatus.label,
                                                  color:
                                                      task.currentStatus.color,
                                                ),
                                              ),
                                              DataCell(
                                                IconButton(
                                                  tooltip: 'Append status log',
                                                  onPressed: () =>
                                                      _appendLog(task),
                                                  icon: const Icon(
                                                    Icons.edit_note_rounded,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TaskForm extends StatefulWidget {
  const _TaskForm({required this.nextId});
  final int nextId;

  @override
  State<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<_TaskForm> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _description = TextEditingController();
  String _assignee = 'Nur Aisyah';

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    final now = DateTime.now();
    const ids = {'Nur Aisyah': 201, 'Daniel Lee': 202, 'Siti Rahman': 203};
    Navigator.pop(
      context,
      PortTask(
        id: widget.nextId,
        userId: ids[_assignee]!,
        assigneeName: _assignee,
        portId: 1,
        portName: 'Port Klang',
        name: _name.text.trim(),
        description: _description.text.trim(),
        startAt: now,
        endAt: now.add(const Duration(hours: 8)),
        createdBy: 101,
        createdByName: 'Port Administrator',
        createdAt: now,
        logs: [
          TaskLog(
            id: 8000 + widget.nextId,
            status: TaskStatus.pending,
            description: 'Task created and assigned.',
            remarks: 'Created from local UI prototype.',
            createdAt: now,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Create daily task'),
    content: SizedBox(
      width: 500,
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MockOnlyNotice(),
            const SizedBox(height: 16),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Task name'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Task name is required.'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _description,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Description'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Description is required.'
                  : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _assignee,
              decoration: const InputDecoration(labelText: 'Assigned user'),
              items: const [
                DropdownMenuItem(
                  value: 'Nur Aisyah',
                  child: Text('Nur Aisyah'),
                ),
                DropdownMenuItem(
                  value: 'Daniel Lee',
                  child: Text('Daniel Lee'),
                ),
                DropdownMenuItem(
                  value: 'Siti Rahman',
                  child: Text('Siti Rahman'),
                ),
              ],
              onChanged: (value) => setState(() => _assignee = value!),
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Add locally')),
    ],
  );
}

class _TaskLogForm extends StatefulWidget {
  const _TaskLogForm({required this.task, required this.nextId});
  final PortTask task;
  final int nextId;

  @override
  State<_TaskLogForm> createState() => _TaskLogFormState();
}

class _TaskLogFormState extends State<_TaskLogForm> {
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

  void _save() {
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
  Widget build(BuildContext context) => AlertDialog(
    title: Text('Append log · ${widget.task.name}'),
    content: SizedBox(
      width: 480,
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MockOnlyNotice(),
            const SizedBox(height: 16),
            DropdownButtonFormField<TaskStatus>(
              initialValue: _status,
              decoration: const InputDecoration(labelText: 'Status'),
              items: TaskStatus.values
                  .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
                  .toList(),
              onChanged: (value) => setState(() => _status = value!),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _description,
              decoration: const InputDecoration(labelText: 'Log description'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Description is required.'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _remarks,
              decoration: const InputDecoration(
                labelText: 'Remarks (optional)',
              ),
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton(onPressed: _save, child: const Text('Append log')),
    ],
  );
}

class _TaskDetails extends StatelessWidget {
  const _TaskDetails({required this.task, required this.onUpdate});
  final PortTask task;
  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    final logs = [...task.logs]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return AlertDialog(
      title: Row(
        children: [
          Expanded(child: Text(task.name)),
          StatusChip(
            label: task.currentStatus.label,
            color: task.currentStatus.color,
          ),
        ],
      ),
      content: SizedBox(
        width: 620,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(task.description),
              const SizedBox(height: 8),
              Text(
                '${task.assigneeName} · Due ${formatDateTime(task.endAt)}',
                style: const TextStyle(color: Color(0xFF758391), fontSize: 11),
              ),
              const SizedBox(height: 22),
              const Text(
                'Task log history',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              ...logs.map(
                (log) => TimelineEntry(
                  color: log.status.color,
                  title: log.status.label,
                  description: log.description,
                  remarks: log.remarks,
                  time: formatDateTime(log.createdAt),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
        FilledButton.icon(
          onPressed: onUpdate,
          icon: const Icon(Icons.add_comment_outlined),
          label: const Text('Append log'),
        ),
      ],
    );
  }
}
