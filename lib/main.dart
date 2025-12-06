import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'screens/categoria/categoria_form_screen.dart';
import 'screens/categoria/categoria_screen.dart';
import 'screens/producto/producto_form_screen.dart';
import 'screens/producto/producto_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "/": (context) => HomeScreen(),
        "/categoria": (context) => CategoriaScreen(),
        "/categoria/form": (context) => CategoriaFormScreen(),
        "/producto": (context) => ProductoScreen(),
        "/producto/form": (context) => ProductoFormScreen(),
      },
    );
  }
}
