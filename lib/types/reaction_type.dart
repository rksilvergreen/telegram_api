part of '../telegram_api.dart';

/// This object describes the type of a reaction. Currently, it can be one of - ReactionTypeEmoji - ReactionTypeCustomEmoji - ReactionTypePaid
abstract class ReactionType {
  /// Constructs a [ReactionType] instance.
  const ReactionType();

  /// Creates a [ReactionType] instance from a JSON map.
  factory ReactionType.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'emoji':
        return ReactionTypeEmoji.fromJson(json);
      case 'custom_emoji':
        return ReactionTypeCustomEmoji.fromJson(json);
      case 'paid':
        return ReactionTypePaid.fromJson(json);
      default:
        throw ArgumentError('Unknown ReactionType type: ${json["type"]}');
    }
  }

  /// Converts a [ReactionType] instance to a JSON map.
  Map<String, dynamic> toJson();
}
