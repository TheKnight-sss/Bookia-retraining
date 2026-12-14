import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/services/dio/dio_provider.dart';
import 'package:bookia/core/services/local/local_helper.dart';
import 'package:bookia/core/utils/theme.dart';
import 'package:material_ui/material_ui.dart';

//baseUrl=> // https://www.bookia-api.vercel.app/api/v1/
//EndPoint=> /login
//Requst(Body,Query Params, Headers)
//Requst methods(post, get, patch, put, delete)
//Response(Status Code, Body)
//Status Code(500,200,201,401,403,402)

//Dio, http

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DioProvider.init();
  await SharedPref.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: Routes.routes,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
    );
  }
}
