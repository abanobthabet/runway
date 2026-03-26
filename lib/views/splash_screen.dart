import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:runway/views/first_screen.dart';
import 'package:runway/widgets/animation_line.dart';
import 'package:runway/widgets/animation_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    
    // إعطاء مهلة للموبايل عشان يخلص تهنيجة الـ Debugger
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        setState(() {
          _ready = true; // هيبدأ يعرض العناصر والأنيميشن دلوقتي
        });
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // نقلل وقت الانتظار لـ 3 ثواني شاملة الأنيميشن
      Future.delayed(const Duration(milliseconds: 3600), () {
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) {
                return const FirstScreen();
              },
            ),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        // نعرض الأنيميشن بس لما الـ _ready تكون true
        child: _ready
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimationText(assetpath: 'lib/assets/logo/Runway.svg'),
                  const Gap(15),
                  const SvgAnimation(assetPath: 'lib/assets/logo/Rectangle 9.svg'),
                ],
              )
            : const SizedBox(), // شاشة بيضاء هادية في أول اللحظات
      ),
    );
  }
}
