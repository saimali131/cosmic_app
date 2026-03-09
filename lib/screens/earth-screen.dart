import 'package:cosmic_app/component/every-shape.dart';
import 'package:cosmic_app/screens/planet_screen.dart';
import 'package:flutter/material.dart';

class Earthscreen extends StatelessWidget {
  const Earthscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(
              context,
              MaterialPageRoute(builder: (context) => PlanetScreen()),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            height: height,
            width: width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/main.jpeg"),
                filterQuality: FilterQuality.high,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: height * 0.25,
            left: width * 0.35,
            child: Container(
              height: height * 0.12,
              width: height * 0.12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                image: const DecorationImage(
                  image: AssetImage("images/earth.jpeg"),
                ),
              ),
            ),
          ),
          Positioned(
            top: height * 0.385,
            left: width * 0.36,

            child: Text(
              "Earth",
              style: TextStyle(
                fontSize: 40,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: height * 0.5,
            left: width * 0.06,
            child: SizedBox(
              width: width * 0.88, // IMPORTANT
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.scale, color: Colors.white, size: 38),
                      SizedBox(height: 6),
                      Text(
                        'Mass (10²⁴ kg)',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '5.97',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.public, color: Colors.white, size: 38),
                      SizedBox(height: 6),
                      Text(
                        'Gravity (m/s²)',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '9.8',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.wb_sunny, color: Colors.white, size: 38),
                      SizedBox(height: 6),
                      Text(
                        'Day (hours)',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '24',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: height * 0.7,
            left: width * 0.06,
            child: SizedBox(
              width: width * 0.88, // IMPORTANT
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.rocket_launch, color: Colors.white, size: 38),
                      SizedBox(height: 6),
                      Text(
                        'Velocity (km/s)',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '11.2',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.thermostat, color: Colors.white, size: 38),
                      SizedBox(height: 6),
                      Text(
                        'Mean Temp (°C)',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '15',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.straighten, color: Colors.white, size: 38),
                      SizedBox(height: 6),
                      Text(
                        'Distance (10⁶ km)',
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '149.6',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: height * 0.85,
            left: width * 0.25,
            child: Everyshape(
              height: height * 0.06,
              width: width * 0.4,
              text: "Visit",
              textcolor: Colors.white,
              containercolor: Colors.blueAccent,
              textalign: Alignment.center,
              textsize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
