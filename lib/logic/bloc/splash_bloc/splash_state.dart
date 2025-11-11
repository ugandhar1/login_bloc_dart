abstract class SplashState {}

class SplashInitial extends SplashState {}

class SplashLoading extends SplashState {}

class SplashAuthenticated extends SplashState {
  final Map<String, dynamic> userData;
  SplashAuthenticated({required this.userData});
}

class SplashUnauthenticated extends SplashState {}

class SplashError extends SplashState {
  final String error;
  SplashError({required this.error});
}
