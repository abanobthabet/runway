import 'package:flutter/material.dart';
import 'package:runway/Models/category_list_model.dart';
import 'package:runway/widgets/category_filter.dart';
import 'package:runway/widgets/custom_app_bar.dart';

import 'package:runway/widgets/custom_grid.dart';

class CategoryScreen extends StatelessWidget {
  CategoryScreen({super.key});
  static String id = 'CategoryScreen';
  final int isSelected = -1;

  final List<CategoryListModel> categoryListModel = [
    CategoryListModel(
      image: 'lib/assets/models/image 1.png',
      name: 'Gray coat and white T-sh..',
      price: '£300',
    ),
    CategoryListModel(
      image: 'lib/assets/models/image 2.png',
      name: 'Top man black',
      price: '£200',
    ),
    CategoryListModel(
      image: 'lib/assets/models/image 3.png',
      name: 'Gray coat and white T-sh..',
      price: '£400',
    ),
    CategoryListModel(
      image: 'lib/assets/models/image 4.png',
      name: 'Gray coat and white T-sh..',
      price: '£300',
    ),
    CategoryListModel(
      image: 'lib/assets/models/image 4 (1).png',
      name: 'Gray coat and white T-sh..',
      price: '£300',
    ),
    CategoryListModel(
      image: 'lib/assets/models/image 4 (2).png',
      name: 'Gray coat and white T-sh..',
      price: '£300',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onTap: () {
          Navigator.pop(context);
        },
        prefix: 'lib/assets/logo/arrow-left.svg',
        text: 'Men',
        sufix: 'lib/assets/logo/bi_bag.svg',
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black12, width: 0.5),
              ),
              child: CategoryFilter(),
            ),
          ),

          CustomGrid(categoryListModel: categoryListModel),
        ],
      ),
    );
  }
}
