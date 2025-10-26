part of '../telegram_api.dart';

/// Contains parameters of a post that is being suggested by the bot.
@JsonSerializable()
class SuggestedPostParameters {
  /// Optional. Proposed price for the post. If the field is omitted, then the post is unpaid.
  final SuggestedPostPrice? price;

  /// Optional. Proposed send date of the post. If specified, then the date must be between 300 second and 2678400 seconds (30 days) in the future. If the field is omitted, then the post can be published at any time within 30 days at the sole discretion of the user who approves it.
  @JsonKey(name: 'send_date')
  final int? sendDate;

  /// Constructs a [SuggestedPostParameters] instance.
  const SuggestedPostParameters({this.price, this.sendDate});

  /// Creates a [SuggestedPostParameters] instance from a JSON map.
  factory SuggestedPostParameters.fromJson(Map<String, dynamic> json) => _$SuggestedPostParametersFromJson(json);

  /// Converts a [SuggestedPostParameters] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SuggestedPostParametersToJson(this);
}
