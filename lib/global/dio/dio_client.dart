import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:pn_fl_foody_user/global/dio/app_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:pn_fl_foody_user/global/utils/constants.dart';

import '../navigation/global_nav_key.dart';

const baseUrl = "http://192.168.1.35:3333";
const apiUrl = '$baseUrl/api/';
String storagePath = '$baseUrl/storage/';


@singleton
class DioClient {
  factory DioClient() {
    return _instance;
  }

  DioClient._() {
    final baseOptions = BaseOptions(
      baseUrl: baseUrl,
      receiveTimeout: AppConstants.duration15s,
      connectTimeout: AppConstants.duration15s,
      sendTimeout: AppConstants.duration15s,
    );

    _dio = Dio(baseOptions);

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final context = navigatorKey.currentContext;
          final lang = context?.locale.languageCode ?? 'en';

          options.headers ??= {};
          options.headers.addAll({
            'Accept': 'application/json',
            'Accept-Language': lang,
          });

          return handler.next(options);
        },
      ),
    );

    _dio.interceptors.add(AppInterceptor());

    _dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        maxWidth: 98,
        compact: true,
        logPrint: dioPrint,
      ),
    );
  }

  static final DioClient _instance = DioClient._();
  late final Dio _dio;

  Future<Response<dynamic>> get(
      String endpoint, {
        Map<String, dynamic>? queries,
        Map<String, dynamic>? headers,
        Map<String, dynamic>? data,
        Options? options,
      }) async {
    return _dio.get(
      endpoint,
      queryParameters: queries,
      data: data,
      options: options ?? Options(headers: headers),
    );
  }

  Future<Response<dynamic>> post(
      String endpoint, {
        Map<String, dynamic>? queries,
        dynamic data,
        Map<String, dynamic>? headers,
        Options? options,
      }) async {
    return _dio.post(
      endpoint,
      queryParameters: queries,
      data: data,
      options: options ?? Options(headers: headers),
    );
  }

  Future<Response<dynamic>> put(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? headers,
        Options? options,
      }) async {
    return _dio.put(
      endpoint,
      data: data,
      options: options ?? Options(headers: headers),
    );
  }

  Future<Response<dynamic>> delete(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? headers,
        Options? options,
      }) async {
    return _dio.delete(
      endpoint,
      data: data,
      options: options ?? Options(headers: headers),
    );
  }
}


void dioPrint(Object object) {
  debugPrint(object.toString());
}
