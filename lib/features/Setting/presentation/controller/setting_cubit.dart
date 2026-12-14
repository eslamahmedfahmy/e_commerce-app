import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/core/base_use_case/base_use_case.dart';
import 'package:shop_app/features/Setting/domain/entities/add_complaint.dart';
import 'package:shop_app/features/Setting/domain/entities/cansel_order.dart';
import 'package:shop_app/features/Setting/domain/entities/ger_order.dart';
import 'package:shop_app/features/Setting/domain/entities/logout.dart';
import 'package:shop_app/features/Setting/domain/entities/notifications.dart';
import 'package:shop_app/features/Setting/domain/entities/profile.dart';
import 'package:shop_app/features/Setting/domain/usecases/add_complaint_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/cansel_order_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/get_order_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/log_out_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/notification_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/profile_use_case.dart';
import 'package:shop_app/features/Setting/domain/usecases/update_profile_use_case.dart';

part 'setting_state.dart';

class SettingCubit extends Cubit<SettingState> {
  SettingCubit(
      this.profileUseCase,
      this.notificationUseCase,
      this.getOrderUseCase,
      this.logoutUseCase,
      this.canselOrderUseCase,
      this.addComplaintUseCase,
      this.updateProfileUseCase,
      ) : super(SettingInitial());

  static SettingCubit get(BuildContext context) => BlocProvider.of(context);

  ProfileUseCase profileUseCase;
  ProfileData getProfile = const ProfileData(
      id: 1, name: '', email: '', phone: '', image: '', token: '');

  FutureOr<void> getProfileData() async {
    emit(GetProfileLoadingState());
    final result = await profileUseCase(const NoParameters());

    result.fold((l) {
      emit(GetProfileErrorState(l.message));
    }, (r) {
      getProfile = r;
      emit(GetProfileSuccessState(r));
    });
  }

  UpdateProfileUseCase updateProfileUseCase;

  FutureOr<void> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    emit(UpdateProfileLoadingState());
    final result = await updateProfileUseCase(
        UpdateProfileParameters(name: name, email: email, phone: phone));

    result.fold((l) {
      emit(UpdateProfileErrorState(l.message));
    }, (r) {
      getProfile = r;
      emit(UpdateProfileSuccessState(r));
    });
  }

  NotificationUseCase notificationUseCase;
  List<Notifications> notifications = [];

  FutureOr<void> getNotificationData({
    required String token,
  }) async {
    emit(GetNotificationsLoadingState());
    final result = await notificationUseCase(NotificationDataParameters(token));

    result.fold((l) {
      emit(GetNotificationsErrorState(l.message));
    }, (r) {
      notifications = r;
      emit(GetNotificationsSuccessState(r));
    });
  }

  GetOrderUseCase getOrderUseCase;
  List<GetOrder> orders = [];

  FutureOr<void> getOrders() async {
    emit(GetOrderLoadingState());
    final result = await getOrderUseCase(const NoParameters());

    result.fold((l) {
      emit(GetOrderErrorState(l.message));
    }, (r) {
      orders = r;
      emit(GetOrderSuccessState(r));
    });
  }

  LogoutUseCase logoutUseCase;

  FutureOr<void> logOut() async {
    emit(LogOutLoadingState());
    final result = await logoutUseCase(const NoParameters());

    result.fold((l) {
      emit(LogOutErrorState(l.message));
    }, (r) {
      emit(LogOutSuccessState(r));
    });
  }

  CanselOrderUseCase canselOrderUseCase;

  FutureOr<void> canselOrder({
    required int orderId,
  }) async {
    emit(CanselOrderLoadingState());
    final result =
    await canselOrderUseCase(CanselOrderParameters(orderId: orderId));

    result.fold((l) {
      emit(CanselOrderErrorState(l.message));
    }, (r) {
      getOrders();
      emit(CanselOrderSuccessState(r));
    });
  }

  AddComplaintUseCase addComplaintUseCase;

  FutureOr<void> addComplaint({
    required String message,
  }) async {
    emit(AddComplaintLoadingState());
    final result =
    await addComplaintUseCase(AddComplaintParameters(message: message));

    result.fold((l) {
      emit(AddComplaintErrorState(l.message));
    }, (r) {
      emit(AddComplaintSuccessState(r));
    });
  }
}