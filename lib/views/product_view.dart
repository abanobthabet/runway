import 'package:flutter/material.dart';

import 'package:runway/Models/category_list_model.dart';

import 'package:runway/widgets/category_filter.dart';
import 'package:runway/widgets/custom_app_bar.dart';
import 'package:runway/widgets/custom_show_bottom.dart';

class ProductView extends StatefulWidget {
  const ProductView({super.key, required this.categoryListModel});
  static String id = 'productview';
  final CategoryListModel categoryListModel;

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBottom();
    });
  }

  void _showBottom() {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      barrierColor: Colors.transparent,
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return CustomShowBottom(categoryListModel: widget.categoryListModel);
      },
    );
  }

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

          GestureDetector(
            onTap: () {
              _showBottom();
            },
            child: SizedBox(
              height: 500,
              width: 240,
              child: Image.asset(
                widget.categoryListModel.image,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
