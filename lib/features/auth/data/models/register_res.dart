class RegisterRes {
  final bool success;
  final String message;
  final CustomerRegisterData data;

  RegisterRes({
    required this.success,
    required this.message,
    required this.data,
  });

  factory RegisterRes.fromJson(Map<String, dynamic> json) {
    return RegisterRes(
      success: json['success'],
      message: json['message'],
      data: CustomerRegisterData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {"success": success, "message": message, "data": data.toJson()};
  }
}

class CustomerRegisterData {
  final String accessToken;
  final String refreshToken;
  final String expiresAt;

  CustomerRegisterData({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresAt,
  });

  factory CustomerRegisterData.fromJson(Map<String, dynamic> json) {
    return CustomerRegisterData(
      accessToken: json['access_token'],
      refreshToken: json['refresh_token'],
      expiresAt: json['expires_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "access_token": accessToken,
      "refresh_token": refreshToken,
      "expires_at": expiresAt,
    };
  }
}
