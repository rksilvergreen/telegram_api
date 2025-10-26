part of '../telegram_api.dart';

/// Describes a service message about the approval of a suggested post.
@JsonSerializable()
class SuggestedPostApproved {
  /// Optional. Message containing the suggested post. Note that the Message object in this field will not contain the reply_to_message field even if it itself is a reply.
  @JsonKey(name: 'suggested_post_message')
  final Message? suggestedPostMessage;

  /// Optional. Amount paid for the post
  final SuggestedPostPrice? price;

  /// Date when the post will be published
  @JsonKey(name: 'send_date')
  final int sendDate;

  /// Constructs a [SuggestedPostApproved] instance.
  const SuggestedPostApproved({required this.sendDate, this.suggestedPostMessage, this.price});

  /// Creates a [SuggestedPostApproved] instance from a JSON map.
  factory SuggestedPostApproved.fromJson(Map<String, dynamic> json) => _$SuggestedPostApprovedFromJson(json);

  /// Converts a [SuggestedPostApproved] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SuggestedPostApprovedToJson(this);
}
