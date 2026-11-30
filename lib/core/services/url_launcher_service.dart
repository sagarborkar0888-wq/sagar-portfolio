import 'package:url_launcher/url_launcher.dart';

class UrlLauncherService {
  static Future<bool> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      return await launchUrl(uri);
    }
    return false;
  }

  static Future<bool> openWhatsApp({required String phone, String? message}) async {
    final encodedMessage = message != null ? Uri.encodeComponent(message) : '';
    final url = 'https://wa.me/$phone?text=$encodedMessage';
    return await openUrl(url);
  }

  static Future<bool> openEmail({required String email, String? subject, String? body}) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        if (subject != null) 'subject': subject,
        if (body != null) 'body': body,
      },
    );
    return await launchUrl(uri);
  }

  static Future<bool> makePhoneCall(String phoneNumber) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);
    return await launchUrl(uri);
  }
}
