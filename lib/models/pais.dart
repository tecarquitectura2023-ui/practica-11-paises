
class Pais {
  final String nombre;
  final String nombreOficial;
  final String bandera;
  final String codigo;
  final String capital;
  final String region;
  final int poblacion;

  Pais({
    required this.nombre,
    required this.nombreOficial,
    required this.bandera,
    required this.codigo,
    required this.capital,
    required this.region,
    required this.poblacion,
  });

  // Convierte la respuesta JSON en un objeto Pais.
  factory Pais.fromJson(Map<String, dynamic> json) {
    final nombres = json['names'] ?? {};
    final codigos = json['codes'] ?? {};
    final datosBandera = json['flag'] ?? {};
    final capitales = json['capitals'] as List? ?? [];
    final continentes = json['continents'] as List? ?? [];

    return Pais(
      nombre: nombres['common'] ?? 'Sin nombre',
      nombreOficial: nombres['official'] ?? 'Sin nombre oficial',
      bandera: datosBandera['url_png'] ?? '',
      codigo: codigos['alpha_2'] ?? 'N/A',
      capital: capitales.isNotEmpty
          ? capitales[0]['name'] ?? 'Sin capital'
          : 'Sin capital',
      region: continentes.isNotEmpty
          ? continentes[0].toString()
          : json['region'] ?? 'Sin región',
      poblacion: (json['population'] as num?)?.toInt() ?? 0,
    );
  }
}
