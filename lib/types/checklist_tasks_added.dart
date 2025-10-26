part of '../telegram_api.dart';

/// Describes a service message about tasks added to a checklist.
@JsonSerializable()
class ChecklistTasksAdded {
  /// Optional. Message containing the checklist to which the tasks were added. Note that the Message object in this field will not contain the reply_to_message field even if it itself is a reply.
  @JsonKey(name: 'checklist_message')
  final Message? checklistMessage;

  /// List of tasks added to the checklist
  final List<ChecklistTask> tasks;

  /// Constructs a [ChecklistTasksAdded] instance.
  const ChecklistTasksAdded({required this.tasks, this.checklistMessage});

  /// Creates a [ChecklistTasksAdded] instance from a JSON map.
  factory ChecklistTasksAdded.fromJson(Map<String, dynamic> json) => _$ChecklistTasksAddedFromJson(json);

  /// Converts a [ChecklistTasksAdded] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChecklistTasksAddedToJson(this);
}
