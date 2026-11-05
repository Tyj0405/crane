import 'package:flutter/material.dart';

import 'mobile_common.dart';

class MobileNotificationsPage extends StatefulWidget {
  const MobileNotificationsPage({super.key});

  @override
  State<MobileNotificationsPage> createState() =>
      _MobileNotificationsPageState();
}

class _MobileNotificationsPageState extends State<MobileNotificationsPage> {
  final Map<String, bool> _subscriptions = {
    'Cargo updates': true,
    'Task changes': true,
    'Incident information': true,
    'Safety alerts': true,
  };

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const MobileMockNotice(
        message:
            'The supplied database schema has no notification table. No notification records are invented on this screen.',
      ),
      const SizedBox(height: 14),
      MobileSectionCard(
        title: 'Current notifications',
        subtitle: 'Unread and past operational notices',
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 28),
          child: const Column(
            children: [
              Icon(
                Icons.notifications_none_rounded,
                size: 42,
                color: Color(0xFF8A9AA6),
              ),
              SizedBox(height: 9),
              Text(
                'No schema-backed notifications yet',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 4),
              Text(
                'Records will appear after notification entities and APIs are defined.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF7A8995), fontSize: 10),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 14),
      MobileSectionCard(
        title: 'Notification subscriptions',
        subtitle: 'Local UI preferences - not persisted',
        child: Column(
          children: _subscriptions.entries.map((entry) {
            final icon = switch (entry.key) {
              'Cargo updates' => Icons.inventory_2_outlined,
              'Task changes' => Icons.task_alt_outlined,
              'Incident information' => Icons.health_and_safety_outlined,
              _ => Icons.warning_amber_rounded,
            };
            return SwitchListTile(
              contentPadding: EdgeInsets.zero,
              secondary: Icon(icon, color: const Color(0xFF0B737A)),
              title: Text(
                entry.key,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: const Text(
                'Receive updates related to assigned responsibilities',
                style: TextStyle(fontSize: 9),
              ),
              value: entry.value,
              onChanged: (value) =>
                  setState(() => _subscriptions[entry.key] = value),
            );
          }).toList(),
        ),
      ),
    ],
  );
}
