part of '../telegram_api.dart';

/// Edits a story previously posted by the bot on behalf of a managed business account. Requires the can_manage_stories business bot right. Returns Story on success.
@JsonSerializable()
class EditStory {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Unique identifier of the story to edit
  @JsonKey(name: 'story_id')
  final int storyId;

  /// Content of the story
  @InputStoryContentConverter()
  final InputStoryContent content;

  /// Caption of the story, 0-2048 characters after entities parsing
  final String? caption;

  /// Mode for parsing entities in the story caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// A JSON-serialized list of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// A JSON-serialized list of clickable areas to be shown on the story
  final List<StoryArea>? areas;

  /// Constructs a [EditStory] instance.
  const EditStory({
    required this.businessConnectionId,
    required this.storyId,
    required this.content,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.areas,
  });

  /// Creates a [EditStory] instance from a JSON map.
  factory EditStory.fromJson(Map<String, dynamic> json) => _$EditStoryFromJson(json);

  /// Converts a [EditStory] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditStoryToJson(this);
}
