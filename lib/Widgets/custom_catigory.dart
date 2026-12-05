import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app_final/Provider/news_provider.dart';
import 'package:news_app_final/Screens/home_page.dart';
import 'package:provider/provider.dart';

class CustomCatigory extends StatelessWidget {
  final String catigory;
  final Color colors;

  const new({super.key, required this.catigory, required this.colors});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<NewsProvider>().newsModel = null;
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomePage(catigory: catigory)),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
        elevation: 10,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: colors,
          ),
          width: 200,
          height: 200,

          child: Center(
            child: Text(
              "${catigory}",
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: .bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
