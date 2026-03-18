import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/router/app_router.dart';

void main() {
  runApp(const FintrackApp());
}

class FintrackApp extends StatelessWidget {
  const FintrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Fintrack",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        primaryColor: const Color(0xff4facfe),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff4facfe)),
      ),
      initialRoute: "/login",
      routes: AppRouter.routes,
    );
  }
}
