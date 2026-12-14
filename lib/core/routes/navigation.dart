import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

Future pushTo(BuildContext context, String route, {Object? extra}) {
  return context.push(route, extra: extra);
}

pushwithReplacement(BuildContext context, String route, {Object? extra}) {
  return context.pushReplacement(route, extra: extra);
}

goToBase(BuildContext context, String route, {Object? extra}) {
  return context.go(route, extra: extra);
}

pop(BuildContext context) {
  return context.pop();
}
