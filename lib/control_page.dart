import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class ControlPage extends StatefulWidget {
  const ControlPage({super.key});

  @override
  State<ControlPage> createState() => _ControlPageState();
}

class _ControlPageState extends State<ControlPage> {


  final DatabaseReference dbRef = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: "https://ipeproject1-b94a1-default-rtdb.asia-southeast1.firebasedatabase.app/",
  ).ref();

  String status = "NORMAL";


  void listenStatus() {
    dbRef.child("traffic/control").onValue.listen((event) {

      final data = event.snapshot.value;

      if (data != null) {
        setState(() {
          if (data == "EMERGENCY_ON") {
            status = "EMERGENCY";
          } else {
            status = "NORMAL";
          }
        });
      }
    });
  }


  void showSuccessPopup(String message) {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.success,
      animType: AnimType.scale,
      title: "Success",
      desc: message,
      btnOkOnPress: () {},
    ).show();
  }


  void emergencyOn() {

    dbRef.child("traffic/control").set("EMERGENCY_ON");

    showSuccessPopup("Emergency Mode Activated");
  }


  void emergencyOff() {

    dbRef.child("traffic/control").set("EMERGENCY_OFF");

    showSuccessPopup("System Back to Normal");
  }

  @override
  void initState() {
    super.initState();
    listenStatus(); // 🔥 WAJIB ADA
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Traffic Control Panel",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
            ),
          ),
        ),
      ),

      body: Container(
        color: const Color(0xFFF5F5F7),

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              /// 🔥 STATUS CARD (AUTO UPDATE)
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: status == "EMERGENCY"
                          ? [Colors.red, Colors.redAccent]
                          : [Colors.green, Colors.lightGreen],
                    ),
                  ),

                  child: Column(
                    children: [

                      const Text(
                        "System Status",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        status,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              /// 🔴 BUTTON ON
              SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: emergencyOn,
                  icon: const Icon(Icons.warning, size: 28),
                  label: const Text(
                    "EMERGENCY ON",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// 🟢 BUTTON OFF
              SizedBox(
                width: double.infinity,
                height: 65,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: emergencyOff,
                  icon: const Icon(Icons.check_circle, size: 28),
                  label: const Text(
                    "EMERGENCY OFF",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}