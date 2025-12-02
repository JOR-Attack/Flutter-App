import 'package:flutter/material.dart';

class MyPefilPage extends StatelessWidget {
  const MyPefilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                Container(
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: Image.asset(
                          "assets/img/avatar.png",
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Jane Chao",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.3,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "iOS Developer",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 56),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              "In love with Swift, running a Swift tutorial channel, hoping to bring more people into the wonderful world of coding.",
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ButtonStyle(
                        minimumSize: WidgetStateProperty.all(
                          const Size.fromHeight(40),
                        ),
                        backgroundColor: WidgetStateProperty.all(
                          const Color.fromARGB(255, 143, 107, 53),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        'Contact Me',
                        style: TextStyle(fontSize: 15, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Skills", style: TextStyle(fontSize: 20)),
                SizedBox(height: 6),

                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      cSkills("JavaScript", "assets/img/js.png"),
                      cSkills("TypeScript", "assets/img/ts.png"),
                      cSkills("MySQL", "assets/img/mysql.png"),
                      cSkills("Visual Studio", "assets/img/vs.png"),
                      cSkills("HTML", "assets/img/html.png"),
                      cSkills("R", "assets/img/r.png"),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text("Experience", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                scrollDirection: Axis.vertical,
                children: [
                  cExperience("2021", "App Developer", "JC Studio"),
                  cExperience("2022", "Swift Content Creator", "ChaoCode"),
                  cExperience("2021", "Desktop Developer", "Company C"),
                  cExperience("2022", "iOS Developer", "Company D"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget cSkills(String t, String i) {
  return Container(
    width: 100,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Image.asset(i, width: 40, height: 40, fit: BoxFit.cover),
        Text(t),
      ],
    ),
  );
}

Widget cExperience(String a, String cargo, String empresa) {
  return Container(
    width: 100,
    child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(a, style: TextStyle(color: Colors.black54, fontSize: 16)),
          Text(
            cargo,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          Text(
            empresa,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ],
      ),
    ),
  );
}
