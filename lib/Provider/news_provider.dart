import 'package:flutter/foundation.dart';
import 'package:news_app_final/Models/news_model.dart';
import 'package:news_app_final/Services/news_services.dart';

class NewsProvider extends ChangeNotifier {
  NewsModel? newsModel;
  NewsModel? search;
  Future<void> GetAll({required String catigory}) async {
    newsModel = await NewsServices.GetAllRequest(catigory: catigory);
    notifyListeners();
  }

  Future<void> Search({required String title}) async {
    search = await NewsServices.earchRequest(title: title);
    notifyListeners();
  }
}
