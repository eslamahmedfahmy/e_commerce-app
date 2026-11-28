import 'package:dartz/dartz.dart';
import 'package:shop_app/core/error/failure.dart';
import 'package:shop_app/features/favorite/domain/entities/favorite.dart';

abstract class FavoriteBaseRepository
{
  Future<Either<Failure,List<Favorite>>> getFavorite();

}
