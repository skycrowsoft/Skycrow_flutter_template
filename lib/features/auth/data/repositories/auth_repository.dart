import 'package:dartz/dartz.dart';

import '../../../../core/errors/error_api_model.dart';
import '../models/login_res.dart';
import '../models/register_req.dart';
import '../models/register_res.dart';

abstract class AuthRepository {
  Future<Either<ErrorApiModel, LoginRes>> login(phone, password);

  Future<Either<ErrorApiModel, RegisterRes>> customerRegister(
    RegisterReq customerRegisterReq,
  );
}
