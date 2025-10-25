part of '../telegram_api.dart';

/// This object contains information about one member of a chat. Currently, the following 6 types of chat members are supported: - ChatMemberOwner - ChatMemberAdministrator - ChatMemberMember - ChatMemberRestricted - ChatMemberLeft - ChatMemberBanned
@JsonSerializable()
class ChatMember {
  /// Constructs a [ChatMember] instance.
  const ChatMember();

  /// Creates a [ChatMember] instance from a JSON map.
  factory ChatMember.fromJson(Map<String, dynamic> json) => _$ChatMemberFromJson(json);

  /// Converts a [ChatMember] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatMemberToJson(this);
}
