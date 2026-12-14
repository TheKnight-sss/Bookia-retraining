import 'package:bookia/core/utils/colors.dart';
import 'package:bookia/core/utils/text_styles.dart';
import 'package:material_ui/material_ui.dart';

enum DialogType { success, error, warning }

showMyDialog(BuildContext context,String message, {DialogType type = DialogType.error}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.all(20),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: type == DialogType.error
          ? AppColor.redColor
          : type == DialogType.success
              ? AppColor.primaryColor
              : AppColor.orangeColor,
      content: Text(
        message,
        style: TextStyles.stylesize16(color: AppColor.whiteColor),
      ),
    ),
  );
}

showLoadingDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return Center(child: CircularProgressIndicator());
    },
  );
}
