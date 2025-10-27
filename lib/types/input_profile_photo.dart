part of '../telegram_api.dart';

/// This object describes a profile photo to set. Currently, it can be one of - InputProfilePhotoStatic - InputProfilePhotoAnimated
abstract class InputProfilePhoto {
  /// Constructs a [InputProfilePhoto] instance.
  const InputProfilePhoto();

  /// Creates a [InputProfilePhoto] instance from a JSON map.
  factory InputProfilePhoto.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'static':
        return InputProfilePhotoStatic.fromJson(json);
      case 'animated':
        return InputProfilePhotoAnimated.fromJson(json);
      default:
        throw ArgumentError('Unknown InputProfilePhoto type: ${json["type"]}');
    }
  }

  /// Converts a [InputProfilePhoto] instance to a JSON map.
  Map<String, dynamic> toJson();
}
