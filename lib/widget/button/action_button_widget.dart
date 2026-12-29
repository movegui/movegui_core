import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/models/widget_info.dart';
import 'package:movegui_core/responsive.dart';
import 'package:movegui_core/widget/button/app_button_styles.dart';
import 'package:movegui_core/widget/button/button_widget.dart';

class ActionButtonWidget extends StatelessWidget {
  final Future<void> Function() onPressed;
  final WidgetInfo info;
  final IconData? icon;
  final Color? foregroundColor;
  final Color? backgroudColor;

  const ActionButtonWidget({
    super.key,
    required this.onPressed,
    required this.info,
    this.icon,
    this.foregroundColor,
    this.backgroudColor,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return ButtonWidget(
      onPressed: (item) async {
        await onPressed();
      },
      buttonItem: info,
      icon: Icon(
        icon ?? Icons.save_outlined,
        size: isMobile ? 16 : 26,
        color: foregroundColor,
      ),
      textStyle: TextStyle(
        fontSize: isMobile ? 13 : 26,
        fontWeight: FontWeight.w600,
      ),
      style: AppButtonStyles.action(
        context: context,
        foregroundColor: foregroundColor,
        backgroundColor: backgroudColor,
      ),
    );
  }
}
