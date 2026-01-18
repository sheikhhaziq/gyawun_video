// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Gyawun Video';

  @override
  String get navHome => 'Home';

  @override
  String get navSearch => 'Search';

  @override
  String get navHistory => 'History';

  @override
  String get searchHint => 'Search';

  @override
  String get homeFeaturedTitle => 'Featured Video';

  @override
  String get homeRecommended => 'Recommended';

  @override
  String get homeTrending => 'Trending';

  @override
  String get play => 'Play';
}
