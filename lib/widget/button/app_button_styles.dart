import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/responsive.dart';

class AppButtonStyles {
  static ButtonStyle cancel(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final isDesktop = Responsive.isDesktop(context);

    return ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: colors.onSurface,
      elevation: 0,

      minimumSize: Size(isDesktop ? 120 : 80, isDesktop ? 36 : 64),

      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 22 : 12,
        vertical: isDesktop ? 14 : 8,
      ),

      side: BorderSide(color: colors.outlineVariant),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

      textStyle: TextStyle(
        fontSize: isDesktop ? 22 : 13,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  static ButtonStyle action({
    required BuildContext context,
    Color? backgroundColor,
    Color? foregroundColor,
  }) {
    final colors = Theme.of(context).colorScheme;

    final isDesktop = Responsive.isDesktop(context);

    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor ?? colors.primary,
      foregroundColor: foregroundColor ?? colors.onPrimary,
      elevation: 0,

      minimumSize: Size(isDesktop ? 120 : 180, isDesktop ? 64 : 36),

      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 22 : 12,
        vertical: isDesktop ? 14 : 8,
      ),

      side: BorderSide(color: colors.outlineVariant),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

      textStyle: TextStyle(
        fontSize: isDesktop ? 22 : 13,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
