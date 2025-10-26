part of '../telegram_api.dart';

/// Represents a chat member that isn't currently a member of the chat, but may join it themselves.
@JsonSerializable()
class ChatMemberLeft extends ChatMember {
  /// The member's status in the chat, always "left"
  final String status;

  /// Information about the user
  final User user;

  /// Constructs a [ChatMemberLeft] instance.
  const ChatMemberLeft({ required this.user}) : status = 'left';

  /// Creates a [ChatMemberLeft] instance from a JSON map.
  factory ChatMemberLeft.fromJson(Map<String, dynamic> json) => _$ChatMemberLeftFromJson(json);

  /// Converts a [ChatMemberLeft] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ChatMemberLeftToJson(this);
}
