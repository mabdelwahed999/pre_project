import 'package:dio/dio.dart';
import '../models/article.dart';

class ApiService {
  Dio dio = Dio();
  Future<List<Article>> getNews(String category) async{
    Response response = await dio.get("https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=a04a8686c2a4411b827fbb56ee626ae8");
    Map<String,dynamic> json = response.data;
    List<Article> articles = [];
    for(var item in json["articles"]){
      articles.add(Article(title: item["title"], description: item["description"], urlToImage: item["urlToImage"]));
    }
    return articles;
  }

}


