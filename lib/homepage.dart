import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'about_page.dart'; // 🔥 TAMBAH

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  String mode = "Loading...";
  String laneA = "RED";
  String laneB = "RED";
  String temp = "--";
  String hum = "--";
  String vehicle = "0";

  final DatabaseReference ipeRTDB = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL:
      "https://ipeproject1-b94a1-default-rtdb.asia-southeast1.firebasedatabase.app/")
      .ref();

  void readTraffic() {
    ipeRTDB.child("traffic/data").onValue.listen((event) {
      final Object? data = event.snapshot.value;
      if (data != null) {
        Map decoded = jsonDecode(data.toString());
        setState(() {
          mode = decoded["mode"];
          laneA = decoded["laneA"];
          laneB = decoded["laneB"];
          temp = decoded["temp"];
          hum = decoded["hum"];
        });
      }
    });
  }

  void readVehicle() {
    ipeRTDB.child("traffic/camera/vehicle_count").onValue.listen((event) {
      final Object? data = event.snapshot.value;
      if (data != null) {
        setState(() {
          vehicle = data.toString();
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    readTraffic();
    readVehicle();
  }

  Color getLightColor(String color){
    if(color=="RED") return Colors.red;
    if(color=="GREEN") return Colors.green;
    if(color=="YELLOW") return Colors.orange;
    return Colors.grey;
  }

  BoxDecoration cardStyle() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 20,
          offset: const Offset(0, 10),
        )
      ],
    );
  }

  Widget topStatus() {
    bool ok = mode != "EMERGENCY";

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: ok ? Colors.green : Colors.red,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  ok ? "SYSTEM NORMAL" : "EMERGENCY",
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height:5),
                Text(
                  mode,
                  style: const TextStyle(color: Colors.white),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget trafficLight(String lane,String color){
    return Container(
      width: 150,
      padding: const EdgeInsets.all(20),
      decoration: cardStyle(),
      child: Column(
        children: [
          Text(
            lane,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: getLightColor(color),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: getLightColor(color).withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 3,
                )
              ],
            ),
          ),
          const SizedBox(height:10),
          Text(
            color,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: getLightColor(color),
            ),
          )
        ],
      ),
    );
  }

  Widget sensorCard(String title,String value,IconData icon,Color color){
    return Container(
      width: 150,
      padding: const EdgeInsets.all(20),
      decoration: cardStyle(),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon,color:color,size:30),
          ),
          const SizedBox(height:12),
          Text(title),
          const SizedBox(height:6),
          Text(
            value,
            style: const TextStyle(
                fontSize:22,
                fontWeight: FontWeight.bold),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        title: const Text("Smart Traffic Dashboard"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,

        // 🔥 BUTTON TAMBAH SINI
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutPage()),
              );
            },
          )
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              topStatus(),

              const SizedBox(height:25),

              const Text(
                "Traffic Lights",
                style: TextStyle(fontSize:18,fontWeight: FontWeight.bold),
              ),

              const SizedBox(height:15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  trafficLight("Lane A", laneA),
                  trafficLight("Lane B", laneB),
                ],
              ),

              const SizedBox(height:30),

              const Text(
                "Environment",
                style: TextStyle(fontSize:18,fontWeight: FontWeight.bold),
              ),

              const SizedBox(height:15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  sensorCard("Temperature","$temp °C",
                      Icons.thermostat,Colors.red),
                  sensorCard("Humidity","$hum %",
                      Icons.water_drop,Colors.blue),
                ],
              ),

              const SizedBox(height:30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: cardStyle(),
                child: Column(
                  children: [
                    const Text(
                      "Vehicle Count",
                      style: TextStyle(
                          fontSize:18,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height:10),
                    Text(
                      vehicle,
                      style: const TextStyle(
                        fontSize:60,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}