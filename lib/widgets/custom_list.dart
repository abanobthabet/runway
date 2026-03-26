import 'package:flutter/material.dart';
import 'package:runway/Models/category_model.dart';
import 'package:runway/widgets/category.dart';

class CustomList extends StatelessWidget {
  const CustomList({super.key, required this.category});
  final List<CategoryModel> category;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: category.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Category(categoryModel: category[index]);
        },
      ),
    );
  }
}
