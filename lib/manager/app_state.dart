import 'package:news/models/article.dart';
abstract class AppState{}
class InitialState extends AppState{}
class LoadingState extends AppState{}

class SuccessState extends AppState{
  final List<Article> articles;
  SuccessState({required this.articles});
}
class ErrorState extends AppState{
  final String errorMessage;
  ErrorState({required this.errorMessage});
}
class ChangeCategory extends AppState{
  final String text;
  ChangeCategory({required this.text});
}
