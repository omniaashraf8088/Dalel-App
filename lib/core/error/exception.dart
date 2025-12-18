import 'package:dalel_app/core/error/erroe_model.dart';
import 'package:dio/dio.dart';

class ServiceException implements Exception {
  final ErroeModel erroeModel;
  ServiceException({required this.erroeModel});
}

void handleDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
      throw ServiceException(erroeModel: ErroeModel.fromJson(e.response!.data));
    case DioExceptionType.sendTimeout:
      throw ServiceException(erroeModel: ErroeModel.fromJson(e.response!.data));
    case DioExceptionType.receiveTimeout:
      throw ServiceException(erroeModel: ErroeModel.fromJson(e.response!.data));
    case DioExceptionType.badCertificate:
      throw ServiceException(erroeModel: ErroeModel.fromJson(e.response!.data));

    case DioExceptionType.cancel:
      throw ServiceException(erroeModel: ErroeModel.fromJson(e.response!.data));
    case DioExceptionType.connectionError:
      throw ServiceException(erroeModel: ErroeModel.fromJson(e.response!.data));
    case DioExceptionType.unknown:
      throw ServiceException(erroeModel: ErroeModel.fromJson(e.response!.data));

    case DioExceptionType.badResponse:
      switch (e.response?.statusCode) {
        case 400:
          throw ServiceException(
            erroeModel: ErroeModel.fromJson(e.response!.data),
          );
      }
  }
}
