import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constant.dart';
import '../component/button.dart';
import '../component/spacing.dart';
import '../component/textfield.dart';
import '../component/typography.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  bool agree = true;
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
        backgroundColor: Colors.white,
        child: SafeArea(
            child: Scaffold(
                backgroundColor: Colors.white,
                body: SingleChildScrollView(
                    child: Container(
                        padding: appPadding,
                        width: MediaQuery.of(context).size.width,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            const AppLargeTitle(text: "Create Account"),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            Container(
                              child: const Text(
                                "Fill your information below",
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey),
                              ),
                              alignment: Alignment.center,
                            ),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Name"),
                                const VerticalSpacing(),
                                AppTextField(
                                    hint: "Ex. Martin",
                                    controller: TextEditingController(text: ""))
                              ],
                            ),
                            const VerticalSpacing(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Email"),
                                const VerticalSpacing(),
                                AppTextField(
                                    hint: "example@gmail.com",
                                    controller: TextEditingController(text: ""))
                              ],
                            ),
                            const VerticalSpacing(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Password"),
                                const VerticalSpacing(),
                                AppPasswordField(
                                    controller: TextEditingController(text: ""))
                              ],
                            ),
                            const VerticalSpacing(),
                            Container(
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    CupertinoCheckbox(
                                        focusColor: appPrimaryColor,
                                        activeColor: appPrimaryColor,
                                        value: agree,
                                        onChanged: (value) => {
                                              if (value != null)
                                                {
                                                  setState(() {
                                                    agree = value;
                                                  })
                                                }
                                            }),
                                    const Text("Agree with "),
                                    GestureDetector(
                                      onTap: () {},
                                      child: const Text(
                                        "Term & Condition",
                                        style: TextStyle(
                                          color: appPrimaryColor,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    )
                                  ],
                                )),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            AppButton(
                                title: "CONFIRM",
                                onTap: () {
                                  Navigator.of(context)
                                      .pushReplacementNamed("/home");
                                }),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            Container(
                                alignment: Alignment.center,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      " Don't have an account? ",
                                      style: TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                    GestureDetector(
                                      child: const Text(
                                        "Sign In",
                                        style: TextStyle(
                                            color: appPrimaryColor,
                                            fontWeight: FontWeight.w600,
                                            decoration:
                                                TextDecoration.underline),
                                      ),
                                      onTap: () {
                                        Navigator.of(context)
                                            .pushReplacementNamed("/signin");
                                      },
                                    )
                                  ],
                                )),
                          ],
                        ))))));
  }
}
