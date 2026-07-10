import 'dart:js' as js;

void launchUrlWeb(String url) {
  js.context.callMethod('open', [url]);
}
