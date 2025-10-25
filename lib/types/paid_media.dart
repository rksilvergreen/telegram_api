part of '../telegram_api.dart';

/// This object describes paid media. Currently, it can be one of - PaidMediaPreview - PaidMediaPhoto - PaidMediaVideo
@JsonSerializable()
class PaidMedia {
  /// Constructs a [PaidMedia] instance.
  const PaidMedia();

  /// Creates a [PaidMedia] instance from a JSON map.
  factory PaidMedia.fromJson(Map<String, dynamic> json) => _$PaidMediaFromJson(json);

  /// Converts a [PaidMedia] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PaidMediaToJson(this);
}
