import 'package:flutter/material.dart';

import 'auth/auth_flow.dart';
import 'unified_shell.dart';

void main() => runApp(const CraneApp(requireAuthentication: true));

class CraneApp extends StatelessWidget {
  const CraneApp({this.requireAuthentication = false, super.key});

  final bool requireAuthentication;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Harbour Operations',
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B6E75)),
      scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      fontFamily: 'Segoe UI',
      cardTheme: const CardThemeData(
        elevation: 0,
        color: Colors.white,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          side: BorderSide(color: Color(0xFFE4EAF1)),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: Color(0xFFD8E0E9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          borderSide: BorderSide(color: Color(0xFFD8E0E9)),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      ),
      dataTableTheme: const DataTableThemeData(
        headingTextStyle: TextStyle(
          color: Color(0xFF536273),
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
        dataTextStyle: TextStyle(color: Color(0xFF1C2B3A), fontSize: 13),
        headingRowColor: WidgetStatePropertyAll(Color(0xFFF7F9FC)),
        dividerThickness: 0.7,
      ),
    ),
    home: requireAuthentication
        ? const HarbourAuthGate(child: UnifiedHarbourShell())
        : const UnifiedHarbourShell(),
  );
}
