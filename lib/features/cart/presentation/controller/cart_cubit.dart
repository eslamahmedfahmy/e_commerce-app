import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/core/base_use_case/base_use_case.dart';
import 'package:shop_app/features/cart/domain/entities/add_order.dart';
import 'package:shop_app/features/cart/domain/entities/cart.dart';
import 'package:shop_app/features/cart/domain/entities/update_cart.dart';
import 'package:shop_app/features/cart/domain/usecases/add_order.dart';
import 'package:shop_app/features/cart/domain/usecases/get_cart_use_case.dart';
import 'package:shop_app/features/cart/domain/usecases/update_cart.dart';
import 'package:shop_app/features/home_data/domain/usecases/add_or_remove_cart_use_case.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(
      this.getCartUseCase, this.addOrderUseCase, this.addOrRemoveCartUseCase,this.updateCartUseCase)
      : super(CartInitial());

  static CartCubit get(BuildContext context) => BlocProvider.of(context);

  int quantity = 1;

  void increaseQuantity() {
    if (quantity < 5) {
      quantity++;
    }
    emit(QuantityPlusState(quantity));
  }

  void decreaseQuantity() {
    if (quantity > 1) {
      quantity--;
    }
    emit(QuantityMinusState(quantity));
  }


  int val = 1;
  void changeRadioButtonValue(int value) {
    val = value;
    emit(
      ChangeRadioValSuccessState(),
    );
  }

  GetCartUseCase getCartUseCase;
  Cart cart = const Cart(subTotal: 1, total: 1, cartItems: []);

  FutureOr<void> getCartData() async {
    emit(GetCartLoadingState());
    final result = await getCartUseCase(const NoParameters());

    result.fold((l) {
      emit(GetCartErrorState(l.message));
    }, (r) {
      cart = r;
      emit(GetCartSuccessState(r));
    });
  }

  AddOrderUseCase addOrderUseCase;

  FutureOr<void> addOrder() async {
    emit(AddOrderLoadingState());
    final result = await addOrderUseCase(const NoParameters());
    result.fold((l) {
      emit(AddOrderErrorState(l.message));
    }, (r) {
      emit(AddOrderSuccessState(r));
    });
  }

  AddOrRemoveCartUseCase addOrRemoveCartUseCase;

  FutureOr<void> removeItemFromCart({
    required int id,
  }) async {
    emit(RemoveItemLoadingState());

    final result =
    await addOrRemoveCartUseCase(AddOrRemoveCartParameters(id: id));
    result.fold((l) {
      emit(RemoveItemErrorState(l.message));

    }, (r) {
      getCartData();
      emit(RemoveItemSuccessState());
    });
  }

  UpdateCartUseCase updateCartUseCase;
  UpdateCart updateCart = UpdateCart(quantity: 1);
  FutureOr<void> updateItemInCart({
    required int productId,
    required int quantity,
  }) async {
    final result = await updateCartUseCase(
        UpdateCartParameters(productId: productId, quantity: quantity));

    result.fold((l)
    {
      emit(UpdateCartErrorState(l.message));
    }, (r)
    {
      updateCart = r;
      getCartData();
      emit(UpdateCartSuccessState(r));
    });
  }
}