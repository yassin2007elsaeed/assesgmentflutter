import 'package:flutter/material.dart';
import 'package:flutter_assesgment/Providers/BookProvider.dart';
import 'package:flutter_assesgment/Providers/UserProvider.dart';
import 'package:flutter_assesgment/Screens/LoginScreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => Authprovider()),
      ChangeNotifierProvider(create: (_)=> Bookprovider())
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Logininscreen(),
    ),
    );
  }
}