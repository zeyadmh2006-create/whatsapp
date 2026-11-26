import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  String? message;
  String? imagePath;
  bool isMe;
  ChatBubble({this.message, this.imagePath, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.all(6),
        margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.6),
        decoration: BoxDecoration(
          color: isMe? Color(0xFF232D36) : Color(0xFF168C4B),
          borderRadius: BorderRadius.only(
            topLeft: isMe? Radius.circular(16) : Radius.zero,
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
            topRight: isMe? Radius.zero: Radius.circular(16),
          ),
        ),
        child: Column(
          children: [
            if (imagePath != null) ... [
              Padding(
                padding: EdgeInsets.all(6),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(imagePath!, fit: BoxFit.cover, width: double.infinity, height: 150,),
                ),
              ),
              if (message != null) SizedBox(height: 6),
            ],
            if (message != null) ... [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                child: Text(
                  message!,
                  style: TextStyle(
                    fontFamily: "Inter",
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
