import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/place_info_model.dart';

abstract class PostalRemoteDataSource {
  Future<PlaceInfoModel> getPostalInfo(String country, String postalCode);
}

class PostalRemoteDataSourceImpl implements PostalRemoteDataSource {
  final http.Client client;
  PostalRemoteDataSourceImpl(this.client);

  @override
  Future<PlaceInfoModel> getPostalInfo(
    String country,
    String postalCode,
  ) async {
    final response = await client.get(
      Uri.parse('https://api.zippopotam.us/$country/$postalCode'),
    );

    if (response.statusCode == 200) {
      return PlaceInfoModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Error fetching postal info');
    }
  }
}
