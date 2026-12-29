import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/consts/validator.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/widget/input/input_widget.dart';

class InputPhoneWidget extends StatelessWidget {
  final TextEditingController phoneController;
  final FocusNode phoneFocusNode;
  final FocusNode? nextFocusNode;
  final double? fontSize;

  const InputPhoneWidget({
    super.key,
    required this.phoneController,
    required this.phoneFocusNode,
    this.nextFocusNode,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return InputWidget(
      controller: phoneController,
      focusNode: phoneFocusNode,
      prefixIcon: Icon(Icons.phone),
      nextFocusNode: nextFocusNode,
      textInputType: TextInputType.phone,
      hintText: '+224 601 00 00 00',
      validator: (value) {
        return MyValidators.phoneNumberValidator(value);
      },
      fontSize: fontSize ?? 14,
      labelText: CoreLocalizations.of(context)!.label_phone,
      onChange: (String value) {},
      //    isNumber: false,
      isFullBorder: true,
    );
  }
}
