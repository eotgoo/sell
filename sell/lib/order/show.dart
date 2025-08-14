import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../component/button.dart';
import '../component/qr.dart';
import '../component/spacing.dart';
import '../constant.dart';
import '../models/order.dart';

class OrderView extends StatefulWidget {
  final Order order;
  const OrderView({super.key, required this.order});

  @override
  State<OrderView> createState() => _OrderViewState();
}

class _OrderViewState extends State<OrderView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        backgroundColor: appPrimaryColor,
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
            "Order Detail",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: appPrimaryColor,
          border: appNonBorder,
        ),
        child: SafeArea(
          // top: false,
          bottom: false,
          child: Scaffold(
              backgroundColor: appBackgroundColor,
              body: Stack(children: [
                Column(
                  children: [
                    Container(
                      height: 120,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                          color: appPrimaryColor,
                          // borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage("assets/images/bg.png"))),
                    ),
                  ],
                ),
                Positioned(
                    top: 10,
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height - 120,
                      child: SingleChildScrollView(
                          child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Container(
                          width: MediaQuery.of(context).size.width - 32,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade200),
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10)),
                          child: Column(
                            // crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                      decoration: BoxDecoration(
                                        borderRadius: appBorderRadius,
                                        image: DecorationImage(
                                            image: AssetImage(
                                                "assets/images/${widget.order.product.image}")),
                                      ),
                                      height: 100,
                                      width: 100),
                                  Expanded(
                                      child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          widget.order.product.name,
                                          style: TextStyle(
                                              fontSize: 14, color: Colors.grey),
                                        ),
                                        const VerticalSpacing(),
                                        Text(
                                          "${widget.order.product.price} x 2",
                                          style: const TextStyle(
                                            // fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        )
                                      ],
                                    ),
                                  ))
                                ],
                              ),
                              VerticalSpacing(),
                              item("Order ID", widget.order.name),
                              item("Shop", "SMALL CAR"),
                              item("Address",
                                  "4270 Nixon Avenue, Ohio, United State"),
                              item("Order At", "2024-01-01 08:30"),
                              item("Payment At", ""),
                              const VerticalSpacing(),
                              Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                          color: Colors.grey.shade200)),
                                  child: Column(
                                    children: [
                                      item("Product Price", "\$300"),
                                      item("Shipping Fee", "+ \$2"),
                                      item("Tax", "\$0"),
                                      item("Discount", "- \$30"),
                                      item("Total Paid", "\$270"),
                                    ],
                                  )),
                              const VerticalSpacing(),
                              VerticalSpacing(),
                              VerticalSpacing(),
                              AppButton(title: "Pay Now", onTap: () {})
                            ],
                          ),
                        ),
                      )),
                    ))
              ])),
        ));
  }

  Widget item(title, value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          title,
          style: TextStyle(
              color: Colors.grey.shade700, fontWeight: FontWeight.w600),
        ),
        const HorizontalSpacing(),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        )
      ]),
    );
  }
}
