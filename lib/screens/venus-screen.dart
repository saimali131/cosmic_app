import 'package:flutter/material.dart';

class VenusScreen extends StatelessWidget {
  const VenusScreen({super.key});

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
          // background same as Earth
          Container(
            height: height,
            width: width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/venus.jpg"),
                filterQuality: FilterQuality.high,
                fit: BoxFit.cover,
              ),
            ),
          ),

          // scrollable content on top of background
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
                      image: AssetImage("images/venus.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: height * 0.02),

                Text(
                  "VENUS",
                  style: TextStyle(
                    fontSize: width * 0.09,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 3,
                  ),
                ),

                SizedBox(height: height * 0.01),

                Text(
                  "The Hottest Planet in Our Solar System",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: width * 0.045,
                  ),
                ),

                SizedBox(height: height * 0.03),

                buildCard(
                  context,
                  "Overview",
                  "Venus is the second planet from the Sun and is often called Earth's twin because both planets are similar in size, mass, and structure. Despite these similarities, Venus has a completely different environment. It is the hottest planet in the Solar System due to its thick atmosphere, which traps heat through an extreme greenhouse effect.",
                ),

                buildCard(context, "Quick Facts", """
Distance from Sun : 108.2 Million km

Diameter : 12,104 km

Radius : 6,052 km

Mass : 4.867 × 10²⁴ kg

Gravity : 8.87 m/s²

Average Temperature : 465°C

Length of One Day : 243 Earth Days

Length of One Year : 225 Earth Days

Moons : None

Rings : None
                  """),

                buildCard(
                  context,
                  "Atmosphere",
                  "Venus has an extremely dense atmosphere made up of approximately 96.5% carbon dioxide and 3.5% nitrogen. Thick clouds of sulfuric acid surround the planet, making it impossible to see the surface with ordinary cameras. The dense atmosphere traps heat, creating surface temperatures hot enough to melt lead.",
                ),

                buildCard(
                  context,
                  "Surface",
                  "The surface of Venus is covered with rocky plains, mountains, volcanoes, and impact craters. Scientists believe that thousands of volcanoes exist on Venus, and some may still be active today. Because of the thick atmosphere, the surface pressure is about 92 times greater than Earth's.",
                ),

                buildCard(
                  context,
                  "Climate",
                  "Venus experiences an extreme greenhouse effect. Although Mercury is closer to the Sun, Venus is much hotter because its thick atmosphere prevents heat from escaping into space. Surface temperatures remain nearly constant throughout the day and night.",
                ),

               

                buildCard(
                  context,
                  "Did You Know?",
                  "If a human could somehow stand on Venus, they would experience crushing atmospheric pressure, poisonous gases, and temperatures around 465°C. No human could survive these conditions without highly advanced protection.",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard(BuildContext context, String title, String description) {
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
                color: Colors.orangeAccent,
                fontSize: width * 0.06,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: height * 0.01),
            Divider(color: Colors.orange.shade300, thickness: 1),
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
