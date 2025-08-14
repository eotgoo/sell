import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sell/constant.dart';

import '../models/product.dart';

class ProductView extends StatefulWidget {
  const ProductView({super.key, required this.product});
  final Product product;
  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        backgroundColor: Colors.white,
        navigationBar: CupertinoNavigationBar(
          leading: GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                    color: Colors.grey.shade100.withOpacity(0.7),
                    shape: BoxShape.circle),
                child: const Icon(
                  CupertinoIcons.chevron_left,
                  color: Colors.black,
                  size: 25,
                ),
              )),
          middle: const Text(
            "Product",
          ),
          backgroundColor: Colors.white.withOpacity(1),
          border: appNonBorder,
        ),
        child: SafeArea(
            top: false,
            child: Scaffold(
              backgroundColor: Colors.white,
              bottomNavigationBar: Container(
                  child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        child: CupertinoButton(
                          color: Colors.yellow.shade700,
                          child: Text(
                            "Add",
                            style: TextStyle(fontSize: 15),
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Container(
                        child: CupertinoButton(
                          color: appPrimaryColor,
                          child: Text(
                            "Buy now",
                            style: TextStyle(fontSize: 15),
                          ),
                          onPressed: () {},
                        ),
                      ),
                    )
                  ],
                ),
              )),
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      widget.product.image,
                      width: MediaQuery.of(context).size.width,
                      height: 350,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.product.price,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: appPrimaryColor),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Price show before tax, Extra 5% off with coin",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          SizedBox(height: 5),
                          Text(
                            widget.product.name,
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.",
                            style: TextStyle(fontSize: 13, color: Colors.grey),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: [
                              Text(
                                "Reviews",
                                style: TextStyle(fontWeight: FontWeight.w900),
                              ),
                              SizedBox(width: 10),
                              Container(
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                    color: Colors.green.shade100,
                                    borderRadius: BorderRadius.circular(4)),
                                child: Text(
                                  "All from verified purchases",
                                  style: TextStyle(fontSize: 10),
                                ),
                              ),
                            ],
                          ),
                          reviewStar(3),
                          Divider(
                            color: Colors.grey.shade100,
                          ),
                          reviewComponent(),
                          reviewComponent(),
                          reviewComponent(),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )));
  }

  Widget reviewStar(int score) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          for (int i = 0; i < score; i++)
            Icon(Icons.star_rounded, color: appPrimaryColor),
          for (int i = 0; i < (5 - score); i++)
            Icon(Icons.star_border_rounded,
                color: const Color.fromARGB(255, 131, 125, 125)),
        ],
      ),
    );
  }

  Widget reviewComponent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            "Very fast shipping, well package and even pop mart box inside plastic box ...."),
        Text(
          "S*** , 30 Jul 2024",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        Divider(
          color: Colors.grey.shade200,
        ),
      ],
    );
  }
}
