import 'package:dartz/dartz.dart';
import 'package:shop_app/core/error/failure.dart';
import 'package:shop_app/features/cart/domain/entities/add_order.dart';
import 'package:shop_app/features/cart/domain/entities/cart.dart';
import 'package:shop_app/features/cart/domain/entities/update_cart.dart';
import 'package:shop_app/features/cart/domain/usecases/update_cart.dart';

abstract class CartBaseRepository
{
  Future<Either<Failure,Cart>> getCart();
  Future<Either<Failure , AddOrder>> addOrder();
  Future<Either<Failure , UpdateCart>> updateCart(UpdateCartParameters parameters);
}
