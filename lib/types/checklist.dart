part of '../telegram_api.dart';

/// Describes a checklist.
@JsonSerializable()
class Checklist {
  /// Title of the checklist
  final String title;

  /// Optional. Special entities that appear in the checklist title
  @JsonKey(name: 'title_entities')
  final List<MessageEntity>? titleEntities;

  /// List of tasks in the checklist
  final List<ChecklistTask> tasks;

  /// Optional. True, if users other than the creator of the list can add tasks to the list
  @JsonKey(name: 'others_can_add_tasks')
  final bool? othersCanAddTasks;

  /// Optional. True, if users other than the creator of the list can mark tasks as done or not done
  @JsonKey(name: 'others_can_mark_tasks_as_done')
  final bool? othersCanMarkTasksAsDone;

  /// Constructs a [Checklist] instance.
  const Checklist({
    required this.title,
    required this.tasks,
    this.titleEntities,
    this.othersCanAddTasks,
    this.othersCanMarkTasksAsDone,
  });

  /// Creates a [Checklist] instance from a JSON map.
  factory Checklist.fromJson(Map<String, dynamic> json) => _$ChecklistFromJson(json);

  /// Converts a [Checklist] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChecklistToJson(this);
}
