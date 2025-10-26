part of '../telegram_api.dart';

/// Posts a story on behalf of a managed business account. Requires the can_manage_stories business bot right. Returns Story on success.
@JsonSerializable()
class PostStory {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Content of the story
  @InputStoryContentConverter()
  final InputStoryContent content;

  /// Period after which the story is moved to the archive, in seconds; must be one of 6 * 3600, 12 * 3600, 86400, or 2 * 86400
  @JsonKey(name: 'active_period')
  final int activePeriod;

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

  /// Pass True to keep the story accessible after it expires
  @JsonKey(name: 'post_to_chat_page')
  final bool? postToChatPage;

  /// Pass True if the content of the story must be protected from forwarding and screenshotting
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Constructs a [PostStory] instance.
  const PostStory({
    required this.businessConnectionId,
    required this.content,
    required this.activePeriod,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.areas,
    this.postToChatPage,
    this.protectContent,
  });

  /// Creates a [PostStory] instance from a JSON map.
  factory PostStory.fromJson(Map<String, dynamic> json) => _$PostStoryFromJson(json);

  /// Converts a [PostStory] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PostStoryToJson(this);
}
