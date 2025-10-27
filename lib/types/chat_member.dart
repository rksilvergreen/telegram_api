part of '../telegram_api.dart';

/// This object contains information about one member of a chat. Currently, the following 6 types of chat members are supported: - ChatMemberOwner - ChatMemberAdministrator - ChatMemberMember - ChatMemberRestricted - ChatMemberLeft - ChatMemberBanned
abstract class ChatMember {
  /// Constructs a [ChatMember] instance.
  const ChatMember();

  /// Creates a [ChatMember] instance from a JSON map.
  factory ChatMember.fromJson(Map<String, dynamic> json) {
    switch (json['status'] as String) {
      case 'creator':
        return ChatMemberOwner.fromJson(json);
      case 'administrator':
        return ChatMemberAdministrator.fromJson(json);
      case 'member':
        return ChatMemberMember.fromJson(json);
      case 'restricted':
        return ChatMemberRestricted.fromJson(json);
      case 'left':
        return ChatMemberLeft.fromJson(json);
      case 'kicked':
        return ChatMemberBanned.fromJson(json);
      default:
        throw ArgumentError('Unknown ChatMember status: ${json['status']}');
    }
  }

  /// Converts a [ChatMember] instance to a JSON map.
  Map<String, dynamic> toJson();
}
