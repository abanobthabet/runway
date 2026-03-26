import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:runway/Models/category_model.dart';
import 'package:runway/views/category_screen.dart';

class Category extends StatelessWidget {
  const Category({super.key, required this.categoryModel});
  final CategoryModel categoryModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(
            context,
            CategoryScreen.id,
            arguments: categoryModel,
          );
        },
        child: Column(
          children: [
            Image.asset(categoryModel.image, height: 75, width: 75),
            Gap(15),
            Text(
              categoryModel.name,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
