import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../state/proyectos_mock.dart';

/// NOTA:
/// En ASOCIACIÓN no hay "casos" como en el rol GESTOR.
/// La "bandeja" de Asociación es: lista de PROYECTOS COLECTIVOS.
/// Este widget muestra los proyectos filtrados por estado (si se envía "tipo")
/// o todos si tipo == "TODOS".
class BandejaCasosScreen extends ConsumerWidget {
  /// Lo usamos como filtro por ESTADO:
  /// "TODOS", "BORRADOR", "REGISTRADA", "EN_REVISION", "EN_AJUSTES", "VALIDADA"
  final String tipo;

  const BandejaCasosScreen({super.key, required this.tipo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final proyectos = ref.watch(proyectosAsociacionProvider);

    // Si tipo == "TODOS" mostramos todo, si no filtramos por estado.
    final lista =
        (tipo == "TODOS")
            ? proyectos
            : proyectos.where((p) => p.estado == tipo).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(tipo == "TODOS" ? "Mis proyectos" : "Proyectos: $tipo"),
      ),
      body:
          lista.isEmpty
              ? const Center(
                child: Text(
                  "No hay proyectos para mostrar",
                  style: TextStyle(color: SenaColors.mutedText),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: lista.length,
                itemBuilder: (_, i) {
                  final p = lista[i];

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

                      // Navegación correcta para ASOCIACIÓN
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
