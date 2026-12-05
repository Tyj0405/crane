import 'dart:async';
import 'session_store.dart';
import 'package:connectrpc/connect.dart' as connect;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/harbour_api.dart';
import 'tenant_registration_dialog.dart';

const _navy = Color(0xFF082A3A);
const _navyDeep = Color(0xFF051E2B);
const _teal = Color(0xFF0B7A80);
const _tealBright = Color(0xFF35C2BF);
const _ink = Color(0xFF152B3A);
const _muted = Color(0xFF6D7E8B);

enum _AuthStep { credentials, emailCode }

enum _TwoFactorMethod { email, authenticator }

class HarbourAuthScope extends InheritedWidget {
  const HarbourAuthScope({
    required this.logout,
    required this.api,
    required super.child,
    this.impersonate,
    this.stopImpersonating,
    this.actingUserId,
    this.tenantIdentifier,
    super.key,
  });

  final VoidCallback logout;
  final HarbourGateway api;
  final Future<void> Function(int)? impersonate;
  final VoidCallback? stopImpersonating;
  final int? actingUserId;
  final String? tenantIdentifier;

  static HarbourAuthScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<HarbourAuthScope>();

  @override
  bool updateShouldNotify(HarbourAuthScope oldWidget) =>
      !identical(api, oldWidget.api) ||
      tenantIdentifier != oldWidget.tenantIdentifier;
}

class HarbourAuthGate extends StatefulWidget {
  const HarbourAuthGate({
    required this.child,
    this.gatewayFactory,
    this.sessionStore,
    super.key,
  });

  final Widget child;
  final HarbourGatewayFactory? gatewayFactory;
  final SessionStore? sessionStore;

  @override
  State<HarbourAuthGate> createState() => _HarbourAuthGateState();
}

class _HarbourAuthGateState extends State<HarbourAuthGate> {
  final _credentialsKey = GlobalKey<FormState>();
  final _codeKey = GlobalKey<FormState>();
  final _tenantController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _codeController = TextEditingController();

  String? _serverAddress;
  _AuthStep _step = _AuthStep.credentials;
  _TwoFactorMethod _twoFactorMethod = _TwoFactorMethod.email;
  TwoFactorOptions _twoFactorOptions = const TwoFactorOptions(
    authenticatorApp: false,
  );
  String? _twoFactorEmail;
  bool _obscurePassword = true;
  bool _busy = false;
  bool _authenticated = false;
  String? _errorMessage;
  HarbourGateway? _api;
  HarbourGateway? _actingApi;
  int? _actingUserId;
  late final SessionStore? _sessionStore =
      widget.sessionStore ??
      (widget.gatewayFactory == null ? const SecureSessionStore() : null);
  Future<void> _sessionWrites = Future.value();
  bool _restoring = false;

  @override
  void initState() {
    super.initState();
    _restoring = _sessionStore != null;
    _initialize();
  }

  Future<void> _store(Future<void> Function() operation) {
    final next = _sessionWrites.then((_) => operation());
    _sessionWrites = next.catchError((Object _) {});
    return next;
  }

  Future<void> _restore() async {
    if (_sessionStore == null) return;
    setState(() => _restoring = true);
    try {
      final saved = await _sessionStore.read();
      if (saved == null || !mounted) return;
      _serverAddress = saved.server;
      _tenantController.text = saved.tenant;
      final api = (widget.gatewayFactory ?? HarbourApi.new)(saved.server);
      if (api is! PersistentSessionGateway) return;
      final persistent = api as PersistentSessionGateway;
      // Preserve a rotated refresh token even if the following account request is temporarily unavailable.
      persistent.onSessionTokenChanged = (value) {
        unawaited(
          _store(
            () => _sessionStore.save(
              SavedSession(
                server: saved.server,
                tenant: saved.tenant,
                refreshToken: value,
              ),
            ),
          ).catchError((Object _) {}),
        );
      };
      try {
        await persistent.restoreSession(saved.refreshToken);
      } finally {
        persistent.onSessionTokenChanged = null;
        await _sessionWrites;
      }
      if (!mounted) return;
      _api = api;
      await _remember(api);
      if (mounted) setState(() => _authenticated = true);
    } catch (error) {
      if (error is connect.ConnectException &&
          (error.code == connect.Code.unauthenticated ||
              error.code == connect.Code.permissionDenied ||
              error.code == connect.Code.invalidArgument)) {
        await _store(() => _sessionStore.clear());
      }
      if (mounted) {
        _errorMessage =
            'Could not restore your session. Please sign in again. ${HarbourApiException.from(error).message}';
      }
    } finally {
      if (mounted) setState(() => _restoring = false);
    }
  }

