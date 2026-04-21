import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class  LoggerInterceptor  extends Interceptor{
  final Logger logger=Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      colors: true,
      printEmojis: true
    )
  );
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requestPath = '${options.baseUrl}${options.path}';
    logger.i('${options.method} ==> $requestPath');
    logger.d('Headers: ${options.headers}');
    logger.d('Body: ${options.data}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.d(
      'STATUS: ${response.statusCode}\n'
          'DATA: ${response.data}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    final requestPath = '${options.baseUrl}${options.path}';

    logger.e('${options.method} ERROR ==> $requestPath');
    logger.e('Message: ${err.message}');
    logger.e('Response: ${err.response?.data}');

    handler.next(err);
  }
}
class AuthorizationInterceptor extends Interceptor {

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('jwt');
    final isAuthApi=options.path.contains("/auth");

    print("Token from user:$token");

    if (!isAuthApi && token != null && token.isNotEmpty) {
      options.headers['Authorization'] = "Bearer $token";
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {

    if (err.response?.statusCode == 401) {
      print(" Token hết hạn hoặc không hợp lệ");
    }

    handler.next(err);
  }
}
