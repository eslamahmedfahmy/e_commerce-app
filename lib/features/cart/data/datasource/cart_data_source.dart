import 'package:shop_app/core/network/dio_client.dart';
import 'package:shop_app/core/error/exception.dart';
import 'package:shop_app/core/network/api_constant.dart';
import 'package:shop_app/core/network/error_message_model.dart';
import 'package:shop_app/features/cart/data/model/add_order_model.dart';
import 'package:shop_app/features/cart/data/model/cart_model.dart';
import 'package:shop_app/features/cart/data/model/update_cart_model.dart';
import 'package:shop_app/features/cart/domain/usecases/update_cart.dart';

abstract class CartBaseRemoteDataSource
{
  Future<GetCartModel> getCartItem();
  Future<AddOrderModel> addOrder();
  Future<UpdateCartModel> updateCart(UpdateCartParameters parameters);
}

class CartRemoteDataSource extends CartBaseRemoteDataSource
{
  @override
  Future<GetCartModel> getCartItem() async
  {
    final response = await DioClient.api.get(ApiConstant.getCart);

    if(response.data['status'])
    {
      return GetCartModel.fromJson(response.data['data']);
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<AddOrderModel> addOrder() async
  {
    final response = await DioClient.api.post(ApiConstant.addOrder , data:
    {
      'address_id': 35,
      'payment_method':1,
      'use_points':false,
    });

    if(response.data['status'])
    {
      return AddOrderModel.fromJson(response.data['data']);
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<UpdateCartModel> updateCart(UpdateCartParameters parameters) async
  {
    final response = await DioClient.api.put(ApiConstant.updateCart(parameters.productId) , data:
    {
      'quantity': parameters.quantity,

    });

    if(response.data['status'])
    {
      return UpdateCartModel.fromJson(response.data['data']['cart']);
    }else
    {
      throw ServerException(errorMessageModel: ErrorMessageModel.fromJson(response.data));
    }
  }


}