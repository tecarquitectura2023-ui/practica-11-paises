
import 'package:flutter/material.dart';
import '../models/pais.dart';
import '../services/pais_service.dart';
import '../config.dart';

class ConsultaPaisesScreen extends StatefulWidget {
  const ConsultaPaisesScreen({super.key});

  @override
  State<ConsultaPaisesScreen> createState() =>
      _ConsultaPaisesScreenState();
}

class _ConsultaPaisesScreenState
    extends State<ConsultaPaisesScreen> {

  final PaisService servicio =
    PaisService(apiKey: Config.apiKey);

  final TextEditingController controladorBusqueda =
      TextEditingController();

  List<Pais> paises = [];
  bool cargando = false;
  String mensaje = '';

  @override
  void initState() {
    super.initState();
    cargarPaises();
  }

  // Consultar los países de la API.
  Future<void> cargarPaises() async {
    setState(() {
      cargando = true;
      mensaje = '';
    });

    try {
      final resultado = await servicio.obtenerPaises();

      setState(() {
        paises = resultado;
        cargando = false;
      });
    } catch (e) {
      setState(() {
        cargando = false;
        mensaje = 'No se pudieron cargar los países.';
      });
    }
  }

  // Buscar un país por su nombre.
  Future<void> buscarPais() async {
    final nombre = controladorBusqueda.text.trim();

    if (nombre.isEmpty) {
      cargarPaises();
      return;
    }

    setState(() {
      cargando = true;
      mensaje = '';
    });

    try {
      final resultado = await servicio.buscarPais(nombre);

      setState(() {
        paises = resultado;
        cargando = false;

        if (resultado.isEmpty) {
          mensaje = 'No se encontró ningún país.';
        }
      });
    } catch (e) {
      setState(() {
        cargando = false;
        mensaje = 'Error al buscar el país.';
      });
    }
  }

  @override
  void dispose() {
    controladorBusqueda.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      appBar: AppBar(
        title: const Text(
          'CONSULTA DE PAÍSES',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF123B63),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Campo de búsqueda.
            TextField(
              controller: controladorBusqueda,
              onSubmitted: (_) => buscarPais(),
              decoration: InputDecoration(
                hintText: 'Escribe el nombre de un país',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    controladorBusqueda.clear();
                    cargarPaises();
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Botón para buscar.
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: cargando ? null : buscarPais,
                icon: const Icon(Icons.search),
                label: const Text('BUSCAR PAÍS'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF123B63),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Resultados.
            Expanded(
              child: cargando
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : mensaje.isNotEmpty
                      ? Center(
                          child: Text(
                            mensaje,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: paises.length,
                          itemBuilder: (context, index) {
                            final pais = paises[index];

                            return Card(
                              margin: const EdgeInsets.only(
                                bottom: 12,
                              ),
                              elevation: 3,
                              child: Padding(
                                padding: const EdgeInsets.all(14),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    if (pais.bandera.isNotEmpty)
                                      Center(
                                        child: Image.network(
                                          pais.bandera,
                                          height: 100,
                                          errorBuilder:
                                              (context, error, stack) {
                                            return const Icon(
                                              Icons.flag,
                                              size: 60,
                                            );
                                          },
                                        ),
                                      ),

                                    const SizedBox(height: 10),

                                    Text(
                                      pais.nombre,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const Divider(),

                                    Text(
                                      'Nombre oficial: ${pais.nombreOficial}',
                                    ),
                                    Text('Código: ${pais.codigo}'),
                                    Text('Capital: ${pais.capital}'),
                                    Text('Continente: ${pais.region}'),
                                    Text(
                                      'Población: ${pais.poblacion}',
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
