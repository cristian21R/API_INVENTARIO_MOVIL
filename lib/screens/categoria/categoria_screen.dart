import 'package:flutter/material.dart';

class CategoriaScreen extends StatelessWidget {
  const CategoriaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Listado de Categorias"),
        backgroundColor: Colors.green,
      ),
      body: Center(child: Text("Listado de categorias")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/categoria/form');
        },
        child: Icon(Icons.add, color: Colors.white),
        backgroundColor: Colors.green,
        shape: CircleBorder(),
      ),
    );
  }
}
