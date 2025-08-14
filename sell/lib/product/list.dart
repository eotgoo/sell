import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sell/constant.dart';

import '../models/product.dart';
import 'show.dart';

class ProductListView extends StatefulWidget {
  const ProductListView({super.key});

  @override
  State<ProductListView> createState() => _ProductListViewState();
}

class _ProductListViewState extends State<ProductListView> {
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
    return CupertinoPageScaffold(
        backgroundColor: Colors.white,
        navigationBar: CupertinoNavigationBar(
          backgroundColor: Colors.white,
          border: appNonBorder,
          middle: Text("List products"),
        ),
        child: SafeArea(
          child: Scaffold(
            backgroundColor: appBackgroundColor,
            body: SingleChildScrollView(
                child: Column(children: [
              FutureBuilder(
                  future: loadData(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      List<Product> products = snapshot.data!;
                      return GridView.builder(
                        primary: false,
                        padding: const EdgeInsets.all(10),
                        shrinkWrap: true,
                        itemCount: products.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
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
                                  alignment: Alignment.center,
                                  // height: 300,

                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.1),
                                            offset: Offset(1, 1))
                                      ]),
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: Image.asset(
                                          product.image,
                                          fit: BoxFit.cover,
                                          width:
                                              MediaQuery.of(context).size.width,
                                        ),
                                      ),
                                      // Container(
                                      //     //
                                      //     padding: EdgeInsets.all(0),
                                      //     decoration: BoxDecoration(
                                      //         color: Colors.amber),
                                      //     child: Container(
                                      //       height: 100,
                                      //       width: MediaQuery.of(context)
                                      //               .size
                                      //               .width *
                                      //           0.45,
                                      //       alignment: Alignment.center,
                                      //       decoration: BoxDecoration(
                                      //           color: Colors.grey.shade100,
                                      //           borderRadius:
                                      //               BorderRadius.circular(10),
                                      //           border: Border.all(
                                      //               color:
                                      //                   Colors.grey.shade200),
                                      //           image: DecorationImage(
                                      //               fit: BoxFit.cover,
                                      //               image: AssetImage(
                                      //                 product.image,
                                      //               ))),
                                      //     )),
                                      Container(
                                        child: Text(
                                          product.name,
                                          style: TextStyle(),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        padding: EdgeInsets.all(16),
                                      )
                                    ],
                                  )));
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
            ])),
          ),
        ));
  }
}
