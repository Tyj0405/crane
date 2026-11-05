import 'package:flutter/material.dart';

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
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF213341),
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: const TextStyle(
                          color: Color(0xFF7E8B97),
                          fontSize: 10,
                        ),
                      ),
                  ],
                ),
              ),
              ?action,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    ),
  );
}

class MobileStatusPill extends StatelessWidget {
  const MobileStatusPill({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      label,
      style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w800),
    ),
  );
}

class MobileEvidencePlaceholder extends StatelessWidget {
  const MobileEvidencePlaceholder({
    super.key,
    this.selected = false,
    this.onChanged,
    this.tableLabel = 'record image table',
  });

  final bool selected;
  final ValueChanged<bool>? onChanged;
  final String tableLabel;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(
      color: const Color(0xFFF7F9FB),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFDDE5EB)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Supporting evidence (optional)',
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 9),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _toggle(context),
                icon: const Icon(Icons.camera_alt_outlined, size: 17),
                label: Text(selected ? 'Retake' : 'Take photo'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _toggle(context),
                icon: const Icon(Icons.image_outlined, size: 17),
                label: Text(selected ? 'Remove' : 'Attach'),
              ),
            ),
          ],
        ),
        Text(
          selected
              ? 'Mock photo selected for files + $tableLabel.'
              : 'No photo selected. This UI maps files + $tableLabel.',
          style: TextStyle(
            color: selected ? const Color(0xFF0B737A) : const Color(0xFF7B8995),
            fontSize: 9,
            fontWeight: selected ? FontWeight.w700 : FontWeight.normal,
          ),
        ),
      ],
    ),
  );

  void _toggle(BuildContext context) {
    if (onChanged != null) {
      onChanged!(!selected);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Camera and file upload will be connected with the backend.',
        ),
      ),
    );
  }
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
            style: const TextStyle(color: Color(0xFF41646C), fontSize: 10),
          ),
        ),
      ],
    ),
  );
}
