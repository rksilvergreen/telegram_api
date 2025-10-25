part of '../telegram_api.dart';

/// Describes a task to add to a checklist.
@JsonSerializable()
class InputChecklistTask {
  /// Unique identifier of the task; must be positive and unique among all task identifiers currently present in the checklist
  final int id;

  /// Text of the task; 1-100 characters after entities parsing
  final String text;

  /// Optional. Mode for parsing entities in the text. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the text, which can be specified instead of parse_mode. Currently, only bold, italic, underline, strikethrough, spoiler, and custom_emoji entities are allowed.
  @JsonKey(name: 'text_entities')
  final List<MessageEntity>? textEntities;

  /// Constructs a [InputChecklistTask] instance.
  const InputChecklistTask({required this.id, required this.text, this.parseMode, this.textEntities});

  /// Creates a [InputChecklistTask] instance from a JSON map.
  factory InputChecklistTask.fromJson(Map<String, dynamic> json) => _$InputChecklistTaskFromJson(json);

  /// Converts a [InputChecklistTask] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputChecklistTaskToJson(this);
}
