import 'dart:js' as js;

void saveToLocalStorage(String key, String value) {
  try {
    js.context['localStorage'].callMethod('setItem', [key, value]);
  } catch (e) {
    // Graceful fallback
  }
}

String? getFromLocalStorage(String key) {
  try {
    return js.context['localStorage'].callMethod('getItem', [key]) as String?;
  } catch (e) {
    return null;
  }
}
