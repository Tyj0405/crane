import 'package:flutter/material.dart';

import '../models.dart';
import '../../api/administration_api.dart';
import '../../api/harbour_api.dart';
import '../../gen/harbour/types/v1/user.pb.dart' as types;
import '../task_assignee_field.dart';
import 'common.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({
    super.key,
    this.administration,
    this.notifications = const [],
    this.recipientRoles = const [],
    this.loading = false,
    this.errorMessage,
    this.onRefresh,
    this.onCreate,
    this.onGetDetails,
    this.onDispatch,
  });

  final AdministrationGateway? administration;
  final List<HarbourNotificationSummary> notifications;
  final List<NotificationRecipientRole> recipientRoles;
  final bool loading;
  final String? errorMessage;
  final Future<void> Function()? onRefresh;
  final Future<void> Function(NotificationDraft draft)? onCreate;
  final Future<HarbourNotificationDetails> Function(int notificationId)?
  onGetDetails;
  final Future<void> Function(
    int notificationId,
    List<NotificationRecipientInput> recipients,
  )?
  onDispatch;

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  String _query = '';

  List<HarbourNotificationSummary> get _filtered {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return widget.notifications;
    return widget.notifications.where((item) {
      final notification = item.notification;
      return notification.title.toLowerCase().contains(query) ||
          notification.content.toLowerCase().contains(query) ||
          notification.createdByName.toLowerCase().contains(query) ||
          notification.id.toString().contains(query);
    }).toList();
  }

  Future<void> _create() async {
    final create = widget.onCreate;
    if (create == null) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _NotificationEditor(
        roles: widget.recipientRoles,
        administration: widget.administration,
        onCreate: create,
      ),
    );
  }

  Future<void> _openDetails(HarbourNotificationSummary summary) async {
    final getDetails = widget.onGetDetails;
    if (getDetails == null) return;
    final action = await showDialog<_NotificationDetailsAction>(
      context: context,
      builder: (_) => _NotificationDetailsDialog(
        details: getDetails(summary.notification.id),
      ),
    );
    if (action == _NotificationDetailsAction.dispatch && mounted) {
      await _dispatch(summary.notification.id);
    }
  }

  Future<void> _dispatch(int notificationId) async {
    final dispatch = widget.onDispatch;
    if (dispatch == null) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _NotificationEditor(
        roles: widget.recipientRoles,
        administration: widget.administration,
        onDispatch: (recipients) => dispatch(notificationId, recipients),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Column(
      children: [
        if (widget.loading) const LinearProgressIndicator(minHeight: 3),
        if (widget.errorMessage case final String message)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
            child: Center(
              child: SizedBox(
                width: 1280,
                child: MaterialBanner(
                  content: Text(message),
                  leading: const Icon(Icons.cloud_off_outlined),
                  actions: [
                    TextButton(
                      onPressed: widget.loading ? null : widget.onRefresh,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: SizedBox(
              width: 1280,
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SizedBox(
                    width: 420,
                    child: TextField(
                      onChanged: (value) => setState(() => _query = value),
                      decoration: const InputDecoration(
                        hintText: 'Search notification, content or creator',
                        prefixIcon: Icon(Icons.search_rounded),
                      ),
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: widget.onCreate == null ? null : _create,
                    icon: const Icon(Icons.add_alert_outlined),
                    label: const Text('Create notification'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 16,
                      ),
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: 'Refresh notifications',
                    onPressed: widget.loading ? null : widget.onRefresh,
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                ],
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
                        label: 'notification records',
                        note: 'Recipient and read totals come from dispatches',
                      ),
                      Expanded(
                        child: items.isEmpty
                            ? const EmptyState(
                                icon: Icons.notifications_none_rounded,
                                title: 'No notifications found',
                                message:
                                    'Create a notification or try another search.',
                              )
                            : SingleChildScrollView(
                                child: HorizontalTable(
                                  table: DataTable(
                                    showCheckboxColumn: false,
                                    columns: const [
                                      DataColumn(label: Text('ID')),
                                      DataColumn(label: Text('TITLE')),
                                      DataColumn(label: Text('CREATED BY')),
                                      DataColumn(label: Text('CREATED AT')),
                                      DataColumn(label: Text('RECIPIENTS')),
                                      DataColumn(label: Text('READ')),
                                      DataColumn(label: Text('ACTION')),
                                    ],
                                    rows: items.map((item) {
                                      final notification = item.notification;
                                      return DataRow(
                                        onSelectChanged: (_) =>
                                            _openDetails(item),
                                        cells: [
                                          DataCell(
                                            Text('NTF-${notification.id}'),
                                          ),
                                          DataCell(
                                            SizedBox(
                                              width: 300,
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    notification.title,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w800,
                                                    ),
                                                  ),
                                                  Text(
                                                    notification.content,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      color: Color(0xFF71808D),
                                                      fontSize: 11,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          DataCell(
                                            Text(notification.createdByName),
                                          ),
                                          DataCell(
                                            Text(
                                              formatDateTime(
                                                notification.createdAt,
                                              ),
                                            ),
                                          ),
                                          DataCell(
                                            Text('${item.recipientCount}'),
                                          ),
                                          DataCell(
                                            Text(
                                              '${item.readCount} / ${item.recipientCount}',
                                            ),
                                          ),
                                          DataCell(
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                IconButton(
                                                  tooltip: 'View details',
                                                  onPressed: () =>
                                                      _openDetails(item),
                                                  icon: const Icon(
                                                    Icons.visibility_outlined,
                                                  ),
                                                ),
                                                IconButton(
                                                  tooltip:
                                                      'Dispatch to more users',
                                                  onPressed:
                                                      widget.onDispatch == null
                                                      ? null
                                                      : () => _dispatch(
                                                          notification.id,
                                                        ),
                                                  icon: const Icon(
                                                    Icons.send_outlined,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      );
                                    }).toList(),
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

class _NotificationEditor extends StatefulWidget {
  const _NotificationEditor({
    required this.roles,
    required this.administration,
    this.onCreate,
    this.onDispatch,
  });
  final List<NotificationRecipientRole> roles;
  final AdministrationGateway? administration;
  final Future<void> Function(NotificationDraft)? onCreate;
  final Future<void> Function(List<NotificationRecipientInput>)? onDispatch;
  @override
  State<_NotificationEditor> createState() => _NotificationEditorState();
}

class _NotificationEditorState extends State<_NotificationEditor> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _content = TextEditingController();
  List<types.User> _recipients = [];
  _RecipientTargetMode _targetMode = _RecipientTargetMode.individual;
  int? _roleId;
  bool _important = false, _saving = false;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving || !(_form.currentState?.validate() ?? false)) return;
    final recipients = _buildRecipients(
      _targetMode,
      _recipients,
      _roleId,
      isImportant: _important,
    )!;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      if (widget.onCreate != null) {
        await widget.onCreate!(
          NotificationDraft(
            title: _title.text.trim(),
            content: _content.text.trim(),
            recipients: recipients,
          ),
        );
      } else {
        await widget.onDispatch!(recipients);
      }
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) {
        setState(() => _error = HarbourApiException.from(error).message);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_saving,
    child: AlertDialog(
      title: Text(
        widget.onCreate != null
            ? 'Create notification'
            : 'Dispatch notification',
      ),
      content: SizedBox(
        width: 560,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: AbsorbPointer(
              absorbing: _saving,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.onCreate != null) ...[
                    TextFormField(
                      controller: _title,
                      enabled: !_saving,
                      decoration: const InputDecoration(labelText: 'Title'),
                      validator: _requiredText,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _content,
                      enabled: !_saving,
                      minLines: 4,
                      maxLines: 8,
                      decoration: const InputDecoration(labelText: 'Content'),
                      validator: _requiredText,
                    ),
                    const SizedBox(height: 12),
                  ],
                  _RecipientTargetFields(
                    mode: _targetMode,
                    roles: widget.roles,
                    selectedRoleId: _roleId,
                    administration: widget.administration,
                    selectedUsers: _recipients,
                    onUsersChanged: (value) =>
                        setState(() => _recipients = value),
                    onModeChanged: (value) =>
                        setState(() => _targetMode = value),
                    onRoleChanged: (value) => setState(() => _roleId = value),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Mark this dispatch as important'),
                    value: _important,
                    onChanged: (value) =>
                        setState(() => _important = value ?? false),
                  ),
                  if (_saving) const LinearProgressIndicator(),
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
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          onPressed: _saving ? null : _submit,
          icon: const Icon(Icons.send_outlined),
          label: Text(
            _saving
                ? 'Sending…'
                : widget.onCreate != null
                ? 'Create and dispatch'
                : 'Dispatch',
          ),
        ),
      ],
    ),
  );
}

enum _RecipientTargetMode { individual, role, allUsers }

class _RecipientTargetFields extends StatelessWidget {
  const _RecipientTargetFields({
    required this.mode,
    required this.roles,
    required this.selectedRoleId,
    required this.administration,
    required this.selectedUsers,
    required this.onUsersChanged,
    required this.onModeChanged,
    required this.onRoleChanged,
  });

  final _RecipientTargetMode mode;
  final List<NotificationRecipientRole> roles;
  final int? selectedRoleId;
  final AdministrationGateway? administration;
  final List<types.User> selectedUsers;
  final ValueChanged<List<types.User>> onUsersChanged;
  final ValueChanged<_RecipientTargetMode> onModeChanged;
  final ValueChanged<int?> onRoleChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      DropdownButtonFormField<_RecipientTargetMode>(
        initialValue: mode,
        decoration: const InputDecoration(labelText: 'Send to'),
        items: const [
          DropdownMenuItem(
            value: _RecipientTargetMode.individual,
            child: Text('Selected users'),
          ),
          DropdownMenuItem(
            value: _RecipientTargetMode.role,
            child: Text('Everyone with a role'),
          ),
          DropdownMenuItem(
            value: _RecipientTargetMode.allUsers,
            child: Text('All users'),
          ),
        ],
        onChanged: (value) {
          if (value != null) onModeChanged(value);
        },
      ),
      const SizedBox(height: 12),
      if (mode == _RecipientTargetMode.individual)
        FormField<List<types.User>>(
          initialValue: selectedUsers,
          validator: (value) => value == null || value.isEmpty
              ? 'Select at least one employee.'
              : null,
          builder: (state) => InputDecorator(
            decoration: InputDecoration(
              labelText: 'Recipients',
              errorText: state.errorText,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final user in selectedUsers)
                      InputChip(
                        key: ValueKey('recipient-${user.id}'),
                        label: Text(
                          '${taskAssigneeName(user)} (@${user.username})',
                        ),
                        onDeleted: () {
                          final next = selectedUsers
                              .where((u) => u.id != user.id)
                              .toList();
                          state.didChange(next);
                          onUsersChanged(next);
                        },
                      ),
                  ],
                ),
                TextButton.icon(
                  icon: const Icon(Icons.person_add_outlined),
                  label: const Text('Add employee'),
                  onPressed: () async {
                    final user = await showEmployeePicker(
                      state.context,
                      gateway: administration,
                    );
                    if (user == null ||
                        !state.mounted ||
                        selectedUsers.any((u) => u.id == user.id)) {
                      return;
                    }
                    final next = [...selectedUsers, user];
                    state.didChange(next);
                    onUsersChanged(next);
                  },
                ),
              ],
            ),
          ),
        )
      else if (mode == _RecipientTargetMode.role)
        DropdownButtonFormField<int>(
          initialValue: selectedRoleId,
          decoration: const InputDecoration(labelText: 'Recipient role'),
          items: roles
              .map(
                (role) => DropdownMenuItem(
                  value: role.id,
                  child: Text('${role.name} (${role.userCount} users)'),
                ),
              )
              .toList(),
          onChanged: onRoleChanged,
          validator: (value) => value == null
              ? roles.isEmpty
                    ? 'No roles are available from the server.'
                    : 'Select a recipient role.'
              : null,
        )
      else
        const ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.groups_rounded),
          title: Text('Send to every user in this tenant'),
          subtitle: Text('Each user will receive one notification.'),
        ),
    ],
  );
}

enum _NotificationDetailsAction { dispatch }

class _NotificationDetailsDialog extends StatelessWidget {
  const _NotificationDetailsDialog({required this.details});

  final Future<HarbourNotificationDetails> details;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Notification details'),
    content: SizedBox(
      width: 720,
      height: 520,
      child: FutureBuilder<HarbourNotificationDetails>(
        future: details,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return EmptyState(
              icon: Icons.cloud_off_outlined,
              title: 'Unable to load notification',
              message: snapshot.error.toString(),
            );
          }

          final value = snapshot.requireData;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value.notification.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(value.notification.content),
              const SizedBox(height: 8),
              Text(
                'Created by ${value.notification.createdByName} · '
                '${formatDateTime(value.notification.createdAt)}',
                style: const TextStyle(color: Color(0xFF778693), fontSize: 11),
              ),
              const Divider(height: 28),
              Text(
                '${value.dispatches.length} dispatch records',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: value.dispatches.isEmpty
                    ? const Center(child: Text('No dispatch records.'))
                    : ListView.separated(
                        itemCount: value.dispatches.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final dispatch = value.dispatches[index];
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              dispatch.readAt == null
                                  ? Icons.mark_email_unread_outlined
                                  : Icons.drafts_outlined,
                              color: dispatch.readAt == null
                                  ? const Color(0xFFDD8A23)
                                  : const Color(0xFF16836E),
                            ),
                            title: Text(
                              '${dispatch.username} (ID ${dispatch.userId})',
                            ),
                            subtitle: Text(
                              dispatch.readAt == null
                                  ? 'Sent ${formatDateTime(dispatch.sentAt)} · Unread'
                                  : 'Read ${formatDateTime(dispatch.readAt!)}',
                            ),
                            trailing: dispatch.isImportant
                                ? const StatusChip(
                                    label: 'Important',
                                    color: Color(0xFFE04E4E),
                                  )
                                : null,
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Close'),
      ),
      FilledButton.icon(
        onPressed: () =>
            Navigator.pop(context, _NotificationDetailsAction.dispatch),
        icon: const Icon(Icons.send_outlined),
        label: const Text('Dispatch more'),
      ),
    ],
  );
}

String? _requiredText(String? value) =>
    value == null || value.trim().isEmpty ? 'This field is required.' : null;

List<NotificationRecipientInput>? _buildRecipients(
  _RecipientTargetMode mode,
  List<types.User> users,
  int? roleId, {
  required bool isImportant,
}) => switch (mode) {
  _RecipientTargetMode.individual =>
    users
        .map(
          (user) => NotificationRecipientInput.user(
            user.id.toInt(),
            isImportant: isImportant,
          ),
        )
        .toList(),
  _RecipientTargetMode.role =>
    roleId == null
        ? null
        : [NotificationRecipientInput.role(roleId, isImportant: isImportant)],
  _RecipientTargetMode.allUsers => [
    NotificationRecipientInput.allUsers(isImportant: isImportant),
  ],
};
