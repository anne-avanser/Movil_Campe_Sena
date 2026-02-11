import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/colors.dart';

class ObservacionesProyectoScreen extends ConsumerStatefulWidget {
  final String id;
  const ObservacionesProyectoScreen({super.key, required this.id});

  @override
  ConsumerState<ObservacionesProyectoScreen> createState() =>
      _ObservacionesProyectoScreenState();
}

class _ObservacionesProyectoScreenState
    extends ConsumerState<ObservacionesProyectoScreen> {
  // Mock
  final List<_Obs> abiertas = [
    _Obs("Completar impacto comunitario con más detalle.", "ABIERTA"),
    _Obs("Adjuntar certificado de existencia legible.", "ABIERTA"),
  ];
  final List<_Obs> resueltas = [
    _Obs("Corregir nombre del proyecto (sin siglas).", "RESUELTA"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Observaciones")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text("Abiertas", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (abiertas.isEmpty)
            const Text(
              "No tienes observaciones abiertas.",
              style: TextStyle(color: SenaColors.mutedText),
            ),
          ...abiertas.map((o) => _tile(o, canResolve: true)),
          const SizedBox(height: 16),
          const Text(
            "Resueltas",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (resueltas.isEmpty)
            const Text(
              "Aún no hay observaciones resueltas.",
              style: TextStyle(color: SenaColors.mutedText),
            ),
          ...resueltas.map((o) => _tile(o, canResolve: false)),
        ],
      ),
    );
  }

  Widget _tile(_Obs o, {required bool canResolve}) {
    return Card(
      color: SenaColors.surface,
      child: ListTile(
        leading: Icon(
          canResolve ? Icons.error_outline : Icons.check_circle_outline,
          color: canResolve ? Colors.orange : Colors.greenAccent,
        ),
        title: Text(o.mensaje),
        subtitle: Text(
          o.estado,
          style: const TextStyle(color: SenaColors.mutedText),
        ),
        trailing:
            canResolve
                ? TextButton(
                  onPressed: () {
                    setState(() {
                      abiertas.remove(o);
                      resueltas.insert(0, _Obs(o.mensaje, "RESUELTA"));
                    });
                  },
                  child: const Text("Marcar resuelta"),
                )
                : null,
      ),
    );
  }
}

class _Obs {
  final String mensaje;
  final String estado;
  _Obs(this.mensaje, this.estado);
}
