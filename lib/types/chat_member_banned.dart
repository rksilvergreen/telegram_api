part of '../telegram_api.dart';

/// Represents a chat member that was banned in the chat and can't return to the chat or view chat messages.
@JsonSerializable()
class ChatMemberBanned extends ChatMember {
  /// The member's status in the chat, always "kicked"
  final String status;

  /// Information about the user
  final User user;

  /// Date when restrictions will be lifted for this user; Unix time. If 0, then the user is banned forever
  @JsonKey(name: 'until_date')
  final int untilDate;

  /// Constructs a [ChatMemberBanned] instance.
  const ChatMemberBanned({ required this.user, required this.untilDate}) : status = 'kicked';

  /// Creates a [ChatMemberBanned] instance from a JSON map.
  factory ChatMemberBanned.fromJson(Map<String, dynamic> json) => _$ChatMemberBannedFromJson(json);

  /// Converts a [ChatMemberBanned] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ChatMemberBannedToJson(this);
}