  Future<void> _remember(HarbourGateway api) async {
    if (_sessionStore == null || api is! PersistentSessionGateway) return;
    final session = api as PersistentSessionGateway;
    final token = session.sessionRefreshToken;
    if (token == null || token.isEmpty) return;
    final server = api.baseUrl, tenant = _tenantController.text.trim();
    Future<void> save(String value) => _store(
      () => _sessionStore.save(
        SavedSession(server: server, tenant: tenant, refreshToken: value),
      ),
    );
    session.onSessionTokenChanged = (value) {
      unawaited(
        save(value).catchError((Object error) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Could not save the refreshed session. You may need to sign in again next time.',
                ),
              ),
            );
          }
        }),
      );
    };
    try {
      await save(token);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Signed in, but this device could not securely save your session.',
            ),
          ),
        );
      }
    }
  }

  Future<void> _initialize() async {
    try {
      await refreshPreferences();
    } catch (_) {
      // Remembered form fields are optional; secure-session restore can proceed.
    }
    if (mounted) await _restore();
  }

  Future<void> refreshPreferences() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    if (!mounted) return;
    final serverAddress = prefs.get('serverAddress') as String?;
    if (serverAddress != null) {
      _serverAddress = serverAddress;
    }

    final tenant = prefs.get('tenant') as String?;
    if (tenant != null) {
      _tenantController.text = tenant;
    }

    final username = prefs.get('username') as String?;
    if (username != null) {
      _emailController.text = username;
    }

    setState(() => {});
  }

  @override
  void dispose() {
    _tenantController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _chooseServer() async {
    final result = await showDialog<String>(
      context: context,
      builder: (context) => _ServerDialog(initialValue: _serverAddress),
    );
    if (result == null || !mounted) return;

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('serverAddress', result);
    setState(() => _serverAddress = result);
  }

  Future<void> _submitCredentials() async {
    FocusScope.of(context).unfocus();
    if (_serverAddress == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Select a server before signing in.')),
      );
      return;
    }
    if (!(_credentialsKey.currentState?.validate() ?? false)) return;

    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    try {
      final factory = widget.gatewayFactory ?? HarbourApi.new;
      final api = factory(_serverAddress!);
      final result = await api.login(
        tenantId: _tenantController.text.trim(),
        username: _emailController.text.trim(),
        password: _passwordController.text,
      );
      if (!mounted) return;
      _api = api;

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString('tenant', _tenantController.text);
      prefs.setString('username', _emailController.text);

      if (result.requiresTwoFactor) {
        final options = await api.getTwoFactorOptions();
        final method = options.hasEmail
            ? _TwoFactorMethod.email
            : options.authenticatorApp
            ? _TwoFactorMethod.authenticator
            : null;
        if (method == null) {
          throw const HarbourApiException(
            'No supported two-factor authentication method is available.',
          );
        }
        if (method == _TwoFactorMethod.email) {
          await api.sendEmailCode(options.email!);
        }
        if (!mounted) return;
        setState(() {
          _busy = false;
          _step = _AuthStep.emailCode;
          _twoFactorMethod = method;
          _twoFactorOptions = options;
          _twoFactorEmail = options.email;
          _codeController.clear();
        });
      } else {
        await _remember(api);
        if (!mounted) return;
        setState(() {
          _busy = false;
          _authenticated = true;
        });
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _errorMessage = HarbourApiException.from(error).message;
      });
    }
  }

  Future<void> _verifyCode() async {
    FocusScope.of(context).unfocus();
    if (!(_codeKey.currentState?.validate() ?? false)) return;

    final api = _api;
    if (api == null) return;
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    try {
      if (_twoFactorMethod == _TwoFactorMethod.email) {
        final email = _twoFactorEmail;
        if (email == null || email.isEmpty) {
          throw const HarbourApiException(
            'No email address is available for two-factor authentication.',
          );
        }
        await api.submitEmailCode(email: email, code: _codeController.text);
      } else {
        await api.submitAuthenticatorCode(_codeController.text);
      }
      await _remember(api);
      if (!mounted) return;
      setState(() {
        _busy = false;
        _authenticated = true;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _errorMessage = HarbourApiException.from(error).message;
      });
    }
  }

  void _backToCredentials() {
    if (_busy) return;
    setState(() {
      _step = _AuthStep.credentials;
      _codeController.clear();
      _twoFactorEmail = null;
      _twoFactorOptions = const TwoFactorOptions(authenticatorApp: false);
      _errorMessage = null;
    });
  }

  Future<void> _resendCode() async {
    final api = _api;
    if (api == null || _busy) return;
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    try {
      final email = _twoFactorEmail;
      if (email == null || email.isEmpty) {
        throw const HarbourApiException(
          'No email address is available for two-factor authentication.',
        );
      }
      await api.sendEmailCode(email);
      if (!mounted) return;
      setState(() => _busy = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('A new code was sent to $email.')));
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _errorMessage = HarbourApiException.from(error).message;
      });
    }
  }

  void _logout() {
    final api = _api;
    if (api is PersistentSessionGateway) {
      (api as PersistentSessionGateway).onSessionTokenChanged = null;
    }
    if (_sessionStore != null) {
      unawaited(
        _store(() => _sessionStore.clear()).catchError((Object _) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Could not remove the saved session from this device.',
                ),
              ),
            );
          }
        }),
      );
    }
    _passwordController.clear();
    _codeController.clear();
    setState(() {
      _authenticated = false;
      _busy = false;
      _step = _AuthStep.credentials;
      _twoFactorMethod = _TwoFactorMethod.email;
      _twoFactorEmail = null;
      _twoFactorOptions = const TwoFactorOptions(authenticatorApp: false);
      _errorMessage = null;
      _api = null;
      _actingApi = null;
      _actingUserId = null;
    });
    if (api != null) unawaited(api.logout());
  }

  Future<void> _registerTenant() async {
    if (_serverAddress == null) await _chooseServer();
    if (!mounted || _serverAddress == null) return;
    final registered = await showDialog<bool>(
      context: context,
      builder: (_) => TenantRegistrationDialog(server: _serverAddress!),
    );
    if (registered == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Tenant registered. Sign in using the new tenant identifier and administrator account.',
          ),
        ),
      );
    }
  }

  Future<void> _impersonate(int id) async {
    final api = _api;
    if (api is! AdministrationSource) {
      throw const HarbourApiException('Impersonation is not available.');
    }
    final acting = await (api as AdministrationSource).impersonateUser(id);
    if (!mounted || !identical(api, _api)) return;
    // Dismiss user dialogs before replacing the authenticated subtree.
    Navigator.of(context).popUntil((route) => route.isFirst);
    setState(() {
      _actingApi = acting;
      _actingUserId = id;
    });
  }

  Future<void> _selectTwoFactorMethod() async {
    FocusScope.of(context).unfocus();
    final selected = await showModalBottomSheet<_TwoFactorMethod>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 640),
      builder: (context) => _TwoFactorMethodSheet(
        selectedMethod: _twoFactorMethod,
        options: _twoFactorOptions,
      ),
    );
    if (selected == null || !mounted) return;
    setState(() {
      _twoFactorMethod = selected;
      _codeController.clear();
      _errorMessage = null;
    });
    if (selected == _TwoFactorMethod.email) {
      await _resendCode();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_restoring) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_authenticated) {
      return HarbourAuthScope(
        logout: _logout,
        api: _actingApi ?? _api!,
        actingUserId: _actingUserId,
        tenantIdentifier: _tenantController.text.trim(),
        impersonate: _actingApi == null ? _impersonate : null,
        stopImpersonating: () => setState(() {
          _actingApi = null;
          _actingUserId = null;
        }),
        child: KeyedSubtree(
          key: ObjectKey(_actingApi ?? _api),
          child: widget.child,
        ),
      );
    }

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFEAF4F4), Color(0xFFF7F9FC)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final desktop = constraints.maxWidth >= 900;
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: desktop ? 36 : 20,
                  vertical: desktop ? 32 : 20,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - (desktop ? 64 : 40),
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1120),
                      child: desktop
                          ? _DesktopAuthCard(form: _formContent(desktop: true))
                          : _MobileAuthCard(form: _formContent(desktop: false)),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _formContent({required bool desktop}) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: [
      if (_errorMessage case final String message) ...[
        _AuthError(message: message),
        const SizedBox(height: 16),
      ],
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: _step == _AuthStep.credentials
            ? _CredentialsForm(
                key: const ValueKey('credentials-step'),
                formKey: _credentialsKey,
                tenantController: _tenantController,
                emailController: _emailController,
                passwordController: _passwordController,
                serverAddress: _serverAddress,
                obscurePassword: _obscurePassword,
                busy: _busy,
                onChooseServer: _chooseServer,
                onRegisterTenant: _registerTenant,
                onTogglePassword: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                onSubmit: _submitCredentials,
              )
            : _TwoFactorForm(
                key: const ValueKey('two-factor-step'),
                formKey: _codeKey,
                codeController: _codeController,
                method: _twoFactorMethod,
                email: _twoFactorEmail ?? '',
                tenant: _tenantController.text.trim(),
                server: _serverAddress!,
                busy: _busy,
                canSelectAnotherMethod:
                    _twoFactorOptions.availableMethodCount > 1,
                onBack: _backToCredentials,
                onResend: () => unawaited(_resendCode()),
                onSelectMethod: _selectTwoFactorMethod,
                onVerify: _verifyCode,
              ),
      ),
    ],
  );
}

