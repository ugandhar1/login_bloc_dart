import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchChats extends ChatEvent {
  final String userId;
  FetchChats(this.userId);

  @override
  List<Object?> get props => [userId];
}
