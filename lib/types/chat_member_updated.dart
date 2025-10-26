part of '../telegram_api.dart';

/// This object represents changes in the status of a chat member.
@JsonSerializable()
class ChatMemberUpdated {
  /// Chat the user belongs to
  final Chat chat;

  /// Performer of the action, which resulted in the change
  final User from;

  /// Date the change was done in Unix time
  final int date;

  /// Previous information about the chat member
  @JsonKey(name: 'old_chat_member')
  final ChatMember oldChatMember;

  /// New information about the chat member
  @JsonKey(name: 'new_chat_member')
  final ChatMember newChatMember;

  /// Optional. Chat invite link, which was used by the user to join the chat; for joining by invite link events only.
  @JsonKey(name: 'invite_link')
  final ChatInviteLink? inviteLink;

  /// Optional. True, if the user joined the chat after sending a direct join request without using an invite link and being approved by an administrator
  @JsonKey(name: 'via_join_request')
  final bool? viaJoinRequest;

  /// Optional. True, if the user joined the chat via a chat folder invite link
  @JsonKey(name: 'via_chat_folder_invite_link')
  final bool? viaChatFolderInviteLink;

  /// Constructs a [ChatMemberUpdated] instance.
  const ChatMemberUpdated({
    required this.chat,
    required this.from,
    required this.date,
    required this.oldChatMember,
    required this.newChatMember,
    this.inviteLink,
    this.viaJoinRequest,
    this.viaChatFolderInviteLink,
  });

  /// Creates a [ChatMemberUpdated] instance from a JSON map.
  factory ChatMemberUpdated.fromJson(Map<String, dynamic> json) => _$ChatMemberUpdatedFromJson(json);

  /// Converts a [ChatMemberUpdated] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatMemberUpdatedToJson(this);
}
