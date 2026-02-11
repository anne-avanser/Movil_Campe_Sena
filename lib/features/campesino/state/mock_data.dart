class MockSolicitud {
  final String id; // Código visible: S-001, etc.
  final String tipoSolicitud; // CAPACITACION | PROYECTO_PRODUCTIVO
  final String
  estado; // BORRADOR | REGISTRADA | EN_REVISION | EN_AJUSTES | VALIDADA
  final bool offlinePending; // Simula “pendiente por enviar”
  final Map<String, dynamic> data; // Todos los campos del formulario

  MockSolicitud({
    required this.id,
    required this.tipoSolicitud,
    required this.estado,
    required this.data,
    this.offlinePending = false,
  });
}

final mockSolicitudes = <MockSolicitud>[
  MockSolicitud(
    id: "S-001",
    tipoSolicitud: "CAPACITACION",
    estado: "BORRADOR",
    offlinePending: true,
    data: {
      "tipo_documento": "CC",
      "numero_documento": "100000001",
      "nombres": "Juan",
      "apellidos": "Pérez",
      "fecha_nacimiento": "1990-01-10",
      "telefono": "3001111111",
      "correo": "juanp@example.com",
      "departamento": "Cundinamarca",
      "municipio": "Fusagasugá",
      "vereda": "El Diamante",
      "direccion_descriptiva": "Finca La Esperanza, camino principal",
      "actividad_principal": "Café",
      "tipo_produccion": "Agrícola",
      "anios_experiencia": "5",
      "area_cultivada_ha": "2.5",
      "produccion_promedio_mensual": "350",
      "tipo_solicitud": "CAPACITACION",
      "tema_capacitacion": "Buenas prácticas agrícolas",
      "problema_identificado": "Plagas y baja productividad",
      "objetivo_capacitacion": "Aprender manejo integrado de plagas",
      "beneficio_esperado": "Aumentar producción y calidad",
      "cantidad_beneficiarios": "12",
      "documento_identidad": "Adjunto",
      "idea_proyecto": "",
      "evidencias": [],
    },
  ),
];
