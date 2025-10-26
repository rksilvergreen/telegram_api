part of '../telegram_api.dart';

/// A static profile photo in the .JPG format.
@JsonSerializable()
class InputProfilePhotoStatic extends InputProfilePhoto {
  /// Type of the profile photo, must be static
  final String type;

  /// The static profile photo. Profile photos can't be reused and can only be uploaded as a new file, so you can pass "attach://<file_attach_name>" if the photo was uploaded using multipart/form-data under <file_attach_name>. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String photo;

  /// Constructs a [InputProfilePhotoStatic] instance.
  const InputProfilePhotoStatic({ required this.photo}) : type = 'T';

  /// Creates a [InputProfilePhotoStatic] instance from a JSON map.
  factory InputProfilePhotoStatic.fromJson(Map<String, dynamic> json) => _$InputProfilePhotoStaticFromJson(json);

  /// Converts a [InputProfilePhotoStatic] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InputProfilePhotoStaticToJson(this);
}
