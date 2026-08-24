import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import '../data/personal_info.dart';

class UrlHelper {
  static Future<void> open(String? url) async {
    if (url == null || url.isEmpty) return;

    // Ensure full URL (https:// missing ho to add kar do)
    String finalUrl = url.trim();
    if (!finalUrl.startsWith('http://') &&
        !finalUrl.startsWith('https://') &&
        !finalUrl.startsWith('mailto:') &&
        !finalUrl.startsWith('tel:')) {
      finalUrl = 'https://$finalUrl';
    }

    final uri = Uri.parse(finalUrl);

    try {
      if (kIsWeb) {
        // Web: hamesha NEW TAB mein open karo
        await launchUrl(
          uri,
          mode: LaunchMode.platformDefault,
          webOnlyWindowName: '_blank', // ← yeh important hai
        );
      } else {
        // Mobile / Desktop
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        if (!launched) {
          await launchUrl(uri, mode: LaunchMode.platformDefault);
        }
      }
    } catch (e) {
      print('Could not launch $finalUrl → $e');
    }
  }

  static Future<void> downloadCv(String assetPath) async {
    await open(PersonalInfo.cvOnlineUrl);
  }
}