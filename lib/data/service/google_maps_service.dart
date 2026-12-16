import 'package:url_launcher/url_launcher.dart';

class GoogleMapsService {
  Future<void> navigateTo({
    required double latitude,
    required double longitude,
  }) async {
    final Uri googleMapsUrl = Uri.https(
      'www.google.com',
      '/maps/dir/',
      {
        'api': '1',
        'destination': '$latitude,$longitude',
        'travelmode': 'driving',
        'dir_action': 'navigate',
      },
    );

    final bool launched = await launchUrl(
      googleMapsUrl,
      mode: LaunchMode.externalApplication,
    );

    if (!launched) {
      throw Exception('Unable to open Google Maps.');
    }
  }
}