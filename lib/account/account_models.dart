class AccountProfile {
  const AccountProfile({
    required this.id,
    required this.username,
    required this.email,
    required this.createdAt,
    this.displayName,
    this.phoneNumber,
    this.lastLoggedIn,
  });

  final int id;
  final String username;
  final String email;
  final String? displayName;
  final String? phoneNumber;
  final DateTime createdAt;
  final DateTime? lastLoggedIn;
}

class AccountLoginRecord {
  const AccountLoginRecord({required this.loggedInAt, required this.ipAddress});

  final DateTime loggedInAt;
  final String ipAddress;
}

class AccountTwoFactorStatus {
  const AccountTwoFactorStatus({
    required this.emailEnabled,
    required this.authenticatorEnabled,
    required this.smsEnabled,
    this.authenticatorName,
  });

  final bool emailEnabled;
  final bool authenticatorEnabled;
  final bool smsEnabled;
  final String? authenticatorName;
}

class AccountSnapshot {
  const AccountSnapshot({
    required this.profile,
    required this.loginHistory,
    required this.twoFactor,
    this.twoFactorKnown = true,
  });

  final AccountProfile profile;
  final List<AccountLoginRecord> loginHistory;
  final AccountTwoFactorStatus twoFactor;
  final bool twoFactorKnown;
}
