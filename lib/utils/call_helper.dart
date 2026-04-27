import 'package:url_launcher/url_launcher.dart';

class CallHelper {
  static Future<void> callHelpline() async {
    final Uri url = Uri.parse("tel:9152987821");

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }
}