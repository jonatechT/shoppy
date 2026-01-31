import 'package:url_launcher/url_launcher.dart';

class WhatsappService {
  static Future<void> openWhatsApp(String productName) async {
    final uri = Uri.parse(
      'https://wa.me/22656192000?text=Je suis intéressé par $productName',
    );

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Impossible d’ouvrir WhatsApp');
    }
  }
}
