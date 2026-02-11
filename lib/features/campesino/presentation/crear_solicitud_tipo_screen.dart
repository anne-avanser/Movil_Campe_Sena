import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';

class CrearSolicitudTipoScreen extends StatelessWidget {
  const CrearSolicitudTipoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nueva solicitud")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Selecciona el tipo de solicitud",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),

            _typeCard(
              title: "Capacitación",
              subtitle: "Solicitar formación y acompañamiento",
              icon: Icons.school,
              onTap: () => context.push("/crear/stepper?tipo=CAPACITACION"),
            ),
            const SizedBox(height: 12),
            _typeCard(
              title: "Proyecto productivo",
              subtitle: "Presentar una idea de proyecto",
              icon: Icons.agriculture,
              onTap: () =>
                  context.push("/crear/stepper?tipo=PROYECTO_PRODUCTIVO"),
            ),

            const Spacer(),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: SenaColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: SenaColors.mutedText),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Podrás guardar como borrador y continuar después.",
                      style: TextStyle(color: SenaColors.mutedText),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _typeCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: SenaColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: SenaColors.bgDark,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: SenaColors.primary.withOpacity(.35)),
              ),
              child: Icon(icon, color: SenaColors.primary),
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
                  Text(
                    subtitle,
                    style: const TextStyle(color: SenaColors.mutedText),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: SenaColors.mutedText),
          ],
        ),
      ),
    );
  }
}
