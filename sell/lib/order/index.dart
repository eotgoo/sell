import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sell/component/spacing.dart';
import 'package:sell/constant.dart';
import 'package:sell/order/payment.dart';
import 'package:sell/order/show.dart';

import '../component/button.dart';
// import '../models/Order.dart';
import '../models/order.dart';
import '../models/product.dart';

class OrderListView extends StatefulWidget {
  const OrderListView({super.key});

  @override
  State<OrderListView> createState() => _OrderListViewState();
}

class _OrderListViewState extends State<OrderListView>
    with TickerProviderStateMixin {
  late final TabController _tabController;
  List<Order> orders = [
    Order(
      "",
      "Blue Shirt",
      "Order-1.png",
      Product(
          "1",
          "Labubu clothing 17cm mini plush Doll Clothes Outfit Accessories macaron labubu Clothes Strap Pants handmade bento kpop",
          "sample-1.jpeg",
          "\$68",
          "15",
          1),
    ),
    Order(
      "",
      "Blue Shirt",
      "Order-1.png",
      Product("2", "Jean Shirt", "product-1.png", "\$68", "15", 2),
    ),
    Order(
      "",
      "Blue Shirt",
      "Order-1.png",
      Product("3", "Jean Shirt", "product-2.png", "\$68", "15", 2),
    ),
  ];
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text("My Purchases"),
          trailing: IconButton(
            icon: Icon(
              CupertinoIcons.search,
              size: 25,
            ),
            onPressed: () {},
          ),
          backgroundColor: Colors.white,
          border: Border(bottom: BorderSide.none),
        ),
        child: SafeArea(
            child: Scaffold(
          backgroundColor: appBackgroundColor,
          body: Container(
              child: Column(
            children: [
              Container(
                color: Colors.white,
                child: TabBar.secondary(
                  isScrollable: true,
                  automaticIndicatorColorAdjustment: true,
                  indicatorSize: TabBarIndicatorSize.label,
                  tabAlignment: TabAlignment.start,
                  controller: _tabController,
                  dividerColor: Colors.white,
                  indicatorColor: appPrimaryColor,
                  tabs: const <Widget>[
                    Tab(text: 'To Pay'),
                    Tab(text: 'To Ship'),
                    Tab(text: 'To Receive'),
                    Tab(text: 'Return/Refund'),
                    Tab(text: 'Completed'),
                    Tab(text: 'Cancelled'),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: TabBarView(
                  controller: _tabController,
                  children: <Widget>[
                    orderComponent(orders),
                    // You can filter order status here like
                    orderComponent(orders
                        .where((element) => element.price == 300)
                        .toList()),

                    orderComponent(orders),
                    orderComponent(orders),
                    orderComponent(orders),
                    orderComponent(orders),
                  ],
                ),
              ),
            ],
          )),
        )));
  }

  Widget orderComponent(List<Order> orders) {
    return orders.isNotEmpty
        ? ListView.builder(
            shrinkWrap: true,
            itemCount: orders.length,
            itemBuilder: (context, index) {
              Order order = orders[index];

              return orderCard(order);
            })
        : Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/empty.png",
                width: 70,
              ),
              SizedBox(height: 10),
              const Text(
                "No Orders in this account",
                style: TextStyle(fontSize: 17, color: Colors.black),
              ),
              const Text(
                "If you remember order before , switch account or Q&A",
                style: TextStyle(fontSize: 13, color: Colors.grey),
              )
            ],
          );
  }

  Widget orderCard(Order order) {
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: GestureDetector(
            onTap: () {
              Navigator.of(context).push(CupertinoPageRoute(
                  builder: (context) => OrderView(
                        order: order,
                        // order: order,
                      )));
            },
            child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                    // border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                        padding: EdgeInsets.only(bottom: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Row(
                              children: [
                                Icon(
                                  Icons.shopify_outlined,
                                  color: Colors.purple,
                                ),
                                Text("NIKE OFFICIAL STORE")
                              ],
                            ),
                            Text(
                              "Completed",
                              style: TextStyle(color: appPrimaryColor),
                            )
                          ],
                        )),
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey.shade200),
                                image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: AssetImage(
                                      "assets/images/${order.product.image}",
                                    ))),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                order.product.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600),
                              ),
                              const Text(
                                "White - L",
                                style:
                                    TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                              Text(
                                "3 Pcs",
                                style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.orange,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          )),
                        ]),
                    const VerticalSpacing(),
                    const VerticalSpacing(),
                    SizedBox(
                      height: 40,
                      width: MediaQuery.of(context).size.width,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                              width: 130,
                              child: AppButton(
                                  title: "Edit Address",
                                  fontColor: appPrimaryColor,
                                  color: Colors.grey.shade100,
                                  onTap: () {})),
                          const HorizontalSpacing(),
                          SizedBox(
                              width: 130,
                              child: AppButton(
                                  title: "Pay now",
                                  onTap: () {
                                    Navigator.of(context).push(
                                        CupertinoPageRoute(
                                            builder: (context) =>
                                                PaymentView()));
                                  }))
                        ],
                      ),
                    )
                  ],
                ))));
  }
}
