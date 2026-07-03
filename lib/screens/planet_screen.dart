import 'package:cosmic_app/screens/earth-screen.dart';
import 'package:cosmic_app/screens/mars_screen.dart';
import 'package:cosmic_app/screens/mercury_screen.dart';
import 'package:cosmic_app/screens/profile-screen.dart';
import 'package:cosmic_app/screens/venus-screen.dart';
import 'package:flutter/material.dart';

class PlanetScreen extends StatelessWidget {
  const PlanetScreen({super.key});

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
            left: 0,
            child: SizedBox(
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                      color: Colors.transparent,
                    ),
                    child: const Center(
                      child: Icon(Icons.menu, color: Colors.white, size: 24),
                    ),
                  ),

                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        "milky way",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Solar System",
                        style: TextStyle(
                          fontSize: 30,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Profilescreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        color: Colors.transparent,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: height * 0.2,
            left: 0,
            child: SizedBox(
              width: width,
              height: height * 0.1, // give bounded height
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal, // horizontal scroll
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Earthscreen(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20.0),
                        child: Container(
                          height: height * 0.07,
                          width: width * 0.35,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            borderRadius: BorderRadius.circular(30),
                            color: const Color.fromARGB(255, 36, 3, 59),
                          ),
                          child: const Center(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      "images/earth.jpeg",
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Text(
                                    "Earth",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white, // text color
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => VenusScreen(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Container(
                          height: height * 0.07,
                          width: width * 0.35,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            borderRadius: BorderRadius.circular(30),
                            color: const Color.fromARGB(255, 36, 3, 59),
                          ),
                          child: const Center(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      "images/earth.jpeg",
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Text(
                                    "Venus",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white, // text color
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MercuryScreen(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Container(
                          height: height * 0.07,
                          width: width * 0.35,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            borderRadius: BorderRadius.circular(30),
                            color: const Color.fromARGB(255, 36, 3, 59),
                          ),
                          child: const Center(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      "images/earth.jpeg",
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Text(
                                    "Mercury",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white, // text color
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => MarsScreen()),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10.0),
                        child: Container(
                          height: height * 0.07,
                          width: width * 0.35,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            borderRadius: BorderRadius.circular(30),
                            color: const Color.fromARGB(255, 36, 3, 59),
                          ),
                          child: const Center(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundImage: AssetImage(
                                      "images/earth.jpeg",
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Text(
                                    "Mars",
                                    style: TextStyle(
                                      fontSize: 23,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white, // text color
                                    ),
                                  ),
                                ],
                              ),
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
          Positioned(
            top: height * 0.35,
            left: width * 0.1,
            child: Text(
              "Planet of day",
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: height * 0.43,
            left: width * 0.1,
            child: CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage("images/earth.jpeg"),
            ),
          ),
          Positioned(
            top: height * 0.43,
            left: width * 0.32,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Earth",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Earth is our beautiful planet",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  "Provides life for every species",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),

                Text(
                  "Home to plants and animals",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  "Provides life for every species",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
          Positioned(
            top: height * 0.66,
            left: width * 0.1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Solar System",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "The Solar System has many planets",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  "Mercury is the closest planet sun",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  "Venus is hot with thick clouds",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  "Earth supports life with land water",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  "Mars is red with dust storms",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  "Jupiter is largest with strong gravity",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text(
                  "Saturn has rings of ice particles",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
