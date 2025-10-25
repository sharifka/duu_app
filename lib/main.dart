import 'package:daarul_uluum_update_app/Screens/home.dart';
import 'package:daarul_uluum_update_app/providers/connectivity.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider.value(value: ConnectivityPorvider())],
      child: const AlArabiaUniversityApp(),
    ),
  );
}

class AlArabiaUniversityApp extends StatelessWidget {
  const AlArabiaUniversityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}
