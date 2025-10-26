part of '../telegram_api.dart';

/// Represents the default scope of bot commands. Default commands are used if no commands with a narrower scope are specified for the user.
@JsonSerializable()
class BotCommandScopeDefault extends BotCommandScope {
  /// Scope type, must be default
  final String type;

  /// Constructs a [BotCommandScopeDefault] instance.
  const BotCommandScopeDefault() : type = 'default';

  /// Creates a [BotCommandScopeDefault] instance from a JSON map.
  factory BotCommandScopeDefault.fromJson(Map<String, dynamic> json) => _$BotCommandScopeDefaultFromJson(json);

  /// Converts a [BotCommandScopeDefault] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$BotCommandScopeDefaultToJson(this);
}
