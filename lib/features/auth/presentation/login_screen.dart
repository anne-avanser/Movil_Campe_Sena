import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  String tipoDoc = "CC";
  bool showPass = false;

  final docCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  void dispose() {
    docCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;

    final doc = docCtrl.text.trim();

    // Simulación automática por rol (solo demo)
    if (doc.startsWith("1")) {
      context.go("/campesino/home");
    } else if (doc.startsWith("2")) {
      context.go("/asociacion/home");
    } else if (doc.startsWith("3")) {
      context.go("/gestor/home");
    } else {
      context.go("/campesino/home");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 22),

              // Logo
              Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(
                  color: SenaColors.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Center(
                  child: Text(
                    "SENA",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),
              const Text(
                "CampeSENA",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 22),

              // FORMULARIO
              DropdownButtonFormField<String>(
                initialValue: tipoDoc,
                items: const [
                  DropdownMenuItem(
                    value: "CC",
                    child: Text("CC - Cédula de ciudadanía"),
                  ),
                  DropdownMenuItem(
                    value: "TI",
                    child: Text("TI - Tarjeta de identidad"),
                  ),
                  DropdownMenuItem(
                    value: "CE",
                    child: Text("CE - Cédula de extranjería"),
                  ),
                ],
                onChanged: (v) => setState(() => tipoDoc = v ?? "CC"),
                decoration: const InputDecoration(
                  labelText: "Tipo de documento",
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: docCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Número de documento",
                ),
                validator: (v) {
                  final value = (v ?? "").trim();
                  if (value.isEmpty) return "Este campo es obligatorio.";
                  if (value.length < 6) return "Debe tener al menos 6 dígitos.";
                  return null;
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: passCtrl,
                obscureText: !showPass,
                decoration: InputDecoration(
                  labelText: "Contraseña",
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => showPass = !showPass),
                    icon: Icon(
                      showPass ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                ),
                validator: (v) {
                  final value = (v ?? "");
                  if (value.trim().isEmpty) return "Este campo es obligatorio.";
                  if (value.length < 6) return "Mínimo 6 caracteres.";
                  return null;
                },
              ),

              const SizedBox(height: 10),

              // ✅ Link "Olvidó su contraseña"
              Align(
                alignment: Alignment.centerRight,
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      "¿Olvidó su contraseña? ",
                      style: TextStyle(
                        color: SenaColors.mutedText,
                        fontSize: 12,
                      ),
                    ),
                    InkWell(
                      onTap: () => context.push("/recuperar"),
                      child: const Text(
                        "RECUPERAR AQUÍ",
                        style: TextStyle(
                          color: SenaColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // BOTÓN LOGIN
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SenaColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _submit,
                  child: const Text(
                    "Iniciar sesión",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // SEPARADOR
              Row(
                children: const [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      "Acceso rápido (demo)",
                      style: TextStyle(
                        fontSize: 12,
                        color: SenaColors.mutedText,
                      ),
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 12),

              // BOTONES DEMO POR ROL
              _roleButton(
                label: "Entrar como Campesino",
                icon: Icons.agriculture,
                onTap: () => context.go("/campesino/home"),
              ),
              const SizedBox(height: 8),
              _roleButton(
                label: "Entrar como Asociación",
                icon: Icons.groups,
                onTap: () => context.go("/asociacion/home"),
              ),
              const SizedBox(height: 8),
              _roleButton(
                label: "Entrar como Gestor SENA",
                icon: Icons.assignment_ind,
                onTap: () => context.go("/gestor/home"),
              ),

              const Spacer(),

              const Text(
                "Funciona sin conexión a internet",
                style: TextStyle(color: SenaColors.mutedText, fontSize: 12),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: SenaColors.primary),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
