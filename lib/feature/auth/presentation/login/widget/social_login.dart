import 'package:bookia/core/constants/app_images.dart';
import 'package:bookia/core/utils/colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class SocialLogin extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(height: 1, thickness: 1)),
            Gap(10),
            Text(
              "OR",
              style: TextStyles.stylesize16(color: AppColor.darkColor),
            ),
            Gap(10),
            Expanded(child: Divider(height: 1, thickness: 1)),
          ],
        ),
        Column(
          spacing: 10,
          children: [
            SocialButton(image: AppImages.google, text: "Google"),
            SocialButton(image: AppImages.apple, text: "Apple"),
          ],
        ),
      ],
    );
  }
}

class SocialButton extends StatelessWidget {
  const SocialButton({super.key, required this.image, required this.text});
  final String image;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        border: Border.all(color: AppColor.borderColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(image),
          Gap(10),
          Text("Sign In with $text"),
        ],
      ),
    );
  }
}
