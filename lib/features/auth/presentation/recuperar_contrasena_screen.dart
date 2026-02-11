import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';

class RecuperarContrasenaScreen extends StatefulWidget {
  const RecuperarContrasenaScreen({super.key});

  @override
  State<RecuperarContrasenaScreen> createState() =>
      _RecuperarContrasenaScreenState();
}

class _RecuperarContrasenaScreenState extends State<RecuperarContrasenaScreen> {
  final _formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  bool enviado = false;

  @override
  void dispose() {
    emailCtrl.dispose();
    super.dispose();
  }

  void _enviar() {
    if (_formKey.currentState?.validate() != true) return;

    setState(() => enviado = true);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Si el correo existe, enviaremos nuevas credenciales."),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recuperar contraseña")),
      body: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: SenaColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: SenaColors.mutedText),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Ingresa tu correo. Te enviaremos un mensaje con instrucciones para recuperar el acceso.",
                      style: TextStyle(color: SenaColors.mutedText),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            Form(
              key: _formKey,
              child: TextFormField(
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Correo electrónico",
                  hintText: "ej: usuario@correo.com",
                ),
                validator: (v) {
                  final x = (v ?? "").trim();
                  if (x.isEmpty) return "Este campo es obligatorio.";
                  if (!x.contains("@")) return "Correo inválido.";
                  return null;
                },
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: _enviar,
                icon: const Icon(Icons.send),
                label: const Text("Enviar nuevas credenciales al correo"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: SenaColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                onPressed: () => context.pop(),
                child: const Text("Volver al login"),
              ),
            ),

            const SizedBox(height: 8),

            if (enviado)
              const Text(
                "Revisa tu correo. Si no llega, revisa spam.",
                style: TextStyle(color: SenaColors.mutedText, fontSize: 12),
              ),
          ],
        ),
      ),
    );
  }
}
