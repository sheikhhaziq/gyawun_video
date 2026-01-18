extension JsonMap on Map<String, dynamic> {
  Map<String, dynamic>? map(String key) {
    final v = this[key];
    return v is Map<String, dynamic> ? v : null;
  }

  List<dynamic>? list(String key) {
    final v = this[key];
    return v is List ? v : null;
  }

  String? string(String key) {
    final v = this[key];
    return v is String ? v : null;
  }
}
