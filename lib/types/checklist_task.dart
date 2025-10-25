part of '../telegram_api.dart';

/// Describes a task in a checklist.
@JsonSerializable()
class ChecklistTask {
  /// Unique identifier of the task
  final int id;

  /// Text of the task
  final String text;

  /// Optional. Special entities that appear in the task text
  @JsonKey(name: 'text_entities')
  final List<MessageEntity>? textEntities;

  /// Optional. User that completed the task; omitted if the task wasn't completed
  @JsonKey(name: 'completed_by_user')
  final User? completedByUser;

  /// Optional. Point in time (Unix timestamp) when the task was completed; 0 if the task wasn't completed
  @JsonKey(name: 'completion_date')
  final int? completionDate;

  /// Constructs a [ChecklistTask] instance.
  const ChecklistTask({
    required this.id,
    required this.text,
    this.textEntities,
    this.completedByUser,
    this.completionDate,
  });

  /// Creates a [ChecklistTask] instance from a JSON map.
  factory ChecklistTask.fromJson(Map<String, dynamic> json) => _$ChecklistTaskFromJson(json);

  /// Converts a [ChecklistTask] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChecklistTaskToJson(this);
}
