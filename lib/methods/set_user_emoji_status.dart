part of '../telegram_api.dart';

/// Changes the emoji status for a given user that previously allowed the bot to manage their emoji status via the Mini App method requestEmojiStatusAccess. Returns True on success.
@JsonSerializable()
class SetUserEmojiStatus {
  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Custom emoji identifier of the emoji status to set. Pass an empty string to remove the status.
  @JsonKey(name: 'emoji_status_custom_emoji_id')
  final String? emojiStatusCustomEmojiId;

  /// Expiration date of the emoji status, if any
  @JsonKey(name: 'emoji_status_expiration_date')
  final int? emojiStatusExpirationDate;

  /// Constructs a [SetUserEmojiStatus] instance.
  const SetUserEmojiStatus({required this.userId, this.emojiStatusCustomEmojiId, this.emojiStatusExpirationDate});

  /// Creates a [SetUserEmojiStatus] instance from a JSON map.
  factory SetUserEmojiStatus.fromJson(Map<String, dynamic> json) => _$SetUserEmojiStatusFromJson(json);

  /// Converts a [SetUserEmojiStatus] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetUserEmojiStatusToJson(this);
}
