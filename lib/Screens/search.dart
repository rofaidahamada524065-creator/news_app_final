import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app_final/Provider/news_provider.dart';
import 'package:news_app_final/Widgets/custom_news.dart';
import 'package:provider/provider.dart';

class Search extends StatelessWidget {
  new({super.key});
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextField(
            controller: controller,
            onChanged: (value) {
              context.read<NewsProvider>().Search(title: controller.text);
            },
            decoration: InputDecoration(
              labelText: "Search....",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          Consumer<NewsProvider>(
            builder: (context, value, child) {
              final data = value.search?.news;
              if (data == null || data.isEmpty) {
                return Center(child: Text("Search"));
              } else {
                return Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) =>
                        CustomNews(news: data[index]),
                    itemCount: data.length,
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
