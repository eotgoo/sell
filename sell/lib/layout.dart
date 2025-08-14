import 'package:flutter/material.dart';
import 'package:sell/constant.dart';
import 'package:sell/home/index.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sell/info/index.dart';
import 'package:sell/notification/index.dart';
import 'package:sell/order/index.dart';
import 'package:sell/message/index.dart';

class LayoutView extends StatefulWidget {
  @override
  _LayoutViewState createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int _selectedIndex = 0;
  var iconSize = 20.0;
  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.bold);
  static const List<Widget> _widgetOptions = <Widget>[
    HomeView(),
    OrderListView(),
    ChatView(),
    NotificationListView(),
    InfoView()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: appBackgroundColor,
        type: BottomNavigationBarType.fixed,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Container(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Image.asset(
                  _selectedIndex == 0
                      ? "assets/images/home-active.png"
                      : "assets/images/home-inactive.png",
                  width: iconSize,
                  color: _selectedIndex == 0 ? appPrimaryColor : Colors.grey,
                )),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Container(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Image.asset(
                  _selectedIndex == 1
                      ? "assets/images/list-active.png"
                      : "assets/images/list-inactive.png",
                  color: _selectedIndex == 1 ? appPrimaryColor : Colors.grey,
                  width: iconSize,
                )),
            label: 'Order',
          ),
          BottomNavigationBarItem(
            icon: Container(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Image.asset(
                  _selectedIndex == 2
                      ? "assets/images/message-active.png"
                      : "assets/images/message-inactive.png",
                  width: iconSize,
                  color: _selectedIndex == 2 ? appPrimaryColor : Colors.grey,
                )),
            label: 'Message',
          ),
          BottomNavigationBarItem(
            icon: Container(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Image.asset(
                  _selectedIndex == 3
                      ? "assets/images/bell-active.png"
                      : "assets/images/bell-inactive.png",
                  width: iconSize,
                  color: _selectedIndex == 3 ? appPrimaryColor : Colors.grey,
                )),
            label: 'Alert',
          ),
          BottomNavigationBarItem(
            icon: Container(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Image.asset(
                  _selectedIndex == 4
                      ? "assets/images/user-active.png"
                      : "assets/images/user-inactive.png",
                  width: iconSize,
                  color: _selectedIndex == 4 ? appPrimaryColor : Colors.grey,
                )),
            label: 'Info',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedFontSize: 12,
        selectedItemColor: appPrimaryColor,
        unselectedItemColor: Colors.grey,
        // selectedItemColor: Colors.amber[800],
        onTap: _onItemTapped,
      ),
    );
  }
}
