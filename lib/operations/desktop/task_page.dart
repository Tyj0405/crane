import '../../api/harbour_api.dart';
import '../../api/administration_api.dart';
import '../../gen/harbour/types/v1/user.pb.dart' as types;
import '../task_assignee_field.dart';

import 'package:flutter/material.dart';

import '../models.dart';
import 'common.dart';
import 'task_calendar_export.dart';
import 'task_ics.dart';

typedef TaskAssignmentCallback =
    Future<void> Function(
      Set<int> taskIds,
      int assignedUserId,
      String assigneeName,
    );

enum _TaskViewMode { table, calendar }

class _TaskAssigneeOption {
  const _TaskAssigneeOption(this.id, this.name);

  final int id;
  final String name;
}

class TaskPage extends StatefulWidget {
  const TaskPage({
    super.key,
    required this.tasks,
    required this.onCreate,
    required this.onAddLog,
    required this.onAssign,
    this.administration,
    this.onRefresh,
  });

  final List<PortTask> tasks;
  final Future<void> Function(PortTask) onCreate;
  final Future<void> Function(PortTask, TaskLog) onAddLog;
  final TaskAssignmentCallback onAssign;
  final AdministrationGateway? administration;
  final Future<void> Function()? onRefresh;

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  String _query = '';
  bool _refreshing = false;
  TaskStatus? _status;
  _TaskViewMode _viewMode = _TaskViewMode.table;
  DateTime _visibleMonth = DateTime(DateTime.now().year, DateTime.now().month);
  final Set<int> _selectedTaskIds = {};

  @override
  void didUpdateWidget(covariant TaskPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    final availableIds = widget.tasks.map((task) => task.id).toSet();
    _selectedTaskIds.removeWhere((id) => !availableIds.contains(id));
  }

  List<PortTask> get _filtered {
    final query = _query.toLowerCase().trim();
    final items = widget.tasks.where((task) {
      final statusMatch = _status == null || task.currentStatus == _status;
      final queryMatch =
          query.isEmpty ||
          task.name.toLowerCase().contains(query) ||
          task.description.toLowerCase().contains(query) ||
          task.assigneeName.toLowerCase().contains(query) ||
          task.portName.toLowerCase().contains(query) ||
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
    await showDialog<PortTask>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _TaskForm(
        nextId: maxId + 1,
        administration: widget.administration,
        onSubmit: widget.onCreate,
      ),
    );
  }

  Future<void> _appendLog(PortTask task) async {
    final maxId = widget.tasks
        .expand((item) => item.logs)
        .fold<int>(0, (max, log) => log.id > max ? log.id : max);
    await showDialog<TaskLog>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _TaskLogForm(
        task: task,
        nextId: maxId + 1,
        onSubmit: (log) => widget.onAddLog(task, log),
      ),
    );
  }

