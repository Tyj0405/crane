import 'package:flutter/material.dart';

import 'control_mock_data.dart';
import 'control_models.dart';
import 'desktop/control_desktop_shell.dart';
import 'mobile/control_mobile_shell.dart';

class PortControlApp extends StatelessWidget {
  const PortControlApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Harbour Port Control & Safety',
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF173B5C)),
      scaffoldBackgroundColor: const Color(0xFFF3F6F9),
      fontFamily: 'Segoe UI',
      cardTheme: const CardThemeData(
        elevation: 0,
        color: Colors.white,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          side: BorderSide(color: Color(0xFFE2E8EE)),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: Color(0xFFD7E0E8)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: Color(0xFFD7E0E8)),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      ),
      dataTableTheme: const DataTableThemeData(
        headingTextStyle: TextStyle(
          color: Color(0xFF536273),
          fontWeight: FontWeight.w700,
          fontSize: 11,
        ),
        dataTextStyle: TextStyle(color: Color(0xFF1C2B3A), fontSize: 12),
        headingRowColor: WidgetStatePropertyAll(Color(0xFFF7F9FC)),
        dividerThickness: 0.7,
      ),
    ),
    home: const ControlWorkspace(),
  );
}

class ControlWorkspace extends StatefulWidget {
  const ControlWorkspace({super.key, this.onSwitchWorkspace});

  final VoidCallback? onSwitchWorkspace;

  @override
  State<ControlWorkspace> createState() => _ControlWorkspaceState();
}

class _ControlWorkspaceState extends State<ControlWorkspace> {
  late List<VesselRecord> _vessels;
  late List<PortEntryRequestRecord> _entryRequests;

  @override
  void initState() {
    super.initState();
    _vessels = [...ControlMockData.vessels];
    _entryRequests = [...ControlMockData.entryRequests];
  }

  void _updateVessel(VesselRecord value) {
    final index = _vessels.indexWhere((item) => item.id == value.id);
    if (index < 0) return;
    setState(() => _vessels = [..._vessels]..[index] = value);
  }

  void _updateRequestStatus(int id, EntryRequestStatus status) {
    final index = _entryRequests.indexWhere((item) => item.id == id);
    if (index < 0) return;
    setState(() {
      _entryRequests = [..._entryRequests]
        ..[index] = _entryRequests[index].copyWith(status: status);
    });
  }

  void _createRequest(PortEntryRequestRecord value) {
    setState(() => _entryRequests = [value, ..._entryRequests]);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (constraints.maxWidth < 700) {
        return ControlMobileShell(
          vessels: _vessels,
          infrastructures: ControlMockData.infrastructures,
          entryRequests: _entryRequests,
          onVesselChanged: _updateVessel,
          onSwitchWorkspace: widget.onSwitchWorkspace,
        );
      }

      return ControlDesktopShell(
        tenants: ControlMockData.tenants,
        companies: ControlMockData.companies,
        users: ControlMockData.users,
        roles: ControlMockData.roles,
        infrastructures: ControlMockData.infrastructures,
        vessels: _vessels,
        entryRequests: _entryRequests,
        onVesselChanged: _updateVessel,
        onRequestStatusChanged: _updateRequestStatus,
        onCreateRequest: _createRequest,
        onSwitchWorkspace: widget.onSwitchWorkspace,
      );
    },
  );
}
