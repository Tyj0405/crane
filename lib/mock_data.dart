import 'models.dart';

class MockData {
  static DateTime at(int day, int hour, [int minute = 0]) =>
      DateTime(2026, 11, day, hour, minute);

  static const craneInspectionPhoto = SchemaFile(
    id: 1201,
    filename: 'crane_inspection.jpg',
    url: 'mock://files/crane_inspection.jpg',
    sizeKb: 842,
    mimetype: 'image/jpeg',
    uploaderId: 201,
  );

  static const spillResponsePhoto = SchemaFile(
    id: 1202,
    filename: 'spill_response.jpg',
    url: 'mock://files/spill_response.jpg',
    sizeKb: 615,
    mimetype: 'image/jpeg',
    uploaderId: 203,
  );

  static const shippingConditionPhoto = SchemaFile(
    id: 1203,
    filename: 'shipping_item_condition.jpg',
    url: 'mock://files/shipping_item_condition.jpg',
    sizeKb: 506,
    mimetype: 'image/jpeg',
    uploaderId: 201,
  );

  static const onloadingPhoto = SchemaFile(
    id: 1204,
    filename: 'onloading_check.jpg',
    url: 'mock://files/onloading_check.jpg',
    sizeKb: 731,
    mimetype: 'image/jpeg',
    uploaderId: 201,
  );

  static const unloadingPhoto = SchemaFile(
    id: 1205,
    filename: 'unloading_check.jpg',
    url: 'mock://files/unloading_check.jpg',
    sizeKb: 694,
    mimetype: 'image/jpeg',
    uploaderId: 201,
  );

  static List<Incident> incidents() => [
    Incident(
      id: 1042,
      description:
          'Container crane stopped unexpectedly during lifting operation.',
      berthName: 'Berth A1',
      portId: 1,
      portName: 'Port Klang',
      createdBy: 201,
      createdByName: 'Nur Aisyah',
      createdAt: at(3, 9, 12),
      logs: [
        IncidentLog(
          id: 5011,
          status: IncidentStatus.open,
          description: 'Incident reported by berth operations staff.',
          createdAt: at(3, 9, 12),
        ),
        IncidentLog(
          id: 5012,
          status: IncidentStatus.investigating,
          description: 'Engineering team isolated the crane for inspection.',
          remarks: 'No injury reported.',
          createdAt: at(3, 9, 38),
          images: const [
            RecordImage(
              file: craneInspectionPhoto,
              remarks: 'Crane area isolated before inspection.',
            ),
          ],
        ),
      ],
    ),
    Incident(
      id: 1041,
      description: 'Oil residue observed near the northern service lane.',
      wharfName: 'Wharf North',
      portId: 1,
      portName: 'Port Klang',
      createdBy: 203,
      createdByName: 'Siti Rahman',
      createdAt: at(3, 7, 45),
      logs: [
        IncidentLog(
          id: 5009,
          status: IncidentStatus.open,
          description: 'Area cordoned off and spill kit deployed.',
          createdAt: at(3, 7, 45),
        ),
        IncidentLog(
          id: 5010,
          status: IncidentStatus.resolving,
          description: 'Cleanup contractor is treating the affected area.',
          createdAt: at(3, 8, 30),
          images: const [
            RecordImage(
              file: spillResponsePhoto,
              remarks: 'Spill kit and cordon in place.',
            ),
          ],
        ),
      ],
    ),
    Incident(
      id: 1040,
      description: 'Damaged safety barrier reported at cargo access gate.',
      terminalName: 'Terminal 1',
      portId: 1,
      portName: 'Port Klang',
      createdBy: 202,
      createdByName: 'Daniel Lee',
      createdAt: at(2, 16, 20),
      logs: [
        IncidentLog(
          id: 5007,
          status: IncidentStatus.open,
          description: 'Temporary cones installed.',
          createdAt: at(2, 16, 20),
        ),
        IncidentLog(
          id: 5008,
          status: IncidentStatus.resolved,
          description: 'Barrier section replaced and checked.',
          remarks: 'Maintenance ticket MT-338 closed.',
          createdAt: at(3, 7, 10),
        ),
      ],
    ),
    Incident(
      id: 1039,
      description: 'Loose cargo strap found during pre-loading inspection.',
      berthName: 'Berth B2',
      portId: 1,
      portName: 'Port Klang',
      createdBy: 204,
      createdByName: 'Ravi Kumar',
      createdAt: at(2, 14, 5),
      logs: [
        IncidentLog(
          id: 5005,
          status: IncidentStatus.open,
          description: 'Cargo loading paused for inspection.',
          createdAt: at(2, 14, 5),
        ),
        IncidentLog(
          id: 5006,
          status: IncidentStatus.resolved,
          description: 'Straps replaced and load cleared for movement.',
          createdAt: at(2, 14, 44),
        ),
      ],
    ),
    Incident(
      id: 1038,
      description: 'Repeated false alarm from warehouse smoke detector.',
      wharfName: 'Wharf South',
      portId: 1,
      portName: 'Port Klang',
      createdBy: 205,
      createdByName: 'Mei Xin',
      createdAt: at(1, 11, 30),
      logs: [
        IncidentLog(
          id: 5003,
          status: IncidentStatus.open,
          description: 'Alarm unit isolated after safety check.',
          createdAt: at(1, 11, 30),
        ),
        IncidentLog(
          id: 5004,
          status: IncidentStatus.notPlanned,
          description: 'Replacement bundled into scheduled detector upgrade.',
          remarks: 'Temporary patrol checks are active.',
          createdAt: at(1, 13),
        ),
      ],
    ),
  ];

