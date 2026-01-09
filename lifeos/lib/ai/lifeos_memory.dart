class LifeOSMemory {
  static final List<String> _shortMemory = [];

  static void rememberShort(String message) {
    if (message.trim().isEmpty) return;

    // On évite les doublons
    if (_shortMemory.contains(message)) return;

    _shortMemory.add(message);

    // Limite de mémoire (sécurité)
    if (_shortMemory.length > 20) {
      _shortMemory.removeAt(0);
    }
  }

  static String buildContext() {
    if (_shortMemory.isEmpty) return '';

    return _shortMemory.join('\n');
  }

  static void clear() {
    _shortMemory.clear();
  }
}
