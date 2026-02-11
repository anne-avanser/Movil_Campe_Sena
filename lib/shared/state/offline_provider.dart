import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sprint UI: simula conexión.
/// true = online, false = offline
final offlineProvider = StateProvider<bool>((ref) => true);
