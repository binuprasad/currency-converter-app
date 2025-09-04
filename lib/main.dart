import 'package:currency_rate_calculator/core/router.dart';
import 'package:currency_rate_calculator/features/auth/data/auth_repository.dart';
import 'package:currency_rate_calculator/features/home/data/currency_api_client.dart';
import 'package:currency_rate_calculator/features/home/data/currency_repository.dart';
import 'package:currency_rate_calculator/firebase_options.dart';
import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/home/presentation/bloc/home_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);


  final dio = Dio(BaseOptions(baseUrl: const String.fromEnvironment('BASE_URL')));
  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) {
      options.queryParameters['access_key'] =
          const String.fromEnvironment('ACCESS_KEY');
      return handler.next(options);
    },
  ));


  final authRepository = AuthRepository();
  final currencyRepository = CurrencyRepository(CurrencyApiService(dio));


  runApp(MyApp(
    authRepository: authRepository,
    currencyRepository: currencyRepository,
  ));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  final CurrencyRepository currencyRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    required this.currencyRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: currencyRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AuthBloc(authRepository: authRepository)..add(AppStarted()),
          ),
          BlocProvider(
            create: (_) => CurrencyBloc(currencyRepository),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Currency Converter',
          theme: ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  textTheme: Typography.material2021().black.copyWith(
    titleLarge: TextStyle(color: Colors.black87),
    headlineLarge: TextStyle(color: Colors.black87),
  ),
),
darkTheme: ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  textTheme: Typography.material2021().white.copyWith(
    titleLarge: TextStyle(color: Colors.white),
    headlineLarge: TextStyle(color: Colors.white),
  ),
),

          themeMode: ThemeMode.system,
          
          initialRoute: AppRouter.splash,
          onGenerateRoute: AppRouter.generateRoute,
        ),
      ),
    );
  }
}
