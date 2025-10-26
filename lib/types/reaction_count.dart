part of '../telegram_api.dart';

/// Represents a reaction added to a message along with the number of times it was added.
@JsonSerializable()
class ReactionCount {
  /// Type of the reaction
  final ReactionType type;

  /// Number of times the reaction was added
  @JsonKey(name: 'total_count')
  final int totalCount;

  /// Constructs a [ReactionCount] instance.
  const ReactionCount({required this.type, required this.totalCount});

  /// Creates a [ReactionCount] instance from a JSON map.
  factory ReactionCount.fromJson(Map<String, dynamic> json) => _$ReactionCountFromJson(json);

  /// Converts a [ReactionCount] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ReactionCountToJson(this);
}
