part of '../telegram_api.dart';

/// This object contains information about a paid media purchase.
@JsonSerializable()
class PaidMediaPurchased {
  /// User who purchased the media
  final User from;

  /// Bot-specified paid media payload
  @JsonKey(name: 'paid_media_payload')
  final String paidMediaPayload;

  /// Constructs a [PaidMediaPurchased] instance.
  const PaidMediaPurchased({required this.from, required this.paidMediaPayload});

  /// Creates a [PaidMediaPurchased] instance from a JSON map.
  factory PaidMediaPurchased.fromJson(Map<String, dynamic> json) => _$PaidMediaPurchasedFromJson(json);

  /// Converts a [PaidMediaPurchased] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PaidMediaPurchasedToJson(this);
}
