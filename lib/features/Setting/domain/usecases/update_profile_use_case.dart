import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:shop_app/core/base_use_case/base_use_case.dart';
import 'package:shop_app/core/error/failure.dart';
import 'package:shop_app/features/Setting/domain/baserepository/setting_base_repository.dart';
import 'package:shop_app/features/Setting/domain/entities/profile.dart';

class UpdateProfileUseCase extends BaseUseCase<ProfileData, UpdateProfileParameters> {
  final SettingBaseRepository settingBaseRepository;

  UpdateProfileUseCase(this.settingBaseRepository);

  @override
  Future<Either<Failure, ProfileData>> call(UpdateProfileParameters parameters) async {
    return await settingBaseRepository.updateProfile(parameters);
  }
}

class UpdateProfileParameters extends Equatable {
  final String name;
  final String email;
  final String phone;

  const UpdateProfileParameters({required this.name, required this.email, required this.phone});

  @override
  List<Object?> get props => [name, email, phone];
}
