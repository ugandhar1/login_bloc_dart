import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/chat_repository.dart';
import '../../../logic/bloc/splash_bloc/splash_bloc.dart';
import '../../../logic/bloc/splash_bloc/splash_event.dart';
import '../../../logic/bloc/splash_bloc/splash_state.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = RepositoryProvider.of<ChatRepository>(context);

    return BlocProvider(
      create: (_) => SplashBloc(repo)..add(CheckAuthStatus()),
      child: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          if (state is SplashAuthenticated) {
            Navigator.pushReplacementNamed(context, '/chats', arguments: {
              "userId": "fromLocalStorage", // Replace with your actual stored user
            });
          } else if (state is SplashUnauthenticated) {
            Navigator.pushReplacementNamed(context, '/');
          }
        },
        child: const Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FlutterLogo(size: 120),
                SizedBox(height: 20),
                CircularProgressIndicator(),
                SizedBox(height: 10),
                Text(
                  
                  'Loading...',
                  style: TextStyle(fontSize: 16,color: Colors.blue),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
