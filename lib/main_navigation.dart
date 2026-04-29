import 'package:flutter/material.dart';
import 'homepage.dart';
import 'control_page.dart';
import 'graph_page.dart';
import 'camera_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  int currentIndex = 0;

  final pages = [
    const Homepage(),
    const ControlPage(),
    const GraphPage(),
    const CameraPage(),
  ];

  final titles = [
    "Smart Traffic System",
    "Traffic Control",
    "Traffic Graph",
    "Traffic Camera",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      /// 🔥 MODERN APPBAR (GRADIENT)
      appBar: AppBar(
        title: Text(
          titles[currentIndex],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFF3B30), Color(0xFFFF6F61)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      /// 🔥 BACKGROUND LEMBUT
      body: Container(
        color: const Color(0xFFF5F5F7),
        child: IndexedStack(
          index: currentIndex,
          children: pages,
        ),
      ),

      /// 🔥 FLOATING NAV BAR
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index){
            setState(() {
              currentIndex = index;
            });
          },

          type: BottomNavigationBarType.fixed,

          backgroundColor: Colors.transparent,
          elevation: 0,

          selectedItemColor: const Color(0xFFFF3B30),
          unselectedItemColor: Colors.grey,

          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
          ),

          showUnselectedLabels: false,

          items: const [

            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: "Home",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.tune_outlined),
              activeIcon: Icon(Icons.tune),
              label: "Control",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.show_chart_outlined),
              activeIcon: Icon(Icons.show_chart),
              label: "Graph",
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.camera_alt_outlined),
              activeIcon: Icon(Icons.camera_alt),
              label: "Camera",
            ),

          ],
        ),
      ),
    );
  }
}