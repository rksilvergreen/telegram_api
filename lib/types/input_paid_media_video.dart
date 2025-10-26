part of '../telegram_api.dart';

/// The paid media to send is a video.
@JsonSerializable()
class InputPaidMediaVideo extends InputPaidMedia {
  /// Type of the media, must be video
  final String type;

  /// File to send. Pass a file_id to send a file that exists on the Telegram servers (recommended), pass an HTTP URL for Telegram to get a file from the Internet, or pass "attach://<file_attach_name>" to upload a new one using multipart/form-data under <file_attach_name> name. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String media;

  /// Optional. Thumbnail of the file sent; can be ignored if thumbnail generation for the file is supported server-side. The thumbnail should be in JPEG format and less than 200 kB in size. A thumbnail's width and height should not exceed 320. Ignored if the file is not uploaded using multipart/form-data. Thumbnails can't be reused and can be only uploaded as a new file, so you can pass "attach://<file_attach_name>" if the thumbnail was uploaded using multipart/form-data under <file_attach_name>. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String? thumbnail;

  /// Optional. Cover for the video in the message. Pass a file_id to send a file that exists on the Telegram servers (recommended), pass an HTTP URL for Telegram to get a file from the Internet, or pass "attach://<file_attach_name>" to upload a new one using multipart/form-data under <file_attach_name> name. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String? cover;

  /// Optional. Start timestamp for the video in the message
  @JsonKey(name: 'start_timestamp')
  final int? startTimestamp;

  /// Optional. Video width
  final int? width;

  /// Optional. Video height
  final int? height;

  /// Optional. Video duration in seconds
  final int? duration;

  /// Optional. Pass True if the uploaded video is suitable for streaming
  @JsonKey(name: 'supports_streaming')
  final bool? supportsStreaming;

  /// Constructs a [InputPaidMediaVideo] instance.
  const InputPaidMediaVideo({
    
    required this.media,
    this.thumbnail,
    this.cover,
    this.startTimestamp,
    this.width,
    this.height,
    this.duration,
    this.supportsStreaming,
  }) : type = 'T';

  /// Creates a [InputPaidMediaVideo] instance from a JSON map.
  factory InputPaidMediaVideo.fromJson(Map<String, dynamic> json) => _$InputPaidMediaVideoFromJson(json);

  /// Converts a [InputPaidMediaVideo] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InputPaidMediaVideoToJson(this);
}
