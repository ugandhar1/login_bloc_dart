import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../data/repositories/chat_repository.dart';
import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final ChatRepository repo;

  SplashBloc(this.repo) : super(SplashInitial()) {
    on<CheckAuthStatus>(_onCheckAuthStatus);
  }

  Future<void> _onCheckAuthStatus(
      CheckAuthStatus event,
      Emitter<SplashState> emit,
      ) async {
    emit(SplashLoading());

    try {
      // Simulate delay for splash screen
      await Future.delayed(const Duration(seconds: 2));

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      final userDataString = prefs.getString('userData');

      if (token != null && token.isNotEmpty && userDataString != null) {
        final userData = jsonDecode(userDataString);
        emit(SplashAuthenticated(userData: userData));
      } else {
        emit(SplashUnauthenticated());
      }
    } catch (e) {
      emit(SplashError(error: e.toString()));
    }
  }
}
