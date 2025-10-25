part of '../telegram_api.dart';

/// Removes verification from a chat that is currently verified on behalf of the organization represented by the bot. Returns True on success.
@JsonSerializable()
class RemoveChatVerification {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [RemoveChatVerification] instance.
  const RemoveChatVerification({required this.chatId});

  /// Creates a [RemoveChatVerification] instance from a JSON map.
  factory RemoveChatVerification.fromJson(Map<String, dynamic> json) => _$RemoveChatVerificationFromJson(json);

  /// Converts a [RemoveChatVerification] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RemoveChatVerificationToJson(this);
}
