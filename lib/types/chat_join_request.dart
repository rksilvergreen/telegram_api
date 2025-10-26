part of '../telegram_api.dart';

/// Represents a join request sent to a chat.
@JsonSerializable()
class ChatJoinRequest {
  /// Chat to which the request was sent
  final Chat chat;

  /// User that sent the join request
  final User from;

  /// Identifier of a private chat with the user who sent the join request. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a 64-bit integer or double-precision float type are safe for storing this identifier. The bot can use this identifier for 5 minutes to send messages until the join request is processed, assuming no other administrator contacted the user.
  @JsonKey(name: 'user_chat_id')
  final int userChatId;

  /// Date the request was sent in Unix time
  final int date;

  /// Optional. Bio of the user.
  final String? bio;

  /// Optional. Chat invite link that was used by the user to send the join request
  @JsonKey(name: 'invite_link')
  final ChatInviteLink? inviteLink;

  /// Constructs a [ChatJoinRequest] instance.
  const ChatJoinRequest({
    required this.chat,
    required this.from,
    required this.userChatId,
    required this.date,
    this.bio,
    this.inviteLink,
  });

  /// Creates a [ChatJoinRequest] instance from a JSON map.
  factory ChatJoinRequest.fromJson(Map<String, dynamic> json) => _$ChatJoinRequestFromJson(json);

  /// Converts a [ChatJoinRequest] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatJoinRequestToJson(this);
}
