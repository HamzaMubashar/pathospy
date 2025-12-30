import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
// import 'package:pathospy/Screens/chatting_screen.dart';
import 'package:pathospy/services/auth_service.dart';


ValueNotifier<ChatService> chatService = ValueNotifier(ChatService());
FirebaseFirestore firestore = FirebaseFirestore.instance;
String userId = authServices.value.currentUser!.uid;

class ChatService {
  CollectionReference<Map<String, dynamic>> chatCollection =
      firestore.collection('chats');
  // final String text;
  // final bool isMe;
  // final DateTime time;

  // ChatMessage({required this.text, required this.isMe, required this.time});

  String getChatRoomId(String userA, String userB) {
    final ids = [userA, userB]..sort();
    return ids.join('_');
  }

  Future<void> sendMessage({
    required String text,
    required String currentuserName,
    required String receiverName,
  }) async {
    if (text.trim().isEmpty) return;

    final chatRoomId = getChatRoomId(currentuserName, receiverName);
    final now = FieldValue.serverTimestamp();

    await chatCollection.doc(chatRoomId).collection('messages').add({
      'text': text.trim(),
      'senderId': currentuserName,
      'receiverId': receiverName,
      'timestamp': now
    });

    await chatCollection.doc(chatRoomId).set({
      'users': [currentuserName.toLowerCase(), receiverName.toLowerCase()],
      'lastmessage': text.trim(),
      'lastUpdated': now
    }, SetOptions(merge: true));
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getuserChat({
    required String currentUserId,
    required String receiverId,
  }) {
    
    final chatRoomId = getChatRoomId(currentUserId, receiverId);

    return chatCollection
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('timestamp',descending: true)
        .snapshots();
  }
 
   Stream<QuerySnapshot<Map<String, dynamic>>> getallChats(String currentUserId) {
    return chatCollection
        .where('users', arrayContains: currentUserId.toLowerCase())
        .orderBy('lastUpdated', descending: true)
        .snapshots();
  }
}
