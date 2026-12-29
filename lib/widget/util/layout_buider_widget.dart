import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/responsive.dart';

class LayoutBuilderWidget extends StatelessWidget {
  final List<Widget> children;
  final bool? use2_1;

  const LayoutBuilderWidget({
    super.key,
    required this.children,
    this.use2_1 = false,
  });

  @override
  Widget build(BuildContext context) {
    if (Responsive.isDesktop(context)) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: WidgetConstants.sepWidget,
        children: children.asMap().entries.map((entry) {
          return Expanded(
            flex: entry.key == 0
                ? use2_1 == true
                      ? 2
                      : 1
                : 1,
            child: entry.value,
          );
        }).toList(),
      );
    }

    return Column(
      spacing: WidgetConstants.sepWidget,
      children: use2_1 == true ? children.reversed.toList() : children,
    );
  }
}
