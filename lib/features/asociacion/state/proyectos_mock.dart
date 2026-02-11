import 'package:flutter_riverpod/flutter_riverpod.dart';

class MockProyecto {
  final String id;
  final String nombre;
  final String estado;
  final bool offlinePending;
  final String actividadPrincipal;
  final String municipio;
  final DateTime createdAt;
  final Map<String, dynamic> data;

  MockProyecto({
    required this.id,
    required this.nombre,
    required this.estado,
    required this.offlinePending,
    required this.actividadPrincipal,
    required this.municipio,
    required this.createdAt,
    required this.data,
  });
}

final proyectosAsociacionProvider = StateProvider<List<MockProyecto>>((ref) {
  return [
    MockProyecto(
      id: "P-240202-0901",
      nombre: "Centro de acopio comunitario",
      estado: "REGISTRADA",
      offlinePending: false,
      actividadPrincipal: "Hortalizas",
      municipio: "Duitama",
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      data: {
        "departamento": "Boyacá",
        "municipio": "Duitama",
        "vereda": "La Palma",
        "impacto_comunitario_esperado":
            "Reducir mermas y mejorar precio de venta para los asociados.",
        "beneficiarios": 12,
      },
    ),
    MockProyecto(
      id: "P-240202-0833",
      nombre: "Mejoramiento de trapiche panelero",
      estado: "EN_AJUSTES",
      offlinePending: false,
      actividadPrincipal: "Panela",
      municipio: "Garzón",
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
      data: {
        "departamento": "Huila",
        "municipio": "Garzón",
        "vereda": "San Isidro",
        "impacto_comunitario_esperado": "Mejorar inocuidad y rendimiento.",
        "beneficiarios": 8,
      },
    ),
    MockProyecto(
      id: "P-240202-0710",
      nombre: "Fortalecimiento de cacao",
      estado: "BORRADOR",
      offlinePending: true,
      actividadPrincipal: "Cacao",
      municipio: "Rionegro",
      createdAt: DateTime.now().subtract(const Duration(hours: 10)),
      data: {
        "departamento": "Antioquia",
        "municipio": "Rionegro",
        "vereda": "Santa Bárbara",
      },
    ),
  ];
});
