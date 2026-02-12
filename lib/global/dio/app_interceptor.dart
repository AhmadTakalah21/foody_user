import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:pn_fl_foody_user/features/app_manager/cubit/app_manager_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pn_fl_foody_user/global/utils/logger.dart';

class AppInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    options.headers['Accept'] = 'application/json';

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      debugPrint('Bearer $token');
    }
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.f(
      'Message: ${err.message}\n'
          'Error${err.error}\n'
          'Status code: ${err.response?.statusCode}\n'
          'Type: ${err.type}\n'
          'Response: ${err.response?.data}',
    );
    if (err.response?.statusCode == 401) {
      get<AppManagerCubit>().emitUnauthorizedState();
      throw UnauthorizedException(err.requestOptions);
    }
    if (err.type == DioExceptionType.connectionTimeout) {
      throw DeadlineExceededException(err.requestOptions);
    }
    throw CustomDioException(requestOptions: err.requestOptions);
  }
}

class UnauthorizedException extends DioException {
  UnauthorizedException(RequestOptions requestOptions)
      : super(requestOptions: requestOptions);

  @override
  String toString() => "unauth_login".tr();
}

class DeadlineExceededException extends DioException {
  DeadlineExceededException(RequestOptions requestOptions)
      : super(requestOptions: requestOptions);

  @override
  String toString() => "connection_timed_out".tr();
}

class CustomDioException extends DioException {
  CustomDioException({
    required super.requestOptions,
    super.response,
    super.error,
    super.type,
    super.message,
  });

  @override
  String toString() => message ?? "something_went_wrong".tr();
}
