import 'dart:typed_data';

import 'package:flutter/material.dart';

enum IncidentStatus { open, investigating, resolving, resolved, notPlanned }

extension IncidentStatusUi on IncidentStatus {
  String get label => switch (this) {
    IncidentStatus.open => 'Open',
    IncidentStatus.investigating => 'Investigating',
    IncidentStatus.resolving => 'Resolving',
    IncidentStatus.resolved => 'Resolved',
    IncidentStatus.notPlanned => 'Not planned',
  };

  Color get color => switch (this) {
    IncidentStatus.open => const Color(0xFFE04E4E),
    IncidentStatus.investigating => const Color(0xFFDD8A23),
    IncidentStatus.resolving => const Color(0xFF397BC5),
    IncidentStatus.resolved => const Color(0xFF16836E),
    IncidentStatus.notPlanned => const Color(0xFF7B6A9D),
  };
}

class SchemaFile {
  const SchemaFile({
    required this.id,
    required this.filename,
    required this.url,
    required this.sizeKb,
    required this.mimetype,
    required this.uploaderId,
  });

  final int id;
  final String filename;
  final String url;
  final int sizeKb;
  final String mimetype;
  final int uploaderId;
}

class RecordImage {
  const RecordImage({required this.file, this.remarks});

  final SchemaFile file;
  final String? remarks;
}

class IncidentEvidenceUpload {
  const IncidentEvidenceUpload({
    required this.filename,
    required this.mimetype,
    required this.bytes,
  });

  final String filename;
  final String mimetype;
  final Uint8List bytes;
}

class IncidentLog {
  const IncidentLog({
    required this.id,
    required this.status,
    required this.description,
    required this.createdAt,
    this.remarks,
    this.images = const [],
    this.pendingImages = const [],
  });

  final int id;
  final IncidentStatus status;
  final String description;
  final String? remarks;
  final DateTime createdAt;
  final List<RecordImage> images;
  final List<IncidentEvidenceUpload> pendingImages;
}

class Incident {
  const Incident({
    required this.id,
    required this.description,
    required this.portId,
    required this.portName,
    required this.createdBy,
    required this.createdByName,
    required this.createdAt,
    required this.logs,
    this.berthId,
    this.berthName,
    this.wharfId,
    this.wharfName,
    this.terminalId,
    this.terminalName,
    this.latestStatus,
    this.serverEvidenceCount,
    this.pendingImages = const [],
  });

  final int id;
  final String description;
  final int? berthId;
  final String? berthName;
  final int? wharfId;
  final String? wharfName;
  final int? terminalId;
  final String? terminalName;
  final int portId;
  final String portName;
  final int createdBy;
  final String createdByName;
  final DateTime createdAt;
  final List<IncidentLog> logs;
  final IncidentStatus? latestStatus;
  final int? serverEvidenceCount;
  final List<IncidentEvidenceUpload> pendingImages;

  // incidents has no status column; the newest incident_logs row is current.
  IncidentLog get currentLog => logs.isEmpty
      ? IncidentLog(
          id: 0,
          status: latestStatus ?? IncidentStatus.open,
          description: 'No incident log is available.',
          createdAt: createdAt,
        )
      : logs.reduce(
          (latest, candidate) =>
              (candidate.createdAt.isAfter(latest.createdAt) ||
                  (candidate.createdAt.isAtSameMomentAs(latest.createdAt) &&
                      candidate.id > latest.id))
              ? candidate
              : latest,
        );

  IncidentStatus get currentStatus => latestStatus ?? currentLog.status;
  int get evidenceCount =>
      serverEvidenceCount ?? logs.expand((log) => log.images).length;
  String get location => berthName ?? wharfName ?? terminalName ?? portName;

