part of '../telegram_api.dart';

/// An animated profile photo in the MPEG4 format.
@JsonSerializable()
class InputProfilePhotoAnimated extends InputProfilePhoto {
  /// Type of the profile photo, must be animated
  final String type;

  /// The animated profile photo. Profile photos can't be reused and can only be uploaded as a new file, so you can pass "attach://<file_attach_name>" if the photo was uploaded using multipart/form-data under <file_attach_name>. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String animation;

  /// Optional. Timestamp in seconds of the frame that will be used as the static profile photo. Defaults to 0.0.
  @JsonKey(name: 'main_frame_timestamp')
  final double? mainFrameTimestamp;

  /// Constructs a [InputProfilePhotoAnimated] instance.
  const InputProfilePhotoAnimated({ required this.animation, this.mainFrameTimestamp}) : type = 'T';

  /// Creates a [InputProfilePhotoAnimated] instance from a JSON map.
  factory InputProfilePhotoAnimated.fromJson(Map<String, dynamic> json) => _$InputProfilePhotoAnimatedFromJson(json);

  /// Converts a [InputProfilePhotoAnimated] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InputProfilePhotoAnimatedToJson(this);
}
