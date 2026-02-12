import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../bloc/error_cubit.dart';

class ApiServiceDio {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  );
  ApiServiceDio() {
    if (!kReleaseMode) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }
  }
  Future<dynamic> get(
    String url,
    BuildContext context, {
    Map<String, dynamic>? headers,
        Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.get(url, options: Options(headers: headers,),queryParameters: queryParams);

      return response.data;
    } on SocketException {
      context.read<ErrorCubit>().setError('No Internet Connection');
      Fluttertoast.showToast(msg: 'No Internet Connection');
    } on DioException catch (e) {
      String errorMessage = "Something went wrong";

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        errorMessage = "Server is taking too long. Please try again.";
      }

      if (e.response != null && e.response?.data != null) {
        final data = e.response!.data;

        if (data is Map && data['message'] != null) {
          errorMessage = data['message'].toString();
        }

        return data; // backend error response
      }

      context.read<ErrorCubit>().setError(errorMessage);
      Fluttertoast.showToast(msg: errorMessage);

      // ✅ ALWAYS return a Map
      return {"success": false, "message": errorMessage};
    }
  }

  Future<dynamic> post(
    String url,
    BuildContext context, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: body, // null allowed
        options: Options(
          headers: headers, // null allowed
        ),
      );

      return response.data;
    } on SocketException {
      context.read<ErrorCubit>().setError("No Internet Connection");
      Fluttertoast.showToast(msg: 'No Internet Connection');
    } on DioException catch (e) {
      String errorMessage = "Something went wrong";

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        errorMessage = "Server is taking too long. Please try again.";
      }

      if (e.response != null && e.response?.data != null) {
        final data = e.response!.data;

        if (data is Map && data['message'] != null) {
          errorMessage = data['message'].toString();
        }

        return data; // backend error response
      }

      context.read<ErrorCubit>().setError(errorMessage);
      Fluttertoast.showToast(msg: errorMessage);

      // ✅ ALWAYS return a Map
      return {"success": false, "message": errorMessage};
    }
  }
}