  static List<PortTask> tasks() => [
    PortTask(
      id: 2201,
      userId: 201,
      assigneeName: 'Nur Aisyah',
      portId: 1,
      portName: 'Port Klang',
      name: 'Inspect Berth A1 crane',
      description: 'Complete safety and mechanical inspection before restart.',
      startAt: at(3, 10),
      endAt: at(3, 14),
      createdBy: 101,
      createdByName: 'Port Administrator',
      createdAt: at(3, 9, 45),
      logs: [
        TaskLog(
          id: 6101,
          status: TaskStatus.pending,
          description: 'Task assigned to engineering representative.',
          createdAt: at(3, 9, 45),
        ),
        TaskLog(
          id: 6102,
          status: TaskStatus.ongoing,
          description: 'Inspection checklist started.',
          createdAt: at(3, 10, 5),
        ),
      ],
    ),
    PortTask(
      id: 2200,
      userId: 202,
      assigneeName: 'Daniel Lee',
      portId: 1,
      portName: 'Port Klang',
      name: 'Verify MV Ocean Star manifest',
      description: 'Cross-check shipping list items with unloading label.',
      startAt: at(3, 8),
      endAt: at(3, 12),
      createdBy: 101,
      createdByName: 'Port Administrator',
      createdAt: at(2, 17),
      logs: [
        TaskLog(
          id: 6099,
          status: TaskStatus.pending,
          description: 'Manifest review assigned.',
          createdAt: at(2, 17),
        ),
        TaskLog(
          id: 6100,
          status: TaskStatus.completed,
          description: 'Manifest verified against cargo list.',
          remarks: 'Two quantity notes confirmed with agent.',
          createdAt: at(3, 10, 20),
        ),
      ],
    ),
    PortTask(
      id: 2199,
      userId: 203,
      assigneeName: 'Siti Rahman',
      portId: 1,
      portName: 'Port Klang',
      name: 'Wharf North spill follow-up',
      description: 'Confirm cleanup progress and record area condition.',
      startAt: at(3, 9),
      endAt: at(3, 13),
      createdBy: 101,
      createdByName: 'Port Administrator',
      createdAt: at(3, 8, 40),
      logs: [
        TaskLog(
          id: 6098,
          status: TaskStatus.pending,
          description: 'Follow-up assigned after incident review.',
          createdAt: at(3, 8, 40),
        ),
      ],
    ),
    PortTask(
      id: 2198,
      userId: 204,
      assigneeName: 'Ravi Kumar',
      portId: 1,
      portName: 'Port Klang',
      name: 'Container yard count',
      description: 'Reconcile physical container count in Yard C.',
      startAt: at(2, 13),
      endAt: at(2, 17),
      createdBy: 101,
      createdByName: 'Port Administrator',
      createdAt: at(2, 8),
      logs: [
        TaskLog(
          id: 6096,
          status: TaskStatus.pending,
          description: 'Count sheet issued.',
          createdAt: at(2, 8),
        ),
        TaskLog(
          id: 6097,
          status: TaskStatus.notCompleted,
          description: 'Count stopped due to lightning warning.',
          remarks: 'Reschedule required.',
          createdAt: at(2, 15, 30),
        ),
      ],
    ),
    PortTask(
      id: 2197,
      userId: 205,
      assigneeName: 'Mei Xin',
      portId: 1,
      portName: 'Port Klang',
      name: 'Update berth notice board',
      description: 'Replace outdated safety and vessel schedule notices.',
      startAt: at(2, 9),
      endAt: at(2, 11),
      createdBy: 101,
      createdByName: 'Port Administrator',
      createdAt: at(1, 16),
      logs: [
        TaskLog(
          id: 6094,
          status: TaskStatus.pending,
          description: 'New notices prepared.',
          createdAt: at(1, 16),
        ),
        TaskLog(
          id: 6095,
          status: TaskStatus.completed,
          description: 'Notice board updated and photographed.',
          createdAt: at(2, 10, 35),
        ),
      ],
    ),
  ];

