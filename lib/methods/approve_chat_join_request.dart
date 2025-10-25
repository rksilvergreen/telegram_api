part of '../telegram_api.dart';

/// Use this method to approve a chat join request. The bot must be an administrator in the chat for this to work and must have the can_invite_users administrator right. Returns True on success.
@JsonSerializable()
class ApproveChatJoinRequest {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Constructs a [ApproveChatJoinRequest] instance.
  const ApproveChatJoinRequest({required this.chatId, required this.userId});

  /// Creates a [ApproveChatJoinRequest] instance from a JSON map.
  factory ApproveChatJoinRequest.fromJson(Map<String, dynamic> json) => _$ApproveChatJoinRequestFromJson(json);

  /// Converts a [ApproveChatJoinRequest] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ApproveChatJoinRequestToJson(this);
}
