import 'package:material_ui/material_ui.dart';

class PermissionRequest extends StatelessWidget {
  const PermissionRequest({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.photo_library_outlined),
      label: const Text('Permitir acceso a fotos'),
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
      ),
    );
  }
}
