import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 30, 151, 211),
        body: Align(
          alignment: Alignment.topLeft,

          child: Container(
            height: 600,
            width: 300,
            margin: const EdgeInsets.only(top: 30, left: 20),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 247, 46, 46),
              // curving borders
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Align(
              alignment: Alignment.topCenter,
               child: Container(
              height: 150,
              width: 300,
              decoration: BoxDecoration(
                   color: const Color.fromARGB(255, 131, 151, 161),
                border: Border.all(
                  color: const Color.fromARGB(255, 0, 0, 0),
                  width: 2
                ),
                borderRadius: BorderRadius.circular(30),
              ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  Icons.access_alarm,
                  color: Colors.white,
                  size: 60,
                ),
               // SizedBox(height: 10),
                Text(
                  "Home",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                  ),
                ),
                VerticalDivider(
                  color: Colors.white,
                  thickness: 2,
                ),
                
              ],
            ), // closes Column
            ),
            )

            
            
           
          ), // closes Container
        ), // closes Align
      ), // closes Scaffold
    ); // closes MaterialApp
  }
}