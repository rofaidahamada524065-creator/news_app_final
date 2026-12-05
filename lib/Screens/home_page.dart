import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app_final/Provider/news_provider.dart';
import 'package:news_app_final/Screens/search.dart';
import 'package:news_app_final/Widgets/custom_news.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  final String catigory;

  const new({super.key, required this.catigory});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Search()),
              );
            },
            icon: Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
      body: Consumer<NewsProvider>(
        builder: (context, value, child) {
          final data = value.newsModel?.news;
          if (data == null) {
            value.GetAll(catigory: catigory);
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemBuilder: (context, index) => CustomNews(news: data[index]),
              itemCount: data.length,
            );
          }
        },
      ),
    );
  }
}
