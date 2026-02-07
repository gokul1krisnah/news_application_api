import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_application/views/news_page.dart';
import 'package:news_application/viewsmodels/news_viewsmodels.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => NewsProvider()..fetchNews(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
    home: HomePage(),
    );
  }
}