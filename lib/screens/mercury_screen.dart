import 'package:flutter/material.dart';

class MercuryScreen extends StatelessWidget {
  const MercuryScreen({super.key});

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
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Mercury",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            height: height,
            width: width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/mercury.jpg"),
                filterQuality: FilterQuality.high,
                fit: BoxFit.cover,
              ),
            ),
          ),

          SingleChildScrollView(
            padding: EdgeInsets.only(
              top: height * 0.12,
              left: width * 0.05,
              right: width * 0.05,
              bottom: height * 0.03,
            ),
            child: Column(
              children: [
                Container(
                  height: height * 0.18,
                  width: height * 0.18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    image: const DecorationImage(
                      image: AssetImage("images/mercury.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: height * 0.02),

                Text(
                  "MERCURY",
                  style: TextStyle(
                    fontSize: width * 0.09,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  ),
                ),

                SizedBox(height: height * 0.03),

                infoCard(
                  context,
                  "Overview",
                  "Mercury is the closest planet to the Sun and the smallest planet in the Solar System.",
                ),

                infoCard(context, "Quick Facts", """
Distance from Sun : 57.9 Million km

Diameter : 4,879 km

Gravity : 3.7 m/s²

Moons : 0

Temperature :
Day : 430°C
Night : -180°C
                  """),

                infoCard(context, "Interesting Facts", """
• Smallest planet

• Fastest orbit around the Sun

• No atmosphere

• No moons

• One year = 88 Earth days
                  """),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoCard(BuildContext context, String title, String description) {
    final width = MediaQuery.of(context).size.width;

    return Card(
      color: Colors.black.withOpacity(0.55),
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.orangeAccent,
                fontSize: width * 0.06,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(color: Colors.white30),
            Text(
              description,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
