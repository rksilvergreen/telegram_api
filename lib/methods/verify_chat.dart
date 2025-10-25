part of '../telegram_api.dart';

/// Verifies a chat on behalf of the organization which is represented by the bot. Returns True on success.
@JsonSerializable()
class VerifyChat {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername). Channel direct messages chats can't be verified.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Custom description for the verification; 0-70 characters. Must be empty if the organization isn't allowed to provide a custom verification description.
  @JsonKey(name: 'custom_description')
  final String? customDescription;

  /// Constructs a [VerifyChat] instance.
  const VerifyChat({required this.chatId, this.customDescription});

  /// Creates a [VerifyChat] instance from a JSON map.
  factory VerifyChat.fromJson(Map<String, dynamic> json) => _$VerifyChatFromJson(json);

  /// Converts a [VerifyChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VerifyChatToJson(this);
}
