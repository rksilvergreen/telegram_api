part of '../telegram_api.dart';

/// This object represents an animated emoji that displays a random value.
@JsonSerializable()
class Dice {
  /// Emoji on which the dice throw animation is based
  final String emoji;

  /// Value of the dice, 1-6 for "🎲", "🎯" and "🎳" base emoji, 1-5 for "🏀" and "⚽" base emoji, 1-64 for "🎰" base emoji
  final int value;

  /// Constructs a [Dice] instance.
  const Dice({required this.emoji, required this.value});

  /// Creates a [Dice] instance from a JSON map.
  factory Dice.fromJson(Map<String, dynamic> json) => _$DiceFromJson(json);

  /// Converts a [Dice] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DiceToJson(this);
}
