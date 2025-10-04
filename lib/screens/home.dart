import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/manager/app_cubit.dart';
import 'package:news/manager/app_state.dart';
import 'package:news/widgets/article_listview.dart';
import 'package:news/widgets/category_listview.dart';
import 'package:news/widgets/text.dart';



class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text('News App',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
      ),
      body:
      CustomScrollView(
        slivers: [
          SliverToBoxAdapter(key: ValueKey('category_section'),
          child: CategoryListview(),),
          SliverToBoxAdapter(
              key: ValueKey('text_section'),
              child: BlocBuilder<AppCubit,AppState>(
                  builder: (context,state){
                    final state = context.read<AppCubit>();
                    return MyText(textcategory: state.category,);
                  }
              )
          ),
          ArticleListview(),
        ],
      ),
    );
  }
}