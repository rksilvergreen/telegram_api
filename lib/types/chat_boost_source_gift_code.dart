part of '../telegram_api.dart';

/// The boost was obtained by the creation of Telegram Premium gift codes to boost a chat. Each such code boosts the chat 4 times for the duration of the corresponding Telegram Premium subscription.
@JsonSerializable()
class ChatBoostSourceGiftCode extends ChatBoostSource {
  /// Source of the boost, always "gift_code"
  final String source;

  /// User for which the gift code was created
  final User user;

  /// Constructs a [ChatBoostSourceGiftCode] instance.
  const ChatBoostSourceGiftCode({ required this.user}) : source = 'gift_code';

  /// Creates a [ChatBoostSourceGiftCode] instance from a JSON map.
  factory ChatBoostSourceGiftCode.fromJson(Map<String, dynamic> json) => _$ChatBoostSourceGiftCodeFromJson(json);

  /// Converts a [ChatBoostSourceGiftCode] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ChatBoostSourceGiftCodeToJson(this);
}
