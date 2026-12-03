import 'package:flutter/material.dart';

import '../desktop/common.dart' show SectionCard, StatusChip;

class MobileSectionCard extends StatelessWidget {
  const MobileSectionCard({
    super.key,
    required this.title,
    required this.child,
    this.action,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) => SectionCard(
    title: title,
    subtitle: subtitle,
    action: action,
    child: child,
  );
}

class MobileStatusPill extends StatelessWidget {
  const MobileStatusPill({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => StatusChip(label: label, color: color);
}

class MobileMockNotice extends StatelessWidget {
  const MobileMockNotice({super.key, required this.message});
  final String message;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(11),
    decoration: BoxDecoration(
      color: const Color(0xFFEFF7F8),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.info_outline_rounded,
          color: Color(0xFF0B737A),
          size: 18,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            message,
            style: const TextStyle(
              color: Color(0xFF41646C),
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ),
      ],
    ),
  );
}
