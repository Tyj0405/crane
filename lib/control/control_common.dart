import 'package:flutter/material.dart';

export '../operations/desktop/common.dart'
    show StatusChip, MetricCard, SectionCard, HorizontalTable;

class SchemaGapNotice extends StatelessWidget {
  const SchemaGapNotice({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF7E8),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0xFFF1D8A6)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.info_outline_rounded,
          color: Color(0xFF9B6A16),
          size: 19,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            message,
            style: const TextStyle(color: Color(0xFF75551D), fontSize: 10),
          ),
        ),
      ],
    ),
  );
}

void showMockAction(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('$message This prototype uses local mock data.')),
  );
}
