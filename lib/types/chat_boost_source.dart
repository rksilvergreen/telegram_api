part of '../telegram_api.dart';

/// This object describes the source of a chat boost. It can be one of - ChatBoostSourcePremium - ChatBoostSourceGiftCode - ChatBoostSourceGiveaway
@JsonSerializable()
class ChatBoostSource {
  /// Constructs a [ChatBoostSource] instance.
  const ChatBoostSource();

  /// Creates a [ChatBoostSource] instance from a JSON map.
  factory ChatBoostSource.fromJson(Map<String, dynamic> json) => _$ChatBoostSourceFromJson(json);

  /// Converts a [ChatBoostSource] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatBoostSourceToJson(this);
}
