import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:runway/Models/category_model.dart';
import 'package:runway/widgets/custom_app_bar.dart';
import 'package:runway/widgets/custom_list.dart';

import 'package:video_player/video_player.dart';

class FirestScreen extends StatefulWidget {
  const FirestScreen({super.key});

  @override
  State<FirestScreen> createState() => _FirestScreenState();
}

class _FirestScreenState extends State<FirestScreen> {
  late VideoPlayerController _controller;
  @override
  void initState() {
    super.initState();
    _controller =
        VideoPlayerController.asset('lib/assets/videos/267242_small.mp4')
          ..initialize().then((_) {
            setState(() {
              _controller.play();
            });
          })
          ..setLooping(true);
  }

  List<CategoryModel> categorlist = [
    CategoryModel(image: 'lib/assets/images/categ/image22.png', name: 'Women'),
    CategoryModel(image: 'lib/assets/images/categ/image.png', name: 'Men'),
    CategoryModel(image: 'lib/assets/images/categ/image1.png', name: 'Kids'),
    CategoryModel(image: 'lib/assets/images/categ/23.png', name: 'Deals'),
    CategoryModel(image: 'lib/assets/images/categ/3333.png', name: 'Home'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        prefix: 'lib/assets/images/svgs/bar-chart-2.svg',
        text: 'RunWay',
        sufix: 'lib/assets/images/svgs/solar_bell-line-duotone.svg',
      ),
      body: Stack(
        children: [
          AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(10),

                  Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: Text(
                      'Categories',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Gap(10),
                  CustomList(category: categorlist),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
