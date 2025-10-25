part of '../telegram_api.dart';

/// Use this method to create a subscription invite link for a channel chat. The bot must have the can_invite_users administrator rights. The link can be edited using the method editChatSubscriptionInviteLink or revoked using the method revokeChatInviteLink. Returns the new invite link as a ChatInviteLink object.
@JsonSerializable()
class CreateChatSubscriptionInviteLink {
  /// Unique identifier for the target channel chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Invite link name; 0-32 characters
  final String? name;

  /// The number of seconds the subscription will be active for before the next payment. Currently, it must always be 2592000 (30 days).
  @JsonKey(name: 'subscription_period')
  final int subscriptionPeriod;

  /// The amount of Telegram Stars a user must pay initially and after each subsequent subscription period to be a member of the chat; 1-10000
  @JsonKey(name: 'subscription_price')
  final int subscriptionPrice;

  /// Constructs a [CreateChatSubscriptionInviteLink] instance.
  const CreateChatSubscriptionInviteLink({
    required this.chatId,
    required this.subscriptionPeriod,
    required this.subscriptionPrice,
    this.name,
  });

  /// Creates a [CreateChatSubscriptionInviteLink] instance from a JSON map.
  factory CreateChatSubscriptionInviteLink.fromJson(Map<String, dynamic> json) =>
      _$CreateChatSubscriptionInviteLinkFromJson(json);

  /// Converts a [CreateChatSubscriptionInviteLink] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CreateChatSubscriptionInviteLinkToJson(this);
}
