import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/router.dart';
import 'app/app_theme.dart';
import 'app/theme_mode_provider.dart';

import 'shared/offline/offline_db.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa Hive (offline)
  await Hive.initFlutter();

  // Abre cajas Hive (cuando este OfflineDB listo)
  await OfflineDB.open();

  runApp(const ProviderScope(child: CampeSenaApp()));
}

class CampeSenaApp extends ConsumerWidget {
  const CampeSenaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final mode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: "CampeSENA",
      routerConfig: router,
      themeMode: mode,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
    );
  }
}
