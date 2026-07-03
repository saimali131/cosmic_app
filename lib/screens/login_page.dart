import 'package:cosmic_app/component/every-shape.dart';
import 'package:cosmic_app/screens/bottom-navigation-bar.dart';
import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
   

    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: height * 1,
            width: width * 1,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/main.jpeg"),
                filterQuality: FilterQuality.high,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: height * 0.1,
            left: width * 0.31,
            child: Text(
              "Cosmic",
              style: TextStyle(
                fontSize: 50,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: height * 0.16,
            left: width * 0.31,
            child: Text(
              "Free flutter app UI tamplet",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Positioned(
            top: height * 0.3,
            left: width * 0.1,
            child: Text(
              "Sign in",
              style: TextStyle(
                fontSize: 40,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: height * 0.39,
            left: width * 0.08,
            child: Everyshape(
              height: height * 0.07,
              width: width * 0.8,
              text: "saimali123@gmail.com",
              textcolor: Colors.white,
              containercolor: Colors.transparent,
              textalign: Alignment.centerLeft,
              fontWeight: FontWeight.normal,
              textsize: 22,
            ),
          ),
          Positioned(
            top: height * 0.47,
            left: width * 0.08,
            child: Everyshape(
              height: height * 0.07,
              width: width * 0.8,
              text: "saim778899",
              textcolor: Colors.white,
              containercolor: Colors.transparent,
              textalign: Alignment.centerLeft,
              textsize: 22,
              fontWeight: FontWeight.normal,
            ),
          ),
          Positioned(
            top: height * 0.57,
            left: width * 0.08,
            child: Text(
              "Forgot password?",
              style: TextStyle(
                fontSize: 22,
                color: const Color.fromARGB(255, 183, 186, 212),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: height * 0.6,
            left: width * 0.08,
            child: GestureDetector(
              onTap: () {
                print("hi");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BottomNavBarExample(),
                  ),
                );
              },
              child: Everyshape(
                height: height * 0.07,
                width: width * 0.8,
                text: "Sign in",
                textcolor: Colors.white,
                containercolor: const Color.fromARGB(255, 104, 157, 248),
                textalign: Alignment.center,
                textsize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: height * 0.71,
            left: width * 0.1,
            child: Text(
              "───────── or sign in using ─────────",
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: height * 0.8,
            left: width * 0.35,
            child: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage("images/google.png"),
            ),
          ),
          Positioned(
            top: height * 0.8,
            left: width * 0.53,
            child: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage("images/facebook.png"),
            ),
          ),
          Positioned(
            top: height * 0.9,
            left: width * 0.2,
            child: Text(
              "Did not have account?",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
          Positioned(
            top: height * 0.897,
            left: width * 0.62,
            child: Text(
              "Sign up",
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
