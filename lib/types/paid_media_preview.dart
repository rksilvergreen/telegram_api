part of '../telegram_api.dart';

/// The paid media isn't available before the payment.
@JsonSerializable()
class PaidMediaPreview {
  /// Type of the paid media, always "preview"
  final String type;

  /// Optional. Media width as defined by the sender
  final int? width;

  /// Optional. Media height as defined by the sender
  final int? height;

  /// Optional. Duration of the media in seconds as defined by the sender
  final int? duration;

  /// Constructs a [PaidMediaPreview] instance.
  const PaidMediaPreview({required this.type, this.width, this.height, this.duration});

  /// Creates a [PaidMediaPreview] instance from a JSON map.
  factory PaidMediaPreview.fromJson(Map<String, dynamic> json) => _$PaidMediaPreviewFromJson(json);

  /// Converts a [PaidMediaPreview] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PaidMediaPreviewToJson(this);
}
