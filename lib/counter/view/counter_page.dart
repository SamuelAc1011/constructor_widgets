import 'package:constructor_widgets/counter/counter.dart';
import 'package:constructor_widgets/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void onPressed() {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Botón presionado',
          ),
          duration: Duration(milliseconds: 400),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.counterAppBarTitle)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomButton(label: 'Base Button', onPressed: onPressed),
            CustomButton.extended(
              label: 'Extended Button',
              onPressed: onPressed,
              icon: const Icon(Icons.arrow_forward, color: Colors.white),
            ),
            CustomButton.animated(label: 'Animado', onPressed: onPressed),
          ],
        ),
      ),
    );
  }
}

enum _ButtonType { base, extended, animated }

// Widget
/// Botón que se puede reutilizar en toda la aplicación y tiene varias variantes
class CustomButton extends StatelessWidget {
  /// Constructor base de [CustomButton]
  const CustomButton({
    required this.label,
    required this.onPressed,
    super.key,
  }) : _variant = _ButtonType.base,
       icon = null;

  /// Constructor variante de [CustomButton] con estilo extendido
  const CustomButton.extended({
    required this.label,
    required this.onPressed,
    required this.icon,
    super.key,
  }) : _variant = _ButtonType.extended;

  /// Constructor variante de [CustomButton] con estilo de animación al
  /// presionar
  const CustomButton.animated({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
  }) : _variant = _ButtonType.animated;

  // Attribute
  /// Texto que se muestra en el botón
  final String label;

  // Attribute
  /// Función que se ejecuta al presionar el botón
  final VoidCallback? onPressed;

  // Attribute
  /// Icono del botón cuando se usa el constructor extendido
  /// [Icon] que se muestra a la derecha del texto
  final Icon? icon;

  // Attribute
  /// Tipo de variante del botón
  final _ButtonType _variant;

  @override
  Widget build(BuildContext context) {
    if (_variant == _ButtonType.animated) {
      return BlocProvider(
        create: (_) => ButtonLoadingCubit(),
        child: BlocBuilder<ButtonLoadingCubit, bool>(
          builder: (context, isLoading) {
            final cubit = context.read<ButtonLoadingCubit>();

            return GestureDetector(
              onTap: () async {
                if (!isLoading) {
                  onPressed?.call();
                  await cubit.startLoading();
                }
              },
              // cubit.startLoading,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF6200EE),
                  borderRadius: BorderRadius.circular(isLoading ? 30 : 10),
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
              ),
            );
          },
        ),
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: const TextStyle(fontSize: 18),
        backgroundColor: const Color(0xFF6200EE),
      ),
      child: (_variant == _ButtonType.extended)
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Colors.white),
                ),
                if (icon != null) ...[
                  const SizedBox(width: 8),
                  icon!,
                ],
              ],
            )
          : Text(
              label,
              style: const TextStyle(color: Colors.white),
            ),
    );
  }
}
