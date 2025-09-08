import '../../domain/entities/place_details.dart';

class PlaceInfoModel extends PostalInfo {
  PlaceInfoModel({
    required super.postCode,
    required super.country,
    required super.countryAbbreviation,
    required super.places,
  });

  factory PlaceInfoModel.fromJson(Map<String, dynamic> json) {
    return PlaceInfoModel(
      postCode: json['post code'],
      country: json['country'],
      countryAbbreviation: json['country abbreviation'],
      places: (json['places'] as List)
          .map(
            (p) => Place(
              placeName: p['place name'],
              longitude: p['longitude'],
              state: p['state'],
              stateAbbreviation: p['state abbreviation'],
              latitude: p['latitude'],
            ),
          )
          .toList(),
    );
  }
}
