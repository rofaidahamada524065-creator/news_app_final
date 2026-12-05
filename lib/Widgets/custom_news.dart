import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app_final/Models/news_model.dart';
import 'package:news_app_final/Screens/details.dart';

class CustomNews extends StatelessWidget {
  final News news;
  const new({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Details(news: news)),
        );
      },
      child: Card(
        elevation: 18,
        child: Container(
          width: double.infinity,
          height: 300,
          child: Column(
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
              
              Text("${news.description}"),
            ],
          ),
        ),
      ),
    );
  }
}
