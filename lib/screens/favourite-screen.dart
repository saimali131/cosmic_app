import 'package:cosmic_app/screens/earth-screen.dart';
import 'package:cosmic_app/screens/mars_screen.dart';
import 'package:cosmic_app/screens/mercury_screen.dart';
import 'package:cosmic_app/screens/venus-screen.dart';
import 'package:flutter/material.dart';
import 'package:cosmic_app/screens/profile-screen.dart';

class FavScreen extends StatelessWidget {
  const FavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    void openPlanet(BuildContext context, String name) {
      switch (name) {
        case "Earth":
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => Earthscreen()),
          );
          break;

        case "Venus":
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const VenusScreen()),
          );
          break;

        case "Mercury":
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MercuryScreen()),
          );
          break;

        case "Mars":
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MarsScreen()),
          );
          break;
      }
    }

    // List of favourite planets (all image paths are Strings)
    final List<Map<String, String>> planets = [
      {
        "name": "Mercury",
        "description":
            "Mercury is the smallest planet in the Solar System and the closest to the Sun.",
        "image": "images/earth.jpeg",
      },
      {
        "name": "Venus",
        "description":
            "Venus is the second planet from the Sun and is Earth's closest planetary neighbor.",
        "image": "images/earth.jpeg",
      },
      {
        "name": "Earth",
        "description":
            "Earth is an ellipsoid with a circumference of about 40,000 km. It is the densest planet in the Solar System.",
        "image": "images/earth.jpeg",
      },
      {
        "name": "Mars",
        "description":
            "Mars is the fourth planet from the Sun and the second-smallest planet in the Solar System.",
        "image": "images/earth.jpeg",
      },
    ];

    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Container(
            height: height,
            width: width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/main.jpeg"),
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),

          // Top Bar
          Positioned(
            top: height * 0.05,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Menu Button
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

                  // Title
                  const Text(
                    "Favourites",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Profile Button
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Profilescreen(),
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

          // Planets List
          Positioned(
            top: height * 0.15,
            left: 0,
            right: 0,
            bottom: 0,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: planets.length,
              itemBuilder: (context, index) {
                final planet = planets[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage(planet['image']!),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              planet['name']!,
                              style: const TextStyle(
                                color: Colors.cyanAccent,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              planet['description']!,
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 10),
                            InkWell(
                              onTap: () {
                                openPlanet(context, planet["name"]!);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Text(
                                    "Details",
                                    style: TextStyle(
                                      color: Colors.cyanAccent,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.cyanAccent,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.favorite_border,
                        color: Colors.white,
                        size: 28,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
