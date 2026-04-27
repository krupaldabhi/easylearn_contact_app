import 'package:easylearn_contact_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

import '../main_screens/home_screen.dart';
import 'login_screen.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool isVisibleConfirmPassword = true;
  bool isVisiblePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text(
          "Register",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          "Register Here",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800 ,color: Colors.black),
                        ),
                      ),

                      // TODO  User Name
                      TextFormField(
                        controller: userNameController,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          icon: Icon(Icons.person , color: AppColors.primaryColor,
),
                          hintText: "User Name",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                      // Mobile Number
                      TextFormField(
                        maxLength: 10,
                        controller: contactController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          icon: Icon(Icons.call),
                          hintText: "Contact Number",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                      // Email Address
                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          icon: Icon(Icons.email),
                          hintText: "Email Address",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                      // TODO Password
                      TextFormField(
                        obscureText: isVisiblePassword ? true : false,
                        controller: passwordController,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                if (isVisiblePassword == false) {
                                  isVisiblePassword = true;
                                } else if (isVisiblePassword == true) {
                                  isVisiblePassword = false;
                                }
                              });
                            },
                            icon: Icon(
                              isVisiblePassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                          ),

                          icon: Icon(Icons.lock),
                          hintText: "Password",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                      // Confirm Password
                      TextFormField(
                        obscureText: isVisibleConfirmPassword ? true : false,
                        controller: confirmPasswordController,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                if (isVisibleConfirmPassword == false) {
                                  isVisibleConfirmPassword = true;
                                } else if (isVisibleConfirmPassword == true) {
                                  isVisibleConfirmPassword = false;
                                }
                              });
                            },
                            icon: Icon(
                              isVisibleConfirmPassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                          ),

                          icon: Icon(Icons.lock),
                          hintText: "Confirm   Password",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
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
                              Navigator.push(context,
                                  MaterialPageRoute(builder:(context)
                                  => LoginScreen(), ));
                            },
                            child: Text(
                              "Login",
                              style: TextStyle(color: AppColors.primaryColor,
),
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          print("Botton Pressed");
                          print(
                            "User Name is Here => ${userNameController.text.toString()}",
                          );
                          print(
                            "Contact Number is Here => ${contactController.text.toString()}",
                          );
                          print(
                            "Email Address is Here => ${emailController.text.toString()}",
                          );
                          print(
                            "Password is Here =>  ${passwordController.text.toString()}",
                          );
                          print(
                            "Confirm Password is Here => ${confirmPasswordController.text.toString()}",
                          );



                          // TODO Every Field Is Not blacnk
                          if (userNameController.text.isNotEmpty &&
                              contactController.text.isNotEmpty &&
                              emailController.text.isNotEmpty &&
                              passwordController.text.isNotEmpty &&
                              confirmPasswordController.text.isNotEmpty) {
                            print("All Field Are Valid");

                            // Contact
                            if (contactController.text.length == 10) {
                              print("Sucess To 10 DIgits");

                              if (passwordController.text ==
                                  confirmPasswordController.text) {
                                print("All Field Is Validate");
                                Navigator.push(context, MaterialPageRoute(builder:(context) => HomeScreen(), ));


                              } else {
                                print(
                                  Get.snackbar(
                                    "Error",
                                    "Password And Confirm password Should Be same ",
                                    snackPosition: SnackPosition.BOTTOM,
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                  ),
                                );
                              }
                            } else {
                              print("Contact Number Must be 10 Digits");
                              Get.snackbar(
                                "Error",
                                "Contant Number MustBe 10 Digits",
                                snackPosition: SnackPosition.BOTTOM,
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                              );
                            }
                          } else {
                            print("All Field Is reqired");
                            Get.snackbar(
                              "Error",
                              "All Fields Required",
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                            );
                          }
                          // TODO Password And Confrim password must Mached
                        },
                        child: Container(
                          height: 50,
                          width: double.infinity,

                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,

                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Center(
                            child: Text(
                              "Register",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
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
