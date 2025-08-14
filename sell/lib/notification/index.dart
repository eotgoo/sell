import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../component/spacing.dart';
import '../constant.dart';
import '../models/notification.dart';

class NotificationListView extends StatefulWidget {
  const NotificationListView({super.key});

  @override
  State<NotificationListView> createState() => _NotificationListViewState();
}

class _NotificationListViewState extends State<NotificationListView> {
  List<Notify> notifications = [];

  Future<void> loadJson() async {
    final String response =
        await rootBundle.loadString('assets/json/notification.json');
    final List<dynamic> data = await json.decode(response);
    setState(() {
      notifications = data.map((element) => Notify.fromJson(element)).toList();
    });
  }

  @override
  void initState() {
    loadJson();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          backgroundColor: Colors.white,
          middle: const Text("Notifications"),
          border: appNonBorder,
        ),
        child: SafeArea(
            child: Scaffold(
          backgroundColor: appBackgroundColor,
          body: ListView.builder(
              padding: EdgeInsets.only(top: 10),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                return notificationCard(notifications[index]);
              }),
        )));
  }

  Widget notificationCard(Notify notify) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        color: Colors.white,
        child: Row(
          children: [
            // CircleAvatar(
            //   backgroundImage: AssetImage("assets/images/bell-active.png"),
            //   radius: 25,
            // ),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  shape: BoxShape.circle),
              child: Icon(
                CupertinoIcons.bell,
                color: appPrimaryColor,
              ),
            ),
            const HorizontalSpacing(),
            const HorizontalSpacing(),
            Expanded(
                child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                        border: Border(
                            bottom: BorderSide(color: Colors.grey.shade200))),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notify.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          notify.message,
                          maxLines: 2,
                          softWrap: true,
                          overflow: TextOverflow.ellipsis,
                          style:
                              const TextStyle(fontSize: 14, color: Colors.grey),
                        )
                      ],
                    )))
          ],
        ));
  }
}
