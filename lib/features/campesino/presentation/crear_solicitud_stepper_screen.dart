import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';

import '../../campesino/state/colombia_catalog.dart';
import '../../../shared/widgets/selector_busqueda.dart';

// OFFLINE (Hive)
import '../../../shared/offline/models/solicitud_local.dart';
import '../../../shared/offline/providers/solicitudes_offline_provider.dart';

// Picker / Cámara
import '../../../shared/services/document_picker_service.dart';

class CrearSolicitudStepperScreen extends ConsumerStatefulWidget {
  const CrearSolicitudStepperScreen({super.key});

  @override
  ConsumerState<CrearSolicitudStepperScreen> createState() =>
      _CrearSolicitudStepperScreenState();
}

class _CrearSolicitudStepperScreenState
    extends ConsumerState<CrearSolicitudStepperScreen> {
  int step = 0;

  // ✅ ESTE ERA EL QUE TE FALTABA
  final DocumentPickerService _docPicker = DocumentPickerService();

  // ---- Forms por paso
  final _kSolicitante = GlobalKey<FormState>();
  final _kUbicacion = GlobalKey<FormState>();
  final _kProductivo = GlobalKey<FormState>();
  final _kTipo = GlobalKey<FormState>();
  final _kCap = GlobalKey<FormState>();
  final _kProy = GlobalKey<FormState>();
  final _kDocs = GlobalKey<FormState>();

  // ---- Paso 1 (solicitante)
  String tipoDocumento = "CC";
  final numeroDocumentoCtrl = TextEditingController();
  final nombresCtrl = TextEditingController();
  final apellidosCtrl = TextEditingController();
  DateTime? fechaNacimiento;
  final telefonoCtrl = TextEditingController();
  final correoCtrl = TextEditingController();

  // ---- Paso 2 (ubicación)
  String? departamento;
  String? municipio;
  final veredaCtrl = TextEditingController();
  final direccionCtrl = TextEditingController();

  // ---- Paso 3 (productivo)
  String? actividadPrincipal;
  String tipoProduccion = "Agrícola"; // radio
  final aniosExpCtrl = TextEditingController();
  final areaHaCtrl = TextEditingController();
  final prodMensualCtrl = TextEditingController();

  // ---- Paso 4 (tipo solicitud)
  String tipoSolicitud = "CAPACITACION";

  // ---- Paso 5A (cap)
  final temaCapCtrl = TextEditingController();
  final problemaCtrl = TextEditingController();
  final objetivoCapCtrl = TextEditingController();
  final beneficioCtrl = TextEditingController();
  final beneficiariosCtrl = TextEditingController();

  // ---- Paso 5B (proyecto)
  final nombreProyectoCtrl = TextEditingController();
  final descripcionProyectoCtrl = TextEditingController();
  final problemaResuelveCtrl = TextEditingController();
  final objetivoGeneralCtrl = TextEditingController();
  final beneficioEcoCtrl = TextEditingController();
  final impactoSocialCtrl = TextEditingController();
  final impactoProductivoCtrl = TextEditingController();

  final List<TextEditingController> objetivosCtrl = [TextEditingController()];

  // ---- Paso 6 (documentos)
  File? docIdentidad; // requerido
  File? ideaProyecto; // opcional
  final List<File> evidencias = []; // opcional
  final List<File> otrosDocs = []; // opcional extra

  final actividades = const [
    "Café",
    "Hortalizas",
    "Ganadería",
    "Cacao",
    "Panela",
    "Apicultura",
  ];

  @override
  void dispose() {
    numeroDocumentoCtrl.dispose();
    nombresCtrl.dispose();
    apellidosCtrl.dispose();
    telefonoCtrl.dispose();
    correoCtrl.dispose();

    veredaCtrl.dispose();
    direccionCtrl.dispose();

    aniosExpCtrl.dispose();
    areaHaCtrl.dispose();
    prodMensualCtrl.dispose();

    temaCapCtrl.dispose();
    problemaCtrl.dispose();
    objetivoCapCtrl.dispose();
    beneficioCtrl.dispose();
    beneficiariosCtrl.dispose();

    nombreProyectoCtrl.dispose();
    descripcionProyectoCtrl.dispose();
    problemaResuelveCtrl.dispose();
    objetivoGeneralCtrl.dispose();
    beneficioEcoCtrl.dispose();
    impactoSocialCtrl.dispose();
    impactoProductivoCtrl.dispose();

    for (final c in objetivosCtrl) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Lee query param ?tipo=CAPACITACION o PROYECTO_PRODUCTIVO
    final uri = GoRouterState.of(context).uri;
    final tipoParam = uri.queryParameters["tipo"];
    if (tipoParam != null &&
        (tipoParam == "CAPACITACION" || tipoParam == "PROYECTO_PRODUCTIVO")) {
      tipoSolicitud = tipoParam;
    }

    final steps = _buildSteps(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Crear solicitud (paso a paso)")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Stepper(
          currentStep: step,
          steps: steps,
          type: StepperType.vertical,
          onStepCancel: step == 0 ? null : () => setState(() => step--),
          onStepContinue: () => _onContinue(context, steps.length),
          controlsBuilder: (context, details) {
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: SenaColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: details.onStepContinue,
                      child: Text(
                        step == steps.length - 1 ? "Finalizar" : "Continuar",
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: details.onStepCancel,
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

  List<Step> _buildSteps(BuildContext context) {
    final isCap = tipoSolicitud == "CAPACITACION";

    return [
      Step(
        title: const Text("1) Tus datos"),
        isActive: step >= 0,
        content: Form(
          key: _kSolicitante,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                initialValue: tipoDocumento,
                decoration: const InputDecoration(
                  labelText: "¿Qué tipo de documento tienes?",
                ),
                items: const [
                  DropdownMenuItem(value: "CC", child: Text("CC")),
                  DropdownMenuItem(value: "TI", child: Text("TI")),
                  DropdownMenuItem(value: "CE", child: Text("CE")),
                  DropdownMenuItem(value: "Otro", child: Text("Otro")),
                ],
                onChanged: (v) => setState(() => tipoDocumento = v ?? "CC"),
                validator:
                    (v) =>
                        (v == null || v.isEmpty)
                            ? "Este campo es obligatorio"
                            : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: numeroDocumentoCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "¿Cuál es tu número de documento?",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return "Este campo es obligatorio";
                  if (x.length < 6) return "Ingresa un número válido";
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: nombresCtrl,
                decoration: const InputDecoration(
                  labelText: "¿Cuáles son tus nombres?",
                ),
                validator:
                    (v) =>
                        (v == null || v.trim().isEmpty)
                            ? "Este campo es obligatorio"
                            : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: apellidosCtrl,
                decoration: const InputDecoration(
                  labelText: "¿Cuáles son tus apellidos?",
                ),
                validator:
                    (v) =>
                        (v == null || v.trim().isEmpty)
                            ? "Este campo es obligatorio"
                            : null,
              ),
              const SizedBox(height: 12),
              _fechaNacimientoField(context),
              const SizedBox(height: 12),
              TextFormField(
                controller: telefonoCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "¿Cuál es tu número de teléfono?",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return "Este campo es obligatorio";
                  if (x.length < 7) return "Ingresa un número válido";
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: correoCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "¿Tienes correo electrónico? (Opcional)",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return null;
                  if (!x.contains("@")) return "Correo inválido";
                  return null;
                },
              ),
            ],
          ),
        ),
      ),

      Step(
        title: const Text("2) Dónde vives"),
        isActive: step >= 1,
        content: Form(
          key: _kUbicacion,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              SelectorBusqueda(
                label: "¿En qué departamento vives?",
                value: departamento,
                errorText:
                    (departamento == null || departamento!.isEmpty)
                        ? "Este campo es obligatorio"
                        : null,
                onTap: () async {
                  final seleccion = await _abrirSelectorBuscable(
                    context: context,
                    titulo: "Selecciona un departamento",
                    opciones: departamentosColombia,
                  );
                  if (seleccion != null) {
                    setState(() {
                      departamento = seleccion;
                      municipio = null;
                    });
                  }
                },
              ),
              const SizedBox(height: 12),
              SelectorBusqueda(
                label: "¿En qué municipio vives?",
                value: municipio,
                enabled: (departamento != null && departamento!.isNotEmpty),
                errorText:
                    (municipio == null || municipio!.isEmpty)
                        ? "Este campo es obligatorio"
                        : null,
                onTap: () async {
                  final listaMunicipios =
                      municipiosColombia[departamento] ?? const <String>[];

                  if (listaMunicipios.isEmpty) {
                    final ctrl = TextEditingController(text: municipio ?? "");
                    final res = await showDialog<String>(
                      context: context,
                      builder:
                          (_) => AlertDialog(
                            title: const Text("Escribe tu municipio"),
                            content: TextField(
                              controller: ctrl,
                              decoration: const InputDecoration(
                                labelText: "Municipio",
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Cancelar"),
                              ),
                              ElevatedButton(
                                onPressed:
                                    () => Navigator.pop(
                                      context,
                                      ctrl.text.trim(),
                                    ),
                                child: const Text("Guardar"),
                              ),
                            ],
                          ),
                    );
                    if (res != null && res.isNotEmpty) {
                      setState(() => municipio = res);
                    }
                    return;
                  }

                  final seleccion = await _abrirSelectorBuscable(
                    context: context,
                    titulo: "Selecciona un municipio",
                    opciones: listaMunicipios,
                  );
                  if (seleccion != null) setState(() => municipio = seleccion);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: veredaCtrl,
                decoration: const InputDecoration(
                  labelText: "¿En qué vereda vives?",
                ),
                validator:
                    (v) =>
                        (v == null || v.trim().isEmpty)
                            ? "Este campo es obligatorio"
                            : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: direccionCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Describe cómo llegar a tu predio o vivienda",
                  hintText:
                      "Ej: Finca cerca al puente, 10 min por la vía destapada…",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return "Este campo es obligatorio";
                  if (x.length < 10) return "Describe un poco más";
                  return null;
                },
              ),
            ],
          ),
        ),
      ),

      Step(
        title: const Text("3) Tu actividad"),
        isActive: step >= 2,
        content: Form(
          key: _kProductivo,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                initialValue: actividadPrincipal,
                decoration: const InputDecoration(
                  labelText: "¿Cuál es tu actividad productiva principal?",
                ),
                items:
                    actividades
                        .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                        .toList(),
                onChanged: (v) => setState(() => actividadPrincipal = v),
                validator:
                    (v) =>
                        (v == null || v.isEmpty)
                            ? "Este campo es obligatorio"
                            : null,
              ),
              const SizedBox(height: 12),
              _radioProduccion(),
              const SizedBox(height: 12),
              TextFormField(
                controller: aniosExpCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "¿Cuántos años llevas en esta actividad?",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return "Este campo es obligatorio";
                  final n = double.tryParse(x.replaceAll(",", "."));
                  if (n == null || n < 0) return "Ingresa un número válido";
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: areaHaCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "¿Cuántas hectáreas trabajas? (Opcional)",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return null;
                  final n = double.tryParse(x.replaceAll(",", "."));
                  if (n == null || n < 0) return "Ingresa un número válido";
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: prodMensualCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Producción promedio mensual (Opcional)",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return null;
                  final n = double.tryParse(x.replaceAll(",", "."));
                  if (n == null || n < 0) return "Ingresa un número válido";
                  return null;
                },
              ),
            ],
          ),
        ),
      ),

      Step(
        title: const Text("4) Qué necesitas"),
        isActive: step >= 3,
        content: Form(
          key: _kTipo,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "¿Qué tipo de solicitud deseas realizar?",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),
              RadioListTile<String>(
                value: "CAPACITACION",
                groupValue: tipoSolicitud,
                onChanged: (v) => setState(() => tipoSolicitud = v!),
                title: const Text("Capacitación"),
                subtitle: const Text(
                  "Quiero aprender y recibir acompañamiento",
                ),
              ),
              RadioListTile<String>(
                value: "PROYECTO_PRODUCTIVO",
                groupValue: tipoSolicitud,
                onChanged: (v) => setState(() => tipoSolicitud = v!),
                title: const Text("Proyecto productivo"),
                subtitle: const Text("Quiero presentar una idea de proyecto"),
              ),
            ],
          ),
        ),
      ),

      if (isCap)
        Step(
          title: const Text("5) Capacitación"),
          isActive: step >= 4,
          content: Form(
            key: _kCap,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                TextFormField(
                  controller: temaCapCtrl,
                  decoration: const InputDecoration(
                    labelText: "¿Sobre qué tema te gustaría capacitarte?",
                  ),
                  validator:
                      (v) =>
                          (v == null || v.trim().isEmpty)
                              ? "Este campo es obligatorio"
                              : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: problemaCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "¿Qué problema tienes actualmente?",
                  ),
                  validator: (v) {
                    final x = (v ?? "").trim();
                    if (x.isEmpty) return "Este campo es obligatorio";
                    if (x.length < 10) return "Describe un poco más";
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: objetivoCapCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "¿Qué esperas aprender con esta capacitación?",
                  ),
                  validator: (v) {
                    final x = (v ?? "").trim();
                    if (x.isEmpty) return "Este campo es obligatorio";
                    if (x.length < 10) return "Describe un poco más";
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: beneficioCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "¿Qué beneficio esperas obtener?",
                  ),
                  validator: (v) {
                    final x = (v ?? "").trim();
                    if (x.isEmpty) return "Este campo es obligatorio";
                    if (x.length < 10) return "Describe un poco más";
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: beneficiariosCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "¿Cuántas personas se beneficiarían?",
                  ),
                  validator: (v) {
                    final x = (v ?? "").trim();
                    if (x.isEmpty) return "Este campo es obligatorio";
                    final n = int.tryParse(x);
                    if (n == null || n <= 0) return "Ingresa un número válido";
                    return null;
                  },
                ),
              ],
            ),
          ),
        )
      else
        Step(
          title: const Text("5) Proyecto"),
          isActive: step >= 4,
          content: Form(
            key: _kProy,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                TextFormField(
                  controller: nombreProyectoCtrl,
                  decoration: const InputDecoration(
                    labelText: "¿Cómo se llama tu proyecto?",
                  ),
                  validator:
                      (v) =>
                          (v == null || v.trim().isEmpty)
                              ? "Este campo es obligatorio"
                              : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: descripcionProyectoCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "Describe tu proyecto productivo",
                  ),
                  validator: (v) {
                    final x = (v ?? "").trim();
                    if (x.isEmpty) return "Este campo es obligatorio";
                    if (x.length < 10) return "Describe un poco más";
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),

      Step(
        title: const Text("6) Documentos"),
        isActive: step >= 5,
        content: Form(
          key: _kDocs,
          child: Column(
            children: [
              _docPickerTile(
                title: "Documento de identidad (obligatorio)",
                file: docIdentidad,
                requiredDoc: true,
                onPickPdf: () async {
                  final f = await _docPicker.pickPdf();
                  if (f != null) setState(() => docIdentidad = f);
                },
                onTakePhoto: () async {
                  final f = await _docPicker.takePhoto();
                  if (f != null) setState(() => docIdentidad = f);
                },
                onRemove:
                    docIdentidad == null
                        ? null
                        : () => setState(() => docIdentidad = null),
              ),
              const SizedBox(height: 10),

              _docPickerTile(
                title: "Idea del proyecto / capacitación (opcional)",
                file: ideaProyecto,
                requiredDoc: false,
                onPickPdf: () async {
                  final f = await _docPicker.pickPdf();
                  if (f != null) setState(() => ideaProyecto = f);
                },
                onTakePhoto: () async {
                  final f = await _docPicker.takePhoto();
                  if (f != null) setState(() => ideaProyecto = f);
                },
                onRemove:
                    ideaProyecto == null
                        ? null
                        : () => setState(() => ideaProyecto = null),
              ),
              const SizedBox(height: 10),

              _multiDocsSection(
                title: "Evidencias (opcional) - PDF o Foto",
                files: evidencias,
                onAddPdf: () async {
                  final f = await _docPicker.pickPdf();
                  if (f != null) setState(() => evidencias.add(f));
                },
                onAddPhoto: () async {
                  final f = await _docPicker.takePhoto();
                  if (f != null) setState(() => evidencias.add(f));
                },
                onRemoveAt: (i) => setState(() => evidencias.removeAt(i)),
              ),
              const SizedBox(height: 10),

              _multiDocsSection(
                title: "Otros documentos opcionales",
                files: otrosDocs,
                onAddPdf: () async {
                  final f = await _docPicker.pickPdf();
                  if (f != null) setState(() => otrosDocs.add(f));
                },
                onAddPhoto: () async {
                  final f = await _docPicker.takePhoto();
                  if (f != null) setState(() => otrosDocs.add(f));
                },
                onRemoveAt: (i) => setState(() => otrosDocs.removeAt(i)),
              ),

              const SizedBox(height: 10),

              if (docIdentidad == null)
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Debes adjuntar tu documento de identidad",
                    style: TextStyle(color: Color(0xFFFF6B6B), fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
      ),

      Step(
        title: const Text("7) Confirmación"),
        isActive: step >= 6,
        content: _confirmacionUI(context),
      ),
    ];
  }

  void _onContinue(BuildContext context, int totalSteps) {
    final ok = _validarPasoActual();
    if (!ok) return;

    if (step < totalSteps - 1) {
      setState(() => step++);
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Usa Enviar o Guardar borrador en Confirmación."),
      ),
    );
  }

  bool _validarPasoActual() {
    switch (step) {
      case 0:
        final ok = _kSolicitante.currentState?.validate() ?? false;
        final fechaOk = fechaNacimiento != null;
        setState(() {});
        return ok && fechaOk;
      case 1:
        return _kUbicacion.currentState?.validate() ?? false;
      case 2:
        return _kProductivo.currentState?.validate() ?? false;
      case 3:
        return _kTipo.currentState?.validate() ?? true;
      case 4:
        if (tipoSolicitud == "CAPACITACION") {
          return _kCap.currentState?.validate() ?? false;
        } else {
          return _kProy.currentState?.validate() ?? false;
        }
      case 5:
        return docIdentidad != null;
      default:
        return true;
    }
  }

  String _generarCodigoSolicitud() {
    final now = DateTime.now();
    final yy = (now.year % 100).toString().padLeft(2, "0");
    final mm = now.month.toString().padLeft(2, "0");
    final dd = now.day.toString().padLeft(2, "0");
    final hh = now.hour.toString().padLeft(2, "0");
    final mi = now.minute.toString().padLeft(2, "0");
    return "S-$yy$mm$dd-$hh$mi";
  }

  Future<void> _guardarSolicitud(
    BuildContext context,
    String codigo, {
    required bool enviar,
  }) async {
    final data = <String, dynamic>{
      "tipo_documento": tipoDocumento,
      "numero_documento": numeroDocumentoCtrl.text.trim(),
      "nombres": nombresCtrl.text.trim(),
      "apellidos": apellidosCtrl.text.trim(),
      "fecha_nacimiento":
          fechaNacimiento == null
              ? ""
              : "${fechaNacimiento!.year}-${fechaNacimiento!.month.toString().padLeft(2, "0")}-${fechaNacimiento!.day.toString().padLeft(2, "0")}",
      "telefono": telefonoCtrl.text.trim(),
      "correo": correoCtrl.text.trim(),
      "departamento": departamento ?? "",
      "municipio": municipio ?? "",
      "vereda": veredaCtrl.text.trim(),
      "direccion_descriptiva": direccionCtrl.text.trim(),
      "actividad_principal": actividadPrincipal ?? "",
      "tipo_produccion": tipoProduccion,
      "anios_experiencia": aniosExpCtrl.text.trim(),
      "area_cultivada_ha": areaHaCtrl.text.trim(),
      "produccion_promedio_mensual": prodMensualCtrl.text.trim(),
      "tipo_solicitud": tipoSolicitud,

      // ✅ SOLO PATHS
      "documento_identidad_path": docIdentidad?.path ?? "",
      "idea_proyecto_path": ideaProyecto?.path ?? "",
      "evidencias_paths": evidencias.map((f) => f.path).toList(),
      "otros_docs_paths": otrosDocs.map((f) => f.path).toList(),
    };

    final nueva = SolicitudLocal(
      id: codigo,
      tipoSolicitud: tipoSolicitud,
      estado: enviar ? "REGISTRADA" : "BORRADOR",
      pendingSync: true,
      data: data,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await ref.read(solicitudesOfflineProvider.notifier).upsert(nueva);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          enviar ? "Solicitud enviada: $codigo" : "Borrador guardado: $codigo",
        ),
      ),
    );
  }

  Widget _confirmacionUI(BuildContext context) {
    final codigo = _generarCodigoSolicitud();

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
            "Número de solicitud: $codigo",
            style: const TextStyle(color: SenaColors.mutedText),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: SenaColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () async {
                await _guardarSolicitud(context, codigo, enviar: true);
                if (mounted) context.go("/campesino/home");
              },
              child: const Text("Enviar solicitud"),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () async {
                await _guardarSolicitud(context, codigo, enviar: false);
                if (mounted) context.go("/campesino/home");
              },
              child: const Text("Guardar como borrador"),
            ),
          ),
        ],
      ),
    );
  }

  // -------------------- Helpers UI --------------------

  Widget _fechaNacimientoField(BuildContext context) {
    final text =
        (fechaNacimiento == null)
            ? ""
            : "${fechaNacimiento!.year}-${fechaNacimiento!.month.toString().padLeft(2, "0")}-${fechaNacimiento!.day.toString().padLeft(2, "0")}";

    return InkWell(
      onTap: () async {
        final now = DateTime.now();
        final picked = await showDatePicker(
          context: context,
          firstDate: DateTime(1900),
          lastDate: DateTime(now.year - 12, now.month, now.day),
          initialDate: DateTime(now.year - 20, 1, 1),
        );
        if (picked != null) setState(() => fechaNacimiento = picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: "¿Cuál es tu fecha de nacimiento?",
          errorText:
              (fechaNacimiento == null) ? "Este campo es obligatorio" : null,
        ),
        child: Text(
          text.isEmpty ? "Selecciona una fecha" : text,
          style: TextStyle(color: text.isEmpty ? SenaColors.mutedText : null),
        ),
      ),
    );
  }

  Widget _radioProduccion() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: SenaColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "¿Qué tipo de producción realizas?",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          RadioListTile<String>(
            value: "Agrícola",
            groupValue: tipoProduccion,
            onChanged: (v) => setState(() => tipoProduccion = v!),
            title: const Text("Agrícola"),
          ),
          RadioListTile<String>(
            value: "Pecuaria",
            groupValue: tipoProduccion,
            onChanged: (v) => setState(() => tipoProduccion = v!),
            title: const Text("Pecuaria"),
          ),
          RadioListTile<String>(
            value: "Agroindustrial",
            groupValue: tipoProduccion,
            onChanged: (v) => setState(() => tipoProduccion = v!),
            title: const Text("Agroindustrial"),
          ),
        ],
      ),
    );
  }

  Widget _docPickerTile({
    required String title,
    required File? file,
    required bool requiredDoc,
    required Future<void> Function() onPickPdf,
    required Future<void> Function() onTakePhoto,
    VoidCallback? onRemove,
  }) {
    final name =
        file == null
            ? "Pendiente"
            : file.path.split(Platform.pathSeparator).last;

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(name, style: const TextStyle(color: SenaColors.mutedText)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onPickPdf,
                  icon: const Icon(Icons.picture_as_pdf),
                  label: const Text("PDF"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onTakePhoto,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Foto"),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                tooltip: "Quitar",
                onPressed: onRemove,
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _multiDocsSection({
    required String title,
    required List<File> files,
    required Future<void> Function() onAddPdf,
    required Future<void> Function() onAddPhoto,
    required void Function(int) onRemoveAt,
  }) {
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
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          if (files.isEmpty)
            const Text(
              "Aún no has adjuntado nada.",
              style: TextStyle(color: SenaColors.mutedText),
            ),
          ...List.generate(files.length, (i) {
            final name = files[i].path.split(Platform.pathSeparator).last;
            return ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(
                Icons.insert_drive_file,
                color: SenaColors.primary,
              ),
              title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => onRemoveAt(i),
              ),
            );
          }),
          const Divider(),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onAddPdf,
                  icon: const Icon(Icons.add),
                  label: const Text("Agregar PDF"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onAddPhoto,
                  icon: const Icon(Icons.add_a_photo),
                  label: const Text("Agregar foto"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<String?> _abrirSelectorBuscable({
    required BuildContext context,
    required String titulo,
    required List<String> opciones,
  }) async {
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        final searchCtrl = TextEditingController();
        List<String> filtradas = List<String>.from(opciones);

        return StatefulBuilder(
          builder: (context, setModalState) {
            void filtrar(String q) {
              final query = q.trim().toLowerCase();
              setModalState(() {
                filtradas =
                    query.isEmpty
                        ? List<String>.from(opciones)
                        : opciones
                            .where((x) => x.toLowerCase().contains(query))
                            .toList();
              });
            }

            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 10,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 16,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      titulo,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: searchCtrl,
                      onChanged: filtrar,
                      decoration: const InputDecoration(
                        labelText: "Buscar",
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 420,
                      child:
                          filtradas.isEmpty
                              ? const Center(
                                child: Text("No se encontraron resultados"),
                              )
                              : ListView.separated(
                                itemCount: filtradas.length,
                                separatorBuilder:
                                    (_, __) => const Divider(height: 1),
                                itemBuilder: (context, i) {
                                  final item = filtradas[i];
                                  return ListTile(
                                    title: Text(item),
                                    onTap: () => Navigator.pop(context, item),
                                  );
                                },
                              ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
