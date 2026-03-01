import 'package:dartz/dartz.dart';

import '../../enums/dio_enums.dart';
import '../../errors/error_api_model.dart';

abstract class BaseApiService {
  Future<Either<ErrorApiModel, T>> post<T>({
    required String url,
    required DioType dioType,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParams,
    required T Function(dynamic) fromJson,
    List<int>? validStatusCodes,
  });

  Future<Either<ErrorApiModel, T>> get<T>({
    required String url,
    required DioType dioType,
    Map<String, dynamic>? data,
    required T Function(dynamic) fromJson,
    List<int>? validStatusCodes,
  });
  Future<Either<ErrorApiModel, T>> delete<T>({
    required String url,
    required DioType dioType,
    Map<String, dynamic>? data,
    required T Function(dynamic) fromJson,
    List<int>? validStatusCodes,
  });

  Future<Either<ErrorApiModel, T>> put<T>({
    required String url,
    required DioType dioType,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParams,
    required T Function(dynamic) fromJson,
    List<int>? validStatusCodes,
  });
}
