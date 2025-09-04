import 'package:dio/dio.dart';

// currency_api_service.dart
import 'package:dio/dio.dart';

class CurrencyApiService {
  final Dio dio;
  final String accessKey = const String.fromEnvironment("ACCESS_KEY");

  CurrencyApiService(this.dio);

  Future<double> convert({
    required String from,
    required String to,
    required double amount,
  }) async {
    final response = await dio.get(
      "/convert",
      queryParameters: {
        "from": from,
        "to": to,
        "amount": amount,
        "access_key": accessKey,
      },
    );

    if (response.statusCode == 200) {
      return response.data["result"][to] * 1.0;
    } else {
      throw Exception("Conversion failed");
    }
  }
}


