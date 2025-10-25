part of '../telegram_api.dart';

/// This object represents a story.
@JsonSerializable()
class Story {
  /// Chat that posted the story
  final Chat chat;

  /// Unique identifier for the story in the chat
  final int id;

  /// Constructs a [Story] instance.
  const Story({required this.chat, required this.id});

  /// Creates a [Story] instance from a JSON map.
  factory Story.fromJson(Map<String, dynamic> json) => _$StoryFromJson(json);

  /// Converts a [Story] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StoryToJson(this);
}
