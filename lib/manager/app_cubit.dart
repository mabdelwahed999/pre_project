import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/manager/app_state.dart';
import 'package:news/network/api_services.dart';
import '../models/article.dart';

class AppCubit extends Cubit<AppState>{

  AppCubit() : super(InitialState());
  ApiService api = ApiService();
  List<Article> x = [];
  String category = "General"; // default


  getArticles(String category) async{
    emit(LoadingState());
    try {
      x = await api.getNews(category);
      this.category = category;
      emit(SuccessState(articles: x));
    }catch (error)
    {
      emit(ErrorState(errorMessage: error.toString()));
    }
  }

  void textcategory(String text){
    category = text;
    emit(ChangeCategory(text: category));
  }
}
