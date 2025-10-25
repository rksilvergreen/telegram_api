part of '../telegram_api.dart';

/// A placeholder, currently holds no information. Use BotFather to set up your game.
@JsonSerializable()
class CallbackGame {
  /// Constructs a [CallbackGame] instance.
  const CallbackGame();

  /// Creates a [CallbackGame] instance from a JSON map.
  factory CallbackGame.fromJson(Map<String, dynamic> json) => _$CallbackGameFromJson(json);

  /// Converts a [CallbackGame] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CallbackGameToJson(this);
}
