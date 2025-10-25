part of '../telegram_api.dart';

/// Describes a service message about a change in the price of direct messages sent to a channel chat.
@JsonSerializable()
class DirectMessagePriceChanged {
  /// True, if direct messages are enabled for the channel chat; false otherwise
  @JsonKey(name: 'are_direct_messages_enabled')
  final bool areDirectMessagesEnabled;

  /// Optional. The new number of Telegram Stars that must be paid by users for each direct message sent to the channel. Does not apply to users who have been exempted by administrators. Defaults to 0.
  @JsonKey(name: 'direct_message_star_count')
  final int? directMessageStarCount;

  /// Constructs a [DirectMessagePriceChanged] instance.
  const DirectMessagePriceChanged({required this.areDirectMessagesEnabled, this.directMessageStarCount});

  /// Creates a [DirectMessagePriceChanged] instance from a JSON map.
  factory DirectMessagePriceChanged.fromJson(Map<String, dynamic> json) => _$DirectMessagePriceChangedFromJson(json);

  /// Converts a [DirectMessagePriceChanged] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DirectMessagePriceChangedToJson(this);
}
