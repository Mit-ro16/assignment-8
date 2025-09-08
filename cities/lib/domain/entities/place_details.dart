class PostalInfo {
  final String country;
  final String postCode;
  final String countryAbbreviation;
  final List<Place> places;

  const PostalInfo({
    required this.country,
    required this.countryAbbreviation,
    required this.places,
    required this.postCode,
  });
}

class Place {
  final String placeName;
  final String longitude;
  final String state;
  final String stateAbbreviation;
  final String latitude;

  Place({
    required this.placeName,
    required this.longitude,
    required this.state,
    required this.stateAbbreviation,
    required this.latitude,
  });
}
