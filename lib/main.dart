import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';
import 'router/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Todo App",
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xffF5F6FA),
        textTheme: GoogleFonts.poppinsTextTheme(),
        primaryColor: Color(0xff6C63FF),
      ),
      initialRoute: Routes.login,
      getPages: AppRoutes.routes,
    );
  }
}
