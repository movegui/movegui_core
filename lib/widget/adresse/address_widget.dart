import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/consts/validator.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/enum/enum_adress_type.dart';
import 'package:movegui_core/extension/adress_type_localization.dart';
import 'package:movegui_core/forms_ontrollers/address_form_controller.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/models/widget_info.dart';
import 'package:movegui_core/responsive.dart';
import 'package:movegui_core/widget/adresse/default_address_widget.dart';
import 'package:movegui_core/widget/button/action_button_widget.dart';
import 'package:movegui_core/widget/button/cancel_button_widget.dart';
import 'package:movegui_core/widget/input/input_widget.dart';
import 'package:movegui_core/widget/picker/address_type_picker.dart';
import 'package:movegui_core/widget/picker/municipality_widget_picker.dart';
import 'package:movegui_core/widget/util/layout_buider_widget.dart';
import 'package:movegui_core/widget/util/section_header_widget.dart';

class AddressWidget extends StatelessWidget {
  final AddressFormController addressForm;
  final ValueChanged<AdressType?> onAdressTypeChanged;
  final ValueChanged<String?> onMunicipalityChanged;
  final ValueChanged<String?> onDefaultAddressChanged;
  final bool isFullBorder;
  final String defaultId;
  final Future<void> Function() onAction;
  final WidgetInfo actionIfos;
  final bool showActions;

  const AddressWidget({
    super.key,
    required this.onMunicipalityChanged,
    required this.onAdressTypeChanged,
    this.isFullBorder = true,
    required this.addressForm,
    required this.defaultId,
    required this.onDefaultAddressChanged,
    required this.onAction,
    required this.actionIfos,
    this.showActions = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final title =
        '${addressForm.selectedType.localizationName(context)} - ${CoreLocalizations.of(context)!.input_hint_adress}';
    return Form(
      key: addressForm.formKey,
      child: Column(
        children: [
          SectionHeaderWidget(
            title: title,
            subtitle: CoreLocalizations.of(context)!.address_subtitle,
            icon: Icons.home,
            iconColor: Theme.of(context).primaryColor,
            actions: [
              DefaultAddressWidget(
                defaultId: defaultId,
                addressId: addressForm.id,
                onDefaultAddressChange: onDefaultAddressChanged,
              ),
            ],
          ),
          SizedBox(height: WidgetConstants.sepWidget),
          _buildTypeFields(context, isDesktop),
          SizedBox(height: WidgetConstants.sepWidget),

          InputWidget(
            controller: addressForm.address,
            focusNode: addressForm.addressFocusNode,
            prefixIcon: Icon(Icons.home),
            hintText: CoreLocalizations.of(context)!.input_hint_adress,
            isFullBorder: isFullBorder,
            validator: (vaule) {
              return MyValidators.textNameValidator(vaule);
            },
          ),
          SizedBox(height: WidgetConstants.sepWidget),
          InputWidget(
            controller: addressForm.district,
            focusNode: addressForm.districtFocus,
            prefixIcon: Icon(Icons.location_city),
            hintText: CoreLocalizations.of(context)!.input_hint_quartier,
            isFullBorder: isFullBorder,
            validator: (vaule) {
              return MyValidators.textNameValidator(vaule);
            },
          ),
          SizedBox(height: WidgetConstants.sepWidget),
          _buildCoordonnatesFields(context, isDesktop),
          SizedBox(height: WidgetConstants.sepWidget),
          if (showActions) ...[
            Row(
              children: [
                Expanded(child: CancelButtonWidget()),
                SizedBox(width: WidgetConstants.sepWidget),
                Expanded(
                  child: ActionButtonWidget(
                    onPressed: () async {
                      if (addressForm.formKey.currentState?.validate() ??
                          false) {
                        await onAction();
                      }
                    },
                    info: actionIfos,
                  ),
                ),
              ],
            ),
            SizedBox(height: WidgetConstants.sepWidget * 0.5),
          ],
        ],
      ),
    );
  }

  Widget _buildTypeFields(BuildContext context, bool isDesktop) {
    return LayoutBuilderWidget(
      children: [
        Padding(
          padding: const EdgeInsets.all(2.0),
          child: AddressTypePicker(
            adresseType: addressForm.selectedType,
            onAdressTypeChanged: onAdressTypeChanged,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(2.0),
          child: MunicipalityWidgetPicker(
            municipality: addressForm.selectedMunicipality,
            onMunicipalityChanged: onMunicipalityChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildCoordonnatesFields(BuildContext context, bool isDesktop) {
    return LayoutBuilderWidget(
      children: [
        InputWidget(
          controller: addressForm.longitude,
          focusNode: addressForm.longitudeFocusNode,
          prefixIcon: Icon(Icons.location_on),
          hintText: CoreLocalizations.of(context)!.input_hint_longitude,
          isFullBorder: isFullBorder,
          validator: (vaule) {
            return MyValidators.textNameValidator(vaule);
          },
        ),
        InputWidget(
          controller: addressForm.latitude,
          focusNode: addressForm.latitudeFocusNode,
          prefixIcon: Icon(Icons.location_on),
          hintText: CoreLocalizations.of(context)!.input_hint_latitude,
          isFullBorder: isFullBorder,
          validator: (vaule) {
            return MyValidators.textNameValidator(vaule);
          },
        ),
      ],
    );
  }
}
