part of '../telegram_api.dart';

/// Represents an invite link for a chat.
@JsonSerializable()
class ChatInviteLink {
  /// The invite link. If the link was created by another chat administrator, then the second part of the link will be replaced with "...".
  @JsonKey(name: 'invite_link')
  final String inviteLink;

  /// Creator of the link
  final User creator;

  /// True, if users joining the chat via the link need to be approved by chat administrators
  @JsonKey(name: 'creates_join_request')
  final bool createsJoinRequest;

  /// True, if the link is primary
  @JsonKey(name: 'is_primary')
  final bool isPrimary;

  /// True, if the link is revoked
  @JsonKey(name: 'is_revoked')
  final bool isRevoked;

  /// Optional. Invite link name
  final String? name;

  /// Optional. Point in time (Unix timestamp) when the link will expire or has been expired
  @JsonKey(name: 'expire_date')
  final int? expireDate;

  /// Optional. The maximum number of users that can be members of the chat simultaneously after joining the chat via this invite link; 1-99999
  @JsonKey(name: 'member_limit')
  final int? memberLimit;

  /// Optional. Number of pending join requests created using this link
  @JsonKey(name: 'pending_join_request_count')
  final int? pendingJoinRequestCount;

  /// Optional. The number of seconds the subscription will be active for before the next payment
  @JsonKey(name: 'subscription_period')
  final int? subscriptionPeriod;

  /// Optional. The amount of Telegram Stars a user must pay initially and after each subsequent subscription period to be a member of the chat using the link
  @JsonKey(name: 'subscription_price')
  final int? subscriptionPrice;

  /// Constructs a [ChatInviteLink] instance.
  const ChatInviteLink({
    required this.inviteLink,
    required this.creator,
    required this.createsJoinRequest,
    required this.isPrimary,
    required this.isRevoked,
    this.name,
    this.expireDate,
    this.memberLimit,
    this.pendingJoinRequestCount,
    this.subscriptionPeriod,
    this.subscriptionPrice,
  });

  /// Creates a [ChatInviteLink] instance from a JSON map.
  factory ChatInviteLink.fromJson(Map<String, dynamic> json) => _$ChatInviteLinkFromJson(json);

  /// Converts a [ChatInviteLink] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatInviteLinkToJson(this);
}
