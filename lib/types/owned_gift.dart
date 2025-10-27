part of '../telegram_api.dart';

/// This object describes a gift received and owned by a user or a chat. Currently, it can be one of - OwnedGiftRegular - OwnedGiftUnique
abstract class OwnedGift {
  /// Constructs a [OwnedGift] instance.
  const OwnedGift();

  /// Creates a [OwnedGift] instance from a JSON map.
  factory OwnedGift.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'regular':
        return OwnedGiftRegular.fromJson(json);
      case 'unique':
        return OwnedGiftUnique.fromJson(json);
      default:
        throw ArgumentError('Unknown OwnedGift type: ${json['type']}');
    }
  }

  /// Converts a [OwnedGift] instance to a JSON map.
  Map<String, dynamic> toJson();
}
