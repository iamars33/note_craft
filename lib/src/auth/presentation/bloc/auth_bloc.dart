import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:note_craft/core/errors/failure.dart';
import 'package:note_craft/src/auth/domain/entities/local_user.dart';
import 'package:note_craft/src/auth/domain/use_cases/forgot_pass.dart';
import 'package:note_craft/src/auth/domain/use_cases/sign_in.dart';
import 'package:note_craft/src/auth/domain/use_cases/sign_out.dart';
import 'package:note_craft/src/auth/domain/use_cases/sign_up.dart';
import 'package:note_craft/src/auth/domain/use_cases/state_changes.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required SignIn signInUseCase,
    required SignUp signUpUseCase,
    required SignOut signOutUseCase,
    required ForgotPass forgotPassUseCase,
    required StateChanges stateChangesUseCase,
  }) : _signInUseCase = signInUseCase,
       _signUpUseCase = signUpUseCase,
       _signOutUseCase = signOutUseCase,
       _forgotPassUseCase = forgotPassUseCase,
       _stateChangesUseCase = stateChangesUseCase,
       super(AuthInitial()) {
    on<AuthEvent>((event, emit) {
      emit(AuthLoading());
    });
    on<SignInEvent>(_onSignIn);
    on<SignUpEvent>(_onSignUp);
    on<LogoutEvent>(_onLogout);
    on<ForgotPasswordEvent>(_onForgotPass);
    on<StateCheckEvent>(_onStateCheck);
  }

  final SignIn _signInUseCase;
  final SignUp _signUpUseCase;
  final SignOut _signOutUseCase;
  final ForgotPass _forgotPassUseCase;
  final StateChanges _stateChangesUseCase;

  Future<void> _onSignIn(SignInEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await _signInUseCase(
      SignInParams(email: event.email, password: event.password),
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(SignedIn(user)),
    );
  }

  Future<void> _onSignUp(SignUpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await _signUpUseCase(
      SignUpParams(
        fullName: event.fullName,
        email: event.email,
        password: event.password,
      ),
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(SignedUp('Account created successfully! Please sign in.')),
    );
  }

  Future<void> _onForgotPass(
    ForgotPasswordEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _forgotPassUseCase(
      ForgotPassParams(email: event.email),
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(ForgotePassSent()),
    );
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await _signOutUseCase();
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(SignedOut('Successfully signed out')),
    );
  }

  Future<void> _onStateCheck(
    StateCheckEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    await emit.forEach<Either<Failure, LocalUser?>>(
      _stateChangesUseCase(), // Stream<Either<Failure, LocalUser?>>
      onData: (either) => either.fold(
        (failure) => AuthError(failure.message),
        (user) => user == null ? const AuthUnauthenticated() : SignedIn(user),
      ),
    );
  }
}
