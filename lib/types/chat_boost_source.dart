part of '../telegram_api.dart';

/// This object describes the source of a chat boost. It can be one of - ChatBoostSourcePremium - ChatBoostSourceGiftCode - ChatBoostSourceGiveaway
abstract class ChatBoostSource {
  /// Constructs a [ChatBoostSource] instance.
  const ChatBoostSource();

  /// Creates a [ChatBoostSource] instance from a JSON map.
  factory ChatBoostSource.fromJson(Map<String, dynamic> json) {
    switch (json['source'] as String) {
      case 'premium':
        return ChatBoostSourcePremium.fromJson(json);
      case 'gift_code':
        return ChatBoostSourceGiftCode.fromJson(json);
      case 'giveaway':
        return ChatBoostSourceGiveaway.fromJson(json);
      default:
        throw ArgumentError('Unknown ChatBoostSource source: ${json["source"]}');
    }
  }

  /// Converts a [ChatBoostSource] instance to a JSON map.
  Map<String, dynamic> toJson();
}
