part of '../telegram_api.dart';

/// The boost was obtained by subscribing to Telegram Premium or by gifting a Telegram Premium subscription to another user.
@JsonSerializable()
class ChatBoostSourcePremium {
  /// Source of the boost, always "premium"
  final String source;

  /// User that boosted the chat
  final User user;

  /// Constructs a [ChatBoostSourcePremium] instance.
  const ChatBoostSourcePremium({required this.source, required this.user});

  /// Creates a [ChatBoostSourcePremium] instance from a JSON map.
  factory ChatBoostSourcePremium.fromJson(Map<String, dynamic> json) => _$ChatBoostSourcePremiumFromJson(json);

  /// Converts a [ChatBoostSourcePremium] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatBoostSourcePremiumToJson(this);
}
