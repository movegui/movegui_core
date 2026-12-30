import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/l10n/core_localizations.dart';

class DefaultAddressWidget extends StatelessWidget {
  final String defaultId;
  final String addressId;
  final ValueChanged<String> onDefaultAddressChange;

  const DefaultAddressWidget({
    super.key,
    required this.defaultId,
    required this.addressId,
    required this.onDefaultAddressChange,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDefault = defaultId == addressId;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: Text(
            CoreLocalizations.of(context)!.standard_address,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),

        Switch(
          value: isDefault,
          onChanged: isDefault
              ? null
              : (value) {
                  if (value) {
                    onDefaultAddressChange(addressId);
                  }
                },
        ),
      ],
    );
  }
}
