import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:convert';
import 'dart:io';

class GraphPage extends StatefulWidget {
  const GraphPage({super.key});

  @override
  State<GraphPage> createState() => _GraphPageState();
}

class _GraphPageState extends State<GraphPage> {

  final DatabaseReference db = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL:
      "https://ipeproject1-b94a1-default-rtdb.asia-southeast1.firebasedatabase.app/")
      .ref();

  List<FlSpot> tempData = [];
  List<FlSpot> humData = [];
  List<FlSpot> vehicleData = [];

  /// ================= CSV FUNCTION =================
  Future<void> exportCSV() async {

    // 🔥 SAVE TERUS KE DOWNLOAD FOLDER
    final path = "/storage/emulated/0/Download/traffic_data.csv";

    File file = File(path);

    String csv = "Index,Temperature,Humidity,Vehicle\n";

    int maxLength = [
      tempData.length,
      humData.length,
      vehicleData.length
    ].reduce((a, b) => a > b ? a : b);

    for (int i = 0; i < maxLength; i++) {
      String temp = i < tempData.length ? tempData[i].y.toString() : "";
      String hum = i < humData.length ? humData[i].y.toString() : "";
      String vehicle = i < vehicleData.length ? vehicleData[i].y.toString() : "";

      csv += "$i,$temp,$hum,$vehicle\n";
    }

    await file.writeAsString(csv);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Saved in Download folder ✅")),
    );
  }

  /// ================= READ DATA =================
  void readTraffic(){
    db.child("traffic/data").onValue.listen((event){
      final Object? data = event.snapshot.value;

      if(data != null){
        Map decoded = jsonDecode(data.toString());

        double temp = double.parse(decoded["temp"]);
        double hum = double.parse(decoded["hum"]);

        setState(() {

          tempData.add(FlSpot(tempData.length.toDouble(), temp));
          humData.add(FlSpot(humData.length.toDouble(), hum));

          if(tempData.length > 20){
            tempData.removeAt(0);
            humData.removeAt(0);

            for(int i=0;i<tempData.length;i++){
              tempData[i] = FlSpot(i.toDouble(), tempData[i].y);
              humData[i] = FlSpot(i.toDouble(), humData[i].y);
            }
          }

        });
      }
    });
  }

  void readVehicle(){
    db.child("traffic/camera/vehicle_count").onValue.listen((event){

      final Object? data = event.snapshot.value;

      if(data != null){
        double vehicle = double.parse(data.toString());

        setState(() {

          vehicleData.add(FlSpot(vehicleData.length.toDouble(), vehicle));

          if(vehicleData.length > 20){
            vehicleData.removeAt(0);

            for(int i=0;i<vehicleData.length;i++){
              vehicleData[i] = FlSpot(i.toDouble(), vehicleData[i].y);
            }
          }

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

  /// ================= GRAPH =================
  Widget buildGraph(List<FlSpot> data, List<Color> colors){

    if(data.isEmpty){
      return const Center(child: Text("No Data"));
    }

    double minY = data.map((e) => e.y).reduce((a, b) => a < b ? a : b);
    double maxY = data.map((e) => e.y).reduce((a, b) => a > b ? a : b);

    return LineChart(
      LineChartData(

        minX: 0,
        maxX: 20,
        minY: minY - 1,
        maxY: maxY + 1,

        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value){
            return FlLine(
              color: Colors.grey.withOpacity(0.15),
              strokeWidth: 1,
            );
          },
        ),

        borderData: FlBorderData(show: false),

        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, reservedSize: 30),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true),
          ),
          rightTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),

        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (touchedSpot) => Colors.black87,
            getTooltipItems: (touchedSpots){
              return touchedSpots.map((spot){
                return LineTooltipItem(
                  spot.y.toStringAsFixed(1),
                  const TextStyle(color: Colors.white),
                );
              }).toList();
            },
          ),
        ),

        lineBarsData: [

          LineChartBarData(
            spots: data,
            isCurved: true,
            curveSmoothness: 0.35,
            gradient: LinearGradient(colors: colors),
            barWidth: 4,

            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index){
                return FlDotCirclePainter(
                  radius: 3,
                  color: Colors.white,
                  strokeWidth: 2,
                  strokeColor: colors.first,
                );
              },
            ),

            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: colors.map((c)=>c.withOpacity(0.25)).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }

  /// ================= CARD =================
  Widget graphCard(String title,List<FlSpot> data,List<Color> colors){

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0,10),
          )
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize:18,
                      fontWeight: FontWeight.bold)),

              Container(
                padding: const EdgeInsets.symmetric(horizontal:10,vertical:4),
                decoration: BoxDecoration(
                  color: colors.first.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "LIVE",
                  style: TextStyle(
                      color: colors.first,
                      fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),

          const SizedBox(height:15),

          SizedBox(
            height:220,
            child: buildGraph(data, colors),
          ),

        ],
      ),
    );
  }

  /// ================= UI =================
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        title: const Text("Analytics Dashboard"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: exportCSV,
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            graphCard("Temperature (°C)", tempData,
                [Colors.red, Colors.orange]),

            const SizedBox(height:20),

            graphCard("Humidity (%)", humData,
                [Colors.blue, Colors.cyan]),

            const SizedBox(height:20),

            graphCard("Vehicle Count", vehicleData,
                [Colors.green, Colors.lightGreen]),

          ],
        ),
      ),
    );
  }
}