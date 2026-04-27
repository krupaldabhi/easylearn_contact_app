import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor:  Color(0XFFA02C22),
        title: Text("Home Screen",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w800,fontSize: 25),),
      ),
      // drawer: ,
      body: Column(
        children: [
          Container(
            height: 500,
            width: double.infinity,
            decoration: BoxDecoration(
              color:  Color(0XFFA02C22),
              borderRadius: BorderRadius.circular(12)
            ),
            child: Column(
              children: [
                Image(image: AssetImage("assets/images/Cources.png"))
              ],
            ),
          ),
        ],
      ),
    );
  }
}
