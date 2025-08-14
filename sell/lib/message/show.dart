import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:sell/constant.dart';
import '../models/message.dart';

class MessageView extends StatefulWidget {
  const MessageView({super.key});

  @override
  State<MessageView> createState() => _MessageViewState();
}

class _MessageViewState extends State<MessageView> {
  Future<List<Message>> loadMessages() async {
    // You can send message to server and load in this function again
    final String response =
        await rootBundle.loadString('assets/json/messages.json');
    final Map<String, dynamic> data = json.decode(response);
    final List<dynamic> messagesJson = data['messages'];

    return messagesJson.map((json) => Message.fromJson(json)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        backgroundColor: Colors.white,
        navigationBar: CupertinoNavigationBar(
          middle: Text("Messages"),
        ),
        child: SafeArea(
          child: Scaffold(
              backgroundColor: appBackgroundColor,
              bottomNavigationBar: Container(
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                width: MediaQuery.of(context).size.width,
                color: Colors.white,
                child: Row(
                  children: [
                    const Expanded(
                      child: CupertinoTextField(),
                    ),
                    IconButton(onPressed: () {}, icon: Icon(Icons.send))
                  ],
                ),
              ),
              body: FutureBuilder<List<Message>>(
                future: loadMessages(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return ListView.builder(
                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index) {
                          Message message = snapshot.data![index];
                          return MessageComponent(message);
                        });
                  } else {
                    return CircularProgressIndicator();
                  }
                },
              )),
        ));
  }

  Widget MessageComponent(Message message) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(children: [
        if (message.float == "RIGHT") Spacer(),
        Container(
          padding: EdgeInsets.symmetric(vertical: 6, horizontal: 10),
          decoration: BoxDecoration(
              color: message.float == "LEFT" ? Colors.white : appPrimaryColor,
              borderRadius: BorderRadius.circular(30)),
          child: Text(
            message.text,
            style: TextStyle(
                color: message.float == "LEFT" ? Colors.black : Colors.white),
          ),
        ),
        if (message.float == "LEFT") Spacer(),
      ]),
    );
  }
}
