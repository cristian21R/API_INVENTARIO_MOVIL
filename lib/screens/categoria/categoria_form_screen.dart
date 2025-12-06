import 'package:flutter/material.dart';

class CategoriaFormScreen extends StatefulWidget {
  const CategoriaFormScreen({super.key});

  @override
  State<CategoriaFormScreen> createState() => _CategoriaFormScreenState();
}

class _CategoriaFormScreenState extends State<CategoriaFormScreen> {
  final formCategoria = GlobalKey<FormState>();
  final codigoController = TextEditingController();
  final nombreController = TextEditingController();
  final descripcionController = TextEditingController();
  final tipoController = TextEditingController();
  final ubicacionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Formulario de Categorias"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: formCategoria,
          child: Column(
            children: [
              TextFormField(
                controller: codigoController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El campo es requerido";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Código",
                  hintText: "Ingrese el código de la categoria",
                  prefixIcon: Icon(Icons.qr_code),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              SizedBox(height: 15),
              TextFormField(
                controller: nombreController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El campo es requerido";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Nombre",
                  hintText: "Ingrese el nombre de la categoria",
                  prefixIcon: Icon(Icons.production_quantity_limits),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: descripcionController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El campo es requerido";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Descripción",
                  hintText: "Ingrese la descripción de la categoria",
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: tipoController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El campo es requerido";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Tipo",
                  hintText: "Ingrese el tipo de la categoria",
                  prefixIcon: Icon(Icons.type_specimen_sharp),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              SizedBox(height: 15),
              TextFormField(
                controller: ubicacionController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El campo es requerido";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Ubicación",
                  hintText: "Ingrese la ubicaión de la categoria",
                  prefixIcon: Icon(Icons.local_activity),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              SizedBox(height: 15),

              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          formCategoria.currentState!.validate();
                        },
                        child: Text("Guardar"),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancelar"),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
