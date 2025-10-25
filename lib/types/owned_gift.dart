part of '../telegram_api.dart';

/// This object describes a gift received and owned by a user or a chat. Currently, it can be one of - OwnedGiftRegular - OwnedGiftUnique
@JsonSerializable()
class OwnedGift {
  /// Constructs a [OwnedGift] instance.
  const OwnedGift();

  /// Creates a [OwnedGift] instance from a JSON map.
  factory OwnedGift.fromJson(Map<String, dynamic> json) => _$OwnedGiftFromJson(json);

  /// Converts a [OwnedGift] instance to a JSON map.
  Map<String, dynamic> toJson() => _$OwnedGiftToJson(this);
}
