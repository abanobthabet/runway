import 'package:flutter/material.dart';
import 'package:runway/Models/category_list_model.dart';
import 'package:runway/widgets/custom_category.dart';

class CustomGrid extends StatefulWidget {
  const CustomGrid({super.key, required this.categoryListModel});
  final List<CategoryListModel> categoryListModel;

  @override
  State<CustomGrid> createState() => _CustomGridState();
}

class _CustomGridState extends State<CustomGrid> {
  int isSelected = -1;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: widget.categoryListModel.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1 / 1.7,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return CustomGridItem(
              categorylistModel: widget.categoryListModel[index],
              index: index,
              selectedIndex: isSelected,
              onHeartTap: () {
                setState(() {
                  isSelected = index;
                });
              },
            );
          },
        ),
      ),
    );
  }
}
