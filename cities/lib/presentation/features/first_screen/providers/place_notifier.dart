import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'package:cities/domain/entities/place_details.dart';
import 'package:cities/domain/usecases/fetch_place_details.dart';
import 'package:cities/data/repositories/place_repository_impl.dart';
import 'package:cities/data/datasources/remote_data_source/postal_datasource.dart';

final postalRemoteDataSourceProvider = Provider<PostalRemoteDataSource>((ref) {
  return PostalRemoteDataSourceImpl(http.Client());
});

final postalRepositoryProvider = Provider((ref) {
  return PlaceRepositoryImpl(ref.read(postalRemoteDataSourceProvider));
});

final getPostalInfoProvider = Provider<FetchPlaceDetails>((ref) {
  return FetchPlaceDetails(ref.read(postalRepositoryProvider));
});

final postalNotifierProvider =
    StateNotifierProvider<PostalNotifier, AsyncValue<PostalInfo>>(
      (ref) => PostalNotifier(ref.read(getPostalInfoProvider)),
    );

class PostalNotifier extends StateNotifier<AsyncValue<PostalInfo>> {
  final FetchPlaceDetails _fetchPlaceDetails;

  PostalNotifier(this._fetchPlaceDetails) : super(const AsyncValue.loading());

  Future<void> fetchPostalInfo(String country, String postalCode) async {
    state = const AsyncValue.loading();
    try {
      final result = await _fetchPlaceDetails.fetch(country, postalCode); 
      state = AsyncValue.data(result);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
