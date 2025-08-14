import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoSearchTextField(
      prefixIcon: const Icon(
        CupertinoIcons.search,
        size: 30,
      ),
      backgroundColor: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      borderRadius: BorderRadius.circular(10),
    );
  }
}