  Future<void> _assignTasks(Iterable<PortTask> tasks) async {
    final selected = tasks.toList();
    if (selected.isEmpty) return;

    final choice = await showDialog<_TaskAssigneeOption>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _TaskAssignmentDialog(
        tasks: selected,
        onSubmit: (choice) => widget.onAssign(
          selected.map((task) => task.id).toSet(),
          choice.id,
          choice.name,
        ),
        administration: widget.administration,
      ),
    );
    if (choice == null || !mounted) return;
    setState(() => _selectedTaskIds.clear());
  }

  Future<void> _exportCalendar(List<PortTask> tasks) async {
    if (tasks.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('There are no tasks to export.')),
      );
      return;
    }

    final now = DateTime.now();
    final filename =
        'harbour_tasks_${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}.ics';
    try {
      final savedTo = await saveTaskCalendarFile(
        filename: filename,
        contents: buildTaskCalendar(tasks),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Calendar exported to $savedTo')));
    } on Object catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Calendar export failed: $error')));
    }
  }

  void _details(PortTask task) => showDialog<void>(
    context: context,
    builder: (_) => _TaskDetails(
      task: task,
      onUpdate: () {
        Navigator.pop(context);
        _appendLog(task);
      },
      onAssign: () {
        Navigator.pop(context);
        _assignTasks([task]);
      },
    ),
  );

  void _toggleTask(int taskId, bool selected) {
    setState(() {
      if (selected) {
        _selectedTaskIds.add(taskId);
      } else {
        _selectedTaskIds.remove(taskId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    final selectedTasks = widget.tasks
        .where((task) => _selectedTaskIds.contains(task.id))
        .toList();

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        SectionCard(
          title: 'Task records',
          subtitle: selectedTasks.isEmpty
              ? '${items.length} tasks · Manage assignments, deadlines and progress'
              : '${selectedTasks.length} selected for assignment',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) => Wrap(
                  alignment: WrapAlignment.start,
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
                          hintText: 'Search task, location or assignee',
                          prefixIcon: Icon(Icons.search_rounded),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 180,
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
                    SegmentedButton<_TaskViewMode>(
                      segments: const [
                        ButtonSegment(
                          value: _TaskViewMode.table,
                          icon: Icon(Icons.table_rows_outlined),
                          label: Text('Table'),
                        ),
                        ButtonSegment(
                          value: _TaskViewMode.calendar,
                          icon: Icon(Icons.calendar_month_outlined),
                          label: Text('Calendar'),
                        ),
                      ],
                      selected: {_viewMode},
                      onSelectionChanged: (value) =>
                          setState(() => _viewMode = value.first),
                    ),
                    OutlinedButton.icon(
                      onPressed: selectedTasks.isEmpty
                          ? null
                          : () => _assignTasks(selectedTasks),
                      icon: const Icon(Icons.person_add_alt_1_outlined),
                      label: Text(
                        selectedTasks.isEmpty
                            ? 'Assign selected'
                            : 'Assign selected (${selectedTasks.length})',
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _exportCalendar(items),
                      icon: const Icon(Icons.file_download_outlined),
                      label: const Text('Export ICS'),
                    ),
                    FilledButton.icon(
                      onPressed: _create,
                      icon: const Icon(Icons.add_task_rounded),
                      label: const Text('Create task'),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Refresh tasks',
                      onPressed: widget.onRefresh == null || _refreshing
                          ? null
                          : () async {
                              setState(() => _refreshing = true);
                              try {
                                await widget.onRefresh!();
                              } catch (error) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        HarbourApiException.from(error).message,
                                      ),
                                    ),
                                  );
                                }
                              } finally {
                                if (mounted) {
                                  setState(() => _refreshing = false);
                                }
                              }
                            },
                      icon: const Icon(Icons.refresh_rounded),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Divider(),
              items.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(32),
                      child: EmptyState(
                        icon: Icons.assignment_late_outlined,
                        title: 'No tasks found',
                        message: 'Try another search or status filter.',
                      ),
                    )
                  : _viewMode == _TaskViewMode.calendar
                  ? SizedBox(
                      height: 600,
                      child: TaskCalendarView(
                        month: _visibleMonth,
                        tasks: items,
                        onTaskSelected: _details,
                        onPreviousMonth: () => setState(
                          () => _visibleMonth = DateTime(
                            _visibleMonth.year,
                            _visibleMonth.month - 1,
                          ),
                        ),
                        onNextMonth: () => setState(
                          () => _visibleMonth = DateTime(
                            _visibleMonth.year,
                            _visibleMonth.month + 1,
                          ),
                        ),
                        onToday: () {
                          final now = DateTime.now();
                          setState(
                            () => _visibleMonth = DateTime(now.year, now.month),
                          );
                        },
                      ),
                    )
                  : HorizontalTable(
                      table: DataTable(
                        showCheckboxColumn: true,
                        dataRowMinHeight: 58,
                        dataRowMaxHeight: 68,
                        columns: const [
                          DataColumn(label: Text('TASK ID')),
                          DataColumn(label: Text('TASK')),
                          DataColumn(label: Text('ASSIGNEE')),
                          DataColumn(label: Text('START')),
                          DataColumn(label: Text('DUE')),
                          DataColumn(label: Text('CURRENT STATUS')),
                          DataColumn(label: Text('ACTIONS')),
                        ],
                        rows: items
                            .map(
                              (task) => DataRow(
                                selected: _selectedTaskIds.contains(task.id),
                                onSelectChanged: (selected) =>
                                    _toggleTask(task.id, selected ?? false),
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
                                      width: 220,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            task.name,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          Text(
                                            task.description,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: Color(0xFF7C8995),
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
                                          : formatDateTime(task.startAt!),
                                    ),
                                  ),
                                  DataCell(Text(formatDateTime(task.endAt))),
                                  DataCell(
                                    StatusChip(
                                      label: task.currentStatus.label,
                                      color: task.currentStatus.color,
                                    ),
                                  ),
                                  DataCell(
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          tooltip: 'View details',
                                          onPressed: () => _details(task),
                                          icon: const Icon(
                                            Icons.visibility_outlined,
                                          ),
                                        ),
                                        IconButton(
                                          tooltip: 'Reassign task',
                                          onPressed: () => _assignTasks([task]),
                                          icon: const Icon(
                                            Icons.person_add_alt,
                                          ),
                                        ),
                                        IconButton(
                                          tooltip: 'Append status log',
                                          onPressed: () => _appendLog(task),
                                          icon: const Icon(
                                            Icons.edit_note_rounded,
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
    );
  }
}

class TaskCalendarView extends StatelessWidget {
  const TaskCalendarView({
    super.key,
    required this.month,
    required this.tasks,
    required this.onTaskSelected,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onToday,
  });

  final DateTime month;
  final List<PortTask> tasks;
  final ValueChanged<PortTask> onTaskSelected;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final VoidCallback onToday;

  static const _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(month.year, month.month);
    final gridStart = firstDay.subtract(
      Duration(days: firstDay.weekday - DateTime.monday),
    );
    final today = DateTime.now();

    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                tooltip: 'Previous month',
                onPressed: onPreviousMonth,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              SizedBox(
                width: 190,
                child: Text(
                  '${_monthNames[month.month - 1]} ${month.year}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Next month',
                onPressed: onNextMonth,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: onToday,
                icon: const Icon(Icons.today_outlined, size: 18),
                label: const Text('Today'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Row(
            children: [
              _WeekdayLabel('MON'),
              _WeekdayLabel('TUE'),
              _WeekdayLabel('WED'),
              _WeekdayLabel('THU'),
              _WeekdayLabel('FRI'),
              _WeekdayLabel('SAT'),
              _WeekdayLabel('SUN'),
            ],
          ),
          const SizedBox(height: 6),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final cellWidth = constraints.maxWidth / 7;
                final cellHeight = constraints.maxHeight / 6;
                final aspectRatio = (cellWidth / cellHeight)
                    .clamp(0.7, 3.0)
                    .toDouble();
                return GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: aspectRatio,
                  ),
                  itemCount: 42,
                  itemBuilder: (context, index) {
                    final day = gridStart.add(Duration(days: index));
                    final dayTasks = tasks
                        .where((task) => _sameDay(task.endAt, day))
                        .toList();
                    return _TaskCalendarDay(
                      day: day,
                      tasks: dayTasks,
                      inCurrentMonth: day.month == month.month,
                      isToday: _sameDay(day, today),
                      onTaskSelected: onTaskSelected,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekdayLabel extends StatelessWidget {
  const _WeekdayLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Text(
      label,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Color(0xFF718091),
        fontSize: 10,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

class _TaskCalendarDay extends StatelessWidget {
  const _TaskCalendarDay({
    required this.day,
    required this.tasks,
    required this.inCurrentMonth,
    required this.isToday,
    required this.onTaskSelected,
  });

  final DateTime day;
  final List<PortTask> tasks;
  final bool inCurrentMonth;
  final bool isToday;
  final ValueChanged<PortTask> onTaskSelected;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(2),
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      color: inCurrentMonth ? Colors.white : const Color(0xFFF7F9FB),
      borderRadius: BorderRadius.circular(9),
      border: Border.all(
        color: isToday ? const Color(0xFF0B8D83) : const Color(0xFFE2E8EF),
        width: isToday ? 1.5 : 1,
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${day.day}',
          style: TextStyle(
            color: inCurrentMonth
                ? const Color(0xFF263747)
                : const Color(0xFFA7B1BC),
            fontSize: 11,
            fontWeight: isToday ? FontWeight.w900 : FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        ...tasks
            .take(2)
            .map(
              (task) => Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Material(
                  color: task.currentStatus.color.withAlpha(28),
                  borderRadius: BorderRadius.circular(5),
                  child: InkWell(
                    onTap: () => onTaskSelected(task),
                    borderRadius: BorderRadius.circular(5),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 3,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: task.currentStatus.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              task.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF344554),
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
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
        if (tasks.length > 2)
          Text(
            '+${tasks.length - 2} more',
            style: const TextStyle(
              color: Color(0xFF687887),
              fontSize: 9,
              fontWeight: FontWeight.w700,
            ),
          ),
      ],
    ),
  );
}

class _TaskAssignmentDialog extends StatefulWidget {
  const _TaskAssignmentDialog({
    required this.onSubmit,
    required this.tasks,
    required this.administration,
  });
  final AdministrationGateway? administration;

  final List<PortTask> tasks;

  final Future<void> Function(_TaskAssigneeOption) onSubmit;

  @override
  State<_TaskAssignmentDialog> createState() => _TaskAssignmentDialogState();
}

class _TaskAssignmentDialogState extends State<_TaskAssignmentDialog> {
  bool _saving = false;
  String? _submitError;

  final _form = GlobalKey<FormState>();
  types.User? _employee;

  Future<void> _save() async {
    if (_saving) return;
    if (!_form.currentState!.validate()) return;
    await _persist(
      _TaskAssigneeOption(_employee!.id.toInt(), taskAssigneeName(_employee!)),
    );
  }

  Future<void> _persist(_TaskAssigneeOption value) async {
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
      child: AlertDialog(
        title: Text(
          widget.tasks.length == 1
              ? 'Reassign task'
              : 'Assign ${widget.tasks.length} tasks',
        ),
        content: SizedBox(
          width: 480,
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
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

                Text(
                  widget.tasks.map((task) => 'TSK-${task.id}').join(', '),
                  style: const TextStyle(
                    color: Color(0xFF667685),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 12),
                TaskAssigneeField(
                  gateway: widget.administration,
                  onChanged: (user) => _employee = user,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saving ? null : () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.assignment_ind_outlined),
            label: const Text('Save assignment'),
          ),
        ],
      ),
    ),
  );
}

class _TaskForm extends StatefulWidget {
  const _TaskForm({
    required this.onSubmit,
    required this.nextId,
    required this.administration,
  });
  final AdministrationGateway? administration;
  final int nextId;

  final Future<void> Function(PortTask) onSubmit;

  @override
  State<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<_TaskForm> {
  bool _saving = false;
  String? _submitError;

  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _description = TextEditingController();
  types.User? _employee;
  late DateTime _startAt = _initialStartTime();
  static DateTime _initialStartTime() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, now.hour, now.minute);
  }

  DateTime? _deadline;
  String? _scheduleError;
  final _portId = TextEditingController(text: '1');

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _portId.dispose();
    super.dispose();
  }

  Future<void> _pickSchedule(bool deadline) async {
    final initial = deadline
        ? (_deadline ?? _startAt.add(const Duration(hours: 1)))
        : _startAt;
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: deadline ? 'Set deadline date' : 'Set start date',
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
      helpText: deadline ? 'Set deadline time' : 'Set start time',
    );
    if (time == null || !mounted) return;
    setState(() {
      final selected = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
      if (deadline) {
        _deadline = selected;
      } else {
        _startAt = selected;
      }
      _scheduleError = null;
    });
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!_form.currentState!.validate()) return;
    final now = DateTime.now();
    if (_deadline == null || !_deadline!.isAfter(_startAt)) {
      setState(
        () => _scheduleError = _deadline == null
            ? 'Set a deadline.'
            : 'Deadline must be after the start time.',
      );
      return;
    }
    final assignedUserId = _employee!.id.toInt();
    final portId = int.parse(_portId.text);
    await _persist(
      PortTask(
        id: widget.nextId,
        userId: assignedUserId,
        assigneeName: taskAssigneeName(_employee!),
        portId: portId,
        portName: 'Port #$portId',
        name: _name.text.trim(),
        description: _description.text.trim(),
        startAt: _startAt,
        endAt: _deadline!,
        createdBy: 101,
        createdByName: 'Port Administrator',
        createdAt: now,
        logs: [
          TaskLog(
            id: 8000 + widget.nextId,
            status: TaskStatus.pending,
            description: 'Task created and assigned.',
            remarks: null,
            createdAt: now,
          ),
        ],
      ),
    );
  }

  Future<void> _persist(PortTask value) async {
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
      child: AlertDialog(
        title: const Text('Create daily task'),
        content: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            child: Form(
              key: _form,
              child: Column(
                mainAxisSize: MainAxisSize.min,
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
                  TaskAssigneeField(
                    gateway: widget.administration,
                    onChanged: (user) => _employee = user,
                  ),
                  const SizedBox(height: 14),
                  const Text('Schedule set by administrator'),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Start date and time'),
                    subtitle: Text(formatDateTime(_startAt)),
                    trailing: IconButton(
                      key: const ValueKey('task-start-picker'),
                      tooltip: 'Set start date and time',
                      onPressed: () => _pickSchedule(false),
                      icon: const Icon(Icons.event),
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Deadline (required)'),
                    subtitle: Text(
                      _deadline == null
                          ? 'Choose date and time'
                          : formatDateTime(_deadline!),
                    ),
                    trailing: IconButton(
                      key: const ValueKey('task-deadline-picker'),
                      tooltip: 'Set deadline',
                      onPressed: () => _pickSchedule(true),
                      icon: const Icon(Icons.event),
                    ),
                  ),
                  if (_scheduleError != null)
                    Text(
                      _scheduleError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _portId,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Port ID'),
                    validator: (value) {
                      final id = int.tryParse(value?.trim() ?? '');
                      return id == null || id <= 0
                          ? 'Enter a valid Port ID.'
                          : null;
                    },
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
            child: const Text('Create task'),
          ),
        ],
      ),
    ),
  );
}

class _TaskLogForm extends StatefulWidget {
  const _TaskLogForm({
    required this.onSubmit,
    required this.task,
    required this.nextId,
  });
  final PortTask task;
  final int nextId;

  final Future<void> Function(TaskLog) onSubmit;

  @override
  State<_TaskLogForm> createState() => _TaskLogFormState();
}

class _TaskLogFormState extends State<_TaskLogForm> {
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

  Future<void> _save() async {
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
      child: AlertDialog(
        title: Text('Append log · ${widget.task.name}'),
        content: SizedBox(
          width: 480,
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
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

                DropdownButtonFormField<TaskStatus>(
                  initialValue: _status,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: TaskStatus.values
                      .map(
                        (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => _status = value!),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _description,
                  decoration: const InputDecoration(
                    labelText: 'Log description',
                  ),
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
            onPressed: _saving ? null : () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: const Text('Append log'),
          ),
        ],
      ),
    ),
  );
}

class _TaskDetails extends StatelessWidget {
  const _TaskDetails({
    required this.task,
    required this.onUpdate,
    required this.onAssign,
  });

  final PortTask task;
  final VoidCallback onUpdate;
  final VoidCallback onAssign;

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
        OutlinedButton.icon(
          onPressed: onAssign,
          icon: const Icon(Icons.person_add_alt),
          label: const Text('Reassign'),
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

bool _sameDay(DateTime first, DateTime second) =>
    first.year == second.year &&
    first.month == second.month &&
    first.day == second.day;
