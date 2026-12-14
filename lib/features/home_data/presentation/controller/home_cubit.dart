import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/core/base_use_case/base_use_case.dart';
import 'package:shop_app/features/Setting/presentation/screens/setting_screen.dart';
import 'package:shop_app/features/cart/presentation/screens/cart_screen.dart';
import 'package:shop_app/features/favorite/presentation/screens/favorite_screen.dart';
import 'package:shop_app/features/home_data/domain/entities/add_cart.dart';
import 'package:shop_app/features/home_data/domain/entities/add_favorite.dart';
import 'package:shop_app/features/home_data/domain/entities/banner.dart';
import 'package:shop_app/features/home_data/domain/entities/categories.dart';
import 'package:shop_app/features/home_data/domain/entities/product.dart';
import 'package:shop_app/features/home_data/domain/entities/product_details.dart';
import 'package:shop_app/features/home_data/domain/entities/search.dart';
import 'package:shop_app/features/home_data/domain/usecases/add_or_remove_cart_use_case.dart';
import 'package:shop_app/features/home_data/domain/usecases/add_or_remove_favorite_use_case.dart';
import 'package:shop_app/features/home_data/domain/usecases/banner_home.dart';
import 'package:shop_app/features/home_data/domain/usecases/categories_details_use_case.dart';
import 'package:shop_app/features/home_data/domain/usecases/categories_home.dart';
import 'package:shop_app/features/home_data/domain/usecases/product_detail_use_case.dart';
import 'package:shop_app/features/home_data/domain/usecases/product_home.dart';
import 'package:shop_app/features/home_data/domain/usecases/search_use_case.dart';
import 'package:shop_app/features/home_data/presentation/screens/home_screen.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(
      this.bannerUseCase,
      this.categoriesUseCase,
      this.productUseCase,
      this.addOrRemoveFavoriteUseCase,
      this.addOrRemoveCartUseCase,
      this.searchUseCase,
      this.productDetailsUseCase,
      this.categoriesDetailsUseCase,
      ) : super(HomeInitial());

  static HomeCubit get(BuildContext context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<Widget> screen = [
    const HomeScreen(),
    const FavoriteScreen(),
    CartScreen(openDialog: false,),
    const SettingScreen(),
  ];

  void changeBottom(int index)
  {
    currentIndex = index;
    emit(ChangeBottomNavState());
  }


  Map<int , bool> favorite = {};
  Map<int , bool> cart = {};


  BannerUseCase bannerUseCase;
  List<BannerData> bannerCubit = [];

  FutureOr<void> gerBannerData() async {
    emit(BannerLoadingState());
    final result = await bannerUseCase(const NoParameters());

    result.fold((l) => emit(BannerErrorState(l.message)), (r) {
      bannerCubit = r;
      emit(BannerSuccessState(r));
    });
  }

  CategoriesUseCase categoriesUseCase;
  List<Categories> categoriesCubit = [];

  FutureOr<void> getCategoriesData() async {
    emit(CategoriesLoadingState());

    final result = await categoriesUseCase(const NoParameters());

    result.fold((l) {
      emit(CategoriesErrorState(l.message));
    }, (r) {
      categoriesCubit = r;
      emit(CategoriesSuccessState(r));
    });
  }

  ProductUseCase productUseCase;
  List<Product> productCubit = [];

  FutureOr<void> getProductData() async {
    emit(ProductLoadingState());

    final result = await productUseCase(const NoParameters());

    result.fold((l) {
      emit(ProductErrorState(l.message));
    }, (r) {
      productCubit = r;
      r.forEach((element)
      {
        favorite.addAll(
            {
              element.id :  element.inFavorites,
            });

      });
      r.forEach((element)
      {
        cart.addAll(
            {
              element.id :  element.inCart,
            });

      });
      emit(ProductSuccessState(r));
    });
  }

  AddOrRemoveFavoriteUseCase addOrRemoveFavoriteUseCase;

  FutureOr<void> addItemToFavorite({
    required int id,

  }) async {
    emit(AddFavoriteLoadingState());
    favorite[id] =  !favorite[id]!;

    emit(ChangeFavoriteIconColorSuccessState());

    final result =
    await addOrRemoveFavoriteUseCase(AddOrRemoveFavoriteParameters(id: id));
    result.fold((l)
    {
      emit(AddFavoriteErrorState(l.message));
      favorite[id] =  !favorite[id]!;
    }, (r) {
      emit(AddFavoriteSuccessState(r));
    });
  }

  AddOrRemoveCartUseCase addOrRemoveCartUseCase;

  FutureOr<void> addItemToCart({
    required int id,
  }) async {
    emit(AddCartLoadingState());
    cart[id] =  !cart[id]!;

    emit(ChangeCartIconColorSuccessState());

    final result =
    await addOrRemoveCartUseCase(AddOrRemoveCartParameters(id: id));
    result.fold((l) {
      emit(AddCartErrorState(l.message));
      cart[id] =  !cart[id]!;
    }, (r) {
      getProductData();
      emit(AddCartSuccessState(r));
    });
  }

  SearchUseCase searchUseCase;
  List<Search> search = [];

  FutureOr<void> searchAboutItem({required String text}) async {
    emit(SearchLoadingState());
    final result = await searchUseCase(SearchParameters(text: text));
    result.fold((l) {
      emit(SearchErrorState(l.message));
    }, (r) {
      search = r;
      r.forEach((element)
      {
        favorite.addAll(
            {
              element.id :  element.inFavorites,
            });

      });
      r.forEach((element)
      {
        cart.addAll(
            {
              element.id :  element.inCart,
            });

      });
      emit(SearchSuccessState(r));
    });
  }

  ProductDetailsUseCase productDetailsUseCase;
  ProductDetails productDetails = const ProductDetails(
    id: 1,
    price: 1,
    oldPrice: 1,
    discount: 1,
    name: '',
    description: '',
    inFavorites: false,
    inCart: false,
    images: [],
  );

  FutureOr<void> getProductDetails({
    required int productId,
  }) async {
    emit(ProductDetailsLoadingState());
    final result = await productDetailsUseCase(
        ProductDetailsParameters(productId: productId));

    result.fold((l) {
      emit(ProductDetailsErrorState(l.message));
    }, (r) {
      productDetails = r;
      emit(ProductDetailsSuccessState(r));
    });
  }

  CategoriesDetailsUseCase categoriesDetailsUseCase;
  List<Product> categoriesDetails = [];

  FutureOr<void> getCategoriesDetails({
    required int categoriesId,
  }) async {
    emit(CategoriesDetailsLoadingState());
    final result = await categoriesDetailsUseCase(
        CategoriesDetailsParameters(categoriesId: categoriesId));

    result.fold((l)
    {
      emit(CategoriesDetailsErrorState(l.message));
    }, (r)
    {
      categoriesDetails = r;
      r.forEach((element)
      {
        favorite.addAll(
            {
              element.id :  element.inFavorites,
            });

      });
      r.forEach((element)
      {
        cart.addAll(
            {
              element.id :  element.inCart,
            });

      });
      emit(CategoriesDetailsSuccessState(r));
    });
  }
}