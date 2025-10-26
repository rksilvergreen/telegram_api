part of '../telegram_api.dart';

/// Describes the paid media added to a message.
@JsonSerializable()
class PaidMediaInfo {
  /// The number of Telegram Stars that must be paid to buy access to the media
  @JsonKey(name: 'star_count')
  final int starCount;

  /// Information about the paid media
  @JsonKey(name: 'paid_media')
  final List<PaidMedia> paidMedia;

  /// Constructs a [PaidMediaInfo] instance.
  const PaidMediaInfo({required this.starCount, required this.paidMedia});

  /// Creates a [PaidMediaInfo] instance from a JSON map.
  factory PaidMediaInfo.fromJson(Map<String, dynamic> json) => _$PaidMediaInfoFromJson(json);

  /// Converts a [PaidMediaInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PaidMediaInfoToJson(this);
}
