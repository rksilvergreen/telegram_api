part of '../telegram_api.dart';

/// Use this method to change the chosen reactions on a message. Service messages of some types can't be reacted to. Automatically forwarded messages from a channel to its discussion group have the same available reactions as messages in the channel. Bots can't use paid reactions. Returns True on success.
@JsonSerializable()
class SetMessageReaction {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Identifier of the target message. If the message belongs to a media group, the reaction is set to the first non-deleted message in the group instead.
  @JsonKey(name: 'message_id')
  final int messageId;

  /// A JSON-serialized list of reaction types to set on the message. Currently, as non-premium users, bots can set up to one reaction per message. A custom emoji reaction can be used if it is either already present on the message or explicitly allowed by chat administrators. Paid reactions can't be used by bots.
  final List<ReactionType>? reaction;

  /// Pass True to set the reaction with a big animation
  @JsonKey(name: 'is_big')
  final bool? isBig;

  /// Constructs a [SetMessageReaction] instance.
  const SetMessageReaction({required this.chatId, required this.messageId, this.reaction, this.isBig});

  /// Creates a [SetMessageReaction] instance from a JSON map.
  factory SetMessageReaction.fromJson(Map<String, dynamic> json) => _$SetMessageReactionFromJson(json);

  /// Converts a [SetMessageReaction] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetMessageReactionToJson(this);
}
