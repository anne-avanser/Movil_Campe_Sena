import 'package:hive/hive.dart';

part 'solicitud_local.g.dart';

@HiveType(typeId: 1)
class SolicitudLocal extends HiveObject {
  @HiveField(0)
  final String id; // Código local: S-YYMMDD-HHMM o UUID

  @HiveField(1)
  final String tipoSolicitud; // CAPACITACION | PROYECTO_PRODUCTIVO

  @HiveField(2)
  final String estado; // BORRADOR | REGISTRADA | EN_REVISION | EN_AJUSTES ...

  @HiveField(3)
  final bool pendingSync; // true si aún no se ha enviado al backend

  @HiveField(4)
  final Map<String, dynamic> data; // JSON libre del formulario

  @HiveField(5)
  final DateTime createdAt;

  @HiveField(6)
  final DateTime updatedAt;

  SolicitudLocal({
    required this.id,
    required this.tipoSolicitud,
    required this.estado,
    required this.pendingSync,
    required this.data,
    required this.createdAt,
    required this.updatedAt,
  });

  SolicitudLocal copyWith({
    String? estado,
    bool? pendingSync,
    Map<String, dynamic>? data,
  }) {
    return SolicitudLocal(
      id: id,
      tipoSolicitud: tipoSolicitud,
      estado: estado ?? this.estado,
      pendingSync: pendingSync ?? this.pendingSync,
      data: data ?? this.data,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
