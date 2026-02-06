import 'package:chat_app/widget/chat_message.dart';
import 'package:chat_app/widget/new_message.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  void sendMessageNotification() {
    final fcm = FirebaseMessaging.instance;
    fcm.requestPermission();
    fcm.subscribeToTopic('chat');
  }

  @override
  void initState() {
    sendMessageNotification();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat with Riddhi'),
        actions: [
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: ChatMessage()),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: NewMessage(),
          ),
        ],
      ),
    );
  }
}
