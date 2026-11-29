import 'dart:convert';
import 'package:dio/dio.dart';
import '../models/filter_location_data.dart';

/// Service connecting to free open APIs:
/// 1. CountriesNow API for comprehensive countries and all their cities.
/// 2. Open-Meteo Geocoding API for high-precision free latitude/longitude resolution.
class LocationApiService {
  LocationApiService._();

  static final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 8),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  static final Map<String, List<FilterCity>> _citiesCache = {};
  static final Map<String, (double, double)> _coordsCache = {};
  static List<FilterCountry>? _countriesCache;

  /// Loads all countries from CountriesNow API with fallback to built-in catalog.
  static Future<List<FilterCountry>> fetchAllCountries() async {
    if (_countriesCache != null && _countriesCache!.isNotEmpty) {
      return _countriesCache!;
    }

    try {
      final response = await _dio.get(
        'https://countriesnow.space/api/v0.1/countries/flag/unicode',
      );
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data is String
            ? jsonDecode(response.data as String)
            : response.data;
        final list = (data['data'] as List?) ?? [];
        if (list.isNotEmpty) {
          final loaded = <FilterCountry>[];
          final builtInCodes = FilterLocationCatalog.countries
              .map((c) => c.code.toUpperCase())
              .toSet();

          // 1. Keep built-in translation countries first
          loaded.addAll(FilterLocationCatalog.countries);

          // 2. Append additional countries from the API
          for (final item in list) {
            final iso2 = (item['iso2'] as String?)?.toUpperCase() ?? '';
            final name = item['name'] as String? ?? '';
            final flag = item['unicodeFlag'] as String? ?? '🏳️';
            if (iso2.isNotEmpty && !builtInCodes.contains(iso2)) {
              loaded.add(FilterCountry(
                code: iso2,
                name: name,
                nativeName: name,
                flag: flag,
                cities: const [],
              ));
              builtInCodes.add(iso2);
            }
          }
          _countriesCache = loaded;
          return loaded;
        }
      }
    } catch (_) {}

    return FilterLocationCatalog.countries;
  }

  /// Fetches all cities for [country] from CountriesNow API.
  static Future<List<FilterCity>> fetchAllCities(FilterCountry country) async {
    final cacheKey = country.name.toLowerCase();
    if (_citiesCache.containsKey(cacheKey)) {
      return _citiesCache[cacheKey]!;
    }

    try {
      final response = await _dio.get(
        'https://countriesnow.space/api/v0.1/countries/cities/q',
        queryParameters: {'country': country.name.toLowerCase()},
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data is String
            ? jsonDecode(response.data as String)
            : response.data;
        final rawCities = (data['data'] as List?) ?? [];
        if (rawCities.isNotEmpty) {
          final catalogMap = {
            for (final c in country.cities) c.name.toLowerCase(): c
          };

          final merged = <FilterCity>[];
          final seen = <String>{};

          // Priority: built-in cities with known coordinates first
          for (final c in country.cities) {
            final key = c.name.toLowerCase();
            if (seen.add(key)) merged.add(c);
          }

          // Then add all remaining cities from open API
          for (final item in rawCities) {
            final cityName = item.toString().trim();
            final key = cityName.toLowerCase();
            if (cityName.isNotEmpty && seen.add(key)) {
              final existing = catalogMap[key];
              if (existing != null) {
                merged.add(existing);
              } else {
                merged.add(FilterCity(
                  name: cityName,
                  nativeName: cityName,
                  lat: 0.0,
                  lng: 0.0,
                ));
              }
            }
          }

          _citiesCache[cacheKey] = merged;
          return merged;
        }
      }
    } catch (_) {}

    return country.cities;
  }

  /// Resolves exact latitude and longitude for a city using Open-Meteo Geocoding API.
  static Future<FilterCity> resolveCoordinates(
    FilterCity city,
    String countryCode,
  ) async {
    if (city.lat != 0.0 && city.lng != 0.0) return city;

    final cacheKey = '${countryCode.toUpperCase()}_${city.name.toLowerCase()}';
    if (_coordsCache.containsKey(cacheKey)) {
      final (lat, lng) = _coordsCache[cacheKey]!;
      return FilterCity(
        name: city.name,
        nativeName: city.nativeName,
        lat: lat,
        lng: lng,
      );
    }

    try {
      final response = await _dio.get(
        'https://geocoding-api.open-meteo.com/v1/search',
        queryParameters: {
          'name': city.name,
          'country_code': countryCode.toUpperCase(),
          'count': 1,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data is String
            ? jsonDecode(response.data as String)
            : response.data;
        final results = (data['results'] as List?) ?? [];
        if (results.isNotEmpty) {
          final first = results.first;
          final lat = (first['latitude'] as num?)?.toDouble() ?? 0.0;
          final lng = (first['longitude'] as num?)?.toDouble() ?? 0.0;
          _coordsCache[cacheKey] = (lat, lng);
          return FilterCity(
            name: city.name,
            nativeName: city.nativeName,
            lat: lat,
            lng: lng,
          );
        }
      }
    } catch (_) {}

    return city;
  }
}
