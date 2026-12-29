import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/consts/validator.dart';
import 'package:movegui_core/enum/enum_adress_type.dart';
import 'package:movegui_core/extension/adress_type_localization.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/responsive.dart';

class AddressTypePicker extends StatefulWidget {
  final AdressType? adresseType;
  final ValueChanged<AdressType?> onAdressTypeChanged;

  const AddressTypePicker({
    super.key,
    required this.adresseType,
    required this.onAdressTypeChanged,
  });

  @override
  State<AddressTypePicker> createState() => AddressTypePickerState();
}

class AddressTypePickerState extends State<AddressTypePicker> {
  AdressType? _selectedAdressType;

  @override
  void initState() {
    super.initState();
    _selectedAdressType = widget.adresseType;
  }

  @override
  Widget build(BuildContext context) {
    final style = Responsive.isDesktop(context)
        ? Theme.of(context).textTheme.bodyMedium
        : Theme.of(context).textTheme.bodySmall;
    final labelStyle = Responsive.isDesktop(context)
        ? Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          )
        : Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          );

    return DropdownButtonFormField<AdressType>(
      decoration: InputDecoration(
        filled: true,
        labelText: CoreLocalizations.of(context)!.adress_type_title,
        labelStyle: labelStyle,
        border: InputBorder.none,
        floatingLabelStyle: labelStyle,
      ),
      initialValue: _selectedAdressType,
      items: [
        DropdownMenuItem(
          value: AdressType.home,
          child: Text(AdressType.home.localizationName(context), style: style),
        ),
        DropdownMenuItem(
          value: AdressType.office,
          child: Text(
            AdressType.office.localizationName(context),
            style: style,
          ),
        ),
        DropdownMenuItem(
          value: AdressType.neighbor,
          child: Text(
            AdressType.neighbor.localizationName(context),
            style: style,
          ),
        ),
        DropdownMenuItem(
          value: AdressType.other,
          child: Text(AdressType.other.localizationName(context), style: style),
        ),
      ],
      onChanged: (value) {
        setState(() => _selectedAdressType = value);

        switch (value) {
          case AdressType.home:
            widget.onAdressTypeChanged.call(AdressType.home);
          case AdressType.office:
            widget.onAdressTypeChanged.call(AdressType.office);
          case AdressType.neighbor:
            widget.onAdressTypeChanged.call(AdressType.neighbor);
          case AdressType.other:
            widget.onAdressTypeChanged.call(AdressType.other);
          default:
            return widget.onAdressTypeChanged.call(AdressType.other);
        }
      },
      validator: (value) {
        return MyValidators.textValidator(value!.name);
      },
    );
  }
}
