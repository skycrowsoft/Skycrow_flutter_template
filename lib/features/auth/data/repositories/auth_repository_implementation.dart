
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/enums/dio_enums.dart';
import '../../../../core/errors/error_api_model.dart';
import '../../../../core/network/api_keys.dart';
import '../../../../core/mixins/git_it_mixins.dart';
import '../models/login_res.dart';
import '../models/register_req.dart';
import '../models/register_res.dart';
import '../repositories/auth_repository.dart';

class AuthRepositoryImplementation extends AuthRepository with GetItMixin {
  @override
  Future<Either<ErrorApiModel, LoginRes>> login(phone, password) async {
    return await dioApiService.post<LoginRes>(
      url: ApiKeys.login,
      data: {'phone': phone, 'password': password},
      dioType: DioType.unauthorized,
      fromJson: (data) {
        return LoginRes.fromJson(data);
      },
    );
  }

  @override
  Future<Either<ErrorApiModel, RegisterRes>> customerRegister(
    RegisterReq customerRegisterReq,
  ) async {
    final data = customerRegisterReq.toJson();
    final formData = FormData.fromMap({
      ...data,
      if (customerRegisterReq.imageRegistration != null)
        "image_registration": await MultipartFile.fromFile(
          customerRegisterReq.imageRegistration!.path,
        ),
    });
    return await dioApiService.post<RegisterRes>(
      url: ApiKeys.register,
      data: formData,
      dioType: DioType.unauthorized,
      fromJson: (data) {
        return RegisterRes.fromJson(data);
      },
    );
  }
}
