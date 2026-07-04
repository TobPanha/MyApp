import 'package:http/http.dart' as http;

class TelegramServices {
  static const String botToken =
      '8031549766:AAHAvUqqL4DZlGkmTzS0SbSi9u5WOqwBfus';
  static const String chatId = '6609276769'; // e.g. 987654321

  Future<bool> sendMessage(String text) async {
    final url = Uri.parse('https://api.telegram.org/bot$botToken/sendMessage');

    try {
      final response = await http.post(
        url,
        body: {'chat_id': chatId, 'text': text, 'parse_mode': 'HTML'},
      );

      if (response.statusCode == 200) {
        print('✅ Message sent: $text');
        return true;
      } else {
        print('❌ Telegram error: ${response.body}');
        return false;
      }
    } catch (e) {
      print('❌ Telegram exception: $e');
      return false;
    }
  }
}
