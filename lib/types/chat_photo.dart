part of '../telegram_api.dart';

/// This object represents a chat photo.
@JsonSerializable()
class ChatPhoto {
  /// File identifier of small (160x160) chat photo. This file_id can be used only for photo download and only for as long as the photo is not changed.
  @JsonKey(name: 'small_file_id')
  final String smallFileId;

  /// Unique file identifier of small (160x160) chat photo, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'small_file_unique_id')
  final String smallFileUniqueId;

  /// File identifier of big (640x640) chat photo. This file_id can be used only for photo download and only for as long as the photo is not changed.
  @JsonKey(name: 'big_file_id')
  final String bigFileId;

  /// Unique file identifier of big (640x640) chat photo, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'big_file_unique_id')
  final String bigFileUniqueId;

  /// Constructs a [ChatPhoto] instance.
  const ChatPhoto({
    required this.smallFileId,
    required this.smallFileUniqueId,
    required this.bigFileId,
    required this.bigFileUniqueId,
  });

  /// Creates a [ChatPhoto] instance from a JSON map.
  factory ChatPhoto.fromJson(Map<String, dynamic> json) => _$ChatPhotoFromJson(json);

  /// Converts a [ChatPhoto] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatPhotoToJson(this);
}
