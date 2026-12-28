import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  ApiConfig._();

  static const String baseUrl = 'https://v3.football.api-sports.io';

  static String get apiKey =>
      dotenv.env['API_KEY']?.trim() ?? const String.fromEnvironment('API_KEY');

  static const int defaultLeagueId = 1/*39*/;
  static const int defaultSeason = 2026;
  static const int maxBatchFixtureIds = 20;

  static String formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  static String get todayDate => formatDate(DateTime.now());
}
