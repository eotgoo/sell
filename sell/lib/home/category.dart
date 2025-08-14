import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sell/models/category.dart';

import '../models/product.dart';
import '../product/show.dart';

class CategoryComponent extends StatefulWidget {
  const CategoryComponent({super.key});

  @override
  State<CategoryComponent> createState() => _CategoryComponentState();
}

class _CategoryComponentState extends State<CategoryComponent> {
  Future<List<Category>> loadData() async {
    final String response =
        await rootBundle.loadString('assets/json/categories.json');

    final Map<String, dynamic> data = json.decode(response);

    final List<dynamic> dataJson = data['categories'];

    return dataJson.map((json) => Category.fromJson(json)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
          padding: EdgeInsets.symmetric(horizontal: 0, vertical: 16),
          width: MediaQuery.of(context).size.width,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Shop by categories",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w900),
              ),
            ],
          )),
      FutureBuilder(
          future: loadData(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Container(
                height: 200,
                width: MediaQuery.of(context).size.width,
                child: ListView.builder(
                  padding: EdgeInsets.all(0),
                  scrollDirection: Axis.horizontal,
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    Category category = snapshot.data![index];
                    return categoryCard(category);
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

  Widget categoryCard(Category category) {
    return GestureDetector(
        onTap: () {
          // Navigator.of(context).push(CupertinoPageRoute(
          //     builder: (context) => ProductView(product: product)));
        },
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          fit: StackFit.loose,
          children: [
            Container(
                // alignment: Alignment.topCenter,
                // padding: const EdgeInsets.only(right: 10),
                width: 100,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                          color: Colors.red,
                          // borderRadius: BorderRadius.circular(12),
                          // shape: BoxShape.circle,
                          image: DecorationImage(
                              image: AssetImage(category.image),
                              fit: BoxFit.contain)),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      category.name,
                      maxLines: 1,
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                )),
            // Container(
            //   width: 50,
            //   height: 50,
            //   decoration: BoxDecoration(
            //       // shape: BoxShape.circle,
            //       image: DecorationImage(
            //           image: AssetImage(category.image), fit: BoxFit.contain)),
            // ),
          ],
        ));
  }
}
