import 'package:shop_app/core/network/dio_client.dart';
import 'package:shop_app/core/network/api_constant.dart';
import 'package:shop_app/features/google_map/data/model/place_details_model.dart';
import 'package:shop_app/features/google_map/data/model/search_maps_model.dart';
import 'package:shop_app/features/google_map/domain/usescase/place_details_google_maps.dart';
import 'package:shop_app/features/google_map/domain/usescase/search_google_maps_use_case.dart';

abstract class GoogleMapBaseRemoteDataSource
{
  Future<List<SearchMapsModel>> searchInGoogleMaps(SearchMapsParameters parameters);
  Future<PlaceDetailsModel> getPlaceDetailsInGoogleMaps(PlaceDetailsParameters parameters);
}

class GoogleMapRemoteDataSource extends GoogleMapBaseRemoteDataSource
{
  @override
  Future<List<SearchMapsModel>> searchInGoogleMaps(SearchMapsParameters parameters)async
  {

    final response = await DioClient.external.get(ApiConstant.searchInGoogleMaps , queryParameters:
    {
      'input': parameters.place,
      'types':'address',
      'components':'country:eg',
      'key': ApiConstant.apiKeyGoogleMaps,
      'sessiontoken':parameters.sessionToken,
    });


    if(response.statusCode == 200)
    {
      return List<SearchMapsModel>.from((response.data["predictions"]as List).map((e) => SearchMapsModel.fromJson(e)));
    }else
    {
      return [];
    }


  }

  @override
  Future<PlaceDetailsModel> getPlaceDetailsInGoogleMaps(PlaceDetailsParameters parameters) async
  {

    final response = await DioClient.external.get(ApiConstant.placeDetailsInGoogleMaps , queryParameters:
    {
      'place_id': parameters.placeId,
      'fields':'geometry',
      'key': ApiConstant.apiKeyGoogleMaps,
      'sessiontoken':parameters.sessionToken,
    });


    if(response.statusCode == 200)
    {
      return PlaceDetailsModel.fromJson(response.data['result']['geometry']['location']);
    }else
    {
      throw Exception('place location error');
    }


  }

}