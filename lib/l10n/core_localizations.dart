import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart' hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:intl/intl.dart' as intl;
import 'package:material_ui/material_ui.dart';

import 'core_localizations_en.dart';
import 'core_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CoreLocalizations
/// returned by `CoreLocalizations.of(context)`.
///
/// Applications need to include `CoreLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/core_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CoreLocalizations.localizationsDelegates,
///   supportedLocales: CoreLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the CoreLocalizations.supportedLocales
/// property.
abstract class CoreLocalizations {
  CoreLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CoreLocalizations? of(BuildContext context) {
    return Localizations.of<CoreLocalizations>(context, CoreLocalizations);
  }

  static const LocalizationsDelegate<CoreLocalizations> delegate =
      _CoreLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @address_office_title.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get address_office_title;

  /// No description provided for @address_neighbor_title.
  ///
  /// In en, this message translates to:
  /// **'Neighbord'**
  String get address_neighbor_title;

  /// No description provided for @address_home_title.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get address_home_title;

  /// No description provided for @address_other_title.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get address_other_title;

  /// No description provided for @adress_type_title.
  ///
  /// In en, this message translates to:
  /// **'Address Type'**
  String get adress_type_title;

  /// No description provided for @commune_title.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get commune_title;

  /// No description provided for @addresses_title.
  ///
  /// In en, this message translates to:
  /// **'Addresses'**
  String get addresses_title;

  /// No description provided for @addresses_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your Addresses'**
  String get addresses_subtitle;

  /// No description provided for @btn_update_adress.
  ///
  /// In en, this message translates to:
  /// **'Update Address'**
  String get btn_update_adress;

  /// No description provided for @btn_delete_adress.
  ///
  /// In en, this message translates to:
  /// **'Delete the address'**
  String get btn_delete_adress;

  /// No description provided for @btn_cancel_label.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get btn_cancel_label;

  /// No description provided for @btn_register_label.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get btn_register_label;

  /// No description provided for @btn_add_adress.
  ///
  /// In en, this message translates to:
  /// **'Add Adress'**
  String get btn_add_adress;

  /// No description provided for @address_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage addresses and set the default address.'**
  String get address_subtitle;

  /// No description provided for @address_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No registed Address'**
  String get address_empty_title;

  /// No description provided for @input_hint_adress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get input_hint_adress;

  /// No description provided for @input_hint_adress_email.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get input_hint_adress_email;

  /// No description provided for @input_hint_birthdate.
  ///
  /// In en, this message translates to:
  /// **'Select birthdate'**
  String get input_hint_birthdate;

  /// No description provided for @input_hint_birthdate_error_msg.
  ///
  /// In en, this message translates to:
  /// **'Please select your birthdate.'**
  String get input_hint_birthdate_error_msg;

  /// No description provided for @input_hint_select_birthdate.
  ///
  /// In en, this message translates to:
  /// **'Please select your birthdate'**
  String get input_hint_select_birthdate;

  /// No description provided for @input_hint_quartier.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get input_hint_quartier;

  /// No description provided for @input_hint_longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get input_hint_longitude;

  /// No description provided for @input_hint_latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get input_hint_latitude;

  /// No description provided for @label_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get label_phone;

  /// No description provided for @label_birthdate.
  ///
  /// In en, this message translates to:
  /// **'Birthdate'**
  String get label_birthdate;

  /// No description provided for @deactivate_button_title.
  ///
  /// In en, this message translates to:
  /// **'Service Unavailable '**
  String get deactivate_button_title;

  /// No description provided for @deactivate_button_message.
  ///
  /// In en, this message translates to:
  /// **'Service currently unavailable'**
  String get deactivate_button_message;

  /// No description provided for @standard_address.
  ///
  /// In en, this message translates to:
  /// **'Standard Address'**
  String get standard_address;

  /// No description provided for @location_request_success_title.
  ///
  /// In en, this message translates to:
  /// **'Demande de localisation'**
  String get location_request_success_title;

  /// No description provided for @location_request_success_message.
  ///
  /// In en, this message translates to:
  /// **'Votre demande de localisation a été envoyée avec succès.'**
  String get location_request_success_message;

  /// No description provided for @location_request_error_title.
  ///
  /// In en, this message translates to:
  /// **'Erreur lors de l\'envoi de la demande'**
  String get location_request_error_title;

  /// No description provided for @location_request_error_message.
  ///
  /// In en, this message translates to:
  /// **'Une erreur est survenue lors de l\'envoi de votre demande de localisation. Veuillez réessayer plus tard.'**
  String get location_request_error_message;

  /// No description provided for @btn_request_location.
  ///
  /// In en, this message translates to:
  /// **'Demander la localisation'**
  String get btn_request_location;

  /// No description provided for @btn_location_request_cancel.
  ///
  /// In en, this message translates to:
  /// **'Annuler la demande'**
  String get btn_location_request_cancel;

  /// No description provided for @btn_location_is_loading.
  ///
  /// In en, this message translates to:
  /// **'Demande en cours...'**
  String get btn_location_is_loading;
}

class _CoreLocalizationsDelegate
    extends LocalizationsDelegate<CoreLocalizations> {
  const _CoreLocalizationsDelegate();

  @override
  Future<CoreLocalizations> load(Locale locale) {
    return SynchronousFuture<CoreLocalizations>(
      lookupCoreLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_CoreLocalizationsDelegate old) => false;
}

CoreLocalizations lookupCoreLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return CoreLocalizationsEn();
    case 'fr':
      return CoreLocalizationsFr();
  }

  throw FlutterError(
    'CoreLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
