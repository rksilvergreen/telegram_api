import 'package:telegram_api/telegram_api.dart';

final String botToken = '8211682162:AAEZBGAIvRT5W2gIHKZ_PlZskPTiUghKIh4';

void main() async{
    final telegram = Telegram(botToken: botToken);

    final webhookInfo = await telegram.getWebhookInfo(GetWebhookInfo());
    print('webhookInfo: ${webhookInfo.toJson()}');

    telegram.createWebhookListener(
      path:'/',
      onUpdate: (update) {
        print('update: ${update.toJson()}');
        print('text: ${update.message?.text}');
        
      },
    ).start();
    print('Webhook listener created');
    await Future.delayed(Duration(seconds: 10000));
}
