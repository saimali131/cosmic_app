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
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Earth",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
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
                image: AssetImage("images/earth.jpeg"),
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
                      image: AssetImage("images/earth.jpeg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: height * 0.02),

                Text(
                  "EARTH",
                  style: TextStyle(
                    fontSize: width * 0.09,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  ),
                ),

                SizedBox(height: height * 0.01),

                Text(
                  "Our Home in the Solar System",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: width * 0.045,
                  ),
                ),

                SizedBox(height: height * 0.03),

                infoCard(
                  context,
                  "Overview",
                  "Earth is the third planet from the Sun and the only known planet to support life. It has liquid water covering most of its surface, a protective atmosphere, and a stable climate that allows plants and animals to thrive.",
                ),

                infoCard(
                  context,
                  "Atmosphere",
                  "Earth's atmosphere is made up mostly of nitrogen and oxygen, with smaller amounts of argon, carbon dioxide, and other gases. This atmosphere protects life from harmful solar radiation and helps regulate the planet's temperature.",
                ),

                infoCard(context, "Interesting Facts", """
• Earth is the only known planet with life.

• It has one natural satellite, the Moon.

• 71% of its surface is covered by water.

• Earth's rotation is gradually slowing down.

• It has a strong magnetic field that protects it from solar wind.

• Earth is the densest planet in the Solar System.
                  """),

                infoCard(
                  context,
                  "Did You Know?",
                  "Earth is the only planet in the Solar System not named after a Roman or Greek god. Its name comes from Old English and Germanic words meaning 'ground'.",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoCard(BuildContext context, String title, String description) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Card(
      color: Colors.black.withOpacity(0.55),
      elevation: 8,
      margin: EdgeInsets.only(bottom: height * 0.025),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: EdgeInsets.all(width * 0.045),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.blueAccent,
                fontSize: width * 0.06,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: height * 0.01),
            Divider(color: Colors.blue.shade200, thickness: 1),
            SizedBox(height: height * 0.01),
            Text(
              description,
              style: TextStyle(
                color: Colors.white,
                fontSize: width * 0.042,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
