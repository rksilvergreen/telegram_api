part of '../telegram_api.dart';

/// This object represents an answer of a user in a non-anonymous poll.
@JsonSerializable()
class PollAnswer {
  /// Unique poll identifier
  @JsonKey(name: 'poll_id')
  final String pollId;

  /// Optional. The chat that changed the answer to the poll, if the voter is anonymous
  @JsonKey(name: 'voter_chat')
  final Chat? voterChat;

  /// Optional. The user that changed the answer to the poll, if the voter isn't anonymous
  final User? user;

  /// 0-based identifiers of chosen answer options. May be empty if the vote was retracted.
  @JsonKey(name: 'option_ids')
  final List<int> optionIds;

  /// Constructs a [PollAnswer] instance.
  const PollAnswer({required this.pollId, required this.optionIds, this.voterChat, this.user});

  /// Creates a [PollAnswer] instance from a JSON map.
  factory PollAnswer.fromJson(Map<String, dynamic> json) => _$PollAnswerFromJson(json);

  /// Converts a [PollAnswer] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PollAnswerToJson(this);
}
