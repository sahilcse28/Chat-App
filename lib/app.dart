import 'package:chat_app/screens/homepage.dart';
import 'package:chat_app/screens/loginpage.dart';
import 'package:chat_app/themes/light_theme.dart';
import 'package:flutter/material.dart';


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
        debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: darkTheme,
        title: 'Dark Theme Demo',
        theme: ThemeData.dark().copyWith(
      primaryColor: Colors.deepPurple,
      scaffoldBackgroundColor: Colors.black,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.white,fontSize: 12,),
        bodyMedium: TextStyle(color: Colors.grey,),
      ),
        ),
      home : Loginpage(),
    );
  }
}

