import 'package:flutter_riverpod/flutter_riverpod.dart';

class MockCasoGestor {
  final String id;
  final String tipo; // SOLICITUD / PROYECTO
  final String solicitante;
  final String estado;
  final String requestType;
  final DateTime createdAt;
  final Map<String, dynamic> data;

  MockCasoGestor({
    required this.id,
    required this.tipo,
    required this.solicitante,
    required this.estado,
    required this.requestType,
    required this.createdAt,
    required this.data,
  });
}

final bandejaGestorProvider = StateProvider<List<MockCasoGestor>>((ref) {
  return [
    MockCasoGestor(
      id: "S-240202-0812",
      tipo: "SOLICITUD",
      solicitante: "Juan Pérez",
      estado: "EN_REVISION",
      requestType: "CAPACITACION",
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      data: {
        "municipio": "Fusagasugá",
        "actividad_principal": "Café",
        "tema_capacitacion": "Buenas prácticas agrícolas",
      },
    ),
    MockCasoGestor(
      id: "S-240131-1010",
      tipo: "SOLICITUD",
      solicitante: "Ana Torres",
      estado: "EN_AJUSTES",
      requestType: "PROYECTO_PRODUCTIVO",
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      data: {
        "municipio": "Soacha",
        "actividad_principal": "Hortalizas",
        "nombre_proyecto": "Riego por goteo",
      },
    ),
    MockCasoGestor(
      id: "P-240129-1700",
      tipo: "PROYECTO",
      solicitante: "Asociación AgroVerde",
      estado: "REGISTRADA",
      requestType: "PROYECTO_PRODUCTIVO",
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      data: {
        "municipio": "Duitama",
        "nombre_proyecto": "Centro de acopio comunitario",
      },
    ),
  ];
});
