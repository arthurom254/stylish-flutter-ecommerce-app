import 'package:flutter/material.dart';
import 'package:stylish/const/colors.dart';
import 'package:stylish/utils/fontstyle.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fontStyle = StylishFontStyle();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome\nBack!",
                  style: fontStyle.montserratStyle(
                    color: Color(0xFF000000),
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                ),
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(vertical: 32),
                  child: Column(
                    spacing: 32,
                    children: [
                      SizedBox(
                        height: 55,
                        child: TextFormField(
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Color(StylishColors().inputFillColor),
                            prefixIcon: Icon(Icons.person),
                            suffixIcon: null,
                            hintText: "Username or Email",
                            // helperText: "Username",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Color(StylishColors().inputStrokeColor),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 75,
                        child: TextFormField(
                          obscureText: true,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Color(StylishColors().inputFillColor),
                            prefixIcon: Icon(Icons.lock),
                            suffixIcon: Icon(Icons.remove_red_eye_sharp),
                            hintText: "Password",
                            helper: SizedBox(
                              width: double.infinity,
                              height: 15,
                              child: Text(
                                "Forgot Password?",
                                textAlign: TextAlign.right,
                                style: fontStyle.montserratStyle(
                                  fontSize: 12,
                                  color: Color(StylishColors().primaryColor),
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Color(StylishColors().inputStrokeColor),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),

                      Container(
                        height: 55,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(StylishColors().primaryColor),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Center(
                          child: Text(
                            "Login",
                            style: fontStyle.montserratStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Column(
                          spacing: 32,
                          children: [
                            Text(
                              "- OR Continue with -",
                              style: fontStyle.montserratStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.normal,
                              ),
                            ),

                            // Expanded(
                            //   child:
                            Row(
                              spacing: 16,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 55,
                                  height: 55,
                                  decoration: BoxDecoration(
                                    border: BoxBorder.all(
                                      color: Color(
                                        StylishColors().primaryColor,
                                      ),
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(50),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFFFCF3F6),
                                        Color(0xFFFCF3F4),
                                      ],
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Image.network(
                                      "https://img.icons8.com/?size=512&id=17949&format=png",
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 55,
                                  height: 55,
                                  decoration: BoxDecoration(
                                    border: BoxBorder.all(
                                      color: Color(
                                        StylishColors().primaryColor,
                                      ),
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(50),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFFFCF3F6),
                                        Color(0xFFFCF3F4),
                                      ],
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Image.network(
                                      "https://img.icons8.com/?size=512&id=30840&format=png",
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 55,
                                  height: 55,
                                  decoration: BoxDecoration(
                                    border: BoxBorder.all(
                                      color: Color(
                                        StylishColors().primaryColor,
                                      ),
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(50),
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFFFCF3F6),
                                        Color(0xFFFCF3F4),
                                      ],
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Image.network(
                                      "https://img.icons8.com/?size=512&id=118466&format=png",
                                      color: Color(0xFF3D4DA6),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // ),
                            Text("Create An Account Sign Up"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
