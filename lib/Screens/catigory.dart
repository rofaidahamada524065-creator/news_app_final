import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app_final/Widgets/custom_catigory.dart';

class Catigory extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Center(
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Row(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                CustomCatigory(catigory: "business", colors: Colors.pink),
                CustomCatigory(
                  catigory: "sports",
                  colors: const Color.fromARGB(255, 241, 113, 156),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                CustomCatigory(
                  catigory: "technology",
                  colors: const Color.fromARGB(255, 241, 155, 183),
                ),

                CustomCatigory(catigory: "science", colors: Colors.pinkAccent),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
