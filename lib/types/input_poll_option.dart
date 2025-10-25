part of '../telegram_api.dart';

/// This object contains information about one answer option in a poll to be sent.
@JsonSerializable()
class InputPollOption {
  /// Option text, 1-100 characters
  final String text;

  /// Optional. Mode for parsing entities in the text. See formatting options for more details. Currently, only custom emoji entities are allowed
  @JsonKey(name: 'text_parse_mode')
  final String? textParseMode;

  /// Optional. A JSON-serialized list of special entities that appear in the poll option text. It can be specified instead of text_parse_mode
  @JsonKey(name: 'text_entities')
  final List<MessageEntity>? textEntities;

  /// Constructs a [InputPollOption] instance.
  const InputPollOption({required this.text, this.textParseMode, this.textEntities});

  /// Creates a [InputPollOption] instance from a JSON map.
  factory InputPollOption.fromJson(Map<String, dynamic> json) => _$InputPollOptionFromJson(json);

  /// Converts a [InputPollOption] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputPollOptionToJson(this);
}
