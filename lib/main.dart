import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/services/api_service.dart';
import 'data/repositories/chat_repository.dart';
import 'logic/bloc/auth_bloc/auth_bloc.dart';
import 'logic/bloc/chat_bloc/chat_bloc.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/chat_list_screen.dart';
import 'presentation/screens/chat_screen.dart';
import 'presentation/screens/splash_screen.dart';

void main() {
  runApp(
    // ✅ RepositoryProvider wraps the whole app
    RepositoryProvider(
      create: (_) => ChatRepository(ApiService()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = RepositoryProvider.of<ChatRepository>(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(repo),
        ),
        BlocProvider(
          create: (_) => ChatBloc(repo),
        ),
      ],
      child: MaterialApp(
        title: 'Chat App',
        debugShowCheckedModeBanner: false,
        initialRoute: '/splash',
        routes: {
          '/splash': (_) => const SplashScreen(),
          '/': (_) => LoginScreen(),
          '/chats': (context) {
            final args = ModalRoute.of(context)!.settings.arguments;
            final userData = Map<String, dynamic>.from(args as Map);
            return ChatListScreen(userData: userData);
          },
          '/messages': (context) {
            final chatId = ModalRoute.of(context)!.settings.arguments as String;
            return ChatScreen(chatId: chatId);
          },
        },
      ),
    );
  }
}
