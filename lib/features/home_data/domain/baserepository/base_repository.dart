import 'package:dartz/dartz.dart';
import 'package:shop_app/core/error/failure.dart';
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

abstract class HomeBaseRepository
{
  Future<Either<Failure , List<Product>>> homeProduct();
  Future<Either<Failure , List<BannerData>>> homeBanner();
  Future<Either<Failure , List<Categories>>> categoriesType();
  Future<Either<Failure,AddFavorite>> addOrRemoveFavorite(AddOrRemoveFavoriteParameters parameters);
  Future<Either<Failure,AddToCart>> addOrRemoveCart(AddOrRemoveCartParameters parameters);
  Future<Either<Failure,List<Search>>> searchAboutProduct(SearchParameters parameters);
  Future<Either<Failure,ProductDetails>> getProductDetails(ProductDetailsParameters parameters);
  Future<Either<Failure,List<Product>>> getCategoriesDetails(CategoriesDetailsParameters parameters);

}