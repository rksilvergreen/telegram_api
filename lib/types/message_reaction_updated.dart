part of '../telegram_api.dart';

/// This object represents a change of a reaction on a message performed by a user.
@JsonSerializable()
class MessageReactionUpdated {
  /// The chat containing the message the user reacted to
  final Chat chat;

  /// Unique identifier of the message inside the chat
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Optional. The user that changed the reaction, if the user isn't anonymous
  final User? user;

  /// Optional. The chat on behalf of which the reaction was changed, if the user is anonymous
  @JsonKey(name: 'actor_chat')
  final Chat? actorChat;

  /// Date of the change in Unix time
  final int date;

  /// Previous list of reaction types that were set by the user
  @JsonKey(name: 'old_reaction')
  final List<ReactionType> oldReaction;

  /// New list of reaction types that have been set by the user
  @JsonKey(name: 'new_reaction')
  final List<ReactionType> newReaction;

  /// Constructs a [MessageReactionUpdated] instance.
  const MessageReactionUpdated({
    required this.chat,
    required this.messageId,
    required this.date,
    required this.oldReaction,
    required this.newReaction,
    this.user,
    this.actorChat,
  });

  /// Creates a [MessageReactionUpdated] instance from a JSON map.
  factory MessageReactionUpdated.fromJson(Map<String, dynamic> json) => _$MessageReactionUpdatedFromJson(json);

  /// Converts a [MessageReactionUpdated] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MessageReactionUpdatedToJson(this);
}
