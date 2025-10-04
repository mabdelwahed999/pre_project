import '../constants.dart';

class Category{
  final String image;
  final String title;
  const Category({required this.image, required this.title});
}

List<Category> categories =
    [
      Category(image: image, title: "General"),
      Category(image: image, title: "Sports"),
      Category(image: image, title: "Health"),
      Category(image: image, title: "Science"),
      Category(image: image, title: "business"),
      Category(image: image, title: "entertainment"),
      Category(image: image, title: "technology"),
    ];

