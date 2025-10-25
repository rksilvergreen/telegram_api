part of '../telegram_api.dart';

/// This object describes the type of a reaction. Currently, it can be one of - ReactionTypeEmoji - ReactionTypeCustomEmoji - ReactionTypePaid
@JsonSerializable()
class ReactionType {
  /// Constructs a [ReactionType] instance.
  const ReactionType();

  /// Creates a [ReactionType] instance from a JSON map.
  factory ReactionType.fromJson(Map<String, dynamic> json) => _$ReactionTypeFromJson(json);

  /// Converts a [ReactionType] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ReactionTypeToJson(this);
}
