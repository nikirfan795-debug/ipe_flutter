import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("About Project"),
        backgroundColor: Colors.deepPurple,
      ),

      backgroundColor: const Color(0xFFF4F6FA),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            /// 🔥 CARD 1 (ORIGINAL - TAK UBAH)
            Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        "assets/image1.jpeg",
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Smart Traffic Monitoring System",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "This project uses ESP32, camera, and sensors to monitor traffic in real-time.",
                      style: TextStyle(fontSize: 15),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Features",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text("• Traffic light monitoring"),
                    const Text("• Vehicle detection"),
                    const Text("• Temperature & humidity"),
                    const Text("• Emergency control"),
                    const Text("• MQTT communication"),

                    const SizedBox(height: 25),

                    const Text(
                      "Developed By",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text("Nik Irfan"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// 🔥 CARD 2 (INTEGRITY PAGE)
            Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [

                    Text(
                      "Integrity Statement",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 15),

                    Text(
                      "I hereby declare that this project is my own work. All sources of information have been acknowledged and this project has not been submitted for any other qualification.",
                      style: TextStyle(fontSize: 15),
                    ),

                    SizedBox(height: 20),

                    Text(
                      "Student:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    Text("Nik Irfan"),

                    SizedBox(height: 10),

                    Text(
                      "Date:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    Text("21/4"),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}