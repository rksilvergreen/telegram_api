part of '../telegram_api.dart';

/// Describes data sent from a Web App to the bot.
@JsonSerializable()
class WebAppData {
  /// The data. Be aware that a bad client can send arbitrary data in this field.
  final String data;

  /// Text of the web_app keyboard button from which the Web App was opened. Be aware that a bad client can send arbitrary data in this field.
  @JsonKey(name: 'button_text')
  final String buttonText;

  /// Constructs a [WebAppData] instance.
  const WebAppData({required this.data, required this.buttonText});

  /// Creates a [WebAppData] instance from a JSON map.
  factory WebAppData.fromJson(Map<String, dynamic> json) => _$WebAppDataFromJson(json);

  /// Converts a [WebAppData] instance to a JSON map.
  Map<String, dynamic> toJson() => _$WebAppDataToJson(this);
}
