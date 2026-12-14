import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/core/base_use_case/base_use_case.dart';
import 'package:shop_app/features/favorite/domain/entities/favorite.dart';
import 'package:shop_app/features/favorite/domain/usecases/get_favorite_use_case.dart';
import 'package:shop_app/features/home_data/domain/usecases/add_or_remove_favorite_use_case.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState>
{
  FavoriteCubit(this.getFavoriteUseCase ,this.addOrRemoveFavoriteUseCase ) : super(FavoriteInitial());

  static FavoriteCubit get(BuildContext context) => BlocProvider.of(context);

  GetFavoriteUseCase getFavoriteUseCase;
  List<Favorite> favorite = [];
  FutureOr<void> getFavorite() async
  {
    emit(GetFavoriteLoadingState());
    final result = await getFavoriteUseCase(const NoParameters());

    result.fold((l) {
      emit(GetFavoriteErrorState(l.message));
    }, (r) {
      favorite = r;
      emit(GetFavoriteSuccessState(r));
    });
  }



  AddOrRemoveFavoriteUseCase addOrRemoveFavoriteUseCase;
  FutureOr<void> removeItemFromFavorite({
    required int id,
  }) async
  {
    emit(RemoveFavoriteLoadingState());
    final result =
    await addOrRemoveFavoriteUseCase(AddOrRemoveFavoriteParameters(id: id));
    result.fold((l) {
      emit(RemoveFavoriteErrorState(l.message));
    }, (r) {
      getFavorite();
      emit(RemoveFavoriteSuccessState());
    });
  }


}