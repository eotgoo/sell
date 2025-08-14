import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sell/constant.dart';
import 'package:sell/product/list.dart';
import 'package:sell/product/show.dart';

import '../models/product.dart';

class SuperDealComponent extends StatefulWidget {
  const SuperDealComponent({super.key});

  @override
  State<SuperDealComponent> createState() => _SuperDealComponentState();
}

class _SuperDealComponentState extends State<SuperDealComponent> {
  Future<List<Product>> loadData() async {
    final String response =
        await rootBundle.loadString('assets/json/products.json');

    final Map data = json.decode(response);

    final List dataJson = data['products'];

    return dataJson
        .map((json) => Product.fromJson(json as Map<String, dynamic>))
        .where((element) => element.id.isNotEmpty)
        .toList();
  }

  @override
  void initState() {
    loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    "Super Deals",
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
                    child: Text(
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
              List<Product> products = snapshot.data!
                  .where((element) => element.category == 2)
                  .toList();
              return GridView.builder(
                primary: false,
                padding: const EdgeInsets.all(20),
                shrinkWrap: true,
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    crossAxisCount: 2),
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  Product product = products[index];
                  return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(CupertinoPageRoute(
                            builder: (context) =>
                                ProductView(product: product)));
                      },
                      child: Container(
                        height: 70,
                        width: 80,
                        decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade200),
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image: AssetImage(
                                  product.image,
                                ))),
                      ));
                },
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
}
