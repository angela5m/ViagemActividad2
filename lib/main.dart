import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Costo y Tiempo de Viaje',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        splashColor: const Color.fromARGB(255, 116, 11, 68),
        highlightColor: const Color.fromARGB(255, 116, 11, 68),
        focusColor: const Color.fromARGB(255, 116, 11, 68),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 116, 11, 68),
        ),
        useMaterial3: true,
      ),
      home: PaginaCostoTiempo(),
    );
  }
}

class PaginaCostoTiempo extends StatefulWidget {
  @override
  _PaginaCostoTiempoState createState() => _PaginaCostoTiempoState();
}

class _PaginaCostoTiempoState extends State<PaginaCostoTiempo> {
  final TextEditingController distanciaController = TextEditingController();
  final TextEditingController precioController = TextEditingController();
  final TextEditingController consumoController = TextEditingController();
  final TextEditingController velocidadController = TextEditingController();

 
  double? costo;
  double? tiempo;

  void calcularTodo() {
    double distancia = double.tryParse(distanciaController.text) ?? 0;
    double precio = double.tryParse(precioController.text) ?? 0;
    double consumo = double.tryParse(consumoController.text) ?? 0;
    double velocidad = double.tryParse(velocidadController.text) ?? 0;

    if (distancia > 0 && precio > 0 && consumo > 0 && velocidad > 0) {
      setState(() {
        costo = (distancia / consumo) * precio;
        tiempo = distancia / velocidad;
      });
    } else {
      mostrarError();
    }
  }

  void mostrarError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Por favor, completá todos los campos correctamente.',
          style: TextStyle(color: Colors.white), 
        ),
        backgroundColor: Color.fromARGB(255, 116, 11, 68), 
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Costo y Tiempo de Viaje',
          style: TextStyle(color: Colors.white), 
        ),
        backgroundColor: const Color.fromARGB(255, 116, 11, 68),
        iconTheme: const IconThemeData(color: Colors.white), 
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              campoTexto(distanciaController, 'Distancia (km)'),
              campoTexto(precioController, 'Precio del combustible (R\$ / L)'),
              campoTexto(consumoController, 'Consumo del vehículo (km / L)'),
              campoTexto(velocidadController, 'Velocidad promedio (km / h)'),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calcularTodo,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 116, 11, 68), 
                  foregroundColor: Colors.white, 
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
                child: const Text('Calcular Todo'),
              ),

              const SizedBox(height: 30),

              if (costo != null)
                Text(
                  'Costo estimado: R\$ ${costo!.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

              if (tiempo != null)
                Text(
                  'Tiempo estimado: ${tiempo!.toStringAsFixed(2)} horas',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
            ],
          ),
        ),
      ),
    );
  }

  
  Widget campoTexto(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
