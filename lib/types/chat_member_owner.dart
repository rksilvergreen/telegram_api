part of '../telegram_api.dart';

/// Represents a chat member that owns the chat and has all administrator privileges.
@JsonSerializable()
class ChatMemberOwner extends ChatMember {
  /// The member's status in the chat, always "creator"
  final String status;

  /// Information about the user
  final User user;

  /// True, if the user's presence in the chat is hidden
  @JsonKey(name: 'is_anonymous')
  final bool isAnonymous;

  /// Optional. Custom title for this user
  @JsonKey(name: 'custom_title')
  final String? customTitle;

  /// Constructs a [ChatMemberOwner] instance.
  const ChatMemberOwner({ required this.user, required this.isAnonymous, this.customTitle}) : status = 'creator';

  /// Creates a [ChatMemberOwner] instance from a JSON map.
  factory ChatMemberOwner.fromJson(Map<String, dynamic> json) => _$ChatMemberOwnerFromJson(json);

  /// Converts a [ChatMemberOwner] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ChatMemberOwnerToJson(this);
}
