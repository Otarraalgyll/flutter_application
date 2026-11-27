import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';

/// Pill button. Primary = navy (Sign In, Save, Apply). Secondary = sand (Reset, Cancel).
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.secondary = false,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon; // shown after the label, e.g. Icons.arrow_forward
  final bool secondary;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final bg = secondary ? CampusColors.surfaceTint : CampusColors.navy;
    final fg = secondary ? CampusColors.navyText : CampusColors.onNavy;
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          disabledBackgroundColor: bg.withValues(alpha: 0.6),
          elevation: secondary ? 0 : 4,
          shadowColor: CampusColors.navy.withValues(alpha: 0.35),
          shape: const StadiumBorder(),
        ),
        child: loading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2, color: fg),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  if (icon != null) ...[const SizedBox(width: 8), Icon(icon, size: 18)],
                ],
              ),
      ),
    );
  }
}
