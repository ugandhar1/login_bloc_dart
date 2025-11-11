import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../../../data/repositories/chat_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final ChatRepository repo;

  AuthBloc(this.repo) : super(AuthInitial()) {
    on<LoginEvent>(_onLogin);
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    print('🟢 BLoC received login event for ${event.email}');
    emit(AuthLoading());

    try {
      final response = await repo.login(event.email, event.password, event.role);

      print('🌐 Response received: ${response.statusCode}');
      print('✅ Response body: ${response.data}');

      // Parse the data properly
      final responseData = response.data;

      // Extract the user info safely
      final user = responseData['data']?['user'] ?? {};
      final token = responseData['data']?['token'];

      // Check for userId
      final userId = user['_id'];
      print('🆔 Logged in userId: $userId');

      // Emit success with full user data
      emit(AuthSuccess({
        ...user,
        'token': token,
      }));

    } catch (e, stack) {
      print('❌ Login error: $e');
      print(stack);
      emit(AuthFailure(e.toString()));
    }
  }
}
