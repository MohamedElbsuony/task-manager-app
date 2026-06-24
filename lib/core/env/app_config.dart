import 'environment.dart';

class AppConfig {
  static late Environment env;

  static void init(Environment environment) {
    env = environment;
  }

  static String get baseUrl {
    switch (env) {
      case Environment.dev:
        return 'https://api-dev.tllex.com/api';
      case Environment.beta:
        return 'https://api-beta.example.com';
      case Environment.prod:
        return 'https://api.example.com';
    }
  }

  static bool get enableLogs => env != Environment.prod;
}
