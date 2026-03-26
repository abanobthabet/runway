import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:runway/Models/category_list_model.dart';
import 'package:runway/views/product_view.dart';

class CustomGridItem extends StatelessWidget {
  const CustomGridItem({
    super.key,
    required this.categorylistModel,
    required this.index,
    required this.selectedIndex,
    required this.onHeartTap,
  });

  final CategoryListModel categorylistModel;
  final int index;
  final int selectedIndex;
  final VoidCallback onHeartTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return ProductView(categoryListModel: categorylistModel);
            },
          ),
        );
      },
      child: Container(
        color: Colors.white,
        height: 250,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: const Color(0xffF5F5F5),
              height: 200,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Image.asset(categorylistModel.image),
                ),
              ),
            ),
            const Gap(15),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Text(
                categorylistModel.name,
                style: const TextStyle(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(categorylistModel.price),
                  IconButton(
                    onPressed: onHeartTap,
                    icon: Icon(
                      FontAwesomeIcons.heart,
                      color: selectedIndex == index ? Colors.red : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
