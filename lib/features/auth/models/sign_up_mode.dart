import 'package:dalel_app/core/api/end_pionts.dart';

class SignUpModel{
  final String message;
  SignUpModel({required this.message});
  factory SignUpModel.fromJson(Map<String, dynamic> json) {
    return SignUpModel(
      message: json[ApiKey.message],
    );
  }
}