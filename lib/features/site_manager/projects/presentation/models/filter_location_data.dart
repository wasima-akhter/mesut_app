import 'filter_location_models.dart';

export 'filter_city_translations.dart';
export 'filter_country_translations.dart';
export 'filter_location_models.dart';

abstract final class FilterLocationCatalog {
  static const List<FilterCountry> countries = [
    FilterCountry(code: 'DE', name: 'Germany', nativeName: 'Deutschland', flag: '🇩🇪', cities: [
      FilterCity(name: 'Cologne', nativeName: 'Köln', lat: 50.9375, lng: 6.9603),
      FilterCity(name: 'Düsseldorf', nativeName: 'Düsseldorf', lat: 51.2277, lng: 6.7735),
      FilterCity(name: 'Bonn', nativeName: 'Bonn', lat: 50.7374, lng: 7.0982),
      FilterCity(name: 'Leverkusen', nativeName: 'Leverkusen', lat: 51.0459, lng: 6.9865),
      FilterCity(name: 'Berlin', nativeName: 'Berlin', lat: 52.5200, lng: 13.4050),
      FilterCity(name: 'Frankfurt', nativeName: 'Frankfurt', lat: 50.1109, lng: 8.6821),
      FilterCity(name: 'Munich', nativeName: 'München', lat: 48.1351, lng: 11.5820),
      FilterCity(name: 'Hamburg', nativeName: 'Hamburg', lat: 53.5511, lng: 9.9937),
      FilterCity(name: 'Dortmund', nativeName: 'Dortmund', lat: 51.5136, lng: 7.4653),
      FilterCity(name: 'Essen', nativeName: 'Essen', lat: 51.4556, lng: 7.0116),
    ]),
    FilterCountry(code: 'AT', name: 'Austria', nativeName: 'Österreich', flag: '🇦🇹', cities: [
      FilterCity(name: 'Vienna', nativeName: 'Wien', lat: 48.2082, lng: 16.3738),
      FilterCity(name: 'Graz', nativeName: 'Graz', lat: 47.0707, lng: 15.4395),
      FilterCity(name: 'Linz', nativeName: 'Linz', lat: 48.3069, lng: 14.2858),
      FilterCity(name: 'Salzburg', nativeName: 'Salzburg', lat: 47.8095, lng: 13.0550),
      FilterCity(name: 'Innsbruck', nativeName: 'Innsbruck', lat: 47.2692, lng: 11.4041),
    ]),
    FilterCountry(code: 'CH', name: 'Switzerland', nativeName: 'Schweiz', flag: '🇨🇭', cities: [
      FilterCity(name: 'Zurich', nativeName: 'Zürich', lat: 47.3769, lng: 8.5417),
      FilterCity(name: 'Geneva', nativeName: 'Genf', lat: 46.2044, lng: 6.1432),
      FilterCity(name: 'Basel', nativeName: 'Basel', lat: 47.5596, lng: 7.5886),
      FilterCity(name: 'Bern', nativeName: 'Bern', lat: 46.9480, lng: 7.4474),
    ]),
    FilterCountry(code: 'GB', name: 'United Kingdom', nativeName: 'United Kingdom', flag: '🇬🇧', cities: [
      FilterCity(name: 'London', nativeName: 'London', lat: 51.5074, lng: -0.1278),
      FilterCity(name: 'Birmingham', nativeName: 'Birmingham', lat: 52.4862, lng: -1.8904),
      FilterCity(name: 'Manchester', nativeName: 'Manchester', lat: 53.4808, lng: -2.2426),
      FilterCity(name: 'Leeds', nativeName: 'Leeds', lat: 53.8008, lng: -1.5491),
      FilterCity(name: 'Glasgow', nativeName: 'Glasgow', lat: 55.8642, lng: -4.2518),
    ]),
    FilterCountry(code: 'TR', name: 'Turkey', nativeName: 'Türkiye', flag: '🇹🇷', cities: [
      FilterCity(name: 'Istanbul', nativeName: 'İstanbul', lat: 41.0082, lng: 28.9784),
      FilterCity(name: 'Ankara', nativeName: 'Ankara', lat: 39.9334, lng: 32.8597),
      FilterCity(name: 'Izmir', nativeName: 'İzmir', lat: 38.4237, lng: 27.1428),
      FilterCity(name: 'Bursa', nativeName: 'Bursa', lat: 40.1885, lng: 29.0610),
      FilterCity(name: 'Antalya', nativeName: 'Antalya', lat: 36.8969, lng: 30.7133),
    ]),
    FilterCountry(code: 'PL', name: 'Poland', nativeName: 'Polska', flag: '🇵🇱', cities: [
      FilterCity(name: 'Warsaw', nativeName: 'Warszawa', lat: 52.2297, lng: 21.0122),
      FilterCity(name: 'Krakow', nativeName: 'Kraków', lat: 50.0647, lng: 19.9450),
      FilterCity(name: 'Wroclaw', nativeName: 'Wrocław', lat: 51.1079, lng: 17.0385),
      FilterCity(name: 'Gdansk', nativeName: 'Gdańsk', lat: 54.3520, lng: 18.6466),
      FilterCity(name: 'Poznan', nativeName: 'Poznań', lat: 52.4064, lng: 16.9252),
    ]),
    FilterCountry(code: 'RO', name: 'Romania', nativeName: 'România', flag: '🇷🇴', cities: [
      FilterCity(name: 'Bucharest', nativeName: 'București', lat: 44.4268, lng: 26.1025),
      FilterCity(name: 'Cluj-Napoca', nativeName: 'Cluj-Napoca', lat: 46.7712, lng: 23.6236),
      FilterCity(name: 'Timisoara', nativeName: 'Timișoara', lat: 45.7537, lng: 21.2257),
      FilterCity(name: 'Iasi', nativeName: 'Iași', lat: 47.1585, lng: 27.6014),
    ]),
    FilterCountry(code: 'FR', name: 'France', nativeName: 'France', flag: '🇫🇷', cities: [
      FilterCity(name: 'Paris', nativeName: 'Paris', lat: 48.8566, lng: 2.3522),
      FilterCity(name: 'Marseille', nativeName: 'Marseille', lat: 43.2965, lng: 5.3698),
      FilterCity(name: 'Lyon', nativeName: 'Lyon', lat: 45.7640, lng: 4.8357),
      FilterCity(name: 'Toulouse', nativeName: 'Toulouse', lat: 43.6047, lng: 1.4442),
      FilterCity(name: 'Nice', nativeName: 'Nice', lat: 43.7102, lng: 7.2620),
    ]),
    FilterCountry(code: 'ES', name: 'Spain', nativeName: 'España', flag: '🇪🇸', cities: [
      FilterCity(name: 'Madrid', nativeName: 'Madrid', lat: 40.4168, lng: -3.7038),
      FilterCity(name: 'Barcelona', nativeName: 'Barcelona', lat: 41.3879, lng: 2.1699),
      FilterCity(name: 'Valencia', nativeName: 'Valencia', lat: 39.4699, lng: -0.3763),
      FilterCity(name: 'Seville', nativeName: 'Sevilla', lat: 37.3891, lng: -5.9845),
      FilterCity(name: 'Bilbao', nativeName: 'Bilbao', lat: 43.2630, lng: -2.9350),
    ]),
    FilterCountry(code: 'IT', name: 'Italy', nativeName: 'Italia', flag: '🇮🇹', cities: [
      FilterCity(name: 'Rome', nativeName: 'Roma', lat: 41.9028, lng: 12.4964),
      FilterCity(name: 'Milan', nativeName: 'Milano', lat: 45.4642, lng: 9.1900),
      FilterCity(name: 'Naples', nativeName: 'Napoli', lat: 40.8518, lng: 14.2681),
      FilterCity(name: 'Turin', nativeName: 'Torino', lat: 45.0703, lng: 7.6869),
      FilterCity(name: 'Bologna', nativeName: 'Bologna', lat: 44.4949, lng: 11.3426),
    ]),
    FilterCountry(code: 'NL', name: 'Netherlands', nativeName: 'Nederland', flag: '🇳🇱', cities: [
      FilterCity(name: 'Amsterdam', nativeName: 'Amsterdam', lat: 52.3676, lng: 4.9041),
      FilterCity(name: 'Rotterdam', nativeName: 'Rotterdam', lat: 51.9244, lng: 4.4777),
      FilterCity(name: 'The Hague', nativeName: 'Den Haag', lat: 52.0705, lng: 4.3007),
      FilterCity(name: 'Utrecht', nativeName: 'Utrecht', lat: 52.0907, lng: 5.1214),
      FilterCity(name: 'Eindhoven', nativeName: 'Eindhoven', lat: 51.4416, lng: 5.4697),
    ]),
    FilterCountry(code: 'PT', name: 'Portugal', nativeName: 'Portugal', flag: '🇵🇹', cities: [
      FilterCity(name: 'Lisbon', nativeName: 'Lisboa', lat: 38.7223, lng: -9.1393),
      FilterCity(name: 'Porto', nativeName: 'Porto', lat: 41.1579, lng: -8.6291),
      FilterCity(name: 'Braga', nativeName: 'Braga', lat: 41.5454, lng: -8.4265),
    ]),
    FilterCountry(code: 'RU', name: 'Russia', nativeName: 'Россия', flag: '🇷🇺', cities: [
      FilterCity(name: 'Moscow', nativeName: 'Москва', lat: 55.7558, lng: 37.6173),
      FilterCity(name: 'Saint Petersburg', nativeName: 'Санкт-Петербург', lat: 59.9343, lng: 30.3351),
      FilterCity(name: 'Novosibirsk', nativeName: 'Новосибирск', lat: 55.0084, lng: 82.9357),
      FilterCity(name: 'Yekaterinburg', nativeName: 'Екатеринбург', lat: 56.8389, lng: 60.6057),
      FilterCity(name: 'Kazan', nativeName: 'Казань', lat: 55.8304, lng: 49.0661),
    ]),
    FilterCountry(code: 'UA', name: 'Ukraine', nativeName: 'Україна', flag: '🇺🇦', cities: [
      FilterCity(name: 'Kyiv', nativeName: 'Київ', lat: 50.4501, lng: 30.5234),
      FilterCity(name: 'Lviv', nativeName: 'Львів', lat: 49.8397, lng: 24.0297),
      FilterCity(name: 'Odesa', nativeName: 'Одеса', lat: 46.4825, lng: 30.7233),
      FilterCity(name: 'Kharkiv', nativeName: 'Харків', lat: 49.9935, lng: 36.2304),
    ]),
    FilterCountry(code: 'BG', name: 'Bulgaria', nativeName: 'България', flag: '🇧🇬', cities: [
      FilterCity(name: 'Sofia', nativeName: 'София', lat: 42.6977, lng: 23.3219),
      FilterCity(name: 'Plovdiv', nativeName: 'Пловдив', lat: 42.1354, lng: 24.7453),
      FilterCity(name: 'Varna', nativeName: 'Варна', lat: 43.2141, lng: 27.9147),
    ]),
    FilterCountry(code: 'HR', name: 'Croatia', nativeName: 'Hrvatska', flag: '🇭🇷', cities: [
      FilterCity(name: 'Zagreb', nativeName: 'Zagreb', lat: 45.8150, lng: 15.9819),
      FilterCity(name: 'Split', nativeName: 'Split', lat: 43.5081, lng: 16.4402),
      FilterCity(name: 'Rijeka', nativeName: 'Rijeka', lat: 45.3271, lng: 14.4422),
    ]),
    FilterCountry(code: 'SR', name: 'Serbia', nativeName: 'Србија', flag: '🇷🇸', cities: [
      FilterCity(name: 'Belgrade', nativeName: 'Београд', lat: 44.7866, lng: 20.4489),
      FilterCity(name: 'Novi Sad', nativeName: 'Нови Сад', lat: 45.2671, lng: 19.8335),
      FilterCity(name: 'Nis', nativeName: 'Ниш', lat: 43.3209, lng: 21.8958),
    ]),
    FilterCountry(code: 'AL', name: 'Albania', nativeName: 'Shqipëria', flag: '🇦🇱', cities: [
      FilterCity(name: 'Tirana', nativeName: 'Tiranë', lat: 41.3275, lng: 19.8187),
      FilterCity(name: 'Durres', nativeName: 'Durrës', lat: 41.3230, lng: 19.4414),
      FilterCity(name: 'Vlore', nativeName: 'Vlorë', lat: 40.4659, lng: 19.4914),
    ]),
    FilterCountry(code: 'GR', name: 'Greece', nativeName: 'Ελλάδα', flag: '🇬🇷', cities: [
      FilterCity(name: 'Athens', nativeName: 'Αθήνα', lat: 37.9838, lng: 23.7275),
      FilterCity(name: 'Thessaloniki', nativeName: 'Θεσσαλονίκη', lat: 40.6401, lng: 22.9444),
      FilterCity(name: 'Patras', nativeName: 'Πάτρα', lat: 38.2466, lng: 21.7346),
    ]),
    FilterCountry(code: 'HU', name: 'Hungary', nativeName: 'Magyarország', flag: '🇭🇺', cities: [
      FilterCity(name: 'Budapest', nativeName: 'Budapest', lat: 47.4979, lng: 19.0402),
      FilterCity(name: 'Debrecen', nativeName: 'Debrecen', lat: 47.5316, lng: 21.6273),
      FilterCity(name: 'Szeged', nativeName: 'Szeged', lat: 46.2530, lng: 20.1414),
    ]),
    FilterCountry(code: 'IN', name: 'India', nativeName: 'भारत', flag: '🇮🇳', cities: [
      FilterCity(name: 'New Delhi', nativeName: 'नई दिल्ली', lat: 28.6139, lng: 77.2090),
      FilterCity(name: 'Mumbai', nativeName: 'मुंबई', lat: 19.0760, lng: 72.8777),
      FilterCity(name: 'Bengaluru', nativeName: 'बेंगलुरु', lat: 12.9716, lng: 77.5946),
    ]),
    FilterCountry(code: 'SA', name: 'Saudi Arabia', nativeName: 'المملكة العربية السعودية', flag: '🇸🇦', cities: [
      FilterCity(name: 'Riyadh', nativeName: 'الرياض', lat: 24.7136, lng: 46.6753),
      FilterCity(name: 'Jeddah', nativeName: 'جدة', lat: 21.5433, lng: 39.1728),
      FilterCity(name: 'Mecca', nativeName: 'مكة', lat: 21.3891, lng: 39.8579),
    ]),
    FilterCountry(code: 'AE', name: 'United Arab Emirates', nativeName: 'الإمارات العربية المتحدة', flag: '🇦🇪', cities: [
      FilterCity(name: 'Dubai', nativeName: 'دبي', lat: 25.2048, lng: 55.2708),
      FilterCity(name: 'Abu Dhabi', nativeName: 'أبو ظبي', lat: 24.4539, lng: 54.3773),
      FilterCity(name: 'Sharjah', nativeName: 'الشارقة', lat: 25.3463, lng: 55.4209),
    ]),
  ];

  static FilterCountry defaultCountry = countries.first;

  static FilterCity? findCity(String? cityName) {
    if (cityName == null || cityName.trim().isEmpty) return null;
    final norm = cityName.trim().toLowerCase();
    for (final c in countries) {
      for (final city in c.cities) {
        if (city.name.toLowerCase() == norm ||
            city.nativeName?.toLowerCase() == norm ||
            city.matchesSearch(norm)) {
          return city;
        }
      }
    }
    return null;
  }
}
