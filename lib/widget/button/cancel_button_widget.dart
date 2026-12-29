import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/models/widget_info.dart';
import 'package:movegui_core/responsive.dart';
import 'package:movegui_core/widget/button/app_button_styles.dart';
import 'package:movegui_core/widget/button/button_widget.dart';

class CancelButtonWidget extends StatelessWidget {
  const CancelButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return ButtonWidget(
      onPressed: (item) async {
        Navigator.of(context).pop();
      },
      buttonItem: WidgetInfo(
        title: CoreLocalizations.of(context)!.btn_cancel_label,
        enabled: true,
        routeName: '',
      ),
      icon: Icon(
        Icons.close,
        size: isMobile ? 16 : 26,
        color: Theme.of(context).primaryColor,
      ),
      textStyle: TextStyle(
        fontSize: isMobile ? 13 : 26,
        fontWeight: FontWeight.w500,
      ),
      style: AppButtonStyles.cancel(context),
    );
  }
}
