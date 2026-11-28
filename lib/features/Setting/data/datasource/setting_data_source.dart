import 'package:shop_app/core/network/dio_client.dart';
import 'package:shop_app/core/error/exception.dart';
import 'package:shop_app/core/network/api_constant.dart';
import 'package:shop_app/core/network/error_message_model.dart';
import 'package:shop_app/features/Setting/data/model/add_complaint_model.dart';
import 'package:shop_app/features/Setting/data/model/cansel_order_model.dart';
import 'package:shop_app/features/Setting/data/model/get_order_model.dart';
import 'package:shop_app/features/Setting/data/model/log_out_model.dart';
import 'package:shop_app/features/Setting/data/model/notification_model.dart';
import 'package:shop_app/features/Setting/data/model/profile_model.dart';
import 'package:shop_app/features/Setting/domain/usecases/add_complaint_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/cansel_order_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/notification_use_case.dart';

import 'package:shop_app/features/Setting/domain/usecases/update_profile_use_case.dart';

abstract class SettingBaseRemoteDataSource
{
  Future<ProfileModel> getProfileData();
  Future<ProfileModel> updateProfile(UpdateProfileParameters parameters);
  Future<List<NotificationModel>> getNotificationData(NotificationDataParameters parameters);
  Future<List<GetOrderModel>> getOrder();
  Future<LogOutModel> logOut();
  Future<CanselOrderModel> canselOrder(CanselOrderParameters parameter);
  Future<AddComplaintModel> addComplaint(AddComplaintParameters parameter);

}

class SettingRemoteDataSource extends SettingBaseRemoteDataSource
{
  @override
  Future<ProfileModel> getProfileData() async
  {
    final response = await DioClient.api.get(ApiConstant.getDataProfile);
    if(response.data['status'] == true)
    {
      return ProfileModel.fromJson(response.data['data']);
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<ProfileModel> updateProfile(UpdateProfileParameters parameters) async
  {
    final response = await DioClient.api.put(ApiConstant.updateProfile, data:
    {
      'name': parameters.name,
      'email': parameters.email,
      'phone': parameters.phone,
    });
    if(response.data['status'] == true)
    {
      return ProfileModel.fromJson(response.data['data']);
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<List<NotificationModel>> getNotificationData(NotificationDataParameters parameters) async
  {
    final response = await DioClient.api.get(ApiConstant.getNotifications);

    if(response.data['status'] == true)
    {
      return List<NotificationModel>.from((response.data['data']['data'] as List).map((e) => NotificationModel.fromJson(e)));
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<List<GetOrderModel>> getOrder() async
  {
    final response = await DioClient.api.get(ApiConstant.getOrder);

    if(response.data['status'] == true)
    {
      return List<GetOrderModel>.from((response.data['data']['data'] as List).map((e) => GetOrderModel.fromJson(e)));
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<LogOutModel> logOut() async
  {
    final response = await DioClient.api.post(ApiConstant.logOut , data:
    {
      'fcm_token':'SomeFcmToken',
    });

    if(response.data['status'])
    {
      return LogOutModel.fromJson(response.data['data']);
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }

  }

  @override
  Future<CanselOrderModel> canselOrder(CanselOrderParameters parameter) async
  {
    final response = await DioClient.api.get(ApiConstant.canselOrder(parameter.orderId));
    if(response.data['status'])
    {
      return CanselOrderModel.fromJson(response.data['data']);
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<AddComplaintModel> addComplaint(AddComplaintParameters parameter)async
  {
    // Send the logged-in user's own details instead of fixed placeholder values.
    final profile = await getProfileData();
    final response = await DioClient.api.post(ApiConstant.addComplaint , data:
    {
      'name': profile.name,
      'phone': profile.phone,
      'email': profile.email,
      'message': parameter.message,
    });

    if(response.data['status'])
    {
      return AddComplaintModel.fromJson(response.data['data']);
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

}