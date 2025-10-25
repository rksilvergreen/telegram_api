part of '../telegram_api.dart';

/// This object represents the bot's short description.
@JsonSerializable()
class BotShortDescription {
  /// The bot's short description
  @JsonKey(name: 'short_description')
  final String shortDescription;

  /// Constructs a [BotShortDescription] instance.
  const BotShortDescription({required this.shortDescription});

  /// Creates a [BotShortDescription] instance from a JSON map.
  factory BotShortDescription.fromJson(Map<String, dynamic> json) => _$BotShortDescriptionFromJson(json);

  /// Converts a [BotShortDescription] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BotShortDescriptionToJson(this);
}
