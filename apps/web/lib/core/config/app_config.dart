class AppConfig {
  static String get baseUrl {
    const env = String.fromEnvironment('API_BASE_URL', defaultValue: '');
    if (env.isNotEmpty) {
      return env;
    }

    final base = Uri.base;
    final isHttp = base.scheme == 'http' || base.scheme == 'https';
    if (isHttp && base.host.isNotEmpty) {
      final port = base.hasPort ? ':${base.port}' : '';
      return '${base.scheme}://${base.host}$port';
    }

    return 'http://localhost:8000';
  }
}