  Incident copyWith({
    List<IncidentLog>? logs,
    IncidentStatus? latestStatus,
    int? serverEvidenceCount,
  }) => Incident(
    id: id,
    description: description,
    berthId: berthId,
    berthName: berthName,
    wharfId: wharfId,
    wharfName: wharfName,
    terminalId: terminalId,
    terminalName: terminalName,
    portId: portId,
    portName: portName,
    createdBy: createdBy,
    createdByName: createdByName,
    createdAt: createdAt,
    logs: logs ?? this.logs,
    latestStatus: latestStatus ?? this.latestStatus,
    serverEvidenceCount: serverEvidenceCount ?? this.serverEvidenceCount,
    pendingImages: pendingImages,
  );
}

enum IncidentLocationType { portOnly, berth, wharf, terminal }

extension IncidentLocationTypeUi on IncidentLocationType {
  String get label => switch (this) {
    IncidentLocationType.portOnly => 'Port only',
    IncidentLocationType.berth => 'Berth',
    IncidentLocationType.wharf => 'Wharf',
    IncidentLocationType.terminal => 'Terminal',
  };
}

class IncidentEdit {
  const IncidentEdit({
    required this.incidentId,
    required this.description,
    required this.portId,
    required this.locationType,
    this.specificLocationId,
  });

  final int incidentId;
  final String description;
  final int portId;
  final IncidentLocationType locationType;
  final int? specificLocationId;
}

enum TaskStatus { pending, ongoing, completed, notCompleted }

extension TaskStatusUi on TaskStatus {
  String get label => switch (this) {
    TaskStatus.pending => 'Pending',
    TaskStatus.ongoing => 'Ongoing',
    TaskStatus.completed => 'Completed',
    TaskStatus.notCompleted => 'Not completed',
  };

  Color get color => switch (this) {
    TaskStatus.pending => const Color(0xFFDD8A23),
    TaskStatus.ongoing => const Color(0xFF397BC5),
    TaskStatus.completed => const Color(0xFF16836E),
    TaskStatus.notCompleted => const Color(0xFFE04E4E),
  };
}

class TaskLog {
  const TaskLog({
    required this.id,
    required this.status,
    required this.description,
    required this.createdAt,
    this.remarks,
  });

  final int id;
  final TaskStatus status;
  final String description;
  final String? remarks;
  final DateTime createdAt;
}

class PortTask {
  const PortTask({
    required this.id,
    required this.userId,
    required this.assigneeName,
    required this.portId,
    required this.portName,
    required this.name,
    required this.description,
    required this.endAt,
    required this.createdBy,
    required this.createdByName,
    required this.createdAt,
    required this.logs,
    this.startAt,
  });

  final int id;
  final int userId;
  final String assigneeName;
  final int portId;
  final String portName;
  final String name;
  final String description;
  final DateTime? startAt;
  final DateTime endAt;
  final int createdBy;
  final String createdByName;
  final DateTime createdAt;
  final List<TaskLog> logs;

  // tasks has no status column; the newest task_logs row is current.
  TaskLog get currentLog => logs.reduce(
    (latest, candidate) =>
        candidate.createdAt.isAfter(latest.createdAt) ? candidate : latest,
  );

  TaskStatus get currentStatus => currentLog.status;

  PortTask copyWith({int? userId, String? assigneeName, List<TaskLog>? logs}) =>
      PortTask(
        id: id,
        userId: userId ?? this.userId,
        assigneeName: assigneeName ?? this.assigneeName,
        portId: portId,
        portName: portName,
        name: name,
        description: description,
        startAt: startAt,
        endAt: endAt,
        createdBy: createdBy,
        createdByName: createdByName,
        createdAt: createdAt,
        logs: logs ?? this.logs,
      );
}

class HarbourNotification {
  const HarbourNotification({
    required this.id,
    required this.title,
    required this.content,
    required this.createdBy,
    required this.createdByName,
    required this.createdAt,
  });

  final int id;
  final String title;
  final String content;
  final int createdBy;
  final String createdByName;
  final DateTime createdAt;
}

class HarbourNotificationDispatch {
  const HarbourNotificationDispatch({
    required this.userId,
    required this.username,
    required this.isImportant,
    required this.sentAt,
    this.readAt,
  });