class _AuthError extends StatelessWidget {
  const _AuthError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF1F0),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFFFC9C5)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.error_outline_rounded, color: Color(0xFFB42318)),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            message,
            style: const TextStyle(color: Color(0xFF8F1D18), fontSize: 12),
          ),
        ),
      ],
    ),
  );
}

class _DesktopAuthCard extends StatelessWidget {
  const _DesktopAuthCard({required this.form});

  final Widget form;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    constraints: const BoxConstraints(minHeight: 650),
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(28),
      border: Border.all(color: const Color(0xFFDDE7EA)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x1A173A45),
          blurRadius: 36,
          offset: Offset(0, 16),
        ),
      ],
    ),
    // Let the form determine the height, including wrapped errors and validators.
    // The surrounding scroll view can then expose the entire card.
    child: Stack(
      children: [
        const Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: 410,
          child: _BrandPanel(),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(468, 44, 58, 44),
          child: Align(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 470),
              child: form,
            ),
          ),
        ),
      ],
    ),
  );
}

class _MobileAuthCard extends StatelessWidget {
  const _MobileAuthCard({required this.form});

  final Widget form;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const _CompactBrand(),
      const SizedBox(height: 28),
      Container(
        padding: const EdgeInsets.fromLTRB(22, 26, 22, 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFDDE7EA)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14173A45),
              blurRadius: 26,
              offset: Offset(0, 12),
            ),
          ],
        ),
        child: form,
      ),
    ],
  );
}

