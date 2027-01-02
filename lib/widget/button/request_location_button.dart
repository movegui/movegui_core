import 'package:cloud_functions/cloud_functions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/error/message_widget.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/services/location_service.dart';

class RequestLocationButton extends StatefulWidget {
  final LocationService locationService;
  final EstablishmentType establishmentType;
  final String establishmentName;
  final String establishmentId;

  const RequestLocationButton({
    super.key,
    required this.locationService,
    required this.establishmentType,
    required this.establishmentName,
    required this.establishmentId,
  });

  @override
  State<RequestLocationButton> createState() => _RequestLocationButtonState();
}

class _RequestLocationButtonState extends State<RequestLocationButton> {
  bool isLoading = false;

  Future<void> requestLocation() async {
    if (isLoading) return;

    setState(() => isLoading = true);

    try {
      await widget.locationService.createLocationRequest(
        estatblishmentType: widget.establishmentType,
        name: widget.establishmentName,
        id: widget.establishmentId,
      );

      if (!mounted) return;

      MessageWidget.successMessage(
        context: context,
        title: CoreLocalizations.of(context)!.location_request_success_title,
        message: CoreLocalizations.of(
          context,
        )!.location_request_success_message,
      );
    } on FirebaseFunctionsException catch (e, stackTrace) {
      debugPrint('Firebase Functions error:');
      debugPrint('Code: ${e.code}');
      debugPrint('Message: ${e.message}');
      debugPrint('Details: ${e.details}');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      await MessageWidget.errorMessage(
        context: context,
        title: CoreLocalizations.of(context)!.location_request_error_title,
        message:
            e.message ??
            CoreLocalizations.of(context)!.location_request_error_message,
      );
    } catch (error, stackTrace) {
      if (!mounted) return;

      debugPrint('Unexpected error: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: isLoading ? null : requestLocation,
      icon: isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.add_location_alt_outlined),
      label: Text(
        isLoading
            ? CoreLocalizations.of(context)!.btn_location_is_loading
            : CoreLocalizations.of(context)!.btn_request_location,
      ),
    );
  }
}
