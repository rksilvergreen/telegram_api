part of '../telegram_api.dart';

/// Deletes a story previously posted by the bot on behalf of a managed business account. Requires the can_manage_stories business bot right. Returns True on success.
@JsonSerializable()
class DeleteStory {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Unique identifier of the story to delete
  @JsonKey(name: 'story_id')
  final int storyId;

  /// Constructs a [DeleteStory] instance.
  const DeleteStory({required this.businessConnectionId, required this.storyId});

  /// Creates a [DeleteStory] instance from a JSON map.
  factory DeleteStory.fromJson(Map<String, dynamic> json) => _$DeleteStoryFromJson(json);

  /// Converts a [DeleteStory] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteStoryToJson(this);
}
