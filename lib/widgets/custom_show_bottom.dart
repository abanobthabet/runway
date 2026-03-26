import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:runway/Models/category_list_model.dart';

class CustomShowBottom extends StatelessWidget {
  const CustomShowBottom({super.key, required this.categoryListModel});

  final CategoryListModel categoryListModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 110,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.only(
          top: 12.0,
          left: 30,
          right: 30,
          bottom: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(5),
                ),
                height: 5,
                width: 42,
              ),
            ),
            Gap(10),
            Text(
              categoryListModel.name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Gap(10),
            Row(
              children: [
                Text(categoryListModel.price),
                Spacer(),
                Icon(FontAwesomeIcons.heart),
                Gap(10),
                Text(categoryListModel.price),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
