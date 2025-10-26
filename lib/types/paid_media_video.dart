part of '../telegram_api.dart';

/// The paid media is a video.
@JsonSerializable()
class PaidMediaVideo extends PaidMedia {
  /// Type of the paid media, always "video"
  final String type;

  /// The video
  final Video video;

  /// Constructs a [PaidMediaVideo] instance.
  const PaidMediaVideo({required this.video}) : type = 'video';

  /// Creates a [PaidMediaVideo] instance from a JSON map.
  factory PaidMediaVideo.fromJson(Map<String, dynamic> json) => _$PaidMediaVideoFromJson(json);

  /// Converts a [PaidMediaVideo] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PaidMediaVideoToJson(this);
}
