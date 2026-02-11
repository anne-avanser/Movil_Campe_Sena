import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'mock_data.dart';

final solicitudesProvider = StateProvider<List<MockSolicitud>>(
  (ref) => mockSolicitudes,
);
final offlineProvider = StateProvider<bool>(
  (ref) => true,
); // simular offline/online
