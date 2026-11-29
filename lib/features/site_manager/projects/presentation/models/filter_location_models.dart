import '../../../../../core/localization/localization_provider.dart';
import 'filter_city_translations.dart';
import 'filter_country_translations.dart';

class FilterCity {
  final String name;
  final String? nativeName;
  final double lat;
  final double lng;

  const FilterCity({
    required this.name,
    this.nativeName,
    required this.lat,
    required this.lng,
  });

  /// Backward-compatible alias for [nativeName].
  String? get localName => nativeName;

  /// Resolves the city name in the specified language or active app language.
  /// Accepts either a language code [String] (e.g. 'de', 'tr', 'ru') or [bool] isGerman.
  String displayName([Object? langOrIsGerman]) {
    final String code;
    if (langOrIsGerman is bool) {
      code = langOrIsGerman ? 'de' : 'en';
    } else if (langOrIsGerman is String && langOrIsGerman.trim().isNotEmpty) {
      code = langOrIsGerman.trim().toLowerCase();
    } else {
      code = AppLanguageNotifier.activeLanguageCode.toLowerCase();
    }

    final translation = FilterCityTranslations.getCityName(name, code);
    if (translation != null) return translation;

    if (code == 'de' && nativeName != null) {
      return nativeName!;
    }
    return nativeName ?? name;
  }

  /// Checks if [query] matches canonical name, native name, or localized name.
  bool matchesSearch(String query, [String? langCode]) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    if (name.toLowerCase().contains(q)) return true;
    if (nativeName != null && nativeName!.toLowerCase().contains(q)) return true;
    if (displayName(langCode).toLowerCase().contains(q)) return true;
    return false;
  }
}

class FilterCountry {
  final String code;
  final String name;
  final String nativeName;
  final String flag;
  final List<FilterCity> cities;

  const FilterCountry({
    required this.code,
    required this.name,
    required this.nativeName,
    required this.flag,
    required this.cities,
  });

  /// Backward-compatible alias for [nativeName].
  String get localName => nativeName;

  /// Resolves the country name in the specified language or active app language.
  /// Accepts either a language code [String] (e.g. 'de', 'tr', 'ru') or [bool] isGerman.
  String displayName([Object? langOrIsGerman]) {
    final String code;
    if (langOrIsGerman is bool) {
      code = langOrIsGerman ? 'de' : 'en';
    } else if (langOrIsGerman is String && langOrIsGerman.trim().isNotEmpty) {
      code = langOrIsGerman.trim().toLowerCase();
    } else {
      code = AppLanguageNotifier.activeLanguageCode.toLowerCase();
    }

    final translation = FilterCountryTranslations.getCountryName(this.code, code);
    if (translation != null) return translation;

    return code == 'en' ? name : nativeName;
  }
}
