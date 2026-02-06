import 'package:chat_app/widget/chat_bubble.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatMessage extends StatelessWidget {
  const ChatMessage({super.key});
  @override
  Widget build(BuildContext context) {
    final authenticateUser = FirebaseAuth.instance.currentUser;
    return StreamBuilder(
      stream: FirebaseFirestore.instance
          .collection('chat')
          .orderBy('createdAt', descending: true)
          .snapshots(),
      builder: (ctx, chatSnapshot) {
        if (chatSnapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (chatSnapshot.data!.docs.isEmpty || !chatSnapshot.hasData) {
          return Center(child: Text('No messages found'));
        }
        if (chatSnapshot.hasError) {
          return Center(child: Text('Something went wrong'));
        }
        final loadedMessages = chatSnapshot.data!.docs;
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 40, right: 13, left: 13),
          reverse: true,
          itemCount: loadedMessages.length,
          itemBuilder: (ctx, index) {
            final ChatMessage = loadedMessages[index].data();
            final nextMessage = index + 1 < loadedMessages.length
                ? loadedMessages[index + 1].data()
                : null;
            final currentMessageUserId = ChatMessage['userID'];
            final nextMessageUserId = nextMessage != null
                ? nextMessage['userID']
                : null;
            final nextUserSame = nextMessageUserId == currentMessageUserId;
            if (nextUserSame) {
              return MessageBubble.next(
                message: ChatMessage['text'],
                isMe: authenticateUser!.uid == currentMessageUserId,
              );
            } else {
              return MessageBubble.first(
                username: ChatMessage['username'],
                message: ChatMessage['text'],
                isMe: authenticateUser!.uid == currentMessageUserId,
              );
            }
          },
        );
      },
    );
  }
}
