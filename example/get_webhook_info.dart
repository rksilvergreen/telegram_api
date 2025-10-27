import 'dart:convert';
import 'package:telegram_api/telegram_api.dart';

final String botToken = '8211682162:AAEZBGAIvRT5W2gIHKZ_PlZskPTiUghKIh4';

void main() async {
  final telegram = Telegram(botToken: botToken);

  final webhookInfo = await telegram.getWebhookInfo(GetWebhookInfo());
  print('webhookInfo:');
  print(const JsonEncoder.withIndent('  ').convert(webhookInfo.toJson()));
}
