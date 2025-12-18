// import 'package:dalel_app/core/api/api_consumer.dart';
import 'package:dalel_app/core/api/end_pionts.dart';
import 'package:dalel_app/core/api/chache_helper.dart';
import 'package:dio/dio.dart';

class ApiInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = CacheHelper().getDataString(key: ApiKey.token);
    if (token != null) {
      options.headers[ApiKey.token] = 'FOODAPI {$token}';
    }

    super.onRequest(options, handler);
  }
}
