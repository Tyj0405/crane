import 'package:crane/auth/auth_flow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('login proceeds to email code and authenticated content', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: HarbourAuthGate(child: _LogoutTestContent()),
      ),
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Use single sign-on'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('server-selector')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('server-address-field')),
      '192.168.1.20:8080',
    );
    await tester.tap(find.byKey(const ValueKey('save-server-button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('tenant-field')),
      'westport',
    );
    await tester.enterText(
      find.byKey(const ValueKey('email-field')),
      'staff@westport.test',
    );
    await tester.enterText(
      find.byKey(const ValueKey('password-field')),
      'password',
    );
    await tester.tap(find.byKey(const ValueKey('login-button')));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('Verify your email'), findsOneWidget);
    expect(find.textContaining('staff@westport.test'), findsOneWidget);

    await tester.tap(
      find.byKey(const ValueKey('select-two-factor-method')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Select two-step login method'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Authenticator app'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('method-authenticator')));
    await tester.pumpAndSettle();
    expect(find.text('Authenticator verification'), findsOneWidget);
    expect(find.byKey(const ValueKey('resend-code')), findsNothing);

    await tester.enterText(
      find.byKey(const ValueKey('verification-code-field')),
      '123456',
    );
    await tester.tap(find.byKey(const ValueKey('verify-code-button')));
    await tester.pump(const Duration(milliseconds: 450));

    expect(find.text('Authenticated harbour content'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('test-logout-button')));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byKey(const ValueKey('password-field')), findsOneWidget);
    expect(find.text('staff@westport.test'), findsOneWidget);
  });
}

class _LogoutTestContent extends StatelessWidget {
  const _LogoutTestContent();

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        const Text('Authenticated harbour content'),
        FilledButton(
          key: const ValueKey('test-logout-button'),
          onPressed: HarbourAuthScope.maybeOf(context)!.logout,
          child: const Text('Log out'),
        ),
      ],
    ),
  );
}
