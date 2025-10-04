import 'package:flutter/material.dart';
import 'package:news/models/article.dart';
import '../constants.dart';




class ArticleItem extends StatelessWidget {
  const ArticleItem({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 5.0),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: Image.network(
              article.urlToImage ?? image, // fallback link
              fit: BoxFit.cover,
              width: double.infinity,
              height: 150,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                        (loadingProgress.expectedTotalBytes ?? 1)
                        : null,
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Image.network(
                  image, // fallback image
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 150,
                );
              },
            ),
          ),
          Text(
            article.title  ?? "No Title Available",
            style: TextStyle(fontSize: 25,height: 1.5),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            article.description ?? "No Description Available",
            style: TextStyle(fontSize: 15,height: 1.5,color: Colors.grey),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
