part of '../telegram_api.dart';

/// Describes a story area containing weather information. Currently, a story can have up to 3 weather areas.
@JsonSerializable()
class StoryAreaTypeWeather extends StoryAreaType {
  /// Type of the area, always "weather"
  final String type;

  /// Temperature, in degree Celsius
  final double temperature;

  /// Emoji representing the weather
  final String emoji;

  /// A color of the area background in the ARGB format
  @JsonKey(name: 'background_color')
  final int backgroundColor;

  /// Constructs a [StoryAreaTypeWeather] instance.
  const StoryAreaTypeWeather({
    
    required this.temperature,
    required this.emoji,
    required this.backgroundColor,
  }) : type = 'weather';

  /// Creates a [StoryAreaTypeWeather] instance from a JSON map.
  factory StoryAreaTypeWeather.fromJson(Map<String, dynamic> json) => _$StoryAreaTypeWeatherFromJson(json);

  /// Converts a [StoryAreaTypeWeather] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$StoryAreaTypeWeatherToJson(this);
}
