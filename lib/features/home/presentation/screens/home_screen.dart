import 'package:currency_rate_calculator/core/common_functions.dart';
import 'package:currency_rate_calculator/core/router.dart';
import 'package:currency_rate_calculator/features/home/presentation/bloc/home_bloc.dart';
import 'package:currency_rate_calculator/features/home/presentation/bloc/home_event.dart';
import 'package:currency_rate_calculator/features/home/presentation/bloc/home_state.dart'
    show CurrencyState, CurrencyLoading, CurrencyError, CurrencyLoaded;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:currency_picker/currency_picker.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _amountCtrl = TextEditingController();
  late AnimationController _bounceController;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      lowerBound: 0.95,
      upperBound: 1.0,
      value: 1.0,
    );

    context.read<CurrencyBloc>().add(const LoadRecentPairs());
  }

  void _onInvalidAmount() {
    _bounceController.reverse().then((_) => _bounceController.forward());
  }

  void _showCurrencyPicker(Function(Currency currency) onSelect) {
    showCurrencyPicker(
      context: context,
      showFlag: true,
      showCurrencyName: true,
      showCurrencyCode: true,
      onSelect: (currency) => onSelect(currency),
    );
  }

  Widget _buildCurrencyTile(String label, String? code, VoidCallback onTap) {
    final currency = code != null ? CurrencyService().findByCode(code) : null;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            if (currency != null) ...[
              Text(
                CommonFunctions.countryCodeToEmoji(
                  currency.code.substring(0, 2),
                ),
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  "${currency.code} - ${currency.name}",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ] else
              Text("Select $label", style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Currency Calculator"),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthBloc>().add(LogoutRequested());
              Navigator.pushReplacementNamed(context, AppRouter.login);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: BlocListener<CurrencyBloc, CurrencyState>(
            listener: (context, state) {
              if (state is CurrencyError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<CurrencyBloc, CurrencyState>(
                  buildWhen: (prev, curr) => curr is CurrencyLoaded,
                  builder: (context, state) {
                    final from = state is CurrencyLoaded ? state.from : null;
                    return _buildCurrencyTile(
                      "From",
                      from,
                      () => _showCurrencyPicker((currency) {
                        context.read<CurrencyBloc>().add(
                          SelectFromCurrency(currency.code),
                        );
                      }),
                    );
                  },
                ),
                const SizedBox(height: 10),

                BlocBuilder<CurrencyBloc, CurrencyState>(
                  buildWhen: (prev, curr) => curr is CurrencyLoaded,
                  builder: (context, state) {
                    final to = state is CurrencyLoaded ? state.to : null;
                    return _buildCurrencyTile(
                      "To",
                      to,
                      () => _showCurrencyPicker((currency) {
                        context.read<CurrencyBloc>().add(
                          SelectToCurrency(currency.code),
                        );
                      }),
                    );
                  },
                ),
                const SizedBox(height: 20),

                BlocBuilder<CurrencyBloc, CurrencyState>(
                  buildWhen: (prev, curr) => curr is CurrencyLoaded,
                  builder: (context, state) {
                    if (state is CurrencyLoaded &&
                        state.recentPairs.isNotEmpty) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Recent Pairs",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: state.recentPairs.map((pair) {
                              return ActionChip(
                                label: Text(pair),
                                onPressed: () {
                                  final codes = pair.split(" → ");
                                  if (codes.length == 2) {
                                    context.read<CurrencyBloc>().add(
                                      SelectFromCurrency(codes[0]),
                                    );
                                    context.read<CurrencyBloc>().add(
                                      SelectToCurrency(codes[1]),
                                    );
                                  }
                                },
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 20),
                        ],
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),

                ScaleTransition(
                  scale: _bounceController,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: BlocBuilder<CurrencyBloc, CurrencyState>(
                      buildWhen: (prev, curr) => curr is CurrencyLoaded,
                      builder: (context, state) {
                        if (state is CurrencyLoaded &&
                            _amountCtrl.text.isEmpty) {
                          if (state.amount > 0) {
                            _amountCtrl.text = state.amount.toString();
                          }
                        }
                        return TextFormField(
                          controller: _amountCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            hintText: "Enter Amount",
                            hintStyle: TextStyle(fontSize: 16),
                            border: OutlineInputBorder(),
                          ),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          onChanged: (val) {
                            final parsed = double.tryParse(val);
                            if (parsed != null) {
                              context.read<CurrencyBloc>().add(
                                UpdateAmount(parsed),
                              );
                            } else {
                              _onInvalidAmount();
                            }
                          },
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                BlocBuilder<CurrencyBloc, CurrencyState>(
                  buildWhen: (prev, curr) =>
                      curr is CurrencyLoading ||
                      curr is CurrencyLoaded ||
                      curr is CurrencyError,
                  builder: (context, state) {
                    final isLoading = state is CurrencyLoading;
                    final from = state is CurrencyLoaded ? state.from : null;
                    final to = state is CurrencyLoaded ? state.to : null;

                    return SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height * 0.07,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        onPressed: isLoading
                            ? null
                            : () {
                                final parsed =
                                    double.tryParse(_amountCtrl.text) ?? 0;
                                if (from != null && to != null && parsed > 0) {
                                  context.read<CurrencyBloc>().add(
                                    ConvertCurrency(
                                      from: from,
                                      to: to,
                                      amount: parsed,
                                    ),
                                  );
                                } else {
                                  _onInvalidAmount();
                                }
                              },
                        child: isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                "Convert",
                                style: TextStyle(color: Colors.black),
                              ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),

                BlocBuilder<CurrencyBloc, CurrencyState>(
                  buildWhen: (prev, curr) => curr is CurrencyLoaded,
                  builder: (context, state) {
                    if (state is CurrencyLoaded && state.result > 0) {
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height * 0.2,
                          child: Card(
                            color: Colors.white,
                            key: ValueKey(state.result),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "${state.amount} ${state.from} =",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                           color:Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    TweenAnimationBuilder<double>(
                                      tween: Tween(begin: 0, end: state.result),
                                      duration: const Duration(seconds: 1),
                                      builder: (context, value, child) {
                                        return Text(
                                          "${value.toStringAsFixed(2)} ${state.to}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineLarge
                                              ?.copyWith(
                                                color:Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
