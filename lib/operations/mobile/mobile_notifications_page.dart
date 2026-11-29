import 'package:flutter/material.dart';

import '../models.dart';
import 'mobile_common.dart';

enum _NotificationFilter { all, unread, important }

class MobileNotificationsPage extends StatefulWidget {
  const MobileNotificationsPage({
    super.key,
    this.notifications = const [],
    this.loading = false,
    this.errorMessage,
    this.onRefresh,
    this.onMarkRead,
  });

  final List<HarbourUserNotification> notifications;
  final bool loading;
  final String? errorMessage;
  final Future<void> Function()? onRefresh;
  final Future<void> Function(int notificationId)? onMarkRead;

  @override
  State<MobileNotificationsPage> createState() =>
      _MobileNotificationsPageState();
}

class _MobileNotificationsPageState extends State<MobileNotificationsPage> {
  _NotificationFilter _filter = _NotificationFilter.all;

  List<HarbourUserNotification> get _items =>
      widget.notifications.where((item) {
        return switch (_filter) {
          _NotificationFilter.all => true,
          _NotificationFilter.unread => !item.isRead,
          _NotificationFilter.important => item.isImportant,
        };
      }).toList();

  Future<void> _open(HarbourUserNotification item) async {
    if (!item.isRead) {
      try {
        await widget.onMarkRead?.call(item.notification.id);
      } catch (error) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$error')));
        }
        return;
      }
    }
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            4,
            20,
            20 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.notification.title,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  if (item.isImportant)
                    const MobileStatusPill(
                      label: 'Important',
                      color: Color(0xFFE04E4E),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.notification.content,
                style: const TextStyle(fontSize: 14, height: 1.45),
              ),
              const SizedBox(height: 18),
              Text(
                'Sent by ${item.notification.createdByName}\n'
                '${formatDateTime(item.sentAt)}',
                style: const TextStyle(
                  color: Color(0xFF778693),
                  fontSize: 11,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    return RefreshIndicator(
      onRefresh: widget.onRefresh ?? () async {},
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          if (widget.loading) ...[
            const LinearProgressIndicator(minHeight: 3),
            const SizedBox(height: 12),
          ],
          if (widget.errorMessage case final String message) ...[
            MobileMockNotice(message: message),
            const SizedBox(height: 12),
          ],
          MobileSectionCard(
            title: 'Current notifications',
            subtitle:
                '${widget.notifications.where((item) => !item.isRead).length} unread notification(s)',
            action: IconButton(
              tooltip: 'Refresh',
              onPressed: widget.loading ? null : widget.onRefresh,
              icon: const Icon(Icons.refresh_rounded),
            ),
            child: Column(
              children: [
                SegmentedButton<_NotificationFilter>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(
                      value: _NotificationFilter.all,
                      label: Text('All'),
                    ),
                    ButtonSegment(
                      value: _NotificationFilter.unread,
                      label: Text('Unread'),
                    ),
                    ButtonSegment(
                      value: _NotificationFilter.important,
                      label: Text('Important'),
                    ),
                  ],
                  selected: {_filter},
                  onSelectionChanged: (value) =>
                      setState(() => _filter = value.first),
                ),
                const SizedBox(height: 12),
                if (items.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 34),
                    child: Column(
                      children: [
                        Icon(
                          Icons.notifications_none_rounded,
                          size: 42,
                          color: Color(0xFF8A9AA6),
                        ),
                        SizedBox(height: 9),
                        Text(
                          'No notifications found',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  )
                else
                  ...items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 9),
                      child: Material(
                        color: item.isRead
                            ? const Color(0xFFF7F9FB)
                            : const Color(0xFFEAF6F5),
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          onTap: () => _open(item),
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: const EdgeInsets.all(13),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    color: item.isImportant
                                        ? const Color(0xFFFFEAEA)
                                        : const Color(0xFFDCEFED),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    item.isImportant
                                        ? Icons.priority_high_rounded
                                        : Icons.notifications_outlined,
                                    color: item.isImportant
                                        ? const Color(0xFFE04E4E)
                                        : const Color(0xFF0B737A),
                                  ),
                                ),
                                const SizedBox(width: 11),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item.notification.title,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: item.isRead
                                                    ? FontWeight.w600
                                                    : FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                          if (!item.isRead)
                                            Container(
                                              width: 8,
                                              height: 8,
                                              decoration: const BoxDecoration(
                                                color: Color(0xFF0B737A),
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        item.notification.content,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Color(0xFF647583),
                                          fontSize: 10,
                                          height: 1.35,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        formatDateTime(item.sentAt),
                                        style: const TextStyle(
                                          color: Color(0xFF8A98A4),
                                          fontSize: 9,
                                        ),
                                      ),
                                    ],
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
            ),
          ),
        ],
      ),
    );
  }
}
