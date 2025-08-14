import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sell/constant.dart';
import 'package:sell/home/bundle.dart';
import 'package:sell/home/category.dart';
import 'package:sell/home/super.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        backgroundColor: Colors.white,
        // navigationBar: CupertinoNavigationBar(
        //   backgroundColor: appPrimaryColor,
        //   middle: Text("App"),
        //   border: Border(bottom: BorderSide.none),
        // ),
        child: SafeArea(
            // top: false,
            child: Scaffold(
                backgroundColor: Colors.white,
                body: SingleChildScrollView(
                    // padding: EdgeInsets.all(16),

                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        color: Colors.white,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundImage: NetworkImage(
                                      "https://zos.alipayobjects.com/rmsportal/ODTLcjxAfvqbxHnVXCYX.png"),
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Hello , John Doe",
                                        style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w700),
                                      ),
                                      const Text(
                                        "Los Angeles , US",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {},
                                  child: IconButton(
                                      onPressed: () {},
                                      icon: Image.asset(
                                        "assets/images/shopping-cart.png",
                                        width: 30,
                                        // color: Colors.grey.shade600,
                                      )),
                                )
                              ],
                            ),
                            SizedBox(height: 10),
                            CupertinoTextField(
                                placeholder: "Search Product ",
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(
                                        color: Colors.grey.shade200)),
                                suffix: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  child: Icon(
                                    CupertinoIcons.search,

                                    // size: 13,
                                  ),
                                )),
                            const SizedBox(height: 30),
                            Container(
                              // height: 120,
                              child: GridView.count(
                                primary: false,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                // padding: const EdgeInsets.all(0),
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 5,
                                crossAxisCount: 4,
                                children: <Widget>[
                                  menu(Icons.receipt, "Purchases", '/order'),
                                  menu(Icons.home, "Address", "/address"),
                                  menu(Icons.payment, "Payment", "/payment"),
                                  menu(CupertinoIcons.person_fill, "Info",
                                      "/info"),
                                ],
                              ),
                            ),
                            // Container(
                            //     decoration: BoxDecoration(
                            //         color: Colors.black,
                            //         borderRadius: BorderRadius.circular(10)),
                            //     padding: EdgeInsets.all(16),
                            //     child: Row(
                            //       children: [
                            //         SizedBox(
                            //           width: MediaQuery.of(context).size.width *
                            //               0.7,
                            //           child: Column(
                            //             crossAxisAlignment:
                            //                 CrossAxisAlignment.start,
                            //             children: [
                            //               Text(
                            //                 "T-Shirt",
                            //                 style: TextStyle(
                            //                     fontSize: 12,
                            //                     color: Colors.grey.shade100),
                            //               ),
                            //               const Text(
                            //                 "Learn here. Dream here. Develop here.",
                            //                 style: TextStyle(
                            //                     fontSize: 18,
                            //                     color: Colors.white,
                            //                     fontWeight: FontWeight.bold),
                            //               )
                            //             ],
                            //           ),
                            //         ),
                            //         Expanded(
                            //             child: Container(
                            //                 height: 100,
                            //                 width: 300,
                            //                 decoration: BoxDecoration(
                            //                     image: DecorationImage(
                            //                         fit: BoxFit.cover,
                            //                         image: AssetImage(
                            //                             "assets/images/banner.png")))))
                            //       ],
                            //     )),

                            const BundleDealComponent(),
                          ],
                        ),
                      ),
                      const SuperDealComponent(),
                    ])))));
  }

  Widget menu(icon, title, route) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 0),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              if (route != "") Navigator.of(context).pushNamed(route);
              // Navigator
            },
            child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  // borderRadius: BorderRadius.circular(10),
                  color: route != ""
                      ? appPrimaryColor.withOpacity(0.1)
                      : Colors.grey.shade200,
                  shape: BoxShape.circle,
                  // borderRadius: BorderRadius.circular(20),
                  // border:
                  //     Border.all(color: appPrimaryColor.withOpacity(0.2)
                  //     )
                ),
                child: Icon(
                  icon,
                  size: 30,
                  color: route != "" ? appPrimaryColor : Colors.grey,
                )),
          ),
          SizedBox(height: 5),
          Text(
            title,
            style: TextStyle(fontSize: 12),
          )
        ],
      ),
    );
  }
}
