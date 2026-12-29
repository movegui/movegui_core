import 'package:another_flushbar/flushbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/consts/app_colors.dart';
import 'package:movegui_core/error/message_widget.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/models/widget_info.dart';

class ButtonWidget extends StatelessWidget {
  final WidgetInfo buttonItem;
  final Widget? icon;
  final Future<void> Function(WidgetInfo item) onPressed;
  final TextStyle? textStyle;
  final ButtonStyle? style;

  const ButtonWidget({
    super.key,
    required this.onPressed,
    required this.buttonItem,
    this.icon,
    this.textStyle,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: style,
      icon: icon ?? const SizedBox(),
      label: Text(
        buttonItem.title,
        style:
            textStyle ??
            Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Theme.of(context).colorScheme.onInverseSurface,
            ),
      ),
      onPressed: () async {
        if (buttonItem.enabled) {
          await onPressed(buttonItem);
        } else {
          MessageWidget.errorMessage(
            context,
            CoreLocalizations.of(context)!.deactivate_button_title,
            CoreLocalizations.of(context)!.deactivate_button_message,
            Icon(Icons.error, color: AppColors.error),
            FlushbarPosition.TOP,
          );
        }
      },
    );
  }
}
