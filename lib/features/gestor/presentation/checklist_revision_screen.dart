import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';

class ChecklistRevisionScreen extends ConsumerWidget {
  final String id;

  const ChecklistRevisionScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("Checklist de revisión")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Caso: $id",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: SenaColors.mutedText,
              ),
            ),
            const SizedBox(height: 16),

            _checkItem("Datos completos"),
            _checkItem("Coherencia de la información"),
            _checkItem("Documentos mínimos adjuntos"),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: SenaColors.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Checklist guardado (UI demo)"),
                    ),
                  );
                  context.pop();
                },
                child: const Text("Guardar checklist"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _checkItem(String label) {
    return Card(
      color: SenaColors.surface,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Expanded(child: Text(label)),
            DropdownButton<String>(
              value: "CUMPLE",
              items: const [
                DropdownMenuItem(value: "CUMPLE", child: Text("Cumple")),
                DropdownMenuItem(value: "NO_CUMPLE", child: Text("No cumple")),
                DropdownMenuItem(value: "NO_APLICA", child: Text("No aplica")),
              ],
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    );
  }
}
