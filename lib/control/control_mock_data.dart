import 'control_models.dart';

class ControlMockData {
  static DateTime at(int day, int hour, [int minute = 0]) =>
      DateTime(2026, 11, day, hour, minute);

  static final tenants = [
    TenantRecord(
      id: 1,
      name: 'Port Klang SME Operations',
      companyName: 'Klang Harbour Services Sdn. Bhd.',
      rootUser: 'port.admin',
      createdAt: DateTime(2026, 8, 14, 9, 30),
    ),
  ];

  static const companies = [
    CompanyRecord(
      id: 41,
      name: 'Kencana Manufacturing',
      registrationCode: 'MY-201805441K',
      email: 'operations@kencana.example',
      phoneNumber: '+603-5550 1188',
      address: 'Shah Alam, Selangor, Malaysia',
      profileImageName: 'kencana_profile.png',
    ),
    CompanyRecord(
      id: 51,
      name: 'Straits Blue Logistics',
      registrationCode: 'MY-201907332M',
      email: 'portcalls@straitsblue.example',
      phoneNumber: '+603-5550 2201',
      address: 'Port Klang, Selangor, Malaysia',
      profileImageName: 'straits_blue_logo.png',
    ),
    CompanyRecord(
      id: 52,
      name: 'Ocean Meridian Lines',
      registrationCode: 'SG-201611840R',
      email: 'agency@oceanmeridian.example',
      phoneNumber: '+65 6555 0188',
      address: 'HarbourFront, Singapore',
      profileImageName: 'ocean_meridian_logo.png',
    ),
  ];

  static final users = [
    UserAccountRecord(
      id: 101,
      username: 'port.admin',
      email: 'admin@portklang.example',
      phoneNumber: '+6012-555 0101',
      roleNames: const ['Port Administrator'],
      authMethods: const ['Email + password', 'Authenticator app'],
      twoFactorRequired: true,
      createdAt: at(1, 8),
    ),
    UserAccountRecord(
      id: 201,
      username: 'nur.aisyah',
      email: 'nur.aisyah@portklang.example',
      phoneNumber: '+6012-555 0201',
      roleNames: const ['Port Staff', 'Vessel Traffic'],
      authMethods: const ['Username + password', 'SMS code'],
      twoFactorRequired: true,
      createdAt: at(1, 9),
    ),
    UserAccountRecord(
      id: 202,
      username: 'daniel.lee',
      email: 'daniel.lee@portklang.example',
      phoneNumber: '+6012-555 0202',
      roleNames: const ['Port Staff'],
      authMethods: const ['Email + password'],
      twoFactorRequired: false,
      createdAt: at(1, 9, 15),
    ),
  ];

  static const roles = [
    RoleRecord(
      id: 1,
      name: 'Port Administrator',
      remarks: 'Full administrative access for the tenant.',
      policies: [
        'Allow tenant management',
        'Allow company management',
        'Allow user and role management',
        'Allow infrastructure management',
        'Allow vessel entry approval',
      ],
      userCount: 2,
    ),
    RoleRecord(
      id: 2,
      name: 'Port Staff',
      remarks: 'Field access for day-to-day port control.',
      policies: [
        'Allow vessel status update',
        'Allow vessel location allocation',
        'Allow infrastructure map view',
      ],
      userCount: 18,
    ),
    RoleRecord(
      id: 3,
      name: 'Shipping Company',
      remarks: 'External company portal access.',
      policies: ['Allow own vessel view', 'Allow own entry request creation'],
      userCount: 7,
    ),
  ];

