part of '../telegram_api.dart';

/// This object represents the bot's description.
@JsonSerializable()
class BotDescription {
  /// The bot's description
  final String description;

  /// Constructs a [BotDescription] instance.
  const BotDescription({required this.description});

  /// Creates a [BotDescription] instance from a JSON map.
  factory BotDescription.fromJson(Map<String, dynamic> json) => _$BotDescriptionFromJson(json);

  /// Converts a [BotDescription] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BotDescriptionToJson(this);
}
