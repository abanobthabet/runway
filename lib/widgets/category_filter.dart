import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class CategoryFilter extends StatelessWidget {
  const CategoryFilter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(9),
      child: Row(
        children: [
          Text(
            'Sort by',
            style: TextStyle(fontSize: 14),
          ),
          Gap(10),
          SvgPicture.asset(
            'lib/assets/logo/Frame 39639.svg',
          ),
          Spacer(),
          SvgPicture.asset(
            'lib/assets/logo/fliter.svg',
          ),
          Gap(10),
          Text(
            'Filter',
            style: TextStyle(fontSize: 14),
          ),
          Gap(20),
          SvgPicture.asset(
            'lib/assets/logo/ion_grid-outline.svg',
          ),
          Gap(20),
          SvgPicture.asset(
            'lib/assets/logo/solar_users-group.svg',
          ),
        ],
      ),
    );
  }
}
