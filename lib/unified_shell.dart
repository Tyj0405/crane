import 'package:flutter/material.dart';

import 'control/control_app.dart';
import 'operations/desktop/app_shell.dart';

enum HarbourWorkspace { operations, control }

class UnifiedHarbourShell extends StatefulWidget {
  const UnifiedHarbourShell({super.key});

  @override
  State<UnifiedHarbourShell> createState() => _UnifiedHarbourShellState();
}

class _UnifiedHarbourShellState extends State<UnifiedHarbourShell> {
  HarbourWorkspace _workspace = HarbourWorkspace.operations;

  void _showOperations() {
    setState(() => _workspace = HarbourWorkspace.operations);
  }

  void _showControl() {
    setState(() => _workspace = HarbourWorkspace.control);
  }

  @override
  Widget build(BuildContext context) => IndexedStack(
    index: _workspace.index,
    children: [
      OperationsShell(
        key: const ValueKey('operations-workspace'),
        onSwitchWorkspace: _showControl,
      ),
      ControlWorkspace(
        key: const ValueKey('control-workspace'),
        onSwitchWorkspace: _showOperations,
      ),
    ],
  );
}
