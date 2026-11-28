import 'package:shop_app/features/google_map/domain/entities/place_details_google_maps.dart';
import 'package:shop_app/features/google_map/domain/entities/search_maps.dart';
import 'package:shop_app/features/google_map/domain/usecases/place_details_google_maps.dart';
import 'package:shop_app/features/google_map/domain/usecases/search_google_maps_use_case.dart';

abstract class GoogleMapsBaseRepository
{
  Future<List<SearchMaps>> searchInGoogleMaps(SearchMapsParameters parameters);
  Future<PlaceDetailsGoogleMaps> getPlaceDetailsInGoogleMaps(PlaceDetailsParameters parameters);
}