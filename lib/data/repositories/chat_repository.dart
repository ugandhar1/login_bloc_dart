
import 'package:dio/dio.dart';
import 'package:login_task/data/services/api_service.dart';

class ChatRepository {
  final ApiService api;

  ChatRepository(this.api);

  Future<Response> login(String email, String password, String role) =>
      api.login(email, password, role);

  Future<Response> sendMessage(Map<String, dynamic> data) =>
      api.sendMessage(data);

  Future<Response> getMessages(String chatId) => api.getMessages(chatId);

  Future<Response> getChats(String userId) => api.getChats(userId);
}
