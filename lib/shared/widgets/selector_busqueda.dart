import 'package:flutter/material.dart';

class SelectorBusqueda extends StatelessWidget {
  final String label;
  final String? value;
  final bool enabled;
  final String? errorText;
  final VoidCallback onTap;

  const SelectorBusqueda({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.enabled = true,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(16),
      child: InputDecorator(
        decoration: InputDecoration(labelText: label, errorText: errorText),
        child: Row(
          children: [
            Expanded(
              child: Text(
                (value == null || value!.isEmpty)
                    ? "Selecciona una opción"
                    : value!,
                style: TextStyle(
                  color:
                      (value == null || value!.isEmpty)
                          ? Theme.of(context).hintColor
                          : null,
                ),
              ),
            ),
            Icon(
              Icons.expand_more,
              color: enabled ? null : Theme.of(context).disabledColor,
            ),
          ],
        ),
      ),
    );
  }
}
