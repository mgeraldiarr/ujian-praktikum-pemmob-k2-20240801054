// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Campus Lost & Found';

  @override
  String get reportItem => 'Report Item';

  @override
  String get delete => 'Delete';

  @override
  String get itemName => 'Item Name';

  @override
  String get description => 'Description';

  @override
  String get itemStatus => 'Item Status';

  @override
  String get lost => 'Lost';

  @override
  String get found => 'Found';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enterItemName => 'Enter item name';

  @override
  String get enterDescription => 'Enter item description / characteristics';

  @override
  String get welcome => 'Welcome to Campus Lost & Found';

  @override
  String get splashSubtitle =>
      'Report and track lost or found items around campus.';

  @override
  String get enterService => 'Enter Lost & Found Service';

  @override
  String get home => 'Items';

  @override
  String get summary => 'Summary';

  @override
  String get summaryAndSettings => 'Summary & Settings';

  @override
  String get itemDetail => 'Item Detail';

  @override
  String get getLocation => 'Get Current Location';

  @override
  String get locationNotSet => 'Location not taken yet';

  @override
  String get locationFallback =>
      'Permission denied / unavailable, using campus fallback coordinates';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get submit => 'Submit Report';

  @override
  String get fieldRequired => 'This field cannot be empty';

  @override
  String get locationRequired => 'Please take the location coordinates first';

  @override
  String get reportSuccess => 'Report submitted successfully';

  @override
  String reportFailed(String error) {
    return 'Failed to submit report: $error';
  }

  @override
  String get deleteSuccess => 'Item deleted';

  @override
  String deleteFailed(String error) {
    return 'Failed to delete item: $error';
  }

  @override
  String deleteConfirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get markAsFound => 'Mark as Found';

  @override
  String get markAsLost => 'Mark as Lost';

  @override
  String statusChanged(String status) {
    return 'Status changed to $status';
  }

  @override
  String get noItems => 'No items yet';

  @override
  String loadFailed(String error) {
    return 'Failed to load data: $error';
  }

  @override
  String get retry => 'Retry';

  @override
  String get totalItems => 'Total Items';

  @override
  String get language => 'Language';

  @override
  String get studentProfile => 'Student Profile';

  @override
  String get name => 'Name';

  @override
  String get studentId => 'Student ID (NIM)';

  @override
  String get nimCategory => 'NIM Category';

  @override
  String get even => 'Even';

  @override
  String get className => 'Class';

  @override
  String get package => 'Package';

  @override
  String get refreshFromApi => 'Reset & reload from API';

  @override
  String get itemId => 'ID';
}