  static const cargos = [
    Cargo(
      id: 301,
      name: 'Electrical Control Cabinets',
      description: 'Weather-sealed industrial control cabinets.',
      quantity: 24,
      unitOfMeasureId: 1,
      unitAbbreviation: 'unit',
      unitHeightM: 2.1,
      unitWidthM: 0.8,
      unitLengthM: 1.0,
    ),
    Cargo(
      id: 302,
      name: 'Palm Oil Drums',
      description: 'Sealed export drums on reinforced pallets.',
      quantity: 480,
      unitOfMeasureId: 1,
      unitAbbreviation: 'unit',
      unitHeightM: 0.9,
      unitWidthM: 0.6,
      unitLengthM: 0.6,
    ),
    Cargo(
      id: 303,
      name: 'Machine Parts Crates',
      description: 'Timber crates containing precision machine components.',
      quantity: 62,
      unitOfMeasureId: 1,
      unitAbbreviation: 'unit',
      unitHeightM: 1.4,
      unitWidthM: 1.2,
      unitLengthM: 1.8,
    ),
    Cargo(
      id: 304,
      name: 'Refrigerated Food Pallets',
      description: 'Temperature-controlled food products.',
      quantity: 136,
      unitOfMeasureId: 1,
      unitAbbreviation: 'unit',
      unitHeightM: 1.7,
      unitWidthM: 1.0,
      unitLengthM: 1.2,
    ),
    Cargo(
      id: 305,
      name: 'Steel Coil',
      description: 'Protected rolled steel coils for manufacturing.',
      quantity: 88,
      unitOfMeasureId: 1,
      unitAbbreviation: 'unit',
      unitHeightM: 1.6,
      unitWidthM: 1.6,
      unitLengthM: 1.4,
    ),
  ];

  static const containerSizes = [
    ContainerStandardizedSize(id: 1, widthFt: 8, lengthFt: 20, heightFt: 8),
    ContainerStandardizedSize(id: 2, widthFt: 8, lengthFt: 40, heightFt: 8),
    ContainerStandardizedSize(id: 3, widthFt: 8, lengthFt: 40, heightFt: 9),
  ];

  static const containers = [
    CargoContainer(
      id: 401,
      cin: 'MSCU1234567',
      size: ContainerStandardizedSize(
        id: 2,
        widthFt: 8,
        lengthFt: 40,
        heightFt: 8,
      ),
      cargoIds: [301, 303],
    ),
    CargoContainer(
      id: 402,
      cin: 'TGHU7654321',
      size: ContainerStandardizedSize(
        id: 3,
        widthFt: 8,
        lengthFt: 40,
        heightFt: 9,
      ),
      cargoIds: [304],
    ),
    CargoContainer(
      id: 403,
      cin: 'OOLU2468135',
      size: ContainerStandardizedSize(
        id: 1,
        widthFt: 8,
        lengthFt: 20,
        heightFt: 8,
      ),
      cargoIds: [302, 305],
    ),
  ];

