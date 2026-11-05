import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(38),
            child: Column(
              children: [
                Container(
                  width: 78,
                  height: 78,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8F5F4),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    size: 38,
                    color: Color(0xFF0B7C78),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Notifications placeholder',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                const Text(
                  'The supplied database schema does not define a notification table. This page remains a UI placeholder until the team agrees on notification entities, delivery channels and read state.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF6F7E8C), height: 1.55),
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E9),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFF2DEAD)),
                  ),
                  child: const Text(
                    'No backend call is made, and no invented notification records are presented as schema data.',
                    style: TextStyle(color: Color(0xFF775B28)),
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
