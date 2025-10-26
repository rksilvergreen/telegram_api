part of '../telegram_api.dart';

/// Describes a story area pointing to a unique gift. Currently, a story can have at most 1 unique gift area.
@JsonSerializable()
class StoryAreaTypeUniqueGift extends StoryAreaType {
  /// Type of the area, always "unique_gift"
  final String type;

  /// Unique name of the gift
  final String name;

  /// Constructs a [StoryAreaTypeUniqueGift] instance.
  const StoryAreaTypeUniqueGift({ required this.name}) : type = 'unique_gift';

  /// Creates a [StoryAreaTypeUniqueGift] instance from a JSON map.
  factory StoryAreaTypeUniqueGift.fromJson(Map<String, dynamic> json) => _$StoryAreaTypeUniqueGiftFromJson(json);

  /// Converts a [StoryAreaTypeUniqueGift] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$StoryAreaTypeUniqueGiftToJson(this);
}
