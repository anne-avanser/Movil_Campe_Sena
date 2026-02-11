import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;

class UploadService {
  final Dio dio;
  UploadService(this.dio);

  /// Subir un documento al backend (multipart)
  ///
  /// Ajusta endpoint según tu backend:
  /// Ejemplo sugerido:
  /// POST /api/cases/{id}/documents/
  Future<Response> uploadDocument({
    required String caseId,
    required String categoria,
    required File file,
  }) async {
    final fileName = p.basename(file.path);

    final form = FormData.fromMap({
      "categoria": categoria,
      "archivo": await MultipartFile.fromFile(file.path, filename: fileName),
    });

    return dio.post("/api/cases/$caseId/documents/", data: form);
  }
}
