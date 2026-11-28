import 'package:dartz/dartz.dart';
import 'package:shop_app/core/error/exception.dart';
import 'package:shop_app/core/error/failure.dart';
import 'package:shop_app/features/home_data/data/datasource/home_remote_data_source.dart';
import 'package:shop_app/features/home_data/domain/baserepository/base_repository.dart';
import 'package:shop_app/features/home_data/domain/entities/add_cart.dart';
import 'package:shop_app/features/home_data/domain/entities/add_favorite.dart';
import 'package:shop_app/features/home_data/domain/entities/banner.dart';
import 'package:shop_app/features/home_data/domain/entities/categories.dart';
import 'package:shop_app/features/home_data/domain/entities/product.dart';
import 'package:shop_app/features/home_data/domain/entities/product_details.dart';
import 'package:shop_app/features/home_data/domain/entities/search.dart';
import 'package:shop_app/features/home_data/domain/usecases/add_or_remove_cart_use_case.dart';
import 'package:shop_app/features/home_data/domain/usecases/add_or_remove_favorite_use_case.dart';
import 'package:shop_app/features/home_data/domain/usecases/categories_details_use_case.dart';
import 'package:shop_app/features/home_data/domain/usecases/product_detail_use_case.dart';
import 'package:shop_app/features/home_data/domain/usecases/search_use_case.dart';

class HomeRepository extends HomeBaseRepository
{
  final BaseHomeRemoteDataSource homeRemoteDataSource;

  HomeRepository(this.homeRemoteDataSource);
  @override
  Future<Either<Failure, List<Categories>>> categoriesType() async
  {

    try
    {
      final result = await homeRemoteDataSource.getCategoriesData();
      return Right(result);
    }on ServerException catch (failure)
    {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }

  }

  @override
  Future<Either<Failure, List<BannerData>>> homeBanner() async
  {
    try
    {
      final result = await  homeRemoteDataSource.getBannerData();
      return Right(result);
    }on ServerException catch (failure)
    {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> homeProduct() async
  {

    try
    {
      final result = await homeRemoteDataSource.getProductData();
      return Right(result);
    }on ServerException catch (failure)
    {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, AddFavorite>> addOrRemoveFavorite(AddOrRemoveFavoriteParameters parameters) async
  {

    try
    {
      final result = await homeRemoteDataSource.addFavoriteItem(parameters);
      return Right(result);
    }on ServerException catch (failure)
    {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, AddToCart>> addOrRemoveCart(AddOrRemoveCartParameters parameters) async
  {

    try
    {
      final result = await homeRemoteDataSource.addCartItem(parameters);
      return Right(result);
    }on ServerException catch (failure)
    {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<Search>>> searchAboutProduct(SearchParameters parameters)async
  {

    try
    {
      final result = await homeRemoteDataSource.searchAboutItem(parameters);
      return Right(result);
    }on ServerException catch (failure)
    {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, ProductDetails>> getProductDetails(ProductDetailsParameters parameters) async
  {

    try
    {
      final result = await homeRemoteDataSource.getProductDetails(parameters);
      return Right(result);
    }on ServerException catch (failure)
    {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getCategoriesDetails(CategoriesDetailsParameters parameters)async
  {

    try
    {
      final result = await homeRemoteDataSource.getCategoriesDetails(parameters);
      return Right(result);
    }on ServerException catch (failure)
    {
      return Left(ServerFailure(failure.errorMessageModel.message));
    }
  }

}