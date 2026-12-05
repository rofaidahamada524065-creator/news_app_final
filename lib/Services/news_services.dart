import 'package:dio/dio.dart';
import 'package:news_app_final/Models/news_model.dart';

class NewsServices {
  static Dio dio = Dio();
  static Future<NewsModel> GetAllRequest({required String catigory}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$catigory&apiKey=28ebf3181c76493d8367e212f26fed6d",
      );

      return NewsModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (othrt) {
      throw Exception("Error in Get All News ${othrt.toString()}");
    }
  }

  static Future<NewsModel> earchRequest({required String title}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/everything?q=$title&from=2026-12-03&sortBy=publishedAt&apiKey=28ebf3181c76493d8367e212f26fed6d",
      );

      return NewsModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (othrt) {
      throw Exception("Error in Search News ${othrt.toString()}");
    }
  }
}
