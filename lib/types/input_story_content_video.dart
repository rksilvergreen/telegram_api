part of '../telegram_api.dart';

/// Describes a video to post as a story.
@JsonSerializable()
class InputStoryContentVideo extends InputStoryContent {
  /// Type of the content, must be video
  final String type;

  /// The video to post as a story. The video must be of the size 720x1280, streamable, encoded with H.265 codec, with key frames added each second in the MPEG4 format, and must not exceed 30 MB. The video can't be reused and can only be uploaded as a new file, so you can pass "attach://<file_attach_name>" if the video was uploaded using multipart/form-data under <file_attach_name>. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String video;

  /// Optional. Precise duration of the video in seconds; 0-60
  final double? duration;

  /// Optional. Timestamp in seconds of the frame that will be used as the static cover for the story. Defaults to 0.0.
  @JsonKey(name: 'cover_frame_timestamp')
  final double? coverFrameTimestamp;

  /// Optional. Pass True if the video has no sound
  @JsonKey(name: 'is_animation')
  final bool? isAnimation;

  /// Constructs a [InputStoryContentVideo] instance.
  const InputStoryContentVideo({
    
    required this.video,
    this.duration,
    this.coverFrameTimestamp,
    this.isAnimation,
  }) : type = 'T';

  /// Creates a [InputStoryContentVideo] instance from a JSON map.
  factory InputStoryContentVideo.fromJson(Map<String, dynamic> json) => _$InputStoryContentVideoFromJson(json);

  /// Converts a [InputStoryContentVideo] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InputStoryContentVideoToJson(this);
}
