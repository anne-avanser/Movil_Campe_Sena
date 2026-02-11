import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../offline_db.dart';
import '../models/solicitud_local.dart';

final solicitudesOfflineProvider =
    StateNotifierProvider<SolicitudesOfflineNotifier, List<SolicitudLocal>>(
      (ref) => SolicitudesOfflineNotifier()..load(),
    );

class SolicitudesOfflineNotifier extends StateNotifier<List<SolicitudLocal>> {
  SolicitudesOfflineNotifier() : super(const []);

  Future<void> load() async {
    final box = OfflineDB.solicitudesBox();
    final items = box.values.toList();

    // Ordenar por última actualización (desc)
    items.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    state = items;
  }

  Future<void> upsert(SolicitudLocal s) async {
    final box = OfflineDB.solicitudesBox();
    await box.put(s.id, s);
    await load();
  }

  Future<void> remove(String id) async {
    final box = OfflineDB.solicitudesBox();
    await box.delete(id);
    await load();
  }

  // Para demo: marcar una sola como “sincronizada”
  Future<void> marcarComoSincronizada(String id) async {
    final box = OfflineDB.solicitudesBox();
    final item = box.get(id);
    if (item == null) return;

    await box.put(id, item.copyWith(pendingSync: false));
    await load();
  }

  //Para demo: “sincronizar todas” (solo cambia pendingSync a false)
  Future<void> syncAllMock() async {
    final box = OfflineDB.solicitudesBox();

    for (final s in box.values) {
      if (s.pendingSync) {
        await box.put(s.id, s.copyWith(pendingSync: false));
      }
    }
    await load();
  }
}
