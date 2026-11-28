import 'package:flutter/material.dart';
import 'package:practice2/Providers/task_provider.dart';
import 'package:practice2/View/home_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: 
      [
        ChangeNotifierProvider(create: (context) => TaskProvider(),)
      ],
      child: MaterialApp
      (
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    );
  }
}