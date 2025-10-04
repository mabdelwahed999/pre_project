import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/manager/app_cubit.dart';
import '../models/category.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.category});
  final Category category;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        context.read<AppCubit>().getArticles(category.title);
      },
      child: CircleAvatar(
        backgroundImage: NetworkImage(category.image),
        radius: 60,
        child: Text(category.title,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.white),),
      ),
    );
  }
}
