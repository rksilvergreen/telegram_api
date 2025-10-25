part of '../telegram_api.dart';

/// Represents the rights of a business bot.
@JsonSerializable()
class BusinessBotRights {
  /// Optional. True, if the bot can send and edit messages in the private chats that had incoming messages in the last 24 hours
  @JsonKey(name: 'can_reply')
  final bool? canReply;

  /// Optional. True, if the bot can mark incoming private messages as read
  @JsonKey(name: 'can_read_messages')
  final bool? canReadMessages;

  /// Optional. True, if the bot can delete messages sent by the bot
  @JsonKey(name: 'can_delete_sent_messages')
  final bool? canDeleteSentMessages;

  /// Optional. True, if the bot can delete all private messages in managed chats
  @JsonKey(name: 'can_delete_all_messages')
  final bool? canDeleteAllMessages;

  /// Optional. True, if the bot can edit the first and last name of the business account
  @JsonKey(name: 'can_edit_name')
  final bool? canEditName;

  /// Optional. True, if the bot can edit the bio of the business account
  @JsonKey(name: 'can_edit_bio')
  final bool? canEditBio;

  /// Optional. True, if the bot can edit the profile photo of the business account
  @JsonKey(name: 'can_edit_profile_photo')
  final bool? canEditProfilePhoto;

  /// Optional. True, if the bot can edit the username of the business account
  @JsonKey(name: 'can_edit_username')
  final bool? canEditUsername;

  /// Optional. True, if the bot can change the privacy settings pertaining to gifts for the business account
  @JsonKey(name: 'can_change_gift_settings')
  final bool? canChangeGiftSettings;

  /// Optional. True, if the bot can view gifts and the amount of Telegram Stars owned by the business account
  @JsonKey(name: 'can_view_gifts_and_stars')
  final bool? canViewGiftsAndStars;

  /// Optional. True, if the bot can convert regular gifts owned by the business account to Telegram Stars
  @JsonKey(name: 'can_convert_gifts_to_stars')
  final bool? canConvertGiftsToStars;

  /// Optional. True, if the bot can transfer and upgrade gifts owned by the business account
  @JsonKey(name: 'can_transfer_and_upgrade_gifts')
  final bool? canTransferAndUpgradeGifts;

  /// Optional. True, if the bot can transfer Telegram Stars received by the business account to its own account, or use them to upgrade and transfer gifts
  @JsonKey(name: 'can_transfer_stars')
  final bool? canTransferStars;

  /// Optional. True, if the bot can post, edit and delete stories on behalf of the business account
  @JsonKey(name: 'can_manage_stories')
  final bool? canManageStories;

  /// Constructs a [BusinessBotRights] instance.
  const BusinessBotRights({
    this.canReply,
    this.canReadMessages,
    this.canDeleteSentMessages,
    this.canDeleteAllMessages,
    this.canEditName,
    this.canEditBio,
    this.canEditProfilePhoto,
    this.canEditUsername,
    this.canChangeGiftSettings,
    this.canViewGiftsAndStars,
    this.canConvertGiftsToStars,
    this.canTransferAndUpgradeGifts,
    this.canTransferStars,
    this.canManageStories,
  });

  /// Creates a [BusinessBotRights] instance from a JSON map.
  factory BusinessBotRights.fromJson(Map<String, dynamic> json) => _$BusinessBotRightsFromJson(json);

  /// Converts a [BusinessBotRights] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BusinessBotRightsToJson(this);
}
