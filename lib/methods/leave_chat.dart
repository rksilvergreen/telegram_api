part of '../telegram_api.dart';

/// Use this method for your bot to leave a group, supergroup or channel. Returns True on success.
@JsonSerializable()
class LeaveChat {
  /// Unique identifier for the target chat or username of the target supergroup or channel (in the format @channelusername). Channel direct messages chats aren't supported; leave the corresponding channel instead.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [LeaveChat] instance.
  const LeaveChat({required this.chatId});

  /// Creates a [LeaveChat] instance from a JSON map.
  factory LeaveChat.fromJson(Map<String, dynamic> json) => _$LeaveChatFromJson(json);

  /// Converts a [LeaveChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$LeaveChatToJson(this);
}
