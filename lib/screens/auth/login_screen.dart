import 'package:easylearn_contact_app/screens/auth/register.dart';
import 'package:easylearn_contact_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';

import '../main_screens/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isViewPassword = true;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contact Management app")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20,),
            Container(
              decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  // color: Color(0XFFA02C22),
// #7CE67A <- HTML COlor
// 0XFF 7CE67A <- Flutter Color Code
                  borderRadius: BorderRadius.circular(10)
              ),
              padding: EdgeInsets.all(20),
              child: Icon(Icons.school_rounded,color: Colors.white,size: 30,),
            ),
            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.only(left: 20, right: 20),
              child: Card(
                elevation: 10,
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Login",
                        textAlign: TextAlign.center,
                        // style: TextStyle(fontSize: 32),
                        style: GoogleFonts.poppins(
                          fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.blackColor
                        ),
                      ),
                      Text(
                        "Email Address",
                        style: GoogleFonts.poppins(
                          color: AppColors.blackColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600
                        ),
                        // style: TextStyle(
                        //   fontSize: 13,
                        //   fontWeight: FontWeight.w500,
                        //   color: Colors.black,
                        // ),
                      ),

                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: "Email Address",
                          border: OutlineInputBorder(
                            // default state (also fallback)
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        "Password",
                        style: GoogleFonts.poppins(
                            color: AppColors.blackColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600
                        ),
                      ),
                      TextFormField(
                        controller: passwordController,
                        obscureText: isViewPassword ? true : false,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              if (isViewPassword == true) {
                                setState(() {
                                  isViewPassword = false;
                                });
                              } else if (isViewPassword == false) {
                                setState(() {
                                  isViewPassword = true;
                                });
                              }
                            },
                            icon: Icon(
                              isViewPassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                          ),
                          hintText: "Password",
                          border: OutlineInputBorder(
                            // default state (also fallback)
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                      // SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "Forgot Password",
                              style: TextStyle(color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              // Navigator.push(context,
                              //     MaterialPageRoute(builder:(context)
                              //     => LoginScreen(), ));
                              Get.to(Register());
                            },
                            child: Text(
                              "Register",
                              style: TextStyle(color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      MaterialButton(
                        color: Color(0XFFA02C22),
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder:(context) => HomeScreen(), ));

                          print("EMail Address ${emailController.text}");
                          print("Password Address ${passwordController.text}");
                        },
                        child: Text(
                          "Login",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 10),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
