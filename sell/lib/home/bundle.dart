import 'dart:convert';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sell/models/product.dart';

import '../constant.dart';
import '../models/chat.dart';
import '../product/list.dart';
import '../product/show.dart';

class BundleDealComponent extends StatefulWidget {
  const BundleDealComponent({super.key});

  @override
  State<BundleDealComponent> createState() => _BundleDealComponentState();
}

class _BundleDealComponentState extends State<BundleDealComponent> {
  Future<List<Product>> loadData() async {
    final String response =
        await rootBundle.loadString('assets/json/products.json');

    final Map<String, dynamic> data = json.decode(response);

    final List<dynamic> dataJson = data['products'];

    return dataJson.map((json) => Product.fromJson(json)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
          padding: EdgeInsets.symmetric(horizontal: 0, vertical: 16),
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    "Bundle Deals",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w900),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => ProductListView()));
                    },
                    child: const Text(
                      "More Product",
                      style: TextStyle(
                          color: appPrimaryColor, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              )
            ],
          )),
      FutureBuilder(
          future: loadData(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Container(
                height: 220,
                width: MediaQuery.of(context).size.width,
                child: ListView.builder(
                  padding: EdgeInsets.all(0),
                  scrollDirection: Axis.horizontal,
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    Product product = snapshot.data![index];
                    return productCard(product);
                  },
                ),
              );
            } else if (snapshot.hasError) {
              return Text(snapshot.error.toString());
            } else {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
          }),
    ]);
  }

  Widget productCard(Product product) {
    return GestureDetector(
        onTap: () {
          Navigator.of(context).push(CupertinoPageRoute(
              builder: (context) => ProductView(product: product)));
        },
        child: Container(
            padding: const EdgeInsets.only(right: 10),
            width: 150,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 150,
                  height: 150,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(image: AssetImage(product.image))),
                ),
                const SizedBox(height: 10),
                Text(
                  product.name,
                  maxLines: 1,
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
                Text(
                  product.price,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                Text(
                  product.ordered,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                )
              ],
            )));
  }
}
