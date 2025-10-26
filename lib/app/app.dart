import 'package:flutter/material.dart';
import '../tampilan/screens/layar_utama.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movie App',
      theme: ThemeData.dark(),
      home: const LayarUtama(),
    );
  }
}
