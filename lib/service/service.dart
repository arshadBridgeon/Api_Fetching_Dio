import 'package:dio/dio.dart';
import 'package:sample_api/controller/model.dart';

class CatFactService {
  Dio dio = Dio(); // public Dio instance

  Future<List<CatFact>> fetchCatFacts() async {
    try {
      // Make GET request using Dio
      Response response = await dio.get('https://catfact.ninja/facts');

      if (response.statusCode == 200) {
        // Dio automatically converts JSON string to Map
        final data = response.data['data']; // List of facts
        return (data as List).map((e) => CatFact.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load cat facts');
      }
    } on DioException catch (e) {
      // DioException provides more info than http
      throw Exception('Dio error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
