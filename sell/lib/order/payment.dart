import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sell/component/spacing.dart';
import 'package:sell/constant.dart';

class PaymentView extends StatefulWidget {
  const PaymentView({super.key});

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text("Payment Methods"),
        backgroundColor: Colors.white,
        border: Border(bottom: BorderSide.none),
      ),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: appBackgroundColor,
          body: SingleChildScrollView(
              child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // const Text("Choose Payment Methods"),
                paymentCard("assets/images/visa.png", "**** **** **** 5976",
                    "Expire 04/26"),
                paymentCard("assets/images/mastercard.png",
                    "**** **** **** 5976", "Expire 04/26"),
                paymentCard(
                    "assets/images/paypal.png", "test@mail.com", "*******")
              ],
            ),
          )),
        ),
      ),
    );
  }

  Widget paymentCard(image, title, subtitle) {
    return Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: appBorderRadius,
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.shade200,
                  offset: Offset(2, 2),
                  blurRadius: 10)
            ]),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              image,
              width: 50,
            ),
            HorizontalSpacing(),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  )
                ],
              ),
            ),
            Icon(
              Icons.edit,
              color: appPrimaryColor,
            )
          ],
        ));
  }
}
