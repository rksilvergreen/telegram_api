part of '../telegram_api.dart';

/// Represents a menu button, which launches a Web App.
@JsonSerializable()
class MenuButtonWebApp extends MenuButton {
  /// Type of the button, must be web_app
  final String type;

  /// Text on the button
  final String text;

  /// Description of the Web App that will be launched when the user presses the button. The Web App will be able to send an arbitrary message on behalf of the user using the method answerWebAppQuery. Alternatively, a t.me link to a Web App of the bot can be specified in the object instead of the Web App's URL, in which case the Web App will be opened as if the user pressed the link.
  @JsonKey(name: 'web_app')
  final WebAppInfo webApp;

  /// Constructs a [MenuButtonWebApp] instance.
  const MenuButtonWebApp({ required this.text, required this.webApp}) : type = 'T';

  /// Creates a [MenuButtonWebApp] instance from a JSON map.
  factory MenuButtonWebApp.fromJson(Map<String, dynamic> json) => _$MenuButtonWebAppFromJson(json);

  /// Converts a [MenuButtonWebApp] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$MenuButtonWebAppToJson(this);
}
