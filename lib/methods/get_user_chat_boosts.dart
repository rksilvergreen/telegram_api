part of '../telegram_api.dart';

/// Use this method to get the list of boosts added to a chat by a user. Requires administrator rights in the chat. Returns a UserChatBoosts object.
@JsonSerializable()
class GetUserChatBoosts {
  /// Unique identifier for the chat or username of the channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Constructs a [GetUserChatBoosts] instance.
  const GetUserChatBoosts({required this.chatId, required this.userId});

  /// Creates a [GetUserChatBoosts] instance from a JSON map.
  factory GetUserChatBoosts.fromJson(Map<String, dynamic> json) => _$GetUserChatBoostsFromJson(json);

  /// Converts a [GetUserChatBoosts] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetUserChatBoostsToJson(this);
}