  static final shippingLabels = [
    ShippingLabel(
      id: 701,
      companyId: 41,
      companyName: 'Kencana Manufacturing',
      shippingCompanyId: 51,
      shippingCompanyName: 'Straits Blue Logistics',
      remarks: 'Handle control cabinets with lifting frame.',
      createdAt: at(2, 10, 30),
      routes: const [
        ShippingRoute(
          orderNo: 1,
          addressId: 801,
          addressLabel: 'Port Klang, MY',
          callsign: 'PKG',
        ),
        ShippingRoute(
          orderNo: 2,
          addressId: 802,
          addressLabel: 'Singapore, SG',
          callsign: 'SGSIN',
        ),
      ],
      items: const [
        ShippingListItem(
          id: 901,
          cargoId: 301,
          cargoName: 'Electrical Control Cabinets',
          images: [
            RecordImage(
              file: shippingConditionPhoto,
              remarks: 'Condition recorded before shipping.',
            ),
          ],
        ),
        ShippingListItem(
          id: 902,
          cargoId: 303,
          cargoName: 'Machine Parts Crates',
        ),
      ],
    ),
    ShippingLabel(
      id: 702,
      companyId: 42,
      companyName: 'Selangor Agro Exports',
      shippingCompanyId: 52,
      shippingCompanyName: 'Ocean Meridian Lines',
      remarks: 'Export documents verified.',
      createdAt: at(2, 13, 15),
      routes: const [
        ShippingRoute(
          orderNo: 1,
          addressId: 801,
          addressLabel: 'Port Klang, MY',
          callsign: 'PKG',
        ),
        ShippingRoute(
          orderNo: 2,
          addressId: 803,
          addressLabel: 'Shanghai, CN',
          callsign: 'CNSHA',
        ),
      ],
      items: const [
        ShippingListItem(id: 903, cargoId: 302, cargoName: 'Palm Oil Drums'),
      ],
    ),
    ShippingLabel(
      id: 703,
      companyId: 43,
      companyName: 'Metro Cold Chain',
      shippingCompanyId: 53,
      shippingCompanyName: 'Northstar Maritime',
      createdAt: at(3, 7, 20),
      routes: const [
        ShippingRoute(
          orderNo: 1,
          addressId: 804,
          addressLabel: 'Bangkok, TH',
          callsign: 'THBKK',
        ),
        ShippingRoute(
          orderNo: 2,
          addressId: 801,
          addressLabel: 'Port Klang, MY',
          callsign: 'PKG',
        ),
      ],
      items: const [
        ShippingListItem(
          id: 904,
          cargoId: 304,
          cargoName: 'Refrigerated Food Pallets',
          images: [
            RecordImage(
              file: unloadingPhoto,
              remarks: 'Cold-chain cargo checked after unloading.',
            ),
          ],
        ),
      ],
    ),
  ];

  static final movements = [
    CargoMovement(
      id: 1101,
      type: CargoMovementType.unloading,
      shippingLabelId: 703,
      vesselId: 61,
      vesselName: 'MV Ocean Star',
      remarks: 'Cold-chain handover required.',
      createdAt: at(3, 8, 10),
      items: const [
        ShippingListItem(
          id: 904,
          cargoId: 304,
          cargoName: 'Refrigerated Food Pallets',
          images: [
            RecordImage(
              file: unloadingPhoto,
              remarks: 'Cold-chain cargo checked after unloading.',
            ),
          ],
        ),
      ],
    ),
    CargoMovement(
      id: 1100,
      type: CargoMovementType.onloading,
      shippingLabelId: 702,
      vesselId: 62,
      vesselName: 'MV Eastern Crest',
      remarks: 'Load sequence approved by vessel agent.',
      createdAt: at(3, 7, 35),
      items: const [
        ShippingListItem(
          id: 903,
          cargoId: 302,
          cargoName: 'Palm Oil Drums',
          images: [
            RecordImage(
              file: onloadingPhoto,
              remarks: 'Load condition recorded before vessel departure.',
            ),
          ],
        ),
      ],
    ),
    CargoMovement(
      id: 1099,
      type: CargoMovementType.onloading,
      shippingLabelId: 701,
      vesselId: 63,
      vesselName: 'MV Straits Pioneer',
      createdAt: at(2, 15, 45),
      items: const [
        ShippingListItem(
          id: 901,
          cargoId: 301,
          cargoName: 'Electrical Control Cabinets',
          images: [
            RecordImage(
              file: onloadingPhoto,
              remarks: 'Lifting frame connection checked.',
            ),
          ],
        ),
        ShippingListItem(
          id: 902,
          cargoId: 303,
          cargoName: 'Machine Parts Crates',
        ),
      ],
    ),
  ];

