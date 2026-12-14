import 'package:shop_app/features/google_map/domain/entities/search_maps.dart';

class SearchMapsModel extends SearchMaps {
  const SearchMapsModel({required super.description, required super.placeId});

  factory SearchMapsModel.fromJson(Map<String, dynamic> json) =>
      SearchMapsModel(
        description: json['description'],
        placeId: json['place_id'],
      );
}