import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../constant.dart';

class AppTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  const AppTextField({super.key, this.hint = "", required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
          color: Colors.grey.shade200, borderRadius: appBorderRadius),
      child: TextField(
          controller: controller,
          decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade500))),
    );
  }
}

class AppTextField2 extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  const AppTextField2({super.key, this.hint = "", required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
        decoration: InputDecoration(
            hintText: hint,
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6)),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(6))));
  }
}

class AppPasswordField extends StatelessWidget {
  final TextEditingController controller;
  const AppPasswordField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
          color: Colors.grey.shade200, borderRadius: appBorderRadius),
      child: TextField(
          controller: controller,
          obscureText: true,
          decoration: InputDecoration(
            border: InputBorder.none,
            // suffixIcon: GestureDetector(
            //   child: Icon(Icons.remove_red_eye),
            //   onTap: () {

            //   },
            // )
          )),
    );
  }
}
