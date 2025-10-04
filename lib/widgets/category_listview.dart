import 'package:flutter/material.dart';
import '../models/category.dart';
import 'category_item.dart';

class CategoryListview extends StatelessWidget {
  const CategoryListview({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: SizedBox(
        height: 100,
        child: ListView.builder(scrollDirection: Axis.horizontal,
          itemBuilder: (context,index){
            return CategoryItem(category: categories[index],);
          }
          ,itemCount:categories.length,),
      ),
    );
  }
}
