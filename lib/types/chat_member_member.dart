part of '../telegram_api.dart';

/// Represents a chat member that has no additional privileges or restrictions.
@JsonSerializable()
class ChatMemberMember extends ChatMember {
  /// The member's status in the chat, always "member"
  final String status;

  /// Information about the user
  final User user;

  /// Optional. Date when the user's subscription will expire; Unix time
  @JsonKey(name: 'until_date')
  final int? untilDate;

  /// Constructs a [ChatMemberMember] instance.
  const ChatMemberMember({ required this.user, this.untilDate}) : status = 'member';

  /// Creates a [ChatMemberMember] instance from a JSON map.
  factory ChatMemberMember.fromJson(Map<String, dynamic> json) => _$ChatMemberMemberFromJson(json);

  /// Converts a [ChatMemberMember] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ChatMemberMemberToJson(this);
}
