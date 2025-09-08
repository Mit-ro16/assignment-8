import '../entities/place_details.dart';

abstract class PlaceRepository {
  Future<PostalInfo> getPostalInfo(String country, String postalCode);
}
