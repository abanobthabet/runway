import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.prefix,
    required this.text,
    required this.sufix,
    this.onTap,
  });

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(100);

  final String prefix;
  final String text;
  final String sufix;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: Colors.white,
      toolbarHeight: preferredSize.height,
      leading: SizedBox.shrink(),
      leadingWidth: 0.0,
      centerTitle: true,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onTap,
            child: SvgPicture.asset(prefix, width: 24, height: 24),
          ),
          Text(
            text,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SvgPicture.asset(sufix, width: 24, height: 24),
        ],
      ),
    );
  }
}
