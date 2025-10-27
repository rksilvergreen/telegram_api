import 'dart:convert';
import 'package:telegram_api/telegram_api.dart';

final String botToken = '8211682162:AAEZBGAIvRT5W2gIHKZ_PlZskPTiUghKIh4';

void main() async {
  final telegram = Telegram(botToken: botToken);

  final me = await telegram.getMe(GetMe());
  print('botInfo:');
  print(const JsonEncoder.withIndent('  ').convert(me.toJson()));
}
