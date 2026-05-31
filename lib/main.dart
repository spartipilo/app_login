import 'package:app_login/pages/home_page.dart';
import 'package:app_login/pages/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/login.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => Providers(),
      child: MaterialApp(
        title: "Login App",
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(),
        home: Login(),
        routes: {'/exit': (context) => Login(), '/home': (context) => HomePage()},
      ),
    );
  }
}
