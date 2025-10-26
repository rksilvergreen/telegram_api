part of '../telegram_api.dart';

/// The reaction is based on a custom emoji.
@JsonSerializable()
class ReactionTypeCustomEmoji extends ReactionType {
  /// Type of the reaction, always "custom_emoji"
  final String type;

  /// Custom emoji identifier
  @JsonKey(name: 'custom_emoji_id')
  final String customEmojiId;

  /// Constructs a [ReactionTypeCustomEmoji] instance.
  const ReactionTypeCustomEmoji({ required this.customEmojiId}) : type = 'custom_emoji';

  /// Creates a [ReactionTypeCustomEmoji] instance from a JSON map.
  factory ReactionTypeCustomEmoji.fromJson(Map<String, dynamic> json) => _$ReactionTypeCustomEmojiFromJson(json);

  /// Converts a [ReactionTypeCustomEmoji] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ReactionTypeCustomEmojiToJson(this);
}
