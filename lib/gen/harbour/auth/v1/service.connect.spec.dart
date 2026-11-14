//
//  Generated code. Do not modify.
//  source: harbour/auth/v1/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "service.pb.dart" as harbourauthv1service;

abstract final class AuthService {
  /// Fully-qualified name of the AuthService service.
  static const name = 'harbour.auth.v1.AuthService';

  static const login = connect.Spec(
    '/$name/Login',
    connect.StreamType.unary,
    harbourauthv1service.LoginRequest.new,
    harbourauthv1service.LoginResponse.new,
  );

  static const refreshToken = connect.Spec(
    '/$name/RefreshToken',
    connect.StreamType.unary,
    harbourauthv1service.RefreshTokenRequest.new,
    harbourauthv1service.RefreshTokenResponse.new,
  );

  static const logout = connect.Spec(
    '/$name/Logout',
    connect.StreamType.unary,
    harbourauthv1service.LogoutRequest.new,
    harbourauthv1service.LogoutResponse.new,
  );

  static const submitTwoFactor = connect.Spec(
    '/$name/SubmitTwoFactor',
    connect.StreamType.unary,
    harbourauthv1service.SubmitTwoFactorRequest.new,
    harbourauthv1service.SubmitTwoFactorResponse.new,
  );

  static const sendSmsCode = connect.Spec(
    '/$name/SendSmsCode',
    connect.StreamType.unary,
    harbourauthv1service.SendSmsCodeRequest.new,
    harbourauthv1service.SendSmsCodeResponse.new,
  );

  static const sendEmailCode = connect.Spec(
    '/$name/SendEmailCode',
    connect.StreamType.unary,
    harbourauthv1service.SendEmailCodeRequest.new,
    harbourauthv1service.SendEmailCodeResponse.new,
  );

  /// Requires 2FA authentication
  static const getTwoFactor = connect.Spec(
    '/$name/GetTwoFactor',
    connect.StreamType.unary,
    harbourauthv1service.GetTwoFactorRequest.new,
    harbourauthv1service.GetTwoFactorResponse.new,
    idempotency: connect.Idempotency.noSideEffects,
  );
}
