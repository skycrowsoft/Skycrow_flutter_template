class LoginRes {
  final bool success;
  final String message;
  final LoginData data;

  LoginRes({required this.success, required this.message, required this.data});

  factory LoginRes.fromJson(Map<String, dynamic> json) {
    return LoginRes(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: LoginData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {'success': success, 'message': message, 'data': data.toJson()};
  }
}

class LoginData {
  final String accessToken;
  final String refreshToken;
  final String expiresAt;

  LoginData({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      accessToken: json['access_token'] ?? '',
      refreshToken: json['refresh_token'] ?? '',
      expiresAt: json['expires_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'expires_at': expiresAt,
    };
  }
}
