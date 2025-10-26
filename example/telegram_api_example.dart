import 'dart:convert';
import 'package:telegram_api/telegram_api.dart';

final String botToken = '8211682162:AAEZBGAIvRT5W2gIHKZ_PlZskPTiUghKIh4';

Map<String, dynamic> removeNulls(Map<String, dynamic> map) {
  final result = <String, dynamic>{};
  map.forEach((key, value) {
    if (value != null) {
      if (value is Map) {
        result[key] = removeNulls(Map<String, dynamic>.from(value));
      } else if (value is List) {
        result[key] = value
            .map((item) => item is Map ? removeNulls(Map<String, dynamic>.from(item)) : item)
            .where((item) => item != null)
            .toList();
      } else {
        result[key] = value;
      }
    }
  });
  return result;
}

void main() async {
  final telegram = Telegram(botToken: botToken);

  final webhookInfo = await telegram.getWebhookInfo(GetWebhookInfo());
  print('webhookInfo:');
  print(const JsonEncoder.withIndent('  ').convert(webhookInfo.toJson()));

  telegram
      .createWebhookListener(
        path: '/',
        onUpdate: (update) {
          final json = removeNulls(update.toJson());
          print('update:');
          print(const JsonEncoder.withIndent('  ').convert(json));
          // print('text: ${update.message?.text}');
        },
      )
      .start();
  print('Webhook listener created');
  await Future.delayed(Duration(seconds: 10000));
}
