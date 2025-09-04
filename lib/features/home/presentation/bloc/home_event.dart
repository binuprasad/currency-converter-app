import 'package:equatable/equatable.dart';

abstract class CurrencyEvent extends Equatable {
  const CurrencyEvent();

  @override
  List<Object?> get props => [];
}

class ConvertCurrency extends CurrencyEvent {
  final String from;
  final String to;
  final double amount;

  const ConvertCurrency({
    required this.from,
    required this.to,
    required this.amount,
  });

  @override
  List<Object?> get props => [from, to, amount];
}

class LoadRecentPairs extends CurrencyEvent {
  const LoadRecentPairs();

  @override
  List<Object?> get props => [];
}

class SelectFromCurrency extends CurrencyEvent {
  final String code;

  const SelectFromCurrency(this.code);

  @override
  List<Object?> get props => [code];
}

class SelectToCurrency extends CurrencyEvent {
  final String code;

  const SelectToCurrency(this.code);

  @override
  List<Object?> get props => [code];
}

class UpdateAmount extends CurrencyEvent {
  final double amount;

  const UpdateAmount(this.amount);

  @override
  List<Object?> get props => [amount];
}