  final int userId;
  final String username;
  final bool isImportant;
  final DateTime sentAt;
  final DateTime? readAt;
}

class HarbourUserNotification {
  const HarbourUserNotification({
    required this.notification,
    required this.isImportant,
    required this.sentAt,
    this.readAt,
  });

  final HarbourNotification notification;
  final bool isImportant;
  final DateTime sentAt;
  final DateTime? readAt;

  bool get isRead => readAt != null;
}

class HarbourNotificationSummary {
  const HarbourNotificationSummary({
    required this.notification,
    required this.recipientCount,
    required this.readCount,
  });

  final HarbourNotification notification;
  final int recipientCount;
  final int readCount;
}

class HarbourNotificationDetails {
  const HarbourNotificationDetails({
    required this.notification,
    required this.dispatches,
  });

  final HarbourNotification notification;
  final List<HarbourNotificationDispatch> dispatches;
}

class NotificationRecipientInput {
  const NotificationRecipientInput.user(
    this.userId, {
    required this.isImportant,
  }) : roleId = null,
       allUsers = false;

  const NotificationRecipientInput.role(
    this.roleId, {
    required this.isImportant,
  }) : userId = null,
       allUsers = false;

  const NotificationRecipientInput.allUsers({required this.isImportant})
    : userId = null,
      roleId = null,
      allUsers = true;

  final int? userId;
  final int? roleId;
  final bool allUsers;
  final bool isImportant;
}

class NotificationRecipientRole {
  const NotificationRecipientRole({
    required this.id,
    required this.name,
    required this.userCount,
  });

  final int id;
  final String name;
  final int userCount;
}

class NotificationDraft {
  const NotificationDraft({
    required this.title,
    required this.content,
    required this.recipients,
  });

  final String title;
  final String content;
  final List<NotificationRecipientInput> recipients;
}

class Cargo {
  const Cargo({
    required this.id,
    required this.name,
    required this.description,
    required this.quantity,
    required this.unitOfMeasureId,
    required this.unitAbbreviation,
    required this.unitHeightM,
    required this.unitWidthM,
    required this.unitLengthM,
    this.companyNames = const [],
  });

  final int id;
  final String name;
  final String description;
  final double quantity;
  final int unitOfMeasureId;
  final String unitAbbreviation;
  final double unitHeightM;
  final double unitWidthM;
  final double unitLengthM;
  final List<String> companyNames;
}

class CargoUnitOfMeasure {
  const CargoUnitOfMeasure({
    required this.id,
    required this.abbreviation,
    required this.description,
  });

  final int id;
  final String abbreviation;
  final String description;
}

class CargoCatalogueSnapshot {
  const CargoCatalogueSnapshot({
    required this.cargos,
    required this.containers,
    required this.movements,
  });

  final List<Cargo> cargos;
  final List<CargoContainer> containers;
  final List<CargoMovement> movements;
}

class CargoDetailsSnapshot {
  const CargoDetailsSnapshot({
    required this.cargo,
    required this.containers,
    required this.movements,
    this.shippingLabel,
  });

  final Cargo cargo;
  final List<CargoContainer> containers;
  final ShippingLabel? shippingLabel;
  final List<CargoMovement> movements;
}

class ShippingRoute {
  const ShippingRoute({
    required this.orderNo,
    required this.addressId,
    required this.addressLabel,
    this.callsign,
  });

  final int orderNo;
  final int addressId;
  final String addressLabel;
  final String? callsign;
}

class ShippingImageUpload {
  const ShippingImageUpload({
    required this.filename,
    required this.mimetype,
    required this.bytes,
  });

  final String filename;
  final String mimetype;
  final Uint8List bytes;
}

class ShippingListItem {
  const ShippingListItem({
    required this.id,
    required this.cargoId,
    required this.cargoName,
    this.remarks,
    this.images = const [],
    this.pendingImages = const [],
  });

  final int id;
  final int cargoId;
  final String cargoName;
  final String? remarks;
  final List<RecordImage> images;
  final List<ShippingImageUpload> pendingImages;
}

