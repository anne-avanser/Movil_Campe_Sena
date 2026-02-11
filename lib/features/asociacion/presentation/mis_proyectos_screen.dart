import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../state/proyectos_mock.dart';

class MisProyectosScreen extends ConsumerWidget {
  const MisProyectosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final proyectos = ref.watch(proyectosAsociacionProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Mis proyectos")),
      body:
          proyectos.isEmpty
              ? const Center(
                child: Text(
                  "No tienes proyectos registrados",
                  style: TextStyle(color: SenaColors.mutedText),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: proyectos.length,
                itemBuilder: (_, i) {
                  final p = proyectos[i];

                  return Card(
                    color: SenaColors.surface,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(
                        p.nombre,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        "${p.municipio} · ${p.actividadPrincipal}",
                        style: const TextStyle(color: SenaColors.mutedText),
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Chip(
                            label: Text(p.estado),
                            backgroundColor: SenaColors.bgDark,
                          ),
                          if (p.offlinePending)
                            const Padding(
                              padding: EdgeInsets.only(top: 4),
                              child: Text(
                                "Pendiente envío",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.orange,
                                ),
                              ),
                            ),
                        ],
                      ),
                      onTap: () => context.push("/asociacion/proyecto/${p.id}"),
                    ),
                  );
                },
              ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: SenaColors.primary,
        onPressed: () => context.push("/asociacion/proyectos/crear"),
        child: const Icon(Icons.add),
      ),
    );
  }
}
