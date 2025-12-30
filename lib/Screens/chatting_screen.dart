import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pathospy/Constants/colors.dart';
import 'package:pathospy/services/chat_service.dart';

class ChatScreen extends StatefulWidget {
  ChatScreen(
      {super.key,
      required this.username,
      required this.currentUserName,
      required this.receiverId});
  String username;
  String currentUserName;
  String receiverId;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // final List<ChatMessage> _messages = [];

  final TextEditingController chatController = TextEditingController();

  Future<void> _sendMessage() async {
    await chatService.value.sendMessage(
      text: chatController.text,
      currentuserName: widget.currentUserName,
      receiverName: widget.receiverId,
    );
    chatController.clear();
  }

  String _formatTime(Timestamp?  timestamp) {
    if (timestamp == null) return 'Sending....';
    final time = timestamp.toDate();
    int hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final suffix = hour >= 12 ? "PM" : "AM";
    hour = hour % 12;
    if (hour == 0) hour = 12; // 12-hour format fix
    return "$hour:$minute $suffix";
  }

  @override
  Widget build(BuildContext context) {
    final userName = widget.username;
    return Scaffold(
      // backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: whiteTheme,
        elevation: 4,
        shadowColor: Colors.grey.withOpacity(0.5),
        title: Text(
          userName,
          style: TextStyle(
            fontSize: 12.sp,
            color: Colors.black,
          ),
        ),
        // automaticallyImplyLeading: false,
        // centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back,
            color: greenTheme,
            size: 22.sp,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: chatService.value.getuserChat(
                    currentUserId: widget.currentUserName,
                    receiverId: widget.receiverId),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text('Start Chatting'));
                  }

                  final messages = snapshot.data!.docs;
                  return ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.all(10),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final data = messages[index].data();
                      bool isMe = data['senderId'] == widget.currentUserName;
                      final Timestamp? ts = data['timestamp'] as Timestamp?;

                      
                      return Align(
                        alignment:
                            isMe ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          padding: const EdgeInsets.all(12),
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.7,
                          ),
                          decoration: BoxDecoration(
                            color: isMe ? greenTheme : Colors.grey.shade300,
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(15),
                              topRight: const Radius.circular(15),
                              bottomLeft: isMe
                                  ? const Radius.circular(15)
                                  : const Radius.circular(0),
                              bottomRight: isMe
                                  ? const Radius.circular(0)
                                  : const Radius.circular(15),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data['text'],
                                style: TextStyle(
                                  color: isMe ? Colors.white : Colors.black,
                                  fontSize: 11.sp,
                                ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                _formatTime(ts),
                                style: TextStyle(
                                  fontSize: 8.sp,
                                  color: isMe ? whiteTheme : Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
          ),
          SafeArea(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1), // Shadow color
                    spreadRadius: 1, // Spread the shadow
                    blurRadius: 10, // Blur effect
                    offset: const Offset(
                        0, -5), // Shadow on the upper side (negative y-axis)
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 37.h,
                      child: TextField(
                        style: TextStyle(fontSize: 11.sp),
                        controller: chatController,
                        decoration: InputDecoration(
                          hintText: "Type a message...",
                          hintStyle: TextStyle(fontSize: 11.sp),
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(30.r)),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 15.w,
                            vertical: 7.h,
                          ),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  CircleAvatar(
                    backgroundColor: greenTheme,
                    child: IconButton(
                      icon: Icon(Icons.send, color: whiteTheme),
                      onPressed: _sendMessage,
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
