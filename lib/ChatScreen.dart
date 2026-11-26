import 'package:whatsapp/chat_bubble.dart';
import 'package:whatsapp/chat_input_bar.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF168C4B),
        leading: BackButton(color: Colors.white),
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage("assets/images/pp.jpeg"),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                "zeyad hashish",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.call),
            color: Colors.white,
            tooltip: "Voice Call",
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.video_call_outlined),
            color: Colors.white,
            tooltip: "Video Call",
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert),
            color: Colors.white,
            tooltip: "Options",
          ),
        ],
      ),

      body: Container(
        decoration: BoxDecoration(
          color: Color(0xFF181818),
          image: DecorationImage(
            image: AssetImage("assets/images/image 17.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  ChatBubble(message: "Hello", isMe: false),
                  ChatBubble(message: "Hello !", isMe: true),
                  ChatBubble(message: "Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!", isMe: false),
                  ChatBubble(imagePath: "assets/images/Route.jpg" , isMe: false,),
                  ChatBubble(message: "What a great content To learn Flutter", isMe: true),
                  ChatBubble(message: "What a great content To learn Flutter", isMe: true),
                  ChatBubble(message: "What a great content To learn Flutter", isMe: false),
                  ChatBubble(message: "What a great content To learn Flutter", isMe: true),
                  ChatBubble(message: "What a great content To learn Flutter", isMe: false),
                  ChatBubble(message: "What a great content To learn Flutter", isMe: true),

                ],
              ),
            ),

            ChatInputBar(),
          ],
        ),
      ),
    );
  }
}
