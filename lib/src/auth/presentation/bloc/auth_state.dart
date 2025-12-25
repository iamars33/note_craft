part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class SignedIn extends AuthState {
  const SignedIn(this.user);
  final LocalUser user;

  @override
  List<Object?> get props => [user];
}

class SignedUp extends AuthState {
  const SignedUp(this.message);
  final String message;

  @override
  List<String?> get props => [message];
}

class ForgotePassSent extends AuthState {
  const ForgotePassSent();

  @override
  List<Object?> get props => [];
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class SignedOut extends AuthState {
  const SignedOut(this.message);
  final String message;

  @override
  List<String> get props => [message];
}

class AuthError extends AuthState {
  const AuthError(this.message);
  final String message;

  @override
  List<String> get props => [message];
}
