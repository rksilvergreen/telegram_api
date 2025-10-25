part of '../telegram_api.dart';

/// Use this method to get the number of members in a chat. Returns Int on success.
@JsonSerializable()
class GetChatMemberCount {
  /// Unique identifier for the target chat or username of the target supergroup or channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [GetChatMemberCount] instance.
  const GetChatMemberCount({required this.chatId});

  /// Creates a [GetChatMemberCount] instance from a JSON map.
  factory GetChatMemberCount.fromJson(Map<String, dynamic> json) => _$GetChatMemberCountFromJson(json);

  /// Converts a [GetChatMemberCount] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetChatMemberCountToJson(this);
}
