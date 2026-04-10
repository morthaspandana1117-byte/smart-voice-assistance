import 'package:url_launcher/url_launcher.dart';

import 'package:url_launcher/url_launcher.dart';

class SearchService {

  static Future<void> searchGoogle(String query) async {
    final Uri url = Uri.parse(
      "https://www.google.com/search?q=${Uri.encodeComponent(query)}",
    );

    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication, // 🔥 IMPORTANT
    )) {
      print("Could not launch Google search");
    }
  }

  static Future<void> searchYoutube(String query) async {
    final Uri url = Uri.parse(
      "https://www.youtube.com/results?search_query=${Uri.encodeComponent(query)}",
    );

    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication, // 🔥 IMPORTANT
    )) {
      print("Could not launch YouTube");
    }
  }
}