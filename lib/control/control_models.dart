import 'dart:convert';

import 'package:crane/widgets/area_picker.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

enum VesselNavigationStatus { underway, docking, anchored, moored }

enum VesselLocationKind { anchorage, channel, berth }

extension VesselLocationKindUi on VesselLocationKind {
  String get label => switch (this) {
    VesselLocationKind.anchorage => 'Anchorage',
    VesselLocationKind.channel => 'Channel',
    VesselLocationKind.berth => 'Berth',
  };
}

extension VesselNavigationStatusUi on VesselNavigationStatus {
  String get label => switch (this) {
    VesselNavigationStatus.underway => 'Underway',
    VesselNavigationStatus.docking => 'Docking',
    VesselNavigationStatus.anchored => 'Anchored',
    VesselNavigationStatus.moored => 'Moored',
  };

  Color get color => switch (this) {
    VesselNavigationStatus.underway => const Color(0xFF397BC5),
    VesselNavigationStatus.docking => const Color(0xFFDD8A23),
    VesselNavigationStatus.anchored => const Color(0xFF7B6A9D),
    VesselNavigationStatus.moored => const Color(0xFF16836E),
  };
}

enum EntryRequestStatus { pending, approved, rejected }

extension EntryRequestStatusUi on EntryRequestStatus {
  String get label => switch (this) {
    EntryRequestStatus.pending => 'Pending review',
    EntryRequestStatus.approved => 'Approved',
    EntryRequestStatus.rejected => 'Rejected',
  };

  Color get color => switch (this) {
    EntryRequestStatus.pending => const Color(0xFFDD8A23),
    EntryRequestStatus.approved => const Color(0xFF16836E),
    EntryRequestStatus.rejected => const Color(0xFFE04E4E),
  };
}

class TenantRecord {
  const TenantRecord({
    required this.id,
    required this.name,
    required this.companyName,
    required this.rootUser,
    required this.createdAt,
  });

  final int id;
  final String name;
  final String companyName;
  final String rootUser;
  final DateTime createdAt;
}

class CompanyRecord {
  const CompanyRecord({
    required this.id,
    required this.name,
    required this.registrationCode,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.profileImageName,
  });

  final int id;
  final String name;
  final String registrationCode;
  final String email;
  final String phoneNumber;
  final String address;
  final String profileImageName;
}

class UserAccountRecord {
  const UserAccountRecord({
    required this.id,
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.roleNames,
    required this.authMethods,
    required this.twoFactorRequired,
    required this.createdAt,
  });

  final int id;
  final String username;
  final String email;
  final String phoneNumber;
  final List<String> roleNames;
  final List<String> authMethods;
  final bool twoFactorRequired;
  final DateTime createdAt;
}

class RoleRecord {
  const RoleRecord({
    required this.id,
    required this.name,
    required this.remarks,
    required this.policies,
    required this.userCount,
  });

  final int id;
  final String name;
  final String remarks;
  final List<String> policies;
  final int userCount;
}

class InfrastructureRecord {
  const InfrastructureRecord({
    required this.id,
    required this.type,
    required this.name,
    required this.identification,
    required this.locationLabel,
    this.area,
    required this.currentUsage,
    required this.usageLimit,
    this.parentId,
    this.parentType,
    this.terminalType,
    this.maximumDwt,
    this.maximumLength,
    this.maximumDraft,
  });

  final int id;
  final String type;
  final String name;
  final String identification;
  final String locationLabel;
  final Map<String, Object?>? area;
  final int currentUsage;
  final int usageLimit;
  final int? parentId;
  final String? parentType;
  final String? terminalType;
  final int? maximumDwt;
  final int? maximumLength;
  final int? maximumDraft;

  bool isChildOf(InfrastructureRecord parent) => parentId != null
      ? parentId == parent.id && parentType == parent.type
      : locationLabel == parent.name;

  double get usageRatio =>
      usageLimit == 0 ? 0 : (currentUsage / usageLimit).clamp(0, 1);

  List<int>? get areaByteString =>
      area != null ? utf8.encode(jsonEncode(area)) : null;

  List<LatLng>? get areaPolyPoints =>
      area != null ? convertFromGeoJsonMultiPolygon(area!) : null;
}

class VesselRecord {
  const VesselRecord({
    required this.id,
    required this.name,
    required this.type,
    required this.imo,
    required this.mmsi,
    required this.callsign,
    required this.dwt,
    required this.ownerCompany,
    required this.status,
    required this.locationLabel,
    required this.updatedAt,
    this.ownerCompanyId = 0,
    this.locationId = 0,
    this.locationKind,
    this.coordinate,
  });

  final Map<String, Object?>? coordinate;
  final int id;
  final String name;
  final String type;
  final String imo;
  final String mmsi;
  final String callsign;
  final int dwt;
  final String ownerCompany;
  final int ownerCompanyId;
  final VesselNavigationStatus status;
  final String locationLabel;
  final int locationId;
  final VesselLocationKind? locationKind;
  final DateTime updatedAt;

  VesselRecord copyWith({
    Map<String, Object?>? coordinate,
    int? id,
    String? name,
    String? type,
    String? imo,
    String? mmsi,
    String? callsign,
    int? dwt,
    int? ownerCompanyId,
    String? ownerCompany,
    VesselNavigationStatus? status,
    int? locationId,
    VesselLocationKind? locationKind,
    String? locationLabel,
    DateTime? updatedAt,
  }) => VesselRecord(
    coordinate: coordinate ?? this.coordinate,
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    imo: imo ?? this.imo,
    mmsi: mmsi ?? this.mmsi,
    callsign: callsign ?? this.callsign,
    dwt: dwt ?? this.dwt,
    ownerCompanyId: ownerCompanyId ?? this.ownerCompanyId,
    ownerCompany: ownerCompany ?? this.ownerCompany,
    status: status ?? this.status,
    locationId: locationId ?? this.locationId,
    locationKind: locationKind ?? this.locationKind,
    locationLabel: locationLabel ?? this.locationLabel,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}

class PortEntryRequestRecord {
  const PortEntryRequestRecord({
    required this.id,
    required this.companyName,
    required this.vesselName,
    required this.requestedPort,
    required this.estimatedArrival,
    required this.status,
    required this.createdAt,
    this.remarks,
  });

  final int id;
  final String companyName;
  final String vesselName;
  final String requestedPort;
  final DateTime estimatedArrival;
  final EntryRequestStatus status;
  final DateTime createdAt;
  final String? remarks;

  PortEntryRequestRecord copyWith({EntryRequestStatus? status}) =>
      PortEntryRequestRecord(
        id: id,
        companyName: companyName,
        vesselName: vesselName,
        requestedPort: requestedPort,
        estimatedArrival: estimatedArrival,
        status: status ?? this.status,
        createdAt: createdAt,
        remarks: remarks,
      );
}

String formatControlDateTime(DateTime value) {
  final date = value.day.toString().padLeft(2, '0');
  final month = value.month.toString().padLeft(2, '0');
  final hour = value.hour.toString().padLeft(2, '0');
  final minute = value.minute.toString().padLeft(2, '0');
  return '$date/$month/${value.year} $hour:$minute';
}
