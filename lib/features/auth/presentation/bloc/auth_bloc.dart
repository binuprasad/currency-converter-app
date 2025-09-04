import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    // Watch auth state changes
    on<AppStarted>((event, emit) async {
      await emit.forEach<User?>(
        authRepository.user,
        onData: (user) => user != null ? Authenticated(user) : Unauthenticated(),
      );
    });

    // Login
    on<LoginRequested>((event, emit) async {
      try {
        emit(AuthLoading());
        final user = await authRepository.signIn(event.email, event.password);
        emit(Authenticated(user!));
      } catch (e) {
        emit(AuthError(e.toString()));
        emit(Unauthenticated());
      }
    });

    // Register
    on<RegisterRequested>((event, emit) async {
      try {
        emit(AuthLoading());
        final user = await authRepository.signUp(event.email, event.password);
        emit(Authenticated(user!));
      } catch (e) {
        emit(AuthError(e.toString()));
        emit(Unauthenticated());
      }
    });

    // Logout
    on<LogoutRequested>((event, emit) async {
      await authRepository.signOut();
      emit(Unauthenticated());
    });
  }
}
