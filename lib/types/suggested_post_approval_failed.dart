part of '../telegram_api.dart';

/// Describes a service message about the failed approval of a suggested post. Currently, only caused by insufficient user funds at the time of approval.
@JsonSerializable()
class SuggestedPostApprovalFailed {
  /// Optional. Message containing the suggested post whose approval has failed. Note that the Message object in this field will not contain the reply_to_message field even if it itself is a reply.
  @JsonKey(name: 'suggested_post_message')
  final Message? suggestedPostMessage;

  /// Expected price of the post
  final SuggestedPostPrice price;

  /// Constructs a [SuggestedPostApprovalFailed] instance.
  const SuggestedPostApprovalFailed({required this.price, this.suggestedPostMessage});

  /// Creates a [SuggestedPostApprovalFailed] instance from a JSON map.
  factory SuggestedPostApprovalFailed.fromJson(Map<String, dynamic> json) =>
      _$SuggestedPostApprovalFailedFromJson(json);

  /// Converts a [SuggestedPostApprovalFailed] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SuggestedPostApprovalFailedToJson(this);
}