class ShippingFormOptions {
  const ShippingFormOptions({required this.companies, required this.addresses});

  final Map<int, String> companies;
  final Map<int, String> addresses;
}

typedef ShippingLabelEdit = ({
  int companyId,
  int shippingCompanyId,
  String remarks,
});

class ShippingLabel {
  const ShippingLabel({
    required this.id,
    this.portId = 1,
    required this.companyId,
    required this.companyName,
    required this.shippingCompanyId,
    required this.shippingCompanyName,
    required this.createdAt,
    required this.routes,
    required this.items,
    this.remarks,
    this.evidenceCount = 0,
  });

  final int id;
  final int portId;
  final int companyId;
  final String companyName;
  final int shippingCompanyId;
  final String shippingCompanyName;
  final String? remarks;
  final DateTime createdAt;
  final List<ShippingRoute> routes;
  final List<ShippingListItem> items;
  final int evidenceCount;
}

enum CargoMovementType { onloading, unloading }

extension CargoMovementTypeUi on CargoMovementType {
  String get label => switch (this) {
    CargoMovementType.onloading => 'Onloading',
    CargoMovementType.unloading => 'Unloading',
  };

  Color get color => switch (this) {
    CargoMovementType.onloading => const Color(0xFF397BC5),
    CargoMovementType.unloading => const Color(0xFF0B8D83),
  };
}

class CargoMovement {
  const CargoMovement({
    required this.id,
    required this.type,
    required this.shippingLabelId,
    required this.vesselId,
    required this.vesselName,
    required this.createdAt,
    required this.items,
    this.remarks,
    this.evidenceCount = 0,
  });

  final int id;
  final CargoMovementType type;
  final int shippingLabelId;
  final int vesselId;
  final String vesselName;
  final String? remarks;
  final DateTime createdAt;
  final List<ShippingListItem> items;
  final int evidenceCount;
}

class ContainerStandardizedSize {
  const ContainerStandardizedSize({
    required this.id,
    required this.widthFt,
    required this.lengthFt,
    required this.heightFt,
  });

  final int id;
  final int widthFt;
  final int lengthFt;
  final int heightFt;

  String get label => '$lengthFt ft × $widthFt ft × $heightFt ft';
}

class CargoContainer {
  const CargoContainer({
    required this.id,
    required this.cin,
    required this.size,
    required this.cargoIds,
  });

  final int id;
  final String cin;
  final ContainerStandardizedSize size;
  final List<int> cargoIds;
}

class DashboardComponentDefinition {
  const DashboardComponentDefinition({
    required this.id,
    required this.name,
    required this.description,
  });

  final int id;
  final String name;
  final String description;
}

class OperationsDashboardDefinition {
  const OperationsDashboardDefinition({
    required this.id,
    required this.name,
    required this.portId,
    required this.createdBy,
  });

  final int id;
  final String name;
  final int portId;
  final int createdBy;
}

class DashboardLayoutDefinition {
  const DashboardLayoutDefinition({
    required this.id,
    required this.dashboardId,
    required this.componentId,
    required this.title,
    required this.data,
  });

  final int id;
  final int dashboardId;
  final int componentId;
  final String title;
  final Map<String, Object> data;
}

class PortDefaultDashboardPreference {
  const PortDefaultDashboardPreference({
    required this.portId,
    required this.dashboardId,
  });

  final int portId;
  final int dashboardId;
}

class UserDashboardPreference {
  const UserDashboardPreference({
    required this.userId,
    required this.dashboardId,
  });

  final int userId;
  final int dashboardId;
}

String formatDateTime(DateTime value) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  final hour = value.hour.toString().padLeft(2, '0');
  final minute = value.minute.toString().padLeft(2, '0');
  return '${value.day} ${months[value.month - 1]} ${value.year}, $hour:$minute';
}

String formatNumber(double value) => value == value.roundToDouble()
    ? value.toInt().toString()
    : value.toStringAsFixed(1);