  static const dashboardComponents = [
    DashboardComponentDefinition(
      id: 1,
      name: 'open_incidents',
      description: 'Number of incidents whose latest log is not resolved.',
    ),
    DashboardComponentDefinition(
      id: 2,
      name: 'active_tasks',
      description: 'Pending and ongoing daily tasks.',
    ),
    DashboardComponentDefinition(
      id: 3,
      name: 'cargo_records',
      description: 'Cargo catalogue record count.',
    ),
    DashboardComponentDefinition(
      id: 4,
      name: 'vessel_movements',
      description: 'Onloading and unloading movement count.',
    ),
    DashboardComponentDefinition(
      id: 5,
      name: 'recent_incidents',
      description: 'Newest incident records and their latest statuses.',
    ),
    DashboardComponentDefinition(
      id: 6,
      name: 'task_progress',
      description: 'Daily task completion summary.',
    ),
    DashboardComponentDefinition(
      id: 7,
      name: 'latest_cargo_movements',
      description: 'Newest onloading and unloading labels.',
    ),
  ];

  static const dashboards = [
    OperationsDashboardDefinition(
      id: 1,
      name: 'Operations Overview',
      portId: 1,
      createdBy: 101,
    ),
    OperationsDashboardDefinition(
      id: 2,
      name: 'Safety & Tasks Focus',
      portId: 1,
      createdBy: 101,
    ),
  ];

  static const dashboardLayouts = [
    DashboardLayoutDefinition(
      id: 1,
      dashboardId: 1,
      componentId: 1,
      title: 'Open incidents',
      data: {'order': 1, 'width': 'quarter'},
    ),
    DashboardLayoutDefinition(
      id: 2,
      dashboardId: 1,
      componentId: 2,
      title: 'Active tasks',
      data: {'order': 2, 'width': 'quarter'},
    ),
    DashboardLayoutDefinition(
      id: 3,
      dashboardId: 1,
      componentId: 3,
      title: 'Cargo records',
      data: {'order': 3, 'width': 'quarter'},
    ),
    DashboardLayoutDefinition(
      id: 4,
      dashboardId: 1,
      componentId: 4,
      title: 'Vessel movements',
      data: {'order': 4, 'width': 'quarter'},
    ),
    DashboardLayoutDefinition(
      id: 5,
      dashboardId: 1,
      componentId: 5,
      title: 'Recent incidents',
      data: {'order': 5, 'width': 'wide'},
    ),
    DashboardLayoutDefinition(
      id: 6,
      dashboardId: 1,
      componentId: 6,
      title: 'Daily task progress',
      data: {'order': 6, 'width': 'standard'},
    ),
    DashboardLayoutDefinition(
      id: 7,
      dashboardId: 1,
      componentId: 7,
      title: 'Latest cargo movements',
      data: {'order': 7, 'width': 'full'},
    ),
    DashboardLayoutDefinition(
      id: 8,
      dashboardId: 2,
      componentId: 1,
      title: 'Open incidents',
      data: {'order': 1, 'width': 'half'},
    ),
    DashboardLayoutDefinition(
      id: 9,
      dashboardId: 2,
      componentId: 2,
      title: 'Active tasks',
      data: {'order': 2, 'width': 'half'},
    ),
    DashboardLayoutDefinition(
      id: 10,
      dashboardId: 2,
      componentId: 5,
      title: 'Recent incidents',
      data: {'order': 3, 'width': 'wide'},
    ),
    DashboardLayoutDefinition(
      id: 11,
      dashboardId: 2,
      componentId: 6,
      title: 'Daily task progress',
      data: {'order': 4, 'width': 'standard'},
    ),
  ];

  static const portDefaultDashboardPreference = PortDefaultDashboardPreference(
    portId: 1,
    dashboardId: 1,
  );

  static const userDashboardPreference = UserDashboardPreference(
    userId: 101,
    dashboardId: 1,
  );
}
