import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sell/component/button.dart';
import 'package:sell/component/spacing.dart';
import 'package:sell/component/textfield.dart';

import '../constant.dart';

class AddressCreateView extends StatefulWidget {
  const AddressCreateView({super.key});

  @override
  State<AddressCreateView> createState() => _AddressCreateViewState();
}

class _AddressCreateViewState extends State<AddressCreateView> {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        backgroundColor: Colors.white,
        navigationBar: CupertinoNavigationBar(
          backgroundColor: Colors.white,
          border: appNonBorder,
          middle: Text("Add new address"),
        ),
        child: SafeArea(
          child: Scaffold(
            body: SingleChildScrollView(
              child: Container(
                child: Column(
                  children: [
                    const VerticalSpacing(),
                    Container(
                      padding: EdgeInsets.all(16),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Contact Information",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const VerticalSpacing(),
                          // AppTextField(controller: TextEditingController()),
                          AppTextField2(
                            controller: TextEditingController(),
                            hint: "Contact name*",
                          ),
                          const VerticalSpacing(),
                          AppTextField2(
                            controller: TextEditingController(),
                            hint: "Phone number*",
                          ),
                        ],
                      ),
                    ),
                    const VerticalSpacing(),
                    Container(
                      padding: EdgeInsets.all(16),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Shipping Address",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const VerticalSpacing(),
                          // AppTextField(controller: TextEditingController()),
                          AppTextField2(
                            controller: TextEditingController(),
                            hint: "Street address ",
                          ),
                          const VerticalSpacing(),
                          AppTextField2(
                            controller: TextEditingController(),
                            hint: "City",
                          ),
                          const VerticalSpacing(),
                          AppTextField2(
                            controller: TextEditingController(),
                            hint: "Zip/postal Code",
                          ),
                        ],
                      ),
                    ),
                    VerticalSpacing(),
                    Container(
                      padding: EdgeInsets.all(16),
                      child: AppButton(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        title: "Cofnirm",
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