class _BrandPanel extends StatelessWidget {
  const _BrandPanel();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [_navy, _navyDeep],
      ),
    ),
    child: Stack(
      children: [
        const Positioned(
          right: -90,
          top: -70,
          child: _GlowCircle(size: 270, color: Color(0x2235C2BF)),
        ),
        const Positioned(
          left: -80,
          bottom: -100,
          child: _GlowCircle(size: 290, color: Color(0x1818A0A6)),
        ),
        Padding(
          padding: const EdgeInsets.all(42),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _BrandMark(light: true),
              const Spacer(),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: const Color(0xFF0F4A59),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0x4450D2CF)),
                ),
                child: const Icon(
                  Icons.anchor_rounded,
                  size: 36,
                  color: _tealBright,
                ),
              ),
              const SizedBox(height: 26),
              const Text(
                'One secure entry point\nfor every port operation.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  height: 1.24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Connect to your Harbour server, sign in to your tenant and verify access through email.',
                style: TextStyle(
                  color: Color(0xFFABC0CA),
                  fontSize: 14,
                  height: 1.55,
                ),
              ),
              const Spacer(),
              const Row(
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    size: 16,
                    color: _tealBright,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Password + email verification',
                      style: TextStyle(color: Color(0xFFABC0CA), fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: color),
  );
}

class _CompactBrand extends StatelessWidget {
  const _CompactBrand();

