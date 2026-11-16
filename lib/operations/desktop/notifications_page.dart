import 'package:flutter/material.dart';

import '../models.dart';
import 'common.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({
    super.key,
    this.notifications = const [],
    this.recipientRoles = const [],
    this.loading = false,
    this.errorMessage,
    this.onRefresh,
    this.onCreate,
    this.onGetDetails,
    this.onDispatch,
  });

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
    final draft = await showDialog<NotificationDraft>(
      context: context,
      builder: (_) => _CreateNotificationDialog(roles: widget.recipientRoles),
    );
    if (draft != null) await widget.onCreate?.call(draft);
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
    final recipients = await showDialog<List<NotificationRecipientInput>>(
      context: context,
      builder: (_) => _RecipientsDialog(roles: widget.recipientRoles),
    );
    if (recipients != null) {
      await widget.onDispatch?.call(notificationId, recipients);
    }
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

class _CreateNotificationDialog extends StatefulWidget {
  const _CreateNotificationDialog({required this.roles});

  final List<NotificationRecipientRole> roles;

  @override
  State<_CreateNotificationDialog> createState() =>
      _CreateNotificationDialogState();
}

class _CreateNotificationDialogState extends State<_CreateNotificationDialog> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _content = TextEditingController();
  final _recipientIds = TextEditingController();
  _RecipientTargetMode _targetMode = _RecipientTargetMode.individual;
  int? _roleId;
  bool _important = false;

  @override
  void dispose() {
    _title.dispose();
    _content.dispose();
    _recipientIds.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_form.currentState?.validate() ?? false)) return;
    Navigator.pop(
      context,
      NotificationDraft(
        title: _title.text.trim(),
        content: _content.text.trim(),
        recipients: _buildRecipients(
          _targetMode,
          _recipientIds.text,
          _roleId,
          isImportant: _important,
        )!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Create notification'),
    content: SizedBox(
      width: 560,
      child: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _title,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: _requiredText,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _content,
                minLines: 4,
                maxLines: 8,
                decoration: const InputDecoration(labelText: 'Content'),
                validator: _requiredText,
              ),
              const SizedBox(height: 12),
              _RecipientTargetFields(
                mode: _targetMode,
                roles: widget.roles,
                selectedRoleId: _roleId,
                userIdsController: _recipientIds,
                onModeChanged: (value) => setState(() => _targetMode = value),
                onRoleChanged: (value) => setState(() => _roleId = value),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Mark this dispatch as important'),
                value: _important,
                onChanged: (value) =>
                    setState(() => _important = value ?? false),
              ),
            ],
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      FilledButton.icon(
        onPressed: _submit,
        icon: const Icon(Icons.send_outlined),
        label: const Text('Create and dispatch'),
      ),
    ],
  );
}

class _RecipientsDialog extends StatefulWidget {
  const _RecipientsDialog({required this.roles});

  final List<NotificationRecipientRole> roles;

  @override
  State<_RecipientsDialog> createState() => _RecipientsDialogState();
}

class _RecipientsDialogState extends State<_RecipientsDialog> {
  final _form = GlobalKey<FormState>();
  final _recipientIds = TextEditingController();
  _RecipientTargetMode _targetMode = _RecipientTargetMode.individual;
  int? _roleId;
  bool _important = false;

  @override
  void dispose() {
    _recipientIds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Dispatch notification'),
    content: SizedBox(
      width: 480,
      child: Form(
        key: _form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _RecipientTargetFields(
              mode: _targetMode,
              roles: widget.roles,
              selectedRoleId: _roleId,
              userIdsController: _recipientIds,
              onModeChanged: (value) => setState(() => _targetMode = value),
              onRoleChanged: (value) => setState(() => _roleId = value),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Mark this dispatch as important'),
              value: _important,
              onChanged: (value) => setState(() => _important = value ?? false),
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
      FilledButton.icon(
        onPressed: () {
          if (!(_form.currentState?.validate() ?? false)) return;
          Navigator.pop(
            context,
            _buildRecipients(
              _targetMode,
              _recipientIds.text,
              _roleId,
              isImportant: _important,
            ),
          );
        },
        icon: const Icon(Icons.send_outlined),
        label: const Text('Dispatch'),
      ),
    ],
  );
}

enum _RecipientTargetMode { individual, role, allUsers }

class _RecipientTargetFields extends StatelessWidget {
  const _RecipientTargetFields({
    required this.mode,
    required this.roles,
    required this.selectedRoleId,
    required this.userIdsController,
    required this.onModeChanged,
    required this.onRoleChanged,
  });

  final _RecipientTargetMode mode;
  final List<NotificationRecipientRole> roles;
  final int? selectedRoleId;
  final TextEditingController userIdsController;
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
        TextFormField(
          controller: userIdsController,
          decoration: const InputDecoration(
            labelText: 'Recipient user IDs',
            hintText: 'Example: 2, 5, 8',
            helperText: 'Separate multiple user IDs with commas.',
          ),
          validator: _recipientValidator,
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

String? _recipientValidator(String? value) {
  final recipients = _parseRecipients(value ?? '', isImportant: false);
  return recipients == null
      ? 'Enter one or more unique, positive user IDs.'
      : null;
}

List<NotificationRecipientInput>? _parseRecipients(
  String value, {
  required bool isImportant,
}) {
  final values = value.split(',').map((item) => item.trim()).toList();
  if (values.isEmpty || values.any((item) => item.isEmpty)) return null;
  final ids = values.map(int.tryParse).toList();
  if (ids.any((id) => id == null || id <= 0)) return null;
  final uniqueIds = ids.cast<int>().toSet();
  if (uniqueIds.length != ids.length) return null;
  return uniqueIds
      .map(
        (id) => NotificationRecipientInput.user(id, isImportant: isImportant),
      )
      .toList();
}

List<NotificationRecipientInput>? _buildRecipients(
  _RecipientTargetMode mode,
  String userIds,
  int? roleId, {
  required bool isImportant,
}) => switch (mode) {
  _RecipientTargetMode.individual => _parseRecipients(
    userIds,
    isImportant: isImportant,
  ),
  _RecipientTargetMode.role =>
    roleId == null
        ? null
        : [NotificationRecipientInput.role(roleId, isImportant: isImportant)],
  _RecipientTargetMode.allUsers => [
    NotificationRecipientInput.allUsers(isImportant: isImportant),
  ],
};
