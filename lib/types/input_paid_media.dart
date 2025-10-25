part of '../telegram_api.dart';

/// This object describes the paid media to be sent. Currently, it can be one of - InputPaidMediaPhoto - InputPaidMediaVideo
@JsonSerializable()
class InputPaidMedia {
  /// Constructs a [InputPaidMedia] instance.
  const InputPaidMedia();

  /// Creates a [InputPaidMedia] instance from a JSON map.
  factory InputPaidMedia.fromJson(Map<String, dynamic> json) => _$InputPaidMediaFromJson(json);

  /// Converts a [InputPaidMedia] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputPaidMediaToJson(this);
}
