part of '../telegram_api.dart';

/// Describes a story area pointing to a suggested reaction. Currently, a story can have up to 5 suggested reaction areas.
@JsonSerializable()
class StoryAreaTypeSuggestedReaction extends StoryAreaType {
  /// Type of the area, always "suggested_reaction"
  final String type;

  /// Type of the reaction
  @JsonKey(name: 'reaction_type')
  final ReactionType reactionType;

  /// Optional. Pass True if the reaction area has a dark background
  @JsonKey(name: 'is_dark')
  final bool? isDark;

  /// Optional. Pass True if reaction area corner is flipped
  @JsonKey(name: 'is_flipped')
  final bool? isFlipped;

  /// Constructs a [StoryAreaTypeSuggestedReaction] instance.
  const StoryAreaTypeSuggestedReaction({ required this.reactionType, this.isDark, this.isFlipped}) : type = 'suggested_reaction';

  /// Creates a [StoryAreaTypeSuggestedReaction] instance from a JSON map.
  factory StoryAreaTypeSuggestedReaction.fromJson(Map<String, dynamic> json) =>
      _$StoryAreaTypeSuggestedReactionFromJson(json);

  /// Converts a [StoryAreaTypeSuggestedReaction] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$StoryAreaTypeSuggestedReactionToJson(this);
}
