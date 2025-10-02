import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ConversationRoom extends StatefulWidget {
  final String userId;
  final String userName;
  final String userImage;

  ConversationRoom({
    required this.userId,
    required this.userName,
    required this.userImage,
  });

  @override
  _ConversationRoomState createState() => _ConversationRoomState();
}

class _ConversationRoomState extends State<ConversationRoom> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    // jab chat screen open ho tab online kar do
    FirebaseFirestore.instance.collection("Users").doc(currentUserId).update({
      "isOnline": true,
    });
  }


  String getChatRoomId(String user1, String user2) {
    // sort order maintain karne ke liye
    if (user1.hashCode <= user2.hashCode) {
      return "${user1}_$user2";
    } else {
      return "${user2}_$user1";
    }
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    final chatRoomId = getChatRoomId(currentUserId, widget.userId);

    await FirebaseFirestore.instance
        .collection('Chats')
        .doc(chatRoomId)
        .collection('messages')
        .add({
          'text': _messageController.text.trim(),
          'sender': currentUserId,
          'timestamp': FieldValue.serverTimestamp(),
        });

    _messageController.text = "";
  }

  @override
  void dispose() {
    // jab screen band ho tab current user ko offline karna
    FirebaseFirestore.instance.collection("Users").doc(currentUserId).update({
      "isOnline": false,
      "lastSeen": FieldValue.serverTimestamp(),
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatRoomId = getChatRoomId(currentUserId, widget.userId);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.orange,
              child: Text(
                widget.userName.isNotEmpty
                    ? widget.userName[0].toUpperCase()
                    : "?",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.userName,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("Users")
                      .doc(widget.userId)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return SizedBox();
                    final data =
                        snapshot.data!.data() as Map<String, dynamic>? ?? {};
                    final isOnline = data["isOnline"] ?? false;

                    return Text(
                      isOnline ? "Online" : "Offline",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('Chats')
                  .doc(chatRoomId)
                  .collection('messages')
                  .orderBy('timestamp')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData)
                  return Center(child: CircularProgressIndicator());

                final messages = snapshot.data!.docs;

                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (_scrollController.hasClients) {
                    _scrollController.jumpTo(
                      _scrollController.position.maxScrollExtent,
                    );
                  }
                });

                return ListView.builder(
                  controller: _scrollController,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    final message = msg['text'];
                    final sender = msg['sender'];
                    final timestamp = msg['timestamp'] as Timestamp?;
                    final timeString = timestamp != null
                        ? DateFormat('hh:mm a').format(timestamp.toDate())
                        : "";

                    final isMe = sender == currentUserId;

                    return Align(
                      alignment: isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 8,
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 14,
                        ),
                        decoration: BoxDecoration(
                          color: isMe ? Colors.blue : Colors.grey[800],
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                            bottomLeft: isMe
                                ? Radius.circular(12)
                                : Radius.circular(0),
                            bottomRight: isMe
                                ? Radius.circular(0)
                                : Radius.circular(12),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              message,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              timeString,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    style: TextStyle(color: Colors.white),
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Enter your message...',
                      hintStyle: TextStyle(color: Colors.white70, fontSize: 16),
                      filled: true,
                      fillColor: Colors.grey[850],
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: IconButton(
                    icon: Icon(Icons.send, color: Colors.white),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
