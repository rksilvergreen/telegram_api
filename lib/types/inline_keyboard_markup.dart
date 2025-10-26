part of '../telegram_api.dart';

/// This object represents an inline keyboard that appears right next to the message it belongs to.
@JsonSerializable()
class InlineKeyboardMarkup {
  /// Array of button rows, each represented by an Array of InlineKeyboardButton objects
  @JsonKey(name: 'inline_keyboard')
  final List<List<InlineKeyboardButton>> inlineKeyboard;

  /// Constructs a [InlineKeyboardMarkup] instance.
  const InlineKeyboardMarkup({required this.inlineKeyboard});

  /// Creates a [InlineKeyboardMarkup] instance from a JSON map.
  factory InlineKeyboardMarkup.fromJson(Map<String, dynamic> json) => _$InlineKeyboardMarkupFromJson(json);

  /// Converts a [InlineKeyboardMarkup] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InlineKeyboardMarkupToJson(this);
}
