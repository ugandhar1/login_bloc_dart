import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://45.129.87.38:6065'));

Future<Response> login(String email, String password, String role) async {
  print('🌐 Sending login request...');
  try {
    final res = await _dio.post('/user/login', data: {
      "email": email,
      "password": password,
      "role": role
    });
    print('🌐 Response received: ${res.statusCode}');
    return res;
  } catch (e) {
    print('🚨 Dio error: $e');
    rethrow;
  }
}


  Future<Response> sendMessage(Map<String, dynamic> data) async {
    return await _dio.post('/messages/sendMessage', data: data);
  }

  Future<Response> getMessages(String chatId) async {
    return await _dio.get('/messages/get-messagesformobile/$chatId');
  }

  Future<Response> getChats(String userId) async {
    return await _dio.get('/chats/user-chats/$userId');
    
  }
}
