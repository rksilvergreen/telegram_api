part of '../telegram_api.dart';

/// The paid media to send is a photo.
@JsonSerializable()
class InputPaidMediaPhoto extends InputPaidMedia {
  /// Type of the media, must be photo
  final String type;

  /// File to send. Pass a file_id to send a file that exists on the Telegram servers (recommended), pass an HTTP URL for Telegram to get a file from the Internet, or pass "attach://<file_attach_name>" to upload a new one using multipart/form-data under <file_attach_name> name. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String media;

  /// Constructs a [InputPaidMediaPhoto] instance.
  const InputPaidMediaPhoto({ required this.media}) : type = 'T';

  /// Creates a [InputPaidMediaPhoto] instance from a JSON map.
  factory InputPaidMediaPhoto.fromJson(Map<String, dynamic> json) => _$InputPaidMediaPhotoFromJson(json);

  /// Converts a [InputPaidMediaPhoto] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InputPaidMediaPhotoToJson(this);
}
