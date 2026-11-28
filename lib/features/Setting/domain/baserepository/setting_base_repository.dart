import 'package:dartz/dartz.dart';
import 'package:shop_app/core/error/failure.dart';
import 'package:shop_app/features/Setting/domain/entities/add_complaint.dart';
import 'package:shop_app/features/Setting/domain/entities/cansel_order.dart';
import 'package:shop_app/features/Setting/domain/entities/ger_order.dart';
import 'package:shop_app/features/Setting/domain/entities/logout.dart';
import 'package:shop_app/features/Setting/domain/entities/notifications.dart';
import 'package:shop_app/features/Setting/domain/entities/profile.dart';
import 'package:shop_app/features/Setting/domain/usecases/add_complaint_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/cansel_order_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/notification_use_case.dart';

import 'package:shop_app/features/Setting/domain/usecases/update_profile_use_case.dart';

abstract class SettingBaseRepository
{
  Future<Either<Failure, ProfileData>> getProfileData();
  Future<Either<Failure, ProfileData>> updateProfile(UpdateProfileParameters parameters);
  Future<Either<Failure, List<Notifications>>> getNotificationData(NotificationDataParameters parameters);
  Future<Either<Failure , List<GetOrder>>> getOrder();
  Future<Either<Failure , LogOut>> logOut();
  Future<Either<Failure , CanselOrder>> canselOrder(CanselOrderParameters parameters);
  Future<Either<Failure , AddComplaint>> addComplaint(AddComplaintParameters parameters);

}
