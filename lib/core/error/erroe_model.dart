import 'package:dalel_app/core/api/end_pionts.dart';

class ErroeModel {
  int statusCode;
  String errorMessage;
  ErroeModel({required this.errorMessage, required this.statusCode});

  factory ErroeModel.fromJson(Map<String, dynamic> jsonData) {
    return ErroeModel(
      errorMessage: jsonData[ApiKey.errorMessage] ?? '',
      statusCode: jsonData[ApiKey.statusCode] ?? 0,
    );
  }
}
