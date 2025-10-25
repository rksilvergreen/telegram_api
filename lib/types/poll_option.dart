part of '../telegram_api.dart';

/// This object contains information about one answer option in a poll.
@JsonSerializable()
class PollOption {
  /// Option text, 1-100 characters
  final String text;

  /// Optional. Special entities that appear in the option text. Currently, only custom emoji entities are allowed in poll option texts
  @JsonKey(name: 'text_entities')
  final List<MessageEntity>? textEntities;

  /// Number of users that voted for this option
  @JsonKey(name: 'voter_count')
  final int voterCount;

  /// Constructs a [PollOption] instance.
  const PollOption({required this.text, required this.voterCount, this.textEntities});

  /// Creates a [PollOption] instance from a JSON map.
  factory PollOption.fromJson(Map<String, dynamic> json) => _$PollOptionFromJson(json);

  /// Converts a [PollOption] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PollOptionToJson(this);
}
