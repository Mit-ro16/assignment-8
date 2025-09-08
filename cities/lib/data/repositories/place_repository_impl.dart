import '../../domain/entities/place_details.dart';
import '../../domain/repositories/place_repository.dart';
import '../datasources/remote_data_source/postal_datasource.dart';

class PlaceRepositoryImpl implements PlaceRepository {
  final PostalRemoteDataSource remoteDataSource;

  PlaceRepositoryImpl(this.remoteDataSource);

  @override
  Future<PostalInfo> getPostalInfo(String country, String postalCode) async {
    return await remoteDataSource.getPostalInfo(country, postalCode);
  }
}
