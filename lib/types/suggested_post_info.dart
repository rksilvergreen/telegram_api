part of '../telegram_api.dart';

/// Contains information about a suggested post.
@JsonSerializable()
class SuggestedPostInfo {
  /// State of the suggested post. Currently, it can be one of "pending", "approved", "declined".
  final String state;

  /// Optional. Proposed price of the post. If the field is omitted, then the post is unpaid.
  final SuggestedPostPrice? price;

  /// Optional. Proposed send date of the post. If the field is omitted, then the post can be published at any time within 30 days at the sole discretion of the user or administrator who approves it.
  @JsonKey(name: 'send_date')
  final int? sendDate;

  /// Constructs a [SuggestedPostInfo] instance.
  const SuggestedPostInfo({required this.state, this.price, this.sendDate});

  /// Creates a [SuggestedPostInfo] instance from a JSON map.
  factory SuggestedPostInfo.fromJson(Map<String, dynamic> json) => _$SuggestedPostInfoFromJson(json);

  /// Converts a [SuggestedPostInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SuggestedPostInfoToJson(this);
}
