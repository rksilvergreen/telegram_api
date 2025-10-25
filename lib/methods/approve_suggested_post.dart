part of '../telegram_api.dart';

/// Use this method to approve a suggested post in a direct messages chat. The bot must have the 'can_post_messages' administrator right in the corresponding channel chat. Returns True on success.
@JsonSerializable()
class ApproveSuggestedPost {
  /// Unique identifier for the target direct messages chat
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Identifier of a suggested post message to approve
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Point in time (Unix timestamp) when the post is expected to be published; omit if the date has already been specified when the suggested post was created. If specified, then the date must be not more than 2678400 seconds (30 days) in the future
  @JsonKey(name: 'send_date')
  final int? sendDate;

  /// Constructs a [ApproveSuggestedPost] instance.
  const ApproveSuggestedPost({required this.chatId, required this.messageId, this.sendDate});

  /// Creates a [ApproveSuggestedPost] instance from a JSON map.
  factory ApproveSuggestedPost.fromJson(Map<String, dynamic> json) => _$ApproveSuggestedPostFromJson(json);

  /// Converts a [ApproveSuggestedPost] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ApproveSuggestedPostToJson(this);
}
