part of '../telegram_api.dart';

/// Describes a service message about checklist tasks marked as done or not done.
@JsonSerializable()
class ChecklistTasksDone {
  /// Optional. Message containing the checklist whose tasks were marked as done or not done. Note that the Message object in this field will not contain the reply_to_message field even if it itself is a reply.
  @JsonKey(name: 'checklist_message')
  final Message? checklistMessage;

  /// Optional. Identifiers of the tasks that were marked as done
  @JsonKey(name: 'marked_as_done_task_ids')
  final List<int>? markedAsDoneTaskIds;

  /// Optional. Identifiers of the tasks that were marked as not done
  @JsonKey(name: 'marked_as_not_done_task_ids')
  final List<int>? markedAsNotDoneTaskIds;

  /// Constructs a [ChecklistTasksDone] instance.
  const ChecklistTasksDone({this.checklistMessage, this.markedAsDoneTaskIds, this.markedAsNotDoneTaskIds});

  /// Creates a [ChecklistTasksDone] instance from a JSON map.
  factory ChecklistTasksDone.fromJson(Map<String, dynamic> json) => _$ChecklistTasksDoneFromJson(json);

  /// Converts a [ChecklistTasksDone] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChecklistTasksDoneToJson(this);
}
