import 'package:flutter/material.dart';
import 'package:travel_app/screens/home_screen.dart';

class StartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg_travel.jpeg"),
            fit: BoxFit.cover,
            
            onError: (exception, stackTrace) {
              print('Error loading image: $exception');
            },
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Unveil The \nTrtavel Wonders",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 10),
              Text(
                "N O R W A Y",
                style: TextStyle(
                  fontSize: 20,
                  color: const Color.fromARGB(255, 245, 242, 242),
                ),
              ),

              SizedBox(height: 10),
              Text(
                "Explore the beauty of nature with us",
                style: TextStyle(
                  fontSize: 15,
                  color: const Color.fromARGB(255, 247, 244, 244),
                ),
              ),

              SizedBox(height: 100),
              ElevatedButton(
                onPressed: () {
                                    print("Explore Now button pressing");

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                  print("Explore Now button pressed");
                },
                child: Row(
                  children: [
                    Icon(Icons.arrow_back, color: Colors.transparent),
                    SizedBox(width: 10),
                    Text(
                      "Explore Now",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                    Spacer(),
                    Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
                    Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
                    Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
                  ],
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(195, 72, 71, 71),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
