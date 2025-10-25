part of '../telegram_api.dart';

/// This object describes a profile photo to set. Currently, it can be one of - InputProfilePhotoStatic - InputProfilePhotoAnimated
@JsonSerializable()
class InputProfilePhoto {
  /// Constructs a [InputProfilePhoto] instance.
  const InputProfilePhoto();

  /// Creates a [InputProfilePhoto] instance from a JSON map.
  factory InputProfilePhoto.fromJson(Map<String, dynamic> json) => _$InputProfilePhotoFromJson(json);

  /// Converts a [InputProfilePhoto] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputProfilePhotoToJson(this);
}
