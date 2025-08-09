import 'user_model.dart';

class AuthResponse {
  final String status;
  final AuthData data;

  AuthResponse({
    required this.status,
    required this.data,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      status: json['status'],
      data: AuthData.fromJson(json['data']),
    );
  }
}

class AuthData {
  final String message;
  final String? id;
  final User user;
  final String? accessToken;
  final String? tokenType;

  AuthData({
    required this.message,
    this.id,
    required this.user,
    this.accessToken,
    this.tokenType,
  });

  factory AuthData.fromJson(Map<String, dynamic> json) {
    return AuthData(
      message: json['message'],
      id: json['_id'],
      user: User.fromJson(json['user']),
      accessToken: json['access_token'],
      tokenType: json['token_type'],
    );
  }
}

class ProfileUpdateResponse {
  final String status;
  final ProfileUpdateData data;

  ProfileUpdateResponse({
    required this.status,
    required this.data,
  });

  factory ProfileUpdateResponse.fromJson(Map<String, dynamic> json) {
    return ProfileUpdateResponse(
      status: json['status'],
      data: ProfileUpdateData.fromJson(json['data']),
    );
  }
}

class ProfileUpdateData {
  final String message;
  final User user;

  ProfileUpdateData({
    required this.message,
    required this.user,
  });

  factory ProfileUpdateData.fromJson(Map<String, dynamic> json) {
    return ProfileUpdateData(
      message: json['message'],
      user: User.fromJson(json['user']),
    );
  }
}
