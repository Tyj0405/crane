// This is a generated file - do not edit.
//
// Generated from harbour/types/v1/incident.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class IncidentStatus extends $pb.ProtobufEnum {
  static const IncidentStatus INCIDENT_STATUS_UNSPECIFIED =
      IncidentStatus._(0, _omitEnumNames ? '' : 'INCIDENT_STATUS_UNSPECIFIED');
  static const IncidentStatus INCIDENT_STATUS_OPEN =
      IncidentStatus._(1, _omitEnumNames ? '' : 'INCIDENT_STATUS_OPEN');
  static const IncidentStatus INCIDENT_STATUS_INVESTIGATING = IncidentStatus._(
      2, _omitEnumNames ? '' : 'INCIDENT_STATUS_INVESTIGATING');
  static const IncidentStatus INCIDENT_STATUS_RESOLVING =
      IncidentStatus._(3, _omitEnumNames ? '' : 'INCIDENT_STATUS_RESOLVING');
  static const IncidentStatus INCIDENT_STATUS_RESOLVED =
      IncidentStatus._(4, _omitEnumNames ? '' : 'INCIDENT_STATUS_RESOLVED');
  static const IncidentStatus INCIDENT_STATUS_NOT_PLANNED =
      IncidentStatus._(5, _omitEnumNames ? '' : 'INCIDENT_STATUS_NOT_PLANNED');

  static const $core.List<IncidentStatus> values = <IncidentStatus>[
    INCIDENT_STATUS_UNSPECIFIED,
    INCIDENT_STATUS_OPEN,
    INCIDENT_STATUS_INVESTIGATING,
    INCIDENT_STATUS_RESOLVING,
    INCIDENT_STATUS_RESOLVED,
    INCIDENT_STATUS_NOT_PLANNED,
  ];

  static final $core.List<IncidentStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static IncidentStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const IncidentStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
