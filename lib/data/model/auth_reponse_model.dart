import 'user_model.dart';

class AuthResponseModel {
  final bool success;
  final String message;
  final UserModel? data;

  const AuthResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory AuthResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return AuthResponseModel(
      success: json['success'] == true,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? UserModel.fromJson(json['data'])
          : null,
    );
  }
}