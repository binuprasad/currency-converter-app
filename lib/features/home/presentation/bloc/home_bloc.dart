import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/currency_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class CurrencyBloc extends Bloc<CurrencyEvent, CurrencyState> {
  final CurrencyRepository repo;
  final List<String> _recentPairs = [];

  String? _from;
  String? _to;
  double? _amount;

  CurrencyBloc(this.repo) : super(CurrencyInitial()) {
    on<ConvertCurrency>(_onConvert);
    on<LoadRecentPairs>(_onLoadRecentPairs);
    on<SelectFromCurrency>(_onSelectFrom);
    on<SelectToCurrency>(_onSelectTo);
    on<UpdateAmount>(_onUpdateAmount);
  }

  Future<void> _onConvert(
      ConvertCurrency event, Emitter<CurrencyState> emit) async {
    emit(CurrencyLoading());
    try {
      final result = await repo.convert(
        from: event.from,
        to: event.to,
        amount: event.amount,
      );

      final pair = "${event.from} → ${event.to}";
      if (!_recentPairs.contains(pair)) {
        _recentPairs.insert(0, pair);
      }
      if (_recentPairs.length > 5) {
        _recentPairs.removeLast();
      }

      _from = event.from;
      _to = event.to;
      _amount = event.amount;

      emit(CurrencyLoaded(
        from: event.from,
        to: event.to,
        amount: event.amount,
        result: result,
        recentPairs: List.from(_recentPairs),
        updatedAt: DateTime.now(),
      ));
    } catch (e) {
      emit(CurrencyError(e.toString()));
    }
  }

  void _onLoadRecentPairs(
      LoadRecentPairs event, Emitter<CurrencyState> emit) {
    emit(CurrencyLoaded(
      from: _from ?? "USD",
      to: _to ?? "INR",
      amount: _amount ?? 0,
      result: 0,
      recentPairs: List.from(_recentPairs),
      updatedAt: DateTime.now(),
    ));
  }

  void _onSelectFrom(
      SelectFromCurrency event, Emitter<CurrencyState> emit) {
    _from = event.code;
    emit(CurrencyLoaded(
      from: _from!,
      to: _to ?? "INR",
      amount: _amount ?? 0,
      result: 0,
      recentPairs: List.from(_recentPairs),
      updatedAt: DateTime.now(),
    ));
  }

  void _onSelectTo(SelectToCurrency event, Emitter<CurrencyState> emit) {
    _to = event.code;
    emit(CurrencyLoaded(
      from: _from ?? "USD",
      to: _to!,
      amount: _amount ?? 0,
      result: 0,
      recentPairs: List.from(_recentPairs),
      updatedAt: DateTime.now(),
    ));
  }

  void _onUpdateAmount(UpdateAmount event, Emitter<CurrencyState> emit) {
    _amount = event.amount;
    emit(CurrencyLoaded(
      from: _from ?? "USD",
      to: _to ?? "INR",
      amount: _amount!,
      result: 0,
      recentPairs: List.from(_recentPairs),
      updatedAt: DateTime.now(),
    ));
  }
}
