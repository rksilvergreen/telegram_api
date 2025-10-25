part of '../telegram_api.dart';

/// Use this method to delete the list of the bot's commands for the given scope and user language. After deletion, higher level commands will be shown to affected users. Returns True on success.
@JsonSerializable()
class DeleteMyCommands {
  /// A JSON-serialized object, describing scope of users for which the commands are relevant. Defaults to BotCommandScopeDefault.
  final BotCommandScope? scope;

  /// A two-letter ISO 639-1 language code. If empty, commands will be applied to all users from the given scope, for whose language there are no dedicated commands
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Constructs a [DeleteMyCommands] instance.
  const DeleteMyCommands({this.scope, this.languageCode});

  /// Creates a [DeleteMyCommands] instance from a JSON map.
  factory DeleteMyCommands.fromJson(Map<String, dynamic> json) => _$DeleteMyCommandsFromJson(json);

  /// Converts a [DeleteMyCommands] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteMyCommandsToJson(this);
}