  static const infrastructures = [
    InfrastructureRecord(
      id: 1,
      type: 'Port',
      name: 'Port Klang',
      identification: 'PKG',
      locationLabel: 'Selangor, Malaysia',
      area: null,
      currentUsage: 7,
      usageLimit: 12,
    ),
    InfrastructureRecord(
      id: 11,
      type: 'Terminal',
      name: 'Westport Cargo Terminal',
      identification: 'TRM-W1',
      locationLabel: 'Port Klang',
      area: null,
      currentUsage: 5,
      usageLimit: 8,
    ),
    InfrastructureRecord(
      id: 21,
      type: 'Wharf',
      name: 'Wharf North',
      identification: 'WH-N',
      locationLabel: 'Westport Cargo Terminal',
      area: {
        "type": "MultiPolygon",
        "coordinates": [
          [
            [
              [
                101.35611215220187,
                3.051158137869781
              ],
              [
                101.35648395220187,
                3.043779037869781
              ],
              [
                101.3569374,
                3.0437212
              ],
              [
                101.35648395220187,
                3.051096237869781
              ],
              [
                101.35611215220187,
                3.051158137869781
              ]
            ]
          ]
        ]
      },
      currentUsage: 2,
      usageLimit: 4,
    ),
    InfrastructureRecord(
      id: 31,
      type: 'Berth',
      name: 'Berth A1',
      identification: 'B-A1',
      locationLabel: 'Wharf North',
      area: null,
      currentUsage: 1,
      usageLimit: 1,
    ),
    InfrastructureRecord(
      id: 41,
      type: 'Channel',
      name: 'North Approach Channel',
      identification: 'CH-N',
      locationLabel: 'Port Klang',
      area: null,
      currentUsage: 1,
      usageLimit: 3,
    ),
    InfrastructureRecord(
      id: 42,
      type: 'Anchorage',
      name: 'Anchorage A',
      identification: 'ANC-A',
      locationLabel: 'Port Klang Outer Harbour',
      area: null,
      currentUsage: 2,
      usageLimit: 6,
    ),
    InfrastructureRecord(
      id: 51,
      type: 'Warehouse',
      name: 'Warehouse C',
      identification: 'W-C',
      locationLabel: 'Wharf North',
      area: null,
      currentUsage: 68,
      usageLimit: 100,
    ),
    InfrastructureRecord(
      id: 52,
      type: 'Container Yard',
      name: 'Container Yard CY-2',
      identification: 'CY-2',
      locationLabel: 'Westport Cargo Terminal',
      area: null,
      currentUsage: 320,
      usageLimit: 500,
    ),
    InfrastructureRecord(
      id: 53,
      type: 'Liquid Tank',
      name: 'Liquid Tank LT-4',
      identification: 'LT-4',
      locationLabel: 'Wharf North',
      area: null,
      currentUsage: 72,
      usageLimit: 120,
    ),
  ];

  static final vessels = [
    VesselRecord(
      id: 61,
      name: 'MV Ocean Star',
      type: 'Container',
      imo: 'IMO 9387421',
      mmsi: '533120101',
      callsign: '9MOC7',
      dwt: 42800,
      ownerCompany: 'Northstar Maritime',
      status: VesselNavigationStatus.moored,
      locationLabel: 'Berth A1',
      updatedAt: at(5, 10, 20),
    ),
    VesselRecord(
      id: 62,
      name: 'MV Eastern Crest',
      type: 'Bulk',
      imo: 'IMO 9275018',
      mmsi: '563880212',
      callsign: '9VEC4',
      dwt: 51700,
      ownerCompany: 'Ocean Meridian Lines',
      status: VesselNavigationStatus.docking,
      locationLabel: 'North Approach Channel',
      updatedAt: at(5, 10, 5),
    ),
    VesselRecord(
      id: 63,
      name: 'MV Straits Pioneer',
      type: 'Tanker',
      imo: 'IMO 9451181',
      mmsi: '533000618',
      callsign: '9MSP2',
      dwt: 36500,
      ownerCompany: 'Straits Blue Logistics',
      status: VesselNavigationStatus.anchored,
      locationLabel: 'Anchorage A',
      updatedAt: at(5, 9, 42),
    ),
    VesselRecord(
      id: 64,
      name: 'MV Borneo Trader',
      type: 'Breakbulk',
      imo: 'IMO 9316226',
      mmsi: '533721040',
      callsign: '9MBT8',
      dwt: 29400,
      ownerCompany: 'Borneo Coastal Shipping',
      status: VesselNavigationStatus.underway,
      locationLabel: 'En route to Port Klang',
      updatedAt: at(5, 9, 20),
    ),
  ];

  static final entryRequests = [
    PortEntryRequestRecord(
      id: 801,
      companyName: 'Straits Blue Logistics',
      vesselName: 'MV Straits Pioneer',
      requestedPort: 'Port Klang',
      estimatedArrival: at(6, 7, 30),
      status: EntryRequestStatus.pending,
      createdAt: at(4, 14, 20),
      remarks: 'Tanker call for scheduled discharge.',
    ),
    PortEntryRequestRecord(
      id: 800,
      companyName: 'Ocean Meridian Lines',
      vesselName: 'MV Eastern Crest',
      requestedPort: 'Port Klang',
      estimatedArrival: at(5, 8),
      status: EntryRequestStatus.approved,
      createdAt: at(3, 11, 10),
      remarks: 'Berth window confirmed.',
    ),
    PortEntryRequestRecord(
      id: 799,
      companyName: 'Borneo Coastal Shipping',
      vesselName: 'MV Borneo Trader',
      requestedPort: 'Port Klang',
      estimatedArrival: at(7, 13),
      status: EntryRequestStatus.rejected,
      createdAt: at(2, 16, 45),
      remarks: 'Required documentation incomplete.',
    ),
  ];
}
