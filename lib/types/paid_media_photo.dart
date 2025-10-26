part of '../telegram_api.dart';

/// The paid media is a photo.
@JsonSerializable()
class PaidMediaPhoto extends PaidMedia {
  /// Type of the paid media, always "photo"
  final String type;

  /// The photo
  final List<PhotoSize> photo;

  /// Constructs a [PaidMediaPhoto] instance.
  const PaidMediaPhoto({required this.photo}) : type = 'photo';

  /// Creates a [PaidMediaPhoto] instance from a JSON map.
  factory PaidMediaPhoto.fromJson(Map<String, dynamic> json) => _$PaidMediaPhotoFromJson(json);

  /// Converts a [PaidMediaPhoto] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PaidMediaPhotoToJson(this);
}
