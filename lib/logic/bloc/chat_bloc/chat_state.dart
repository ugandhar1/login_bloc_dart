import 'package:equatable/equatable.dart';

abstract class ChatState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<Map<String, dynamic>> chats;
  ChatLoaded(this.chats);
}

class ChatError extends ChatState {
  final String error;
  ChatError(this.error);
}
