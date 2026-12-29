import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/enum/enum_adress_type.dart';
import 'package:movegui_core/extension/adress_type_localization.dart';
import 'package:movegui_core/forms_ontrollers/address_form_controller.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/models/address_model.dart';
import 'package:movegui_core/models/widget_info.dart';
import 'package:movegui_core/responsive.dart';
import 'package:movegui_core/widget/adresse/address_widget.dart';
import 'package:movegui_core/widget/button/button_widget.dart';
import 'package:movegui_core/widget/button/header_button.dart';
import 'package:movegui_core/widget/util/section_header_widget.dart';
import 'package:movegui_core/widget/util/separator_widget.dart';

class AddressesListWidget extends StatefulWidget {
  final List<AddressFormController> addressesForms;
  final AddressFormController defaultAdress;
  final ValueChanged<String?> onDefaultAddressChanged;
  const AddressesListWidget({
    super.key,
    required this.addressesForms,
    required this.defaultAdress,
    required this.onDefaultAddressChanged,
  });

  @override
  State<AddressesListWidget> createState() => _AddressesListWidgetState();
}

class _AddressesListWidgetState extends State<AddressesListWidget> {
  Future<void> _addAddress({AddressModel? testData}) async {
    final form = AddressFormController();

    if (testData != null) {
      await form.setData(testData);
    }

    if (!mounted) {
      form.dispose();
      return;
    }

    setState(() {
      widget.addressesForms.add(form);
    });
  }

  /*
  void _removeAddress(int index) {
    setState(() {
      widget.addressesForms.removeAt(index);
    });
  }
  */

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    final addresses = widget.addressesForms;

    return Column(
      children: [
        SectionHeaderWidget(
          title: CoreLocalizations.of(context)!.addresses_title,
          subtitle: CoreLocalizations.of(context)!.addresses_subtitle,
          icon: Icons.location_on_outlined,
          iconColor: Theme.of(context).primaryColor,
          actions: [
            HeaderButton(
              label: CoreLocalizations.of(context)!.btn_add_adress,
              icon: Icons.add,
              onPressed: () async {
                await _addAddress();
              },
              width: 150,
              height: 32,
              fontsize: 13,
            ),
          ],
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: addresses.length,
          itemBuilder: (context, index) {
            if (addresses.isEmpty) {
              return _buildEmptyState();
            }
            return Center(
              child: Container(
                width: Responsive.isDesktop(context)
                    ? size.width * 0.5
                    : double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    AddressWidget(
                      onMunicipalityChanged: (value) {
                        setState(() {
                          addresses[index].selectedMunicipality = value ?? 'di';
                        });
                      },
                      onAdressTypeChanged: (value) {
                        setState(() {
                          addresses[index].selectedType =
                              value ?? AdressType.home;
                        });
                      },
                      addressForm: addresses[index],
                      defaultId: widget.defaultAdress.id,
                      onDefaultAddressChanged: widget.onDefaultAddressChanged,
                      title:
                          '${addresses[index].selectedType.localizationName(context).toUpperCase()} - ${CoreLocalizations.of(context)!.input_hint_adress}',
                      subtitle: CoreLocalizations.of(context)!.address_subtitle,
                      onAction: () async {},
                      actionIfos: WidgetInfo(
                        title: CoreLocalizations.of(
                          context,
                        )!.btn_register_label,
                        enabled: true,
                        routeName: '',
                      ),
                    ),
                    SeparatorWidget(height: WidgetConstants.sepWidget),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const SizedBox(height: WidgetConstants.sepWidget);
          },
        ),
        SizedBox(height: 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (addresses.isNotEmpty)
              SizedBox(
                width: 300,
                child: ButtonWidget(
                  onPressed: (item) async {
                    await _addAddress();
                  },
                  buttonItem: WidgetInfo(
                    title: CoreLocalizations.of(context)!.btn_add_adress,
                    enabled: true,
                    routeName: '',
                  ),
                  icon: Icon(Icons.add),
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onInverseSurface,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Theme.of(context).primaryColor),
      ),
      child: Column(
        children: [
          Icon(
            Icons.location_off_outlined,
            color: Theme.of(context).primaryColor,
            size: 32,
          ),
          SizedBox(height: 10),
          Text(
            CoreLocalizations.of(context)!.address_empty_title,
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
