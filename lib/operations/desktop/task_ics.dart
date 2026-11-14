import '../models.dart';

String buildTaskCalendar(Iterable<PortTask> tasks) {
  final sorted = tasks.toList()..sort((a, b) => a.endAt.compareTo(b.endAt));
  final buffer = StringBuffer()
    ..writeln('BEGIN:VCALENDAR')
    ..writeln('VERSION:2.0')
    ..writeln('PRODID:-//Harbour Management System//Daily Tasks//EN')
    ..writeln('CALSCALE:GREGORIAN')
    ..writeln('METHOD:PUBLISH')
    ..writeln('X-WR-CALNAME:Harbour Daily Tasks');

  for (final task in sorted) {
    buffer
      ..writeln('BEGIN:VEVENT')
      ..writeln('UID:task-${task.id}@harbour.local')
      ..writeln('DTSTAMP:${_utcDateTime(task.createdAt)}')
      ..writeln('SUMMARY:${_escapeIcsText(task.name)}')
      ..writeln(
        'DESCRIPTION:${_escapeIcsText('${task.description}\nAssigned to: ${task.assigneeName}\nStatus: ${task.currentStatus.label}')}',
      )
      ..writeln('LOCATION:${_escapeIcsText(task.portName)}')
      ..writeln('X-HARBOUR-TASK-ID:${task.id}')
      ..writeln('X-HARBOUR-TASK-STATUS:${task.currentStatus.name}');

    if (task.startAt == null) {
      buffer
        ..writeln('DTSTART;VALUE=DATE:${_date(task.endAt)}')
        ..writeln(
          'DTEND;VALUE=DATE:${_date(task.endAt.add(const Duration(days: 1)))}',
        );
    } else {
      buffer
        ..writeln('DTSTART:${_utcDateTime(task.startAt!)}')
        ..writeln('DTEND:${_utcDateTime(task.endAt)}');
    }

    buffer.writeln('END:VEVENT');
  }

  buffer.writeln('END:VCALENDAR');
  return buffer.toString();
}

String _escapeIcsText(String value) => value
    .replaceAll('\\', '\\\\')
    .replaceAll(';', '\\;')
    .replaceAll(',', '\\,')
    .replaceAll('\r\n', '\\n')
    .replaceAll('\n', '\\n');

String _date(DateTime value) {
  final local = value.toLocal();
  return '${local.year.toString().padLeft(4, '0')}'
      '${local.month.toString().padLeft(2, '0')}'
      '${local.day.toString().padLeft(2, '0')}';
}

String _utcDateTime(DateTime value) {
  final utc = value.toUtc();
  return '${utc.year.toString().padLeft(4, '0')}'
      '${utc.month.toString().padLeft(2, '0')}'
      '${utc.day.toString().padLeft(2, '0')}'
      'T'
      '${utc.hour.toString().padLeft(2, '0')}'
      '${utc.minute.toString().padLeft(2, '0')}'
      '${utc.second.toString().padLeft(2, '0')}'
      'Z';
}
