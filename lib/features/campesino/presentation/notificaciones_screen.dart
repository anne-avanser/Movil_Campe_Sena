import 'package:flutter/material.dart';
import '../../../app/colors.dart';

class NotificacionesScreen extends StatelessWidget {
  const NotificacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notificaciones")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            _NotifTile(
              title: "Solicitud requiere ajustes",
              body: "Tu solicitud S-003 tiene observaciones pendientes.",
              time: "Hoy • 10:15",
            ),
            _NotifTile(
              title: "Solicitud en revisión",
              body: "Tu solicitud S-002 fue asignada a un gestor.",
              time: "Ayer • 16:40",
            ),
            _NotifTile(
              title: "Borrador guardado",
              body: "Tu solicitud se guardó localmente (pendiente de envío).",
              time: "Ayer • 09:05",
            ),
          ],
        ),
      ),
    );
  }
}

class _NotifTile extends StatelessWidget {
  final String title;
  final String body;
  final String time;

  const _NotifTile({
    required this.title,
    required this.body,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: SenaColors.bgDark,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: SenaColors.primary.withOpacity(.35)),
            ),
            child: const Icon(Icons.notifications, color: SenaColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(body, style: const TextStyle(color: SenaColors.mutedText)),
                const SizedBox(height: 6),
                Text(
                  time,
                  style: const TextStyle(
                    color: SenaColors.mutedText,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
