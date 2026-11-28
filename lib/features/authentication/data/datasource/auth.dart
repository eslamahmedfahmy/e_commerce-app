import 'dart:developer';


import 'package:shop_app/core/network/dio_client.dart';
import 'package:shop_app/core/error/exception.dart';
import 'package:shop_app/core/network/api_constant.dart';
import 'package:shop_app/core/network/error_message_model.dart';
import 'package:shop_app/features/authentication/data/model/auth_model.dart';
import 'package:shop_app/features/authentication/domain/usecase/sign_in.dart';
import 'package:shop_app/features/authentication/domain/usecase/sign_up.dart';

abstract class AuthBaseRemoteDataSource
{
  Future<AuthModel> signIn(SignInParameters parameters);

  Future<AuthModel> signUp(SignUpParameters parameters);
}

class AuthRemoteDataSource extends AuthBaseRemoteDataSource {
  @override
  Future<AuthModel> signIn(SignInParameters parameters) async {
    final response = await DioClient.api.post(ApiConstant.signIn, data: parameters.data);
    if (response.data['status'] == true)
    {
      log(response.toString());
      return AuthModel.fromJson(response.data);
    } else {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(response.data),
      );
    }
  }

  @override
  Future<AuthModel> signUp(SignUpParameters parameters) async {
    final response = await DioClient.api.post(ApiConstant.signUp, data: parameters.data);

    if (response.data['status'] == true) {
      log(response.toString());
      return AuthModel.fromJson(response.data);
    } else
    {
      throw ServerException(
        errorMessageModel: ErrorMessageModel.fromJson(
          response.data,
        ),
      );
    }
  }
}