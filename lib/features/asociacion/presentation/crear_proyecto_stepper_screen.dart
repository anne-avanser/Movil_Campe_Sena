import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';
import '../state/proyectos_mock.dart';

class CrearProyectoStepperScreen extends ConsumerStatefulWidget {
  const CrearProyectoStepperScreen({super.key});

  @override
  ConsumerState<CrearProyectoStepperScreen> createState() =>
      _CrearProyectoStepperScreenState();
}

class _CrearProyectoStepperScreenState
    extends ConsumerState<CrearProyectoStepperScreen> {
  int step = 0;

  final _kUbicacion = GlobalKey<FormState>();
  final _kProyecto = GlobalKey<FormState>();
  final _kBenef = GlobalKey<FormState>();
  final _kDocs = GlobalKey<FormState>();

  // Ubicación
  final departamentoCtrl = TextEditingController();
  final municipioCtrl = TextEditingController();
  final veredaCtrl = TextEditingController();

  // Proyecto
  final nombreCtrl = TextEditingController();
  final actividadCtrl = TextEditingController();
  final descripcionCtrl = TextEditingController();
  final impactoCtrl = TextEditingController();

  // Beneficiarios (simple)
  final List<TextEditingController> beneficiarios = [TextEditingController()];

  // Documentos (mock)
  String? certExistencia; // requerido para asociación (mock)
  String? estatutos; // opcional

  @override
  void dispose() {
    departamentoCtrl.dispose();
    municipioCtrl.dispose();
    veredaCtrl.dispose();
    nombreCtrl.dispose();
    actividadCtrl.dispose();
    descripcionCtrl.dispose();
    impactoCtrl.dispose();
    for (final c in beneficiarios) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final steps = _steps(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Crear proyecto (paso a paso)")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Stepper(
          currentStep: step,
          steps: steps,
          onStepCancel: step == 0 ? null : () => setState(() => step--),
          onStepContinue: () => _continue(steps.length),
          controlsBuilder: (context, d) {
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: d.onStepContinue,
                      child: Text(
                        step == steps.length - 1 ? "Finalizar" : "Continuar",
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: d.onStepCancel,
                      child: const Text("Atrás"),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  List<Step> _steps(BuildContext context) {
    return [
      Step(
        title: const Text("1) Ubicación"),
        isActive: step >= 0,
        content: Form(
          key: _kUbicacion,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: departamentoCtrl,
                decoration: const InputDecoration(
                  labelText: "Departamento (obligatorio)",
                ),
                validator:
                    (v) =>
                        (v == null || v.trim().isEmpty) ? "Obligatorio" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: municipioCtrl,
                decoration: const InputDecoration(
                  labelText: "Municipio (obligatorio)",
                ),
                validator:
                    (v) =>
                        (v == null || v.trim().isEmpty) ? "Obligatorio" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: veredaCtrl,
                decoration: const InputDecoration(
                  labelText: "Vereda (obligatorio)",
                ),
                validator:
                    (v) =>
                        (v == null || v.trim().isEmpty) ? "Obligatorio" : null,
              ),
            ],
          ),
        ),
      ),
      Step(
        title: const Text("2) Información del proyecto"),
        isActive: step >= 1,
        content: Form(
          key: _kProyecto,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: nombreCtrl,
                decoration: const InputDecoration(
                  labelText: "Nombre del proyecto (obligatorio)",
                ),
                validator:
                    (v) =>
                        (v == null || v.trim().isEmpty) ? "Obligatorio" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: actividadCtrl,
                decoration: const InputDecoration(
                  labelText: "Actividad principal (obligatorio)",
                ),
                validator:
                    (v) =>
                        (v == null || v.trim().isEmpty) ? "Obligatorio" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: descripcionCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Descripción (obligatorio)",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return "Obligatorio";
                  if (x.length < 10) return "Describe un poco más";
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: impactoCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Impacto comunitario esperado (obligatorio)",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return "Obligatorio";
                  if (x.length < 10) return "Describe un poco más";
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      Step(
        title: const Text("3) Beneficiarios"),
        isActive: step >= 2,
        content: Form(
          key: _kBenef,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Nombres de beneficiarios (mínimo 1)",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ...List.generate(beneficiarios.length, (i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextFormField(
                    controller: beneficiarios[i],
                    decoration: InputDecoration(
                      labelText: "Beneficiario ${i + 1}",
                    ),
                    validator: (v) {
                      if (i == 0 && (v == null || v.trim().isEmpty)) {
                        return "Obligatorio (mínimo 1)";
                      }
                      return null;
                    },
                  ),
                );
              }),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text("Agregar"),
                      onPressed:
                          () => setState(
                            () => beneficiarios.add(TextEditingController()),
                          ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.remove),
                      label: const Text("Quitar"),
                      onPressed:
                          beneficiarios.length <= 1
                              ? null
                              : () {
                                final c = beneficiarios.removeLast();
                                c.dispose();
                                setState(() {});
                              },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      Step(
        title: const Text("4) Documentos"),
        isActive: step >= 3,
        content: Form(
          key: _kDocs,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              _docTile(
                title: "Certificado de existencia (obligatorio)",
                subtitle: certExistencia == null ? "No adjuntado" : "Adjunto ✓",
                requiredDoc: true,
                onAttach:
                    () =>
                        setState(() => certExistencia = "cert_existencia.pdf"),
                onRemove:
                    certExistencia == null
                        ? null
                        : () => setState(() => certExistencia = null),
              ),
              const SizedBox(height: 10),
              _docTile(
                title: "Estatutos (opcional)",
                subtitle: estatutos == null ? "No adjuntado" : "Adjunto ✓",
                requiredDoc: false,
                onAttach: () => setState(() => estatutos = "estatutos.pdf"),
                onRemove:
                    estatutos == null
                        ? null
                        : () => setState(() => estatutos = null),
              ),
              if (certExistencia == null)
                const Padding(
                  padding: EdgeInsets.only(top: 8, left: 12),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Debes adjuntar el certificado de existencia",
                      style: TextStyle(color: SenaColors.danger, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      Step(
        title: const Text("5) Confirmación"),
        isActive: step >= 4,
        content: _confirmacion(context),
      ),
    ];
  }

  void _continue(int totalSteps) {
    final ok = _validateCurrent();
    if (!ok) return;
    if (step < totalSteps - 1) setState(() => step++);
  }

  bool _validateCurrent() {
    switch (step) {
      case 0:
        return _kUbicacion.currentState?.validate() ?? false;
      case 1:
        return _kProyecto.currentState?.validate() ?? false;
      case 2:
        return _kBenef.currentState?.validate() ?? false;
      case 3:
        setState(() {});
        return certExistencia != null;
      default:
        return true;
    }
  }

  Widget _confirmacion(BuildContext context) {
    final codigo = _genId();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Revisa antes de finalizar",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            "Código: $codigo",
            style: const TextStyle(color: SenaColors.mutedText),
          ),
          const SizedBox(height: 10),
          _row("Proyecto", nombreCtrl.text.trim()),
          _row("Municipio", municipioCtrl.text.trim()),
          _row("Actividad", actividadCtrl.text.trim()),
          _row(
            "Beneficiarios",
            "${beneficiarios.where((c) => c.text.trim().isNotEmpty).length}",
          ),
          _row(
            "Cert. existencia",
            certExistencia == null ? "Falta" : "Adjunto ✓",
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _guardar(context, codigo),
              child: const Text("Guardar proyecto"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text(k, style: const TextStyle(color: SenaColors.mutedText)),
          ),
          Expanded(child: Text(v.isEmpty ? "—" : v)),
        ],
      ),
    );
  }

  String _genId() {
    final n = DateTime.now();
    return "P-${n.year % 100}${n.month.toString().padLeft(2, "0")}${n.day.toString().padLeft(2, "0")}-${n.hour.toString().padLeft(2, "0")}${n.minute.toString().padLeft(2, "0")}";
  }

  void _guardar(BuildContext context, String id) {
    final allOk =
        (_kUbicacion.currentState?.validate() ?? false) &&
        (_kProyecto.currentState?.validate() ?? false) &&
        (_kBenef.currentState?.validate() ?? false) &&
        (certExistencia != null);

    if (!allOk) {
      setState(() => step = 0);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Faltan campos obligatorios. Revisa los pasos."),
        ),
      );
      return;
    }

    final data = <String, dynamic>{
      "departamento": departamentoCtrl.text.trim(),
      "municipio": municipioCtrl.text.trim(),
      "vereda": veredaCtrl.text.trim(),
      "descripcion_proyecto": descripcionCtrl.text.trim(),
      "impacto_comunitario_esperado": impactoCtrl.text.trim(),
      "beneficiarios":
          beneficiarios
              .map((c) => c.text.trim())
              .where((x) => x.isNotEmpty)
              .toList(),
      "cert_existencia": certExistencia ?? "",
      "estatutos": estatutos ?? "",
    };

    final lista = List<MockProyecto>.from(
      ref.read(proyectosAsociacionProvider),
    );
    lista.insert(
      0,
      MockProyecto(
        id: id,
        nombre: nombreCtrl.text.trim(),
        estado: "BORRADOR",
        offlinePending: true,
        actividadPrincipal: actividadCtrl.text.trim(),
        municipio: municipioCtrl.text.trim(),
        createdAt: DateTime.now(),
        data: data,
      ),
    );

    ref.read(proyectosAsociacionProvider.notifier).state = lista;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Proyecto guardado como borrador: $id")),
    );

    context.go("/asociacion/proyecto/$id");
  }

  Widget _docTile({
    required String title,
    required String subtitle,
    required bool requiredDoc,
    required VoidCallback onAttach,
    VoidCallback? onRemove,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color:
              requiredDoc
                  ? SenaColors.primary.withOpacity(.35)
                  : Colors.white12,
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.attach_file, color: SenaColors.primary),
          const SizedBox(width: 10),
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
          IconButton(onPressed: onAttach, icon: const Icon(Icons.upload_file)),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }
}
