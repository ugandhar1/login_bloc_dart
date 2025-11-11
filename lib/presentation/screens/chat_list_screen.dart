import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:login_task/logic/bloc/chat_bloc/chat_event.dart';
import '../../../logic/bloc/chat_bloc/chat_bloc.dart';
import '../../../logic/bloc/chat_bloc/chat_state.dart';

class ChatListScreen extends StatefulWidget {
  final Map<String, dynamic> userData;

  const ChatListScreen({Key? key, required this.userData}) : super(key: key);

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch chats when the screen loads
    context.read<ChatBloc>().add(FetchChats(widget.userData['_id']));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chats with ${widget.userData['name']}'),
        backgroundColor: Colors.teal,
        elevation: 2,
      ),
      body: BlocBuilder<ChatBloc, ChatState>(
        builder: (context, state) {
          if (state is ChatLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ChatLoaded) {
            final chats = state.chats;

            if (chats.isEmpty) {
              return const Center(child: Text('No chats available'));
            }

            return ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: chats.length,
              itemBuilder: (context, index) {
                final chat = chats[index];

                // Find the other participant (not current user)
                final participants = chat['participants'] as List<dynamic>;
                final otherUser = participants.firstWhere(
                  (p) => p['_id'] != widget.userData['_id'],
                  orElse: () => participants.first,
                );

                final otherName = otherUser['name'] ?? 'Unknown';

                // Safely extract last message content
                final lastMessageData = chat['lastMessage'] as Map<String, dynamic>?;
                final lastMessage = lastMessageData?['content'] ?? 'No messages yet';
                final timestamp = lastMessageData?['createdAt'] != null
                    ? DateFormat.jm().format(DateTime.parse(lastMessageData!['createdAt']))
                    : '';

                // Extract initials
                String initials = '';
                if (otherName.isNotEmpty) {
                  var parts = otherName.split(' ');
                  initials = parts.length > 1
                      ? '${parts[0][0]}${parts[1][0]}'
                      : otherName.substring(0, 1);
                }

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  elevation: 2,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    leading: CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.teal.shade300,
                      child: Text(
                        initials.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      otherName,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Text(
                      lastMessage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Text(
                      timestamp,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/messages',
                        arguments: chat['_id'],
                      );
                    },
                  ),
                );
              },
            );
          } else if (state is ChatError) {
            return Center(child: Text('Error: ${state.error}'));
          }

          return const Center(child: Text('No chats'));
        },
      ),
    );
  }
}
