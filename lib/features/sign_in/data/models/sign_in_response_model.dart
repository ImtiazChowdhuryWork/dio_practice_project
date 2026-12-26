import 'package:dio_practice_project/features/sign_in/data/models/sign_in_data_model.dart';

class SignInResponseModel {
  final bool success;
  final String message;
  final SignInDataModel data;

  SignInResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory SignInResponseModel.fromJson(Map<String, dynamic> json) {
    return SignInResponseModel(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: SignInDataModel.fromJson(
        json['data'] as Map<String, dynamic>? ?? {},
      ),
    );
  }
}
