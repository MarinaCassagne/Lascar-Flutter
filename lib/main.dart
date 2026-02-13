import 'package:flutter/material.dart';
import 'pages/register_page.dart';//rejoin a l'autre page css
import 'pages/connexion.dart';//rejoin a l'autre page css

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/login': (context) => const RegisterPage(),//rejoin a la page d'inscirption
        '/': (context) => const connexion(),//premier page a s'ouvrire
      },
    );
  }
}