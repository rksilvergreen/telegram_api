part of '../telegram_api.dart';

/// This object represents a parameter of the inline keyboard button used to automatically authorize a user. Serves as a great replacement for the Telegram Login Widget when the user is coming from Telegram. All the user needs to do is tap/click a button and confirm that they want to log in: Telegram apps support these buttons as of version 5.7.
@JsonSerializable()
class LoginUrl {
  /// An HTTPS URL to be opened with user authorization data added to the query string when the button is pressed. If the user refuses to provide authorization data, the original URL without information about the user will be opened. The data added is the same as described in Receiving authorization data. NOTE: You must always check the hash of the received data to verify the authentication and the integrity of the data as described in Checking authorization.
  final String url;

  /// Optional. New text of the button in forwarded messages.
  @JsonKey(name: 'forward_text')
  final String? forwardText;

  /// Optional. Username of a bot, which will be used for user authorization. See Setting up a bot for more details. If not specified, the current bot's username will be assumed. The url's domain must be the same as the domain linked with the bot. See Linking your domain to the bot for more details.
  @JsonKey(name: 'bot_username')
  final String? botUsername;

  /// Optional. Pass True to request the permission for your bot to send messages to the user.
  @JsonKey(name: 'request_write_access')
  final bool? requestWriteAccess;

  /// Constructs a [LoginUrl] instance.
  const LoginUrl({required this.url, this.forwardText, this.botUsername, this.requestWriteAccess});

  /// Creates a [LoginUrl] instance from a JSON map.
  factory LoginUrl.fromJson(Map<String, dynamic> json) => _$LoginUrlFromJson(json);

  /// Converts a [LoginUrl] instance to a JSON map.
  Map<String, dynamic> toJson() => _$LoginUrlToJson(this);
}
