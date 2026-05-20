import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Chat1 extends StatefulWidget {
  const Chat1({super.key});

  @override
  State<Chat1> createState() => _Chat1State();
}

class _Chat1State extends State<Chat1> {

  TextEditingController messageController =
  TextEditingController();
  List<Map<String, dynamic>> messages = [
    {
      "message": "Hello 👋",
      "isMe": false,
    },
    {
      "message": "Hi, how are you?",
      "isMe": true,
    },
    {
      "message": "I am fine 😊",
      "isMe": false,
    },
  ];
  void sendMessage() {
    if (messageController.text.trim().isEmpty) {
      return;
    }
    setState(() {
      messages.add({
        "message": messageController.text,
        "isMe": true,
      });
    });
    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundImage: NetworkImage(
                "https://i.pravatar.cc/300",
              ),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  "Ali",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Online",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
              ],
            )
          ],
        ),
        actions: [
          Icon(Icons.call),
          SizedBox(width: 15),
          Icon(Icons.video_call),
          SizedBox(width: 15),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                bool isMe =
                messages[index]["isMe"];
                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(
                      vertical: 5,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    constraints: BoxConstraints(
                      maxWidth: 250,
                    ),
                    decoration: BoxDecoration(
                      color: isMe
                          ? Colors.green
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.only(
                        topLeft:
                        Radius.circular(18),
                        topRight:
                        Radius.circular(18),
                        bottomLeft: isMe
                            ? Radius.circular(18)
                            : Radius.circular(0),
                        bottomRight: isMe
                            ? Radius.circular(0)
                            : Radius.circular(18),
                      ),
                    ),
                    child: Text(
                      messages[index]["message"],
                      style: TextStyle(
                        fontSize: 16,
                        color: isMe
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: InputDecoration(
                      hintText: "Type a message",
                      filled: true,
                      fillColor:
                      Colors.grey.shade200,
                      contentPadding:
                      EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.green,
                  child: IconButton(
                    onPressed: sendMessage,
                    icon: Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
