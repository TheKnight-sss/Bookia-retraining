import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigation.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/services/local/local_helper.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class SplashScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    var userData = SharedPref.getUserData();
    Future.delayed(const Duration(seconds: 3), () {
      if (userData != null) {
        pushwithReplacement(context, Routes.main);
      } else {
        pushwithReplacement(context, Routes.welcome);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppImages.logosvg, width: 220),
            Gap(10),
            Text("Order Your Book Now!", style: TextStyles.stylesize18()),
          ],
        ),
      ),
    );
  }
}
