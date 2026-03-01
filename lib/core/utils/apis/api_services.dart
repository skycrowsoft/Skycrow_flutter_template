import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

import '../../enums/dio_enums.dart';
import '../../errors/error_api_model.dart';
import '../../network/dio_api_manager.dart';
import 'base_api_services.dart';

class DioApiService implements BaseApiService {
  final DioApiManager _dioApiManager;

  DioApiService(this._dioApiManager);

  Dio _getDio(DioType type) {
    switch (type) {
      case DioType.authorized:
        return _dioApiManager.dio;
      case DioType.unauthorized:
        return _dioApiManager.dioUnauthorized;
    }
  }

  @override
  Future<Either<ErrorApiModel, T>> get<T>({
    required String url,
    required DioType dioType,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? headers,
    required T Function(dynamic p1) fromJson,
    List<int>? validStatusCodes,
  }) async {
    try {
      final dio = _getDio(dioType);
      final response = await dio.get(
        Uri.encodeFull(url),
        data: data,
        queryParameters: queryParams,
        options: Options(headers: headers),
      );
      return right(fromJson(response.data));
    } catch (e) {
      debugPrint("$e");
      return left(ErrorApiModel.identifyError(error: e));
    }
  }

  @override
  Future<Either<ErrorApiModel, T>> delete<T>({
    required String url,
    required DioType dioType,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParams,
    required T Function(dynamic p1) fromJson,
    List<int>? validStatusCodes,
  }) async {
    try {
      final dio = _getDio(dioType);
      final response = await dio.delete(
        Uri.encodeFull(url),
        data: data,
        queryParameters: queryParams,
      );
      return right(fromJson(response.data));
    } catch (e) {
      debugPrint("$e");
      return left(ErrorApiModel.identifyError(error: e));
    }
  }

  @override
  Future<Either<ErrorApiModel, T>> post<T>({
    required String url,
    required DioType dioType,
    //Map<String, dynamic>? data,
    dynamic data,
    Map<String, dynamic>? queryParams,
    required T Function(dynamic p1) fromJson,
    List<int>? validStatusCodes,
  }) async {
    try {
      final dio = _getDio(dioType);
      final response = await dio.post(
        url,
        data: data,
        queryParameters: queryParams,
      );

      return right(fromJson(response.data));
    } catch (e) {
      log('===============jere');
      return left(ErrorApiModel.identifyError(error: e));
    }
  }

  @override
  Future<Either<ErrorApiModel, T>> put<T>({
    required String url,
    required DioType dioType,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParams,
    required T Function(dynamic p1) fromJson,
    List<int>? validStatusCodes,
  }) async {
    try {
      final dio = _getDio(dioType);
      final response = await dio.put(
        Uri.encodeFull(url),
        data: data,
        queryParameters: queryParams,
      );
      return right(fromJson(response.data));
    } catch (e) {
      return left(ErrorApiModel.identifyError(error: e));
    }
  }
}
