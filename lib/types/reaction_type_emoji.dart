part of '../telegram_api.dart';

/// The reaction is based on an emoji.
@JsonSerializable()
class ReactionTypeEmoji {
  /// Type of the reaction, always "emoji"
  final String type;

  /// Reaction emoji. Currently, it can be one of "❤", "👍", "👎", "🔥", "🥰", "👏", "😁", "🤔", "🤯", "😱", "🤬", "😢", "🎉", "🤩", "🤮", "💩", "🙏", "👌", "🕊", "🤡", "🥱", "🥴", "😍", "🐳", "❤‍🔥", "🌚", "🌭", "💯", "🤣", "⚡", "🍌", "🏆", "💔", "🤨", "😐", "🍓", "🍾", "💋", "🖕", "😈", "😴", "😭", "🤓", "👻", "👨‍💻", "👀", "🎃", "🙈", "😇", "😨", "🤝", "✍", "🤗", "🫡", "🎅", "🎄", "☃", "💅", "🤪", "🗿", "🆒", "💘", "🙉", "🦄", "😘", "💊", "🙊", "😎", "👾", "🤷‍♂", "🤷", "🤷‍♀", "😡"
  final String emoji;

  /// Constructs a [ReactionTypeEmoji] instance.
  const ReactionTypeEmoji({required this.type, required this.emoji});

  /// Creates a [ReactionTypeEmoji] instance from a JSON map.
  factory ReactionTypeEmoji.fromJson(Map<String, dynamic> json) => _$ReactionTypeEmojiFromJson(json);

  /// Converts a [ReactionTypeEmoji] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ReactionTypeEmojiToJson(this);
}
