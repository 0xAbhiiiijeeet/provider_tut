import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_tut/provider/home.dart';
import 'package:provider_tut/provider/list_provider.dart';

void main(){
  runApp(
    ChangeNotifierProvider(
      create: (context) {
        return ListProvider();
      },
      child: MyApp(),
    ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  Home(),
      );
  }
}