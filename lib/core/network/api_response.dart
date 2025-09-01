import 'dart:convert';
import 'package:dio/dio.dart';

class ApiResponse<T> {
  final T? data;
  final String? message;
  final bool success;
  final int? statusCode;

  ApiResponse({
    this.data,
    this.message,
    required this.success,
    this.statusCode,
  });

  factory ApiResponse.success(T data, {String? message, int? statusCode}) {
    return ApiResponse<T>(
      data: data,
      message: message,
      success: true,
      statusCode: statusCode,
    );
  }

  factory ApiResponse.error(String message, {int? statusCode}) {
    return ApiResponse<T>(
      message: message,
      success: false,
      statusCode: statusCode,
    );
  }

    factory ApiResponse.fromResponse(Response response) {
    final isSuccess = response.statusCode != null && 
                     response.statusCode! >= 200 && 
                     response.statusCode! < 300;
    
    if (isSuccess) {
      return ApiResponse<T>.success(
        response.data as T,
        message: (response.data is Map ? response.data['message']?.toString() : null) ?? 'Success',
        statusCode: response.statusCode,
      );
    } else {
      return ApiResponse<T>.error(
        (response.data is Map ? response.data['message']?.toString() : null) ?? 'Something went wrong',
        statusCode: response.statusCode,
      );
    }
  }
  
}
