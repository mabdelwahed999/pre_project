import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/manager/app_cubit.dart';
import 'package:news/manager/app_state.dart';
import 'article_item.dart';


class ArticleListview extends StatelessWidget {
  const ArticleListview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit,AppState>(builder: (context,state){
      if (state is SuccessState){
        return SliverList.builder(itemBuilder: (context,index) =>
            ArticleItem(article: state.articles[index]),
          itemCount: state.articles.length,
        );
      }
      else if (state is ErrorState){
        return SliverToBoxAdapter(child: Center(child: Text("Error Is ${state.errorMessage}")));
      }
      else {
        return SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()));
      }
    }
    );
  }
}
