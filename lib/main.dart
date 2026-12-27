import 'package:flutter/material.dart';

import 'app/router.dart';

void main() {
  runApp(const LangkahKuApp());
}

class LangkahKuApp extends StatelessWidget {
  const LangkahKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LangkahKu',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.home,
      onGenerateRoute: generateRoute,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2F80ED),
          surface: const Color(0xFFFAFAF8),
        ),
        scaffoldBackgroundColor: const Color(0xFFFAFAF8),
        fontFamily: 'Roboto',
      ),
    );
  }
}
