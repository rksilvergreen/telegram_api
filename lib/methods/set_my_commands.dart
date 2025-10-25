part of '../telegram_api.dart';

/// Use this method to change the list of the bot's commands. See this manual for more details about bot commands. Returns True on success.
@JsonSerializable()
class SetMyCommands {
  /// A JSON-serialized list of bot commands to be set as the list of the bot's commands. At most 100 commands can be specified.
  final List<BotCommand> commands;

  /// A JSON-serialized object, describing scope of users for which the commands are relevant. Defaults to BotCommandScopeDefault.
  final BotCommandScope? scope;

  /// A two-letter ISO 639-1 language code. If empty, commands will be applied to all users from the given scope, for whose language there are no dedicated commands
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Constructs a [SetMyCommands] instance.
  const SetMyCommands({required this.commands, this.scope, this.languageCode});

  /// Creates a [SetMyCommands] instance from a JSON map.
  factory SetMyCommands.fromJson(Map<String, dynamic> json) => _$SetMyCommandsFromJson(json);

  /// Converts a [SetMyCommands] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetMyCommandsToJson(this);
}
