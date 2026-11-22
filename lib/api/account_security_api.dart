import '../gen/harbour/account/v1/service.connect.client.dart';
import '../gen/harbour/account/v1/service.pb.dart' as account;

abstract interface class AccountSecuritySource {
  AccountSecurityGateway get security;
}

abstract interface class AccountSecurityGateway {
  Future<void> reauthenticate(String password);
  Future<account.ViewAccountTwoFactorResponse> viewMethods();
  Future<void> sendEmailCode();
  Future<void> enableEmail(String code);
  Future<void> disableEmail();
  Future<void> enableTotp({
    required String name,
    required String secret,
    required String code,
  });
  Future<void> disableTotp();
}

final class ConnectAccountSecurityGateway implements AccountSecurityGateway {
  ConnectAccountSecurityGateway(this._client, this._reauthenticate);
  final AccountServiceClient _client;
  final Future<void> Function(String) _reauthenticate;
  @override
  Future<void> reauthenticate(String password) => _reauthenticate(password);
  @override
  Future<account.ViewAccountTwoFactorResponse> viewMethods() =>
      _client.viewAccountTwoFactor(account.ViewAccountTwoFactorRequest());
  @override
  Future<void> sendEmailCode() async {
    await _client.sendEmailVerifyCode(account.SendEmailVerifyCodeRequest());
  }

  @override
  Future<void> enableEmail(String code) async {
    await _client.enableEmailTwoFactor(
      account.EnableEmailTwoFactorRequest(code: code),
    );
  }

  @override
  Future<void> disableEmail() async {
    await _client.disableEmailTwoFactor(account.DisableEmailTwoFactorRequest());
  }

  @override
  Future<void> enableTotp({
    required String name,
    required String secret,
    required String code,
  }) async {
    await _client.enableTotpTwoFactor(
      account.EnableTotpTwoFactorRequest(
        name: name,
        secret: secret,
        code: code,
      ),
    );
  }

  @override
  Future<void> disableTotp() async {
    await _client.disableTotpTwoFactor(account.DisableTotpTwoFactorRequest());
  }
}
