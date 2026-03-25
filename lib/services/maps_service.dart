import 'package:url_launcher/url_launcher.dart';

class MapsService {

  static Future<void> openLocation(String location) async {
    if (location.isEmpty) return;

    final Uri url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(location)}",
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }
}
