part of '../telegram_api.dart';

/// Describes a checklist to create.
@JsonSerializable()
class InputChecklist {
  /// Title of the checklist; 1-255 characters after entities parsing
  final String title;

  /// Optional. Mode for parsing entities in the title. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the title, which can be specified instead of parse_mode. Currently, only bold, italic, underline, strikethrough, spoiler, and custom_emoji entities are allowed.
  @JsonKey(name: 'title_entities')
  final List<MessageEntity>? titleEntities;

  /// List of 1-30 tasks in the checklist
  final List<InputChecklistTask> tasks;

  /// Optional. Pass True if other users can add tasks to the checklist
  @JsonKey(name: 'others_can_add_tasks')
  final bool? othersCanAddTasks;

  /// Optional. Pass True if other users can mark tasks as done or not done in the checklist
  @JsonKey(name: 'others_can_mark_tasks_as_done')
  final bool? othersCanMarkTasksAsDone;

  /// Constructs a [InputChecklist] instance.
  const InputChecklist({
    required this.title,
    required this.tasks,
    this.parseMode,
    this.titleEntities,
    this.othersCanAddTasks,
    this.othersCanMarkTasksAsDone,
  });

  /// Creates a [InputChecklist] instance from a JSON map.
  factory InputChecklist.fromJson(Map<String, dynamic> json) => _$InputChecklistFromJson(json);

  /// Converts a [InputChecklist] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputChecklistToJson(this);
}