  @override
  Widget build(BuildContext context) => const Row(
    children: [
      _BrandMark(light: false),
      Spacer(),
      Icon(Icons.lock_outline_rounded, color: _teal),
    ],
  );
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.light});

  final bool light;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: light ? const Color(0xFF123F4D) : _navy,
          borderRadius: BorderRadius.circular(13),
        ),
        child: const Icon(Icons.anchor_rounded, color: _tealBright, size: 23),
      ),
      const SizedBox(width: 12),
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HARBOUR',
            style: TextStyle(
              color: light ? Colors.white : _navy,
              fontSize: 16,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.4,
            ),
          ),
          Text(
            'MANAGEMENT SYSTEM',
            style: TextStyle(
              color: light ? const Color(0xFF8FA8B5) : _muted,
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.15,
            ),
          ),
        ],
      ),
    ],
  );
}

class _CredentialsForm extends StatelessWidget {
  const _CredentialsForm({
    required this.formKey,
    required this.tenantController,
    required this.emailController,
    required this.passwordController,
    required this.serverAddress,
    required this.obscurePassword,
    required this.busy,
    required this.onChooseServer,
    required this.onRegisterTenant,
    required this.onTogglePassword,
    required this.onSubmit,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController tenantController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final String? serverAddress;
  final bool obscurePassword;
  final bool busy;
  final VoidCallback onChooseServer;
  final VoidCallback onRegisterTenant;
  final VoidCallback onTogglePassword;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) => Form(
    key: formKey,
    child: AutofillGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Welcome back',
            style: TextStyle(
              color: _ink,
              fontSize: 30,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.6,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Sign in to continue to Harbour operations.',
            style: TextStyle(color: _muted, fontSize: 14),
          ),
          const SizedBox(height: 28),
          _ServerTile(serverAddress: serverAddress, onTap: onChooseServer),
          const SizedBox(height: 24),
          TextFormField(
            key: const ValueKey('tenant-field'),
            controller: tenantController,
            enabled: !busy,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.organizationName],
            decoration: _fieldDecoration(
              label: 'Tenant identifier',
              hint: 'e.g. westport',
              icon: Icons.apartment_rounded,
            ),
            validator: _required('Enter your tenant identifier.'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            key: const ValueKey('email-field'),
            controller: emailController,
            enabled: !busy,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.username, AutofillHints.email],
            decoration: _fieldDecoration(
              label: 'Username or email',
              hint: 'username or name@company.com',
              icon: Icons.person_outline_rounded,
            ),
            validator: _required('Enter your username or email.'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            key: const ValueKey('password-field'),
            controller: passwordController,
            enabled: !busy,
            obscureText: obscurePassword,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.password],
            onFieldSubmitted: (_) => onSubmit(),
            decoration:
                _fieldDecoration(
                  label: 'Password',
                  hint: 'Enter your password',
                  icon: Icons.lock_outline_rounded,
                ).copyWith(
                  suffixIcon: IconButton(
                    tooltip: obscurePassword
                        ? 'Show password'
                        : 'Hide password',
                    onPressed: busy ? null : onTogglePassword,
                    icon: Icon(
                      obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),
            validator: _required('Enter your password.'),
          ),
          const SizedBox(height: 24),
          FilledButton(
            key: const ValueKey('login-button'),
            onPressed: busy ? null : onSubmit,
            style: _primaryButtonStyle(),
            child: busy
                ? const _ButtonProgress()
                : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Sign in securely'),
                      SizedBox(width: 9),
                      Icon(Icons.arrow_forward_rounded, size: 19),
                    ],
                  ),
          ),
          const SizedBox(height: 18),
          TextButton(
            onPressed: busy ? null : onRegisterTenant,
            child: const Text('Register a tenant'),
          ),
          const _PrototypeNotice(),
        ],
      ),
    ),
  );
}

class _ServerTile extends StatelessWidget {
  const _ServerTile({required this.serverAddress, required this.onTap});

  final String? serverAddress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: const Color(0xFFF0F7F7),
    borderRadius: BorderRadius.circular(15),
    child: InkWell(
      key: const ValueKey('server-selector'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFCFE3E4)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(Icons.dns_outlined, color: _teal, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'SERVER',
                    style: TextStyle(
                      color: _muted,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    serverAddress ?? 'Select server or enter IP',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: serverAddress == null ? _muted : _ink,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: _teal),
          ],
        ),
      ),
    ),
  );
}

