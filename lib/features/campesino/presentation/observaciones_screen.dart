import 'package:flutter/material.dart';
import '../../../app/colors.dart';

class ObservacionesScreen extends StatelessWidget {
  final String id;
  const ObservacionesScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Observaciones • $id")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            _ObsTile(
              title: "Campo: problema_identificado",
              message: "Describe con mayor detalle el problema y su impacto.",
              status: "ABIERTA",
            ),
            _ObsTile(
              title: "Documento: Cédula",
              message:
                  "La cédula está borrosa, vuelve a cargarla con mejor resolución.",
              status: "ABIERTA",
            ),
            _ObsTile(
              title: "Campo: actividad_productiva",
              message: "Aclarar si es café pergamino o café verde.",
              status: "RESUELTA",
            ),
          ],
        ),
      ),
    );
  }
}

class _ObsTile extends StatelessWidget {
  final String title;
  final String message;
  final String status;

  const _ObsTile({
    required this.title,
    required this.message,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final color = status == "ABIERTA" ? Colors.orange : Colors.green;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(message, style: const TextStyle(color: SenaColors.mutedText)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: SenaColors.bgDark,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: color.withOpacity(.6)),
            ),
            child: Text(status, style: TextStyle(fontSize: 12, color: color)),
          ),
        ],
      ),
    );
  }
}
