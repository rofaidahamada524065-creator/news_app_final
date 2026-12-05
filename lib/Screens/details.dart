import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app_final/Models/news_model.dart';

class Details extends StatelessWidget {
  final News news;

  const new({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Card(
          elevation: 18,
          child: Container(
            width: double.infinity,
            height: 400,
            child: Column(
              mainAxisSize: .max,
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 100,
                  child: Image.network(
                    news.urlToImage,
                    fit: .cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Icons.broken_image, size: 110),
                  ),
                ),

                Text(
                  "${news.title}",
                  style: TextStyle(fontWeight: .bold, fontSize: 30),
                ),
                Text("Author => ${news.author}\n"),

                Text("publishedAt => ${news.publishedAt}\n"),

                Text("${news.description}\n"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
