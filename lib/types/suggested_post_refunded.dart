part of '../telegram_api.dart';

/// Describes a service message about a payment refund for a suggested post.
@JsonSerializable()
class SuggestedPostRefunded {
  /// Optional. Message containing the suggested post. Note that the Message object in this field will not contain the reply_to_message field even if it itself is a reply.
  @JsonKey(name: 'suggested_post_message')
  final Message? suggestedPostMessage;

  /// Reason for the refund. Currently, one of "post_deleted" if the post was deleted within 24 hours of being posted or removed from scheduled messages without being posted, or "payment_refunded" if the payer refunded their payment.
  final String reason;

  /// Constructs a [SuggestedPostRefunded] instance.
  const SuggestedPostRefunded({required this.reason, this.suggestedPostMessage});

  /// Creates a [SuggestedPostRefunded] instance from a JSON map.
  factory SuggestedPostRefunded.fromJson(Map<String, dynamic> json) => _$SuggestedPostRefundedFromJson(json);

  /// Converts a [SuggestedPostRefunded] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SuggestedPostRefundedToJson(this);
}
