part of '../telegram_api.dart';

/// Describes a service message about the rejection of a suggested post.
@JsonSerializable()
class SuggestedPostDeclined {
  /// Optional. Message containing the suggested post. Note that the Message object in this field will not contain the reply_to_message field even if it itself is a reply.
  @JsonKey(name: 'suggested_post_message')
  final Message? suggestedPostMessage;

  /// Optional. Comment with which the post was declined
  final String? comment;

  /// Constructs a [SuggestedPostDeclined] instance.
  const SuggestedPostDeclined({this.suggestedPostMessage, this.comment});

  /// Creates a [SuggestedPostDeclined] instance from a JSON map.
  factory SuggestedPostDeclined.fromJson(Map<String, dynamic> json) => _$SuggestedPostDeclinedFromJson(json);

  /// Converts a [SuggestedPostDeclined] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SuggestedPostDeclinedToJson(this);
}
