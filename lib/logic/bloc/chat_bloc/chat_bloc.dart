import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/chat_repository.dart';
import 'chat_event.dart';
import 'chat_state.dart';


import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/chat_repository.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository repo;

  ChatBloc(this.repo) : super(ChatInitial()) {
    on<FetchChats>(_onFetchChats);
  }

  Future<void> _onFetchChats(
      FetchChats event, Emitter<ChatState> emit) async {
    emit(ChatLoading());
    try {
      final res = await repo.getChats(event.userId);

      print('📡 Chat API status: ${res.statusCode}');
      print('📦 Chat API response: ${res.data.runtimeType} -> ${res.data}');

      // ✅ Convert to a list of Map<String, dynamic>
      final data = res.data;

      List<Map<String, dynamic>> chatList = [];

      if (data is List) {
        // API returned a list directly
        chatList = data
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList();
      } else if (data is Map && data['chats'] is List) {
        // API returned inside a key
        chatList = (data['chats'] as List)
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList();
      }

      print('💬 Parsed chat count: ${chatList.length}');
      emit(ChatLoaded(chatList));
    } catch (e, st) {
      print('❌ Chat fetch error: $e');
      print(st);
      emit(ChatError(e.toString()));
    }
  }
}

