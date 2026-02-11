import 'package:hive/hive.dart';

import 'models/solicitud_local.dart';
import 'models/documento_local.dart';

class OfflineDB {
  static const solicitudesBoxName = "solicitudes_box";
  static const documentosBoxName = "documentos_box";

  static Future<void> open() async {
    // Registrar adapters (solo una vez)
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(SolicitudLocalAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(DocumentoLocalAdapter());
    }

    // Abrir boxes tipadas
    await Hive.openBox<SolicitudLocal>(solicitudesBoxName);
    await Hive.openBox<DocumentoLocal>(documentosBoxName);
  }

  static Box<SolicitudLocal> solicitudesBox() =>
      Hive.box<SolicitudLocal>(solicitudesBoxName);

  static Box<DocumentoLocal> documentosBox() =>
      Hive.box<DocumentoLocal>(documentosBoxName);
}
