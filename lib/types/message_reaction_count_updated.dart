part of '../telegram_api.dart';

/// This object represents reaction changes on a message with anonymous reactions.
@JsonSerializable()
class MessageReactionCountUpdated {
  /// The chat containing the message
  final Chat chat;

  /// Unique message identifier inside the chat
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Date of the change in Unix time
  final int date;

  /// List of reactions that are present on the message
  final List<ReactionCount> reactions;

  /// Constructs a [MessageReactionCountUpdated] instance.
  const MessageReactionCountUpdated({
    required this.chat,
    required this.messageId,
    required this.date,
    required this.reactions,
  });

  /// Creates a [MessageReactionCountUpdated] instance from a JSON map.
  factory MessageReactionCountUpdated.fromJson(Map<String, dynamic> json) =>
      _$MessageReactionCountUpdatedFromJson(json);

  /// Converts a [MessageReactionCountUpdated] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MessageReactionCountUpdatedToJson(this);
}
