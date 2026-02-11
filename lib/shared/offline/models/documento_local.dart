import 'package:hive/hive.dart';

part 'documento_local.g.dart';

@HiveType(typeId: 2)
class DocumentoLocal extends HiveObject {
  @HiveField(0)
  final String id; // UUID local

  @HiveField(1)
  final String solicitudId; // a cuál solicitud pertenece

  @HiveField(2)
  final String categoria; // IDENTIDAD | IDEA_PROYECTO | EVIDENCIA

  @HiveField(3)
  final String nombre; // nombre visible

  @HiveField(4)
  final String path; // ruta local del archivo (celular)

  @HiveField(5)
  final String mime; // application/pdf, image/jpeg...

  @HiveField(6)
  final int sizeBytes;

  @HiveField(7)
  final bool pendingSync;

  @HiveField(8)
  final DateTime createdAt;

  DocumentoLocal({
    required this.id,
    required this.solicitudId,
    required this.categoria,
    required this.nombre,
    required this.path,
    required this.mime,
    required this.sizeBytes,
    required this.pendingSync,
    required this.createdAt,
  });
}
