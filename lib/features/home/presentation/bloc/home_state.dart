import 'package:equatable/equatable.dart';

abstract class CurrencyState extends Equatable {
  const CurrencyState();

  @override
  List<Object?> get props => [];
}

class CurrencyInitial extends CurrencyState {}

class CurrencyLoading extends CurrencyState {}

class CurrencyLoaded extends CurrencyState {
  final String from;
  final String to;
  final double amount;
  final double result;
  final List<String> recentPairs;
  final DateTime updatedAt;

  const CurrencyLoaded({
    required this.from,
    required this.to,
    required this.amount,
    required this.result,
    required this.recentPairs,
    required this.updatedAt,
  });

  @override
  List<Object?> get props =>
      [from, to, amount, result, recentPairs, updatedAt];
}

class CurrencyError extends CurrencyState {
  final String message;

  const CurrencyError(this.message);

  @override
  List<Object?> get props => [message];
}