class _TwoFactorForm extends StatelessWidget {
  const _TwoFactorForm({
    required this.formKey,
    required this.codeController,
    required this.method,
    required this.email,
    required this.tenant,
    required this.server,
    required this.busy,
    required this.canSelectAnotherMethod,
    required this.onBack,
    required this.onResend,
    required this.onSelectMethod,
    required this.onVerify,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController codeController;
  final _TwoFactorMethod method;
  final String email;
  final String tenant;
  final String server;
  final bool busy;
  final bool canSelectAnotherMethod;
  final VoidCallback onBack;
  final VoidCallback onResend;
  final VoidCallback onSelectMethod;
  final VoidCallback onVerify;

  @override
  Widget build(BuildContext context) {
    final isEmail = method == _TwoFactorMethod.email;
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton.filledTonal(
              key: const ValueKey('back-to-login'),
              tooltip: 'Back to sign in',
              onPressed: busy ? null : onBack,
              icon: const Icon(Icons.arrow_back_rounded),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            width: 74,
            height: 74,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFE4F4F3),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Icon(
              isEmail
                  ? Icons.mark_email_unread_outlined
                  : Icons.phonelink_lock_outlined,
              size: 35,
              color: _teal,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            isEmail ? 'Verify your email' : 'Authenticator verification',
            style: const TextStyle(
              color: _ink,
              fontSize: 30,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.6,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            isEmail
                ? 'Enter the 6-digit code sent to $email.'
                : 'Enter the 6-digit code generated by your authenticator app.',
            style: const TextStyle(color: _muted, height: 1.45),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F8FA),
              borderRadius: BorderRadius.circular(13),
              border: Border.all(color: const Color(0xFFE1E7EC)),
            ),
            child: Row(
              children: [
                const Icon(Icons.apartment_outlined, size: 18, color: _teal),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    '$tenant  •  $server',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _ink,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          TextFormField(
            key: const ValueKey('verification-code-field'),
            controller: codeController,
            enabled: !busy,
            autofocus: true,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            maxLength: 6,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onFieldSubmitted: (_) => onVerify(),
            style: const TextStyle(
              color: _ink,
              fontSize: 23,
              fontWeight: FontWeight.w800,
              letterSpacing: 8,
            ),
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
              labelText: 'Verification code',
              hintText: '000000',
              counterText: '',
            ),
            validator: (value) {
              if ((value ?? '').length != 6) {
                return 'Enter the complete 6-digit code.';
              }
              return null;
            },
          ),
          if (isEmail) ...[
            const SizedBox(height: 12),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text(
                  'Didn’t receive it?',
                  style: TextStyle(color: _muted),
                ),
                TextButton(
                  key: const ValueKey('resend-code'),
                  onPressed: busy ? null : onResend,
                  child: const Text('Resend code'),
                ),
              ],
            ),
          ] else
            const SizedBox(height: 24),
          const SizedBox(height: 18),
          FilledButton(
            key: const ValueKey('verify-code-button'),
            onPressed: busy ? null : onVerify,
            style: _primaryButtonStyle(),
            child: busy
                ? const _ButtonProgress()
                : const Text('Verify and continue'),
          ),
          if (canSelectAnotherMethod) ...[
            const SizedBox(height: 18),
            const _OrDivider(),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              key: const ValueKey('select-two-factor-method'),
              onPressed: busy ? null : onSelectMethod,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                foregroundColor: _ink,
                side: const BorderSide(color: Color(0xFFD1DCE2)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              icon: const Icon(Icons.swap_horiz_rounded, color: _teal),
              label: const Text(
                'Select another method',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
          const SizedBox(height: 18),
          const _PrototypeNotice(),
        ],
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) => const Row(
    children: [
      Expanded(child: Divider(color: Color(0xFFDDE5EA))),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Text('or', style: TextStyle(color: _muted, fontSize: 12)),
      ),
      Expanded(child: Divider(color: Color(0xFFDDE5EA))),
    ],
  );
}

class _TwoFactorMethodSheet extends StatelessWidget {
  const _TwoFactorMethodSheet({
    required this.selectedMethod,
    required this.options,
  });

  final _TwoFactorMethod selectedMethod;
  final TwoFactorOptions options;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Container(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD5DEE3),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Select two-step login method',
                  style: TextStyle(
                    color: _ink,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              IconButton(
                key: const ValueKey('close-method-selector'),
                tooltip: 'Close',
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (options.hasEmail)
            _TwoFactorMethodOption(
              key: const ValueKey('method-email'),
              icon: Icons.mark_email_unread_outlined,
              title: 'Email',
              description: 'Enter a 6-digit code sent to your email.',
              selected: selectedMethod == _TwoFactorMethod.email,
              onTap: () => Navigator.of(context).pop(_TwoFactorMethod.email),
            ),
          if (options.hasEmail && options.authenticatorApp)
            const SizedBox(height: 12),
          if (options.authenticatorApp)
            _TwoFactorMethodOption(
              key: const ValueKey('method-authenticator'),
              icon: Icons.phonelink_lock_outlined,
              title: 'Authenticator app',
              description:
                  'Enter a 6-digit code generated by your authenticator app.',
              selected: selectedMethod == _TwoFactorMethod.authenticator,
              onTap: () =>
                  Navigator.of(context).pop(_TwoFactorMethod.authenticator),
            ),
          const SizedBox(height: 18),
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            child: const Text('Cancel'),
          ),
        ],
      ),
    ),
  );
}

