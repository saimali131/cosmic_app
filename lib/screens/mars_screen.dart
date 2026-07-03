import 'package:flutter/material.dart';

class MarsScreen extends StatelessWidget {
  const MarsScreen({super.key});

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
          "Mars",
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
                image: AssetImage("images/mars.jpg"),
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
                      image: AssetImage("images/mars.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: height * 0.02),

                Text(
                  "MARS",
                  style: TextStyle(
                    fontSize: width * 0.09,
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  ),
                ),

                SizedBox(height: height * 0.03),

                infoCard(
                  context,
                  "Overview",
                  "Mars is the fourth planet from the Sun and is called the Red Planet because of iron oxide on its surface.",
                ),

                infoCard(context, "Quick Facts", """
Distance from Sun : 227.9 Million km

Diameter : 6,779 km

Gravity : 3.71 m/s²

Average Temperature : -63°C

Moons : 2
                  """),

                infoCard(context, "Interesting Facts", """
• Called the Red Planet

• Has the tallest volcano (Olympus Mons)

• Has two moons

• Scientists search for signs of ancient water

• Future human missions are planned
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
                color: Colors.redAccent,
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
