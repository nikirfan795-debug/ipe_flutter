import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {

  Uint8List? imageBytes;
  bool loading = false;

  Future<void> captureImage() async {
    setState(() => loading = true);

    try {
      final response = await http
          .get(Uri.parse("http://172.20.10.3:5000/capture"))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        setState(() {
          imageBytes = response.bodyBytes;
        });
      }
    } catch (e) {
      print(" Error: $e");
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),

      /// 🔥 APPBAR
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Camera Snapshot",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black, Colors.grey],
            ),
          ),
        ),
      ),

      body: Column(
        children: [

          const SizedBox(height: 20),

          /// 🔴 HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.circle, color: Colors.red, size: 12),
              SizedBox(width: 6),
              Text(
                "LIVE CAMERA",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// 📸 CAMERA CARD
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.black,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: Stack(
                  children: [

                    /// IMAGE
                    Positioned.fill(
                      child: imageBytes == null
                          ? const Center(
                        child: Text(
                          "No Image Yet",
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                          : AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        child: Image.memory(
                          imageBytes!,
                          key: ValueKey(imageBytes),
                          fit: BoxFit.cover,
                          gaplessPlayback: true,
                        ),
                      ),
                    ),

                    /// DARK OVERLAY (CCTV FEEL)
                    Positioned.fill(
                      child: Container(
                        color: Colors.black.withOpacity(0.1),
                      ),
                    ),

                    /// LOADING
                    if (loading)
                      Container(
                        color: Colors.black.withOpacity(0.6),
                        child: const Center(
                          child: CircularProgressIndicator(color: Colors.red),
                        ),
                      ),

                    /// 🔴 LIVE BADGE
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          "LIVE",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    /// 📷 ICON OVERLAY
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: Icon(
                        Icons.videocam,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          /// 🔘 BUTTON
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: loading ? null : captureImage,
                icon: const Icon(Icons.camera_alt, size: 24),
                label: const Text(
                  "CAPTURE IMAGE",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }
}