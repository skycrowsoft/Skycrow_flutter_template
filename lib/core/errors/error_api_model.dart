import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../managers/BuildType/build_type.dart';
import 'error_api_helper.dart';
import 'locale_dio_exceptions.dart';

class ErrorApiModel {
  final bool isMessageLocalizationKey;
  final String message;
  final int code;
  final Map<String, dynamic>? data;

  const ErrorApiModel({
    required this.isMessageLocalizationKey,
    required this.message,
    required this.code,
    this.data,
  });

  const factory ErrorApiModel.empty() = ErrorApiModel._empty;

  const ErrorApiModel._empty()
    : isMessageLocalizationKey = false,
      message = '',
      code = 0,
      data = null;

  factory ErrorApiModel.fromDioError(DioException dioError) {
    late int codeError;
    late Map<String, dynamic>? data;
    switch (dioError.type) {
      case DioExceptionType.cancel:
        codeError = 1001;
        break;
      case DioExceptionType.connectionTimeout:
        codeError = 1002;
        break;
      case DioExceptionType.receiveTimeout:
        codeError = 1003;
        break;
      /*case DioExceptionType.badResponse:
        if (dioError.response?.statusCode == 400) {
          codeError = 400;
          return ErrorApiModel.fromResponse(dioError);
        }
        // use code from 1004 - 1010
        data = dioError.response?.data is String
            ? null
            : dioError.response?.data;
        codeError = ErrorApiHelper.handleResponseErrorCode(
          dioError.response?.statusCode,
        );

        break;*/
      case DioExceptionType.badResponse:
        if (dioError.response?.data != null && dioError.response?.data is Map) {
          return ErrorApiModel.fromResponse(dioError);
        }
        data = dioError.response?.data is String
            ? null
            : dioError.response?.data;

        // Fallback if there is no body
        codeError = ErrorApiHelper.handleResponseErrorCode(
          dioError.response?.statusCode,
        );
        break;
      case DioExceptionType.sendTimeout:
        codeError = 1011;
        break;
      case DioExceptionType.badCertificate:
        codeError = 1013;
        break;
      case DioExceptionType.connectionError:
        codeError = 1016;
        break;
      case DioExceptionType.unknown:
        if (dioError.message?.contains("SocketException") ?? false) {
          codeError = 1012;
          break;
        }
        codeError = 1014;
        break;
    }

    return ErrorApiModel(
      code: codeError,
      isMessageLocalizationKey: true,
      message: LocaleDioExceptions.getLocaleMessage(codeError),
      data: data,
    );
  }

  factory ErrorApiModel.identifyError({required dynamic error}) {
    ErrorApiModel errorApiModel;
    if (error is DioException) {
      debugPrint("error --$error");
      errorApiModel = ErrorApiModel.fromDioError(error);
    } else if (error is TypeError && isDebugMode()) {
      String? stackTrace = "";
      stackTrace = error.stackTrace.toString();
      errorApiModel = ErrorApiModel(
        code: 1015,
        message: ErrorApiHelper.formErrorMessage(error.toString(), stackTrace),
        isMessageLocalizationKey: false,
      );
    } else {
      errorApiModel = ErrorApiModel(
        code: 1014,
        message: LocaleDioExceptions.getLocaleMessage(1014),
        isMessageLocalizationKey: true,
        data: error,
      );
    }
    return errorApiModel;
  }

  // factory ErrorApiModel.fromLoginJson(DioException error) {
  //   Map<String, dynamic> extractedData =
  //       error.response?.data as Map<String, dynamic>;
  //   return LoginFailResponse.fromJson(extractedData);
  // }

  factory ErrorApiModel.fromResponse(
    DioException error, {
    BuildContext? context,
  }) {
    try {
      Map<String, dynamic> extractedData =
          error.response?.data as Map<String, dynamic>;
      return ErrorApiModel(
        code: error.response?.statusCode ?? 1007,
        message: extractedData["message"] ?? "NO MESSAGE",
        isMessageLocalizationKey: false,
        data: extractedData,
      );
    } catch (e) {
      debugPrint("${error.response?.data}");
      return ErrorApiModel(
        code: error.response?.statusCode ?? 1007,
        message: "Oops, something went wrong. Please try again later",
        isMessageLocalizationKey: false,
      );
    }
  }

  factory ErrorApiModel.fromJson(Map<String, dynamic> json) => ErrorApiModel(
    code: json["code"],
    message: json["message"],
    isMessageLocalizationKey: false,
    data: json,
  );

  // factory ErrorApiModel.fromDetailsModel(DetailsModel detailsModel,
  //         {BuildContext? context}) =>
  //     ErrorApiModel(
  //         code: detailsModel.statusCode ?? 0,
  //         message: detailsModel.message ?? "NO MESSAGE",
  //         isMessageLocalizationKey: false);
}
