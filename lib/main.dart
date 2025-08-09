import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:niklaar/app/splashscreen/presentation/screens/splashscreen.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    final baseText = GoogleFonts.montserratTextTheme();
    final boldMontserrat = baseText.copyWith(
      // Headlines super bold (900)
      headlineLarge:
          baseText.headlineLarge?.copyWith(fontWeight: FontWeight.w900),
      headlineMedium:
          baseText.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
      headlineSmall:
          baseText.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
      // Titles bold (700) unless specified
      titleLarge: baseText.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: baseText.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      titleSmall: baseText.titleSmall?.copyWith(fontWeight: FontWeight.w700),
      // Body semi-bold (600)
      bodyLarge: baseText.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
      bodyMedium: baseText.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      bodySmall: baseText.bodySmall?.copyWith(fontWeight: FontWeight.w600),
      // Labels semi-bold (600)
      labelLarge: baseText.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      labelMedium: baseText.labelMedium?.copyWith(fontWeight: FontWeight.w600),
      labelSmall: baseText.labelSmall?.copyWith(fontWeight: FontWeight.w600),
    );

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Niklaar',
      defaultTransition: Transition.cupertino,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1C3F77)),
        scaffoldBackgroundColor: Colors.white,
        textTheme: boldMontserrat,
        useMaterial3: true,
      ),
      home: const Splashscreen(),
    );
  }
}

