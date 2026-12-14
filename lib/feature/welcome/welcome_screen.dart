import 'package:bookia/components/buttons/main_button.dart';
import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/routes/navigation.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class WelcomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            AppImages.welcome,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                Spacer(flex: 2),
                SvgPicture.asset(AppImages.logosvg, width: 220),
                Gap(20),
                Text("Order Your Book Now!", style: TextStyles.stylesize18()),
                Spacer(flex: 5),
                MainButton(
                  text: "Login",
                  onPressed: () {
                    pushTo(context, Routes.login);
                  },
                ),
                Gap(10),
                MainButton(
                  text: "Sign Up",
                  onPressed: () {
                    pushTo(context, Routes.register);
                  },
                  bgColor: AppColor.whiteColor,
                  textColor: AppColor.darkColor,
                  borderColor: AppColor.darkColor,
                ),
                Gap(80),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
