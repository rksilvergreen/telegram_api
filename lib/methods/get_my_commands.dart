part of '../telegram_api.dart';

/// Use this method to get the current list of the bot's commands for the given scope and user language. Returns an Array of BotCommand objects. If commands aren't set, an empty list is returned.
@JsonSerializable()
class GetMyCommands {
  /// A JSON-serialized object, describing scope of users. Defaults to BotCommandScopeDefault.
  final BotCommandScope? scope;

  /// A two-letter ISO 639-1 language code or an empty string
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Constructs a [GetMyCommands] instance.
  const GetMyCommands({this.scope, this.languageCode});

  /// Creates a [GetMyCommands] instance from a JSON map.
  factory GetMyCommands.fromJson(Map<String, dynamic> json) => _$GetMyCommandsFromJson(json);

  /// Converts a [GetMyCommands] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetMyCommandsToJson(this);
}
