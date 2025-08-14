import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sell/address/create.dart';
import 'package:sell/component/button.dart';
import 'package:sell/constant.dart';

import '../models/address.dart';

class AddressListView extends StatefulWidget {
  const AddressListView({super.key});

  @override
  State<AddressListView> createState() => _AddressListViewState();
}

class _AddressListViewState extends State<AddressListView> {
  Future<List<Address>> loadData() async {
    final String response =
        await rootBundle.loadString('assets/json/address.json');

    final Map<String, dynamic> data = json.decode(response);

    final List<dynamic> dataJson = data['address'];

    return dataJson.map((json) => Address.fromJson(json)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text("Addresss"),
          backgroundColor: Colors.white,
        ),
        child: SafeArea(
            child: Scaffold(
                bottomNavigationBar: Container(
                  padding: EdgeInsets.all(16),
                  child: AppButton(
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => AddressCreateView()));
                    },
                    title: "+ Add new address",
                  ),
                ),
                backgroundColor: appBackgroundColor,
                body: FutureBuilder<List<Address>>(
                  future: loadData(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context, index) {
                            Address addr = snapshot.data![index];
                            return addressCard(addr);
                          });
                    } else if (snapshot.hasError) {
                      return Center(child: Text(snapshot.error.toString()));
                    } else {
                      return const Center(child: CircularProgressIndicator());
                    }
                  },
                ))));
  }

  Widget addressCard(Address addr) {
    return GestureDetector(
        onTap: () {
          // Navigator.of(context).push(
          //     CupertinoPageRoute(builder: (context) => const MessageView()));
        },
        child: Container(
            padding: EdgeInsets.all(16),
            color: Colors.white,
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                  child: Container(
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  // border:
                  //     Border(bottom: BorderSide(color: Colors.grey.shade200)),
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
                          addr.name,
                          style: const TextStyle(
                              color: Colors.black, fontWeight: FontWeight.w600),
                        ),
                        Text(
                          addr.phone,
                          style: TextStyle(color: Colors.grey),
                        )
                      ],
                    )),
                    Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "Default",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ))
                  ],
                ),
              ))
            ])));
  }
}
