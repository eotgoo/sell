import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../constant.dart';
import '../component/button.dart';
import '../component/spacing.dart';
import '../component/textfield.dart';
import '../component/typography.dart';

class SigninView extends StatefulWidget {
  const SigninView({super.key});

  @override
  State<SigninView> createState() => _SigninViewState();
}

class _SigninViewState extends State<SigninView> {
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
                            const AppLargeTitle(text: "Sign In"),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            const Text("Hi Welcome back, you've been missed"),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Email"),
                                const VerticalSpacing(),
                                AppTextField(
                                    controller: TextEditingController(
                                        text: "admin@admin.com"))
                              ],
                            ),
                            const VerticalSpacing(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Password"),
                                const VerticalSpacing(),
                                AppPasswordField(
                                    controller:
                                        TextEditingController(text: "000000"))
                              ],
                            ),
                            const VerticalSpacing(),
                            const VerticalSpacing(),
                            Container(
                              alignment: Alignment.centerRight,
                              child: const Text(
                                "Forgot Pasword",
                                style: TextStyle(
                                    color: appPrimaryColor,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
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
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 2,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        color: Colors.grey.shade200,
                                      ),
                                    ),
                                    const Text(
                                      " Or sign in with ",
                                      style: TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 2,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        color: Colors.grey.shade200,
                                      ),
                                    ),
                                  ],
                                )),
                            const VerticalSpacing(),
                            const Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.facebook,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                                SizedBox(width: 5),
                                Icon(
                                  Icons.apple,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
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
                                        "Sign Up",
                                        style: TextStyle(
                                            color: appPrimaryColor,
                                            fontWeight: FontWeight.w600,
                                            decoration:
                                                TextDecoration.underline),
                                      ),
                                      onTap: () {
                                        Navigator.of(context)
                                            .pushReplacementNamed("/signup");
                                      },
                                    )
                                  ],
                                )),
                          ],
                        ))))));
  }
}
