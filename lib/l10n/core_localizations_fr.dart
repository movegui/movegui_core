// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'core_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class CoreLocalizationsFr extends CoreLocalizations {
  CoreLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get address_office_title => 'Bureau';

  @override
  String get address_neighbor_title => 'Voisin';

  @override
  String get address_home_title => 'Domicile';

  @override
  String get address_other_title => 'Autre';

  @override
  String get adress_type_title => 'Type d\'Adresse';

  @override
  String get commune_title => 'Commune';

  @override
  String get addresses_title => 'Adresses';

  @override
  String get addresses_subtitle => 'Vos Adresses';

  @override
  String get btn_update_adress => 'Modifier l\'Adresse';

  @override
  String get btn_delete_adress => 'Supprimer l\'adresse';

  @override
  String get btn_cancel_label => 'Annuler';

  @override
  String get btn_register_label => 'Enregistrer';

  @override
  String get btn_add_adress => 'Ajouter une Adresse';

  @override
  String get address_subtitle =>
      'Gérez les adresses et définissez l’adresse par défaut.';

  @override
  String get address_empty_title => 'Aucune adresse enregistrée';

  @override
  String get input_hint_adress => 'Adresse';

  @override
  String get input_hint_adress_email => 'Adresse Email';

  @override
  String get input_hint_birthdate => 'Selectionner Date de Naissance';

  @override
  String get input_hint_birthdate_error_msg =>
      'Veuillez sélectionner votre date de naissance.';

  @override
  String get input_hint_select_birthdate =>
      'Selectionner votre date de Naissance';

  @override
  String get input_hint_quartier => 'Quartier';

  @override
  String get input_hint_longitude => 'Longitude';

  @override
  String get input_hint_latitude => 'Latitude';

  @override
  String get label_phone => 'Téléphone';

  @override
  String get label_birthdate => 'Date de Naissance';

  @override
  String get deactivate_button_title => 'Service Indisponible';

  @override
  String get deactivate_button_message => 'Service indisponible pour le moment';

  @override
  String get standard_address => 'Adresse Standard';

  @override
  String get location_request_success_title => 'Demande de localisation';

  @override
  String get location_request_success_message =>
      'Votre demande de localisation a été envoyée avec succès.';

  @override
  String get location_request_error_title =>
      'Erreur lors de l\'envoi de la demande';

  @override
  String get location_request_error_message =>
      'Une erreur est survenue lors de l\'envoi de votre demande de localisation. Veuillez réessayer plus tard.';

  @override
  String get btn_request_location => 'Demander la localisation';

  @override
  String get btn_location_request_cancel => 'Annuler la demande';

  @override
  String get btn_location_is_loading => 'Demande en cours...';
}