class _TwoFactorMethodOption extends StatelessWidget {
  const _TwoFactorMethodOption({
    required this.icon,
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? const Color(0xFFE5F4F3) : const Color(0xFFF7F9FA),
    borderRadius: BorderRadius.circular(16),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? const Color(0xFF8ECBCB) : const Color(0xFFDDE5EA),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: _teal, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: _ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      color: _muted,
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Icon(
              selected
                  ? Icons.check_circle_rounded
                  : Icons.chevron_right_rounded,
              color: selected ? _teal : _muted,
            ),
          ],
        ),
      ),
    ),
  );
}

class _PrototypeNotice extends StatelessWidget {
  const _PrototypeNotice();

  @override
  Widget build(BuildContext context) => const Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(Icons.info_outline_rounded, color: _muted, size: 16),
      SizedBox(width: 7),
      Expanded(
        child: Text(
          'Credentials and verification codes are sent securely to the selected Harbour server.',
          style: TextStyle(color: _muted, fontSize: 11, height: 1.35),
        ),
      ),
    ],
  );
}

class _ButtonProgress extends StatelessWidget {
  const _ButtonProgress();

  @override
  Widget build(BuildContext context) => const SizedBox(
    width: 20,
    height: 20,
    child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
  );
}

class _ServerDialog extends StatefulWidget {
  const _ServerDialog({this.initialValue});

  final String? initialValue;

  @override
  State<_ServerDialog> createState() => _ServerDialogState();
}

class _ServerDialogState extends State<_ServerDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    titlePadding: const EdgeInsets.fromLTRB(24, 24, 16, 0),
    contentPadding: const EdgeInsets.fromLTRB(24, 22, 24, 8),
    actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
    title: Row(
      children: [
        const Expanded(
          child: Text(
            'Select Harbour server',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
        IconButton(
          tooltip: 'Close',
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close_rounded),
        ),
      ],
    ),
    content: SizedBox(
      width: 480,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter the IP address or base URL supplied by your administrator.',
              style: TextStyle(color: _muted, height: 1.4),
            ),
            const SizedBox(height: 18),
            TextFormField(
              key: const ValueKey('server-address-field'),
              controller: _controller,
              autofocus: true,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _save(),
              decoration: _fieldDecoration(
                label: 'Server IP or URL',
                hint: '192.168.1.20:8080',
                icon: Icons.dns_outlined,
              ),
              validator: (value) => (value?.trim().isEmpty ?? true)
                  ? 'Enter a server IP or URL.'
                  : null,
            ),
            const SizedBox(height: 10),
            const Text(
              'Examples: 192.168.1.20:8080 or https://harbour.company.com',
              style: TextStyle(color: _muted, fontSize: 11),
            ),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Cancel'),
      ),
      FilledButton(
        key: const ValueKey('save-server-button'),
        onPressed: _save,
        style: FilledButton.styleFrom(backgroundColor: _teal),
        child: const Text('Use this server'),
      ),
    ],
  );
}

InputDecoration _fieldDecoration({
  required String label,
  required String hint,
  required IconData icon,
}) => InputDecoration(
  labelText: label,
  hintText: hint,
  prefixIcon: Icon(icon, size: 20),
  floatingLabelBehavior: FloatingLabelBehavior.auto,
);

FormFieldValidator<String> _required(String message) =>
    (value) => (value?.trim().isEmpty ?? true) ? message : null;

ButtonStyle _primaryButtonStyle() => FilledButton.styleFrom(
  minimumSize: const Size.fromHeight(52),
  backgroundColor: _teal,
  foregroundColor: Colors.white,
  disabledBackgroundColor: const Color(0xFF8CB6B8),
  textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
);
