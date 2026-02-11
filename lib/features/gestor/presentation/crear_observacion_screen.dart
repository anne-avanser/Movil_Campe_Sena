import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/colors.dart';

class CrearObservacionScreen extends ConsumerStatefulWidget {
  final String id;
  const CrearObservacionScreen({super.key, required this.id});

  @override
  ConsumerState<CrearObservacionScreen> createState() =>
      _CrearObservacionScreenState();
}

class _CrearObservacionScreenState
    extends ConsumerState<CrearObservacionScreen> {
  final _formKey = GlobalKey<FormState>();

  String tipo = "POR_CAMPO"; // POR_CAMPO | POR_DOCUMENTO
  final campoCtrl = TextEditingController();
  final docCtrl = TextEditingController();
  final mensajeCtrl = TextEditingController();

  @override
  void dispose() {
    campoCtrl.dispose();
    docCtrl.dispose();
    mensajeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCampo = tipo == "POR_CAMPO";

    return Scaffold(
      appBar: AppBar(title: const Text("Crear observación")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "Caso: ${widget.id}",
            style: const TextStyle(color: SenaColors.mutedText),
          ),
          const SizedBox(height: 12),
          Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  initialValue: tipo,
                  decoration: const InputDecoration(
                    labelText: "Tipo de observación",
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "POR_CAMPO",
                      child: Text("Por campo"),
                    ),
                    DropdownMenuItem(
                      value: "POR_DOCUMENTO",
                      child: Text("Por documento"),
                    ),
                  ],
                  onChanged: (v) => setState(() => tipo = v ?? "POR_CAMPO"),
                ),
                const SizedBox(height: 12),
                if (isCampo)
                  TextFormField(
                    controller: campoCtrl,
                    decoration: const InputDecoration(
                      labelText: "Campo (ej: problema_identificado)",
                      hintText: "Escribe el nombre del campo",
                    ),
                    validator:
                        (v) =>
                            (v == null || v.trim().isEmpty)
                                ? "Obligatorio"
                                : null,
                  )
                else
                  TextFormField(
                    controller: docCtrl,
                    decoration: const InputDecoration(
                      labelText: "Documento (ej: cédula.pdf)",
                      hintText: "Escribe el nombre del documento",
                    ),
                    validator:
                        (v) =>
                            (v == null || v.trim().isEmpty)
                                ? "Obligatorio"
                                : null,
                  ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: mensajeCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: "Observación (obligatoria)",
                  ),
                  validator: (v) {
                    final x = (v ?? "").trim();
                    if (x.isEmpty) return "Obligatorio";
                    if (x.length < 10) return "Escribe un poco más";
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (!(_formKey.currentState?.validate() ?? false)) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Observación creada (mock)."),
                        ),
                      );
                      Navigator.pop(context);
                    },
                    child: const Text("Guardar observación"),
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
