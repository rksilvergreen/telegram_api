part of '../telegram_api.dart';

/// Describes a photo to post as a story.
@JsonSerializable()
class InputStoryContentPhoto extends InputStoryContent {
  /// Type of the content, must be photo
  final String type;

  /// The photo to post as a story. The photo must be of the size 1080x1920 and must not exceed 10 MB. The photo can't be reused and can only be uploaded as a new file, so you can pass "attach://<file_attach_name>" if the photo was uploaded using multipart/form-data under <file_attach_name>. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String photo;

  /// Constructs a [InputStoryContentPhoto] instance.
  const InputStoryContentPhoto({ required this.photo}) : type = 'T';

  /// Creates a [InputStoryContentPhoto] instance from a JSON map.
  factory InputStoryContentPhoto.fromJson(Map<String, dynamic> json) => _$InputStoryContentPhotoFromJson(json);

  /// Converts a [InputStoryContentPhoto] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InputStoryContentPhotoToJson(this);
}
