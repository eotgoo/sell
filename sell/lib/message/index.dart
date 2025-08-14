import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sell/constant.dart';
import 'package:sell/message/show.dart';
import 'package:sell/models/chat.dart';

import '../models/product.dart';

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  Future<List<Chat>> loadData() async {
    final String response =
        await rootBundle.loadString('assets/json/chats.json');

    final Map<String, dynamic> data = json.decode(response);

    final List<dynamic> dataJson = data['chats'];

    return dataJson.map((json) => Chat.fromJson(json)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text("Chats"),
          backgroundColor: Colors.white,
        ),
        child: SafeArea(
            child: Scaffold(
                backgroundColor: Colors.white,
                body: FutureBuilder<List<Chat>>(
                  future: loadData(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index) {
                            Chat chat = snapshot.data![index];
                            return chatCard(chat);
                          });
                    } else if (snapshot.hasError) {
                      return Center(child: Text(snapshot.error.toString()));
                    } else {
                      return const Center(child: CircularProgressIndicator());
                    }
                  },
                ))));
  }

  Widget chatCard(Chat chat) {
    return GestureDetector(
        onTap: () {
          Navigator.of(context).push(
              CupertinoPageRoute(builder: (context) => const MessageView()));
        },
        child: Container(
            // padding: EdgeInsets.all(16),
            color: Colors.white,
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                padding: const EdgeInsets.all(10),
                color: Colors.white,
                child: Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          fit: BoxFit.cover, image: AssetImage(chat.icon))),
                ),
              ),
              Expanded(
                  child: Container(
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border:
                      Border(bottom: BorderSide(color: Colors.grey.shade200)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          chat.name,
                          style: const TextStyle(
                              color: Colors.black, fontWeight: FontWeight.w600),
                        ),
                        Text(
                          chat.text,
                          style: TextStyle(color: Colors.grey),
                        )
                      ],
                    )),
                    Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          chat.createdAt,
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ))
                  ],
                ),
              ))
            ])));
  }
}
