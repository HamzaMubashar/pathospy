import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/Screens/chatting_screen.dart';
import 'package:pathospy/services/chat_service.dart';
import 'package:pathospy/widgets/transiton_route.dart';

class ChatsListScreen extends StatefulWidget {
  final String currentUserName;

  const ChatsListScreen({super.key, required this.currentUserName});

  @override
  State<ChatsListScreen> createState() => _ChatsListScreenState();
}

class _ChatsListScreenState extends State<ChatsListScreen> {
  late Stream<QuerySnapshot<Map<String, dynamic>>> _chatRoomsStream;

  @override
  void initState() {
    super.initState();
    // ✅ Fetch chat rooms once at screen load
    _chatRoomsStream =
        chatService.value.getallChats(widget.currentUserName.toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Chats")),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _chatRoomsStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            print("error: ${snapshot.error}");

            return Center(child: Text("${snapshot.error}"));
          }

          final chats = snapshot.data!.docs;

          return ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              final chatRoom = chats[index].data();
              final List users = (chatRoom['users'] ?? []) as List;

              // 🔧 Safely find receiver username
              String? receiverUsername = '';
              if (users.isNotEmpty) {
                receiverUsername = users.cast<String>().firstWhere(
                      (name) =>
                          name.toLowerCase() !=
                          widget.currentUserName.toLowerCase(),
                      orElse: () => '',
                    );
              }

              print(
                  "👀 Users: $users, CurrentUser: ${widget.currentUserName}, Receiver: $receiverUsername");

              // if (receiverUsername.isEmpty) {
              //   return const SizedBox.shrink(); // Skip invalid chat
              // }

              return Column(
                children: [
                  ListTile(
                    leading: Container(
                      width: 45.w,
                      height: 45.h,
                      decoration: BoxDecoration(
                        color: greenTheme,
                        borderRadius: BorderRadius.circular(23.r),
                        border: Border.all(width: 2.w, color: Colors.black),
                      ),
                      child: const Icon(
                        Icons.person,
                      ),
                    ),
                    title: Text(
                      receiverUsername,
                      style: TextStyle(fontSize: 16.sp),
                    ),
                    subtitle: Text(
                      chatRoom['lastmessage'] ?? "",
                      style: TextStyle(fontSize: 11.sp),
                    ),
                    onTap: () {
                      if (receiverUsername != null) {
                        Navigator.push(
                            context,
                            createRoute(
                                ChatScreen(
                                    username: receiverUsername,
                                    currentUserName: widget.currentUserName,
                                    receiverId: receiverUsername),
                                666));
                      }
                    },
                  ),
                  
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 16.w),
                    child: const Divider(),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
