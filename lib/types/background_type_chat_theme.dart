part of '../telegram_api.dart';

/// The background is taken directly from a built-in chat theme.
@JsonSerializable()
class BackgroundTypeChatTheme extends BackgroundType {
  /// Type of the background, always "chat_theme"
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String type;

  /// Name of the chat theme, which is usually an emoji
  @JsonKey(name: 'theme_name')
  final String themeName;

  /// Constructs a [BackgroundTypeChatTheme] instance.
  const BackgroundTypeChatTheme({required this.themeName}) : type = 'chat_theme';

  /// Creates a [BackgroundTypeChatTheme] instance from a JSON map.
  factory BackgroundTypeChatTheme.fromJson(Map<String, dynamic> json) => _$BackgroundTypeChatThemeFromJson(json);

  /// Converts a [BackgroundTypeChatTheme] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$BackgroundTypeChatThemeToJson(this);
}
