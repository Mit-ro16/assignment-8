import '../entities/place_details.dart';
import '../repositories/place_repository.dart';

class FetchPlaceDetails {
  final PlaceRepository repository;

  FetchPlaceDetails(this.repository);

  Future<PostalInfo> fetch(String country, String postalCode) {
    return repository.getPostalInfo(country, postalCode);
  }
}
