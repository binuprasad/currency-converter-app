import 'currency_api_client.dart';

import 'package:dio/dio.dart';

// currency_repository.dart

class CurrencyRepository {
  final CurrencyApiService api;

  CurrencyRepository(this.api);

  Future<double> convert({
    required String from,
    required String to,
    required double amount,
  }) {
    return api.convert(from: from, to: to, amount: amount);
  }
}

