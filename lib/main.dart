
import 'package:flutter/material.dart';
import 'screens/consulta_paises_screen.dart';

void main() {
  runApp(const AplicacionPaises());
}

class AplicacionPaises extends StatelessWidget {
  const AplicacionPaises({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Consulta de Países',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ConsultaPaisesScreen(),
    );
  }
}
