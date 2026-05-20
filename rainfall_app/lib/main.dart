import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RainfallApp(),
    );
  }
}

class RainfallApp extends StatefulWidget {
  @override
  _RainfallAppState createState() => _RainfallAppState();
}

class _RainfallAppState extends State<RainfallApp> {
  String result = "Click button to check rainfall";

  void predictRain() async {
  var url = Uri.parse("https://rainfall-api-wwiz.onrender.com/predict");

  setState(() {
    result = "Checking server...";
  });

  try {
    var response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "pressure": 1012,
        "max_temp": 35,
        "temperature": 30,
        "min_temp": 25,
        "dew_point": 20,
        "humidity": 80,
        "cloud_coverage": 60,
        "sunshine": 5,
        "wind_direction": 180,
        "wind_speed": 12
      }),
    ).timeout(Duration(seconds: 60)); // IMPORTANT FIX

    print(response.body);

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      setState(() {
        result = data["prediction"].toString();
      });
    } else {
      setState(() {
        result = "Server error: ${response.statusCode}";
      });
    }
  } catch (e) {
    setState(() {
      result = "Connection failed: $e";
    });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rainfall Prediction"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              result,
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: predictRain,
              child: Text("Predict Rainfall"),
            )
          ],
        ),
      ),
    );
  }
}