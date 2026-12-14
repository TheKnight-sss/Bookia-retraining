import 'package:bookia/core/Utils/colors.dart';
import 'package:material_ui/material_ui.dart';

class TextStyles {
  static TextStyle stylesize30({
    Color? color,
    double fontSize = 30,
    FontWeight fontweight = FontWeight.bold,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontweight,
      color: color ?? AppColor.darkColor,
    );
  }

  static TextStyle stylesize24({
    Color? color,
    double fontSize = 24,
    FontWeight fontweight = FontWeight.normal,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontweight,
      color: color ?? AppColor.darkColor,
    );
  }

  static TextStyle stylesize20({
    Color? color,
    double fontSize = 20,
    FontWeight fontweight = FontWeight.normal,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontweight,
      color: color ?? AppColor.darkColor,
    );
  }

  static TextStyle stylesize18({
    Color? color,
    double fontSize = 18,
    FontWeight fontweight = FontWeight.normal,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontweight,
      color: color ?? AppColor.darkColor,
    );
  }

  static TextStyle stylesize16({
    Color? color,
    double fontSize = 16,
    FontWeight fontweight = FontWeight.normal,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontweight,
      color: color ?? AppColor.primaryColor,
    );
  }

  static TextStyle stylesize14({
    Color? color,
    double fontSize = 14,
    FontWeight fontweight = FontWeight.normal,
  }) {
    return TextStyle(
      fontSize: fontSize,
      fontWeight: fontweight,
      color: color ?? AppColor.darkColor,
    );
  }
}
