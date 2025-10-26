// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../telegram_api.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddStickerToSet _$AddStickerToSetFromJson(Map<String, dynamic> json) =>
    AddStickerToSet(
      userId: (json['user_id'] as num).toInt(),
      name: json['name'] as String,
      sticker: InputSticker.fromJson(json['sticker'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddStickerToSetToJson(AddStickerToSet instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'name': instance.name,
      'sticker': instance.sticker.toJson(),
    };

AnswerCallbackQuery _$AnswerCallbackQueryFromJson(Map<String, dynamic> json) =>
    AnswerCallbackQuery(
      callbackQueryId: json['callback_query_id'] as String,
      text: json['text'] as String?,
      showAlert: json['show_alert'] as bool?,
      url: json['url'] as String?,
      cacheTime: (json['cache_time'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AnswerCallbackQueryToJson(
  AnswerCallbackQuery instance,
) => <String, dynamic>{
  'callback_query_id': instance.callbackQueryId,
  'text': instance.text,
  'show_alert': instance.showAlert,
  'url': instance.url,
  'cache_time': instance.cacheTime,
};

AnswerInlineQuery _$AnswerInlineQueryFromJson(Map<String, dynamic> json) =>
    AnswerInlineQuery(
      inlineQueryId: json['inline_query_id'] as String,
      results: (json['results'] as List<dynamic>)
          .map((e) => InlineQueryResult.fromJson(e as Map<String, dynamic>))
          .toList(),
      cacheTime: (json['cache_time'] as num?)?.toInt(),
      isPersonal: json['is_personal'] as bool?,
      nextOffset: json['next_offset'] as String?,
      button: json['button'] == null
          ? null
          : InlineQueryResultsButton.fromJson(
              json['button'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AnswerInlineQueryToJson(AnswerInlineQuery instance) =>
    <String, dynamic>{
      'inline_query_id': instance.inlineQueryId,
      'results': instance.results.map((e) => e.toJson()).toList(),
      'cache_time': instance.cacheTime,
      'is_personal': instance.isPersonal,
      'next_offset': instance.nextOffset,
      'button': instance.button?.toJson(),
    };

AnswerPreCheckoutQuery _$AnswerPreCheckoutQueryFromJson(
  Map<String, dynamic> json,
) => AnswerPreCheckoutQuery(
  preCheckoutQueryId: json['pre_checkout_query_id'] as String,
  ok: json['ok'] as bool,
  errorMessage: json['error_message'] as String?,
);

Map<String, dynamic> _$AnswerPreCheckoutQueryToJson(
  AnswerPreCheckoutQuery instance,
) => <String, dynamic>{
  'pre_checkout_query_id': instance.preCheckoutQueryId,
  'ok': instance.ok,
  'error_message': instance.errorMessage,
};

AnswerShippingQuery _$AnswerShippingQueryFromJson(Map<String, dynamic> json) =>
    AnswerShippingQuery(
      shippingQueryId: json['shipping_query_id'] as String,
      ok: json['ok'] as bool,
      shippingOptions: (json['shipping_options'] as List<dynamic>?)
          ?.map((e) => ShippingOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorMessage: json['error_message'] as String?,
    );

Map<String, dynamic> _$AnswerShippingQueryToJson(
  AnswerShippingQuery instance,
) => <String, dynamic>{
  'shipping_query_id': instance.shippingQueryId,
  'ok': instance.ok,
  'shipping_options': instance.shippingOptions?.map((e) => e.toJson()).toList(),
  'error_message': instance.errorMessage,
};

AnswerWebAppQuery _$AnswerWebAppQueryFromJson(Map<String, dynamic> json) =>
    AnswerWebAppQuery(
      webAppQueryId: json['web_app_query_id'] as String,
      result: InlineQueryResult.fromJson(
        json['result'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$AnswerWebAppQueryToJson(AnswerWebAppQuery instance) =>
    <String, dynamic>{
      'web_app_query_id': instance.webAppQueryId,
      'result': instance.result.toJson(),
    };

ApproveChatJoinRequest _$ApproveChatJoinRequestFromJson(
  Map<String, dynamic> json,
) => ApproveChatJoinRequest(
  chatId: (json['chat_id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
);

Map<String, dynamic> _$ApproveChatJoinRequestToJson(
  ApproveChatJoinRequest instance,
) => <String, dynamic>{'chat_id': instance.chatId, 'user_id': instance.userId};

ApproveSuggestedPost _$ApproveSuggestedPostFromJson(
  Map<String, dynamic> json,
) => ApproveSuggestedPost(
  chatId: (json['chat_id'] as num).toInt(),
  messageId: (json['message_id'] as num).toInt(),
  sendDate: (json['send_date'] as num?)?.toInt(),
);

Map<String, dynamic> _$ApproveSuggestedPostToJson(
  ApproveSuggestedPost instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'message_id': instance.messageId,
  'send_date': instance.sendDate,
};

BanChatMember _$BanChatMemberFromJson(Map<String, dynamic> json) =>
    BanChatMember(
      chatId: (json['chat_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      untilDate: (json['until_date'] as num?)?.toInt(),
      revokeMessages: json['revoke_messages'] as bool?,
    );

Map<String, dynamic> _$BanChatMemberToJson(BanChatMember instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'user_id': instance.userId,
      'until_date': instance.untilDate,
      'revoke_messages': instance.revokeMessages,
    };

BanChatSenderChat _$BanChatSenderChatFromJson(Map<String, dynamic> json) =>
    BanChatSenderChat(
      chatId: (json['chat_id'] as num).toInt(),
      senderChatId: (json['sender_chat_id'] as num).toInt(),
    );

Map<String, dynamic> _$BanChatSenderChatToJson(BanChatSenderChat instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'sender_chat_id': instance.senderChatId,
    };

Close _$CloseFromJson(Map<String, dynamic> json) => Close();

Map<String, dynamic> _$CloseToJson(Close instance) => <String, dynamic>{};

CloseForumTopic _$CloseForumTopicFromJson(Map<String, dynamic> json) =>
    CloseForumTopic(
      chatId: (json['chat_id'] as num).toInt(),
      messageThreadId: (json['message_thread_id'] as num).toInt(),
    );

Map<String, dynamic> _$CloseForumTopicToJson(CloseForumTopic instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
    };

CloseGeneralForumTopic _$CloseGeneralForumTopicFromJson(
  Map<String, dynamic> json,
) => CloseGeneralForumTopic(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$CloseGeneralForumTopicToJson(
  CloseGeneralForumTopic instance,
) => <String, dynamic>{'chat_id': instance.chatId};

ConvertGiftToStars _$ConvertGiftToStarsFromJson(Map<String, dynamic> json) =>
    ConvertGiftToStars(
      businessConnectionId: json['business_connection_id'] as String,
      ownedGiftId: json['owned_gift_id'] as String,
    );

Map<String, dynamic> _$ConvertGiftToStarsToJson(ConvertGiftToStars instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'owned_gift_id': instance.ownedGiftId,
    };

CopyMessage _$CopyMessageFromJson(Map<String, dynamic> json) => CopyMessage(
  chatId: (json['chat_id'] as num).toInt(),
  fromChatId: (json['from_chat_id'] as num).toInt(),
  messageId: (json['message_id'] as num).toInt(),
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  videoStartTimestamp: (json['video_start_timestamp'] as num?)?.toInt(),
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$CopyMessageToJson(
  CopyMessage instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'from_chat_id': instance.fromChatId,
  'message_id': instance.messageId,
  'video_start_timestamp': instance.videoStartTimestamp,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

CopyMessages _$CopyMessagesFromJson(Map<String, dynamic> json) => CopyMessages(
  chatId: (json['chat_id'] as num).toInt(),
  fromChatId: (json['from_chat_id'] as num).toInt(),
  messageIds: (json['message_ids'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  removeCaption: json['remove_caption'] as bool?,
);

Map<String, dynamic> _$CopyMessagesToJson(CopyMessages instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'from_chat_id': instance.fromChatId,
      'message_ids': instance.messageIds,
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'remove_caption': instance.removeCaption,
    };

CreateChatInviteLink _$CreateChatInviteLinkFromJson(
  Map<String, dynamic> json,
) => CreateChatInviteLink(
  chatId: (json['chat_id'] as num).toInt(),
  name: json['name'] as String?,
  expireDate: (json['expire_date'] as num?)?.toInt(),
  memberLimit: (json['member_limit'] as num?)?.toInt(),
  createsJoinRequest: json['creates_join_request'] as bool?,
);

Map<String, dynamic> _$CreateChatInviteLinkToJson(
  CreateChatInviteLink instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'name': instance.name,
  'expire_date': instance.expireDate,
  'member_limit': instance.memberLimit,
  'creates_join_request': instance.createsJoinRequest,
};

CreateChatSubscriptionInviteLink _$CreateChatSubscriptionInviteLinkFromJson(
  Map<String, dynamic> json,
) => CreateChatSubscriptionInviteLink(
  chatId: (json['chat_id'] as num).toInt(),
  subscriptionPeriod: (json['subscription_period'] as num).toInt(),
  subscriptionPrice: (json['subscription_price'] as num).toInt(),
  name: json['name'] as String?,
);

Map<String, dynamic> _$CreateChatSubscriptionInviteLinkToJson(
  CreateChatSubscriptionInviteLink instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'name': instance.name,
  'subscription_period': instance.subscriptionPeriod,
  'subscription_price': instance.subscriptionPrice,
};

CreateForumTopic _$CreateForumTopicFromJson(Map<String, dynamic> json) =>
    CreateForumTopic(
      chatId: (json['chat_id'] as num).toInt(),
      name: json['name'] as String,
      iconColor: (json['icon_color'] as num?)?.toInt(),
      iconCustomEmojiId: json['icon_custom_emoji_id'] as String?,
    );

Map<String, dynamic> _$CreateForumTopicToJson(CreateForumTopic instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'name': instance.name,
      'icon_color': instance.iconColor,
      'icon_custom_emoji_id': instance.iconCustomEmojiId,
    };

CreateInvoiceLink _$CreateInvoiceLinkFromJson(Map<String, dynamic> json) =>
    CreateInvoiceLink(
      title: json['title'] as String,
      description: json['description'] as String,
      payload: json['payload'] as String,
      currency: json['currency'] as String,
      prices: (json['prices'] as List<dynamic>)
          .map((e) => LabeledPrice.fromJson(e as Map<String, dynamic>))
          .toList(),
      businessConnectionId: json['business_connection_id'] as String?,
      providerToken: json['provider_token'] as String?,
      subscriptionPeriod: (json['subscription_period'] as num?)?.toInt(),
      maxTipAmount: (json['max_tip_amount'] as num?)?.toInt(),
      suggestedTipAmounts: (json['suggested_tip_amounts'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      providerData: json['provider_data'] as String?,
      photoUrl: json['photo_url'] as String?,
      photoSize: (json['photo_size'] as num?)?.toInt(),
      photoWidth: (json['photo_width'] as num?)?.toInt(),
      photoHeight: (json['photo_height'] as num?)?.toInt(),
      needName: json['need_name'] as bool?,
      needPhoneNumber: json['need_phone_number'] as bool?,
      needEmail: json['need_email'] as bool?,
      needShippingAddress: json['need_shipping_address'] as bool?,
      sendPhoneNumberToProvider: json['send_phone_number_to_provider'] as bool?,
      sendEmailToProvider: json['send_email_to_provider'] as bool?,
      isFlexible: json['is_flexible'] as bool?,
    );

Map<String, dynamic> _$CreateInvoiceLinkToJson(CreateInvoiceLink instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'title': instance.title,
      'description': instance.description,
      'payload': instance.payload,
      'provider_token': instance.providerToken,
      'currency': instance.currency,
      'prices': instance.prices.map((e) => e.toJson()).toList(),
      'subscription_period': instance.subscriptionPeriod,
      'max_tip_amount': instance.maxTipAmount,
      'suggested_tip_amounts': instance.suggestedTipAmounts,
      'provider_data': instance.providerData,
      'photo_url': instance.photoUrl,
      'photo_size': instance.photoSize,
      'photo_width': instance.photoWidth,
      'photo_height': instance.photoHeight,
      'need_name': instance.needName,
      'need_phone_number': instance.needPhoneNumber,
      'need_email': instance.needEmail,
      'need_shipping_address': instance.needShippingAddress,
      'send_phone_number_to_provider': instance.sendPhoneNumberToProvider,
      'send_email_to_provider': instance.sendEmailToProvider,
      'is_flexible': instance.isFlexible,
    };

CreateNewStickerSet _$CreateNewStickerSetFromJson(Map<String, dynamic> json) =>
    CreateNewStickerSet(
      userId: (json['user_id'] as num).toInt(),
      name: json['name'] as String,
      title: json['title'] as String,
      stickers: (json['stickers'] as List<dynamic>)
          .map((e) => InputSticker.fromJson(e as Map<String, dynamic>))
          .toList(),
      stickerType: json['sticker_type'] as String?,
      needsRepainting: json['needs_repainting'] as bool?,
    );

Map<String, dynamic> _$CreateNewStickerSetToJson(
  CreateNewStickerSet instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'name': instance.name,
  'title': instance.title,
  'stickers': instance.stickers.map((e) => e.toJson()).toList(),
  'sticker_type': instance.stickerType,
  'needs_repainting': instance.needsRepainting,
};

DeclineChatJoinRequest _$DeclineChatJoinRequestFromJson(
  Map<String, dynamic> json,
) => DeclineChatJoinRequest(
  chatId: (json['chat_id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
);

Map<String, dynamic> _$DeclineChatJoinRequestToJson(
  DeclineChatJoinRequest instance,
) => <String, dynamic>{'chat_id': instance.chatId, 'user_id': instance.userId};

DeclineSuggestedPost _$DeclineSuggestedPostFromJson(
  Map<String, dynamic> json,
) => DeclineSuggestedPost(
  chatId: (json['chat_id'] as num).toInt(),
  messageId: (json['message_id'] as num).toInt(),
  comment: json['comment'] as String?,
);

Map<String, dynamic> _$DeclineSuggestedPostToJson(
  DeclineSuggestedPost instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'message_id': instance.messageId,
  'comment': instance.comment,
};

DeleteBusinessMessages _$DeleteBusinessMessagesFromJson(
  Map<String, dynamic> json,
) => DeleteBusinessMessages(
  businessConnectionId: json['business_connection_id'] as String,
  messageIds: (json['message_ids'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$DeleteBusinessMessagesToJson(
  DeleteBusinessMessages instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'message_ids': instance.messageIds,
};

DeleteChatPhoto _$DeleteChatPhotoFromJson(Map<String, dynamic> json) =>
    DeleteChatPhoto(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$DeleteChatPhotoToJson(DeleteChatPhoto instance) =>
    <String, dynamic>{'chat_id': instance.chatId};

DeleteChatStickerSet _$DeleteChatStickerSetFromJson(
  Map<String, dynamic> json,
) => DeleteChatStickerSet(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$DeleteChatStickerSetToJson(
  DeleteChatStickerSet instance,
) => <String, dynamic>{'chat_id': instance.chatId};

DeleteForumTopic _$DeleteForumTopicFromJson(Map<String, dynamic> json) =>
    DeleteForumTopic(
      chatId: (json['chat_id'] as num).toInt(),
      messageThreadId: (json['message_thread_id'] as num).toInt(),
    );

Map<String, dynamic> _$DeleteForumTopicToJson(DeleteForumTopic instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
    };

DeleteMessage _$DeleteMessageFromJson(Map<String, dynamic> json) =>
    DeleteMessage(
      chatId: (json['chat_id'] as num).toInt(),
      messageId: (json['message_id'] as num).toInt(),
    );

Map<String, dynamic> _$DeleteMessageToJson(DeleteMessage instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_id': instance.messageId,
    };

DeleteMessages _$DeleteMessagesFromJson(Map<String, dynamic> json) =>
    DeleteMessages(
      chatId: (json['chat_id'] as num).toInt(),
      messageIds: (json['message_ids'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$DeleteMessagesToJson(DeleteMessages instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_ids': instance.messageIds,
    };

DeleteMyCommands _$DeleteMyCommandsFromJson(Map<String, dynamic> json) =>
    DeleteMyCommands(
      scope: json['scope'] == null
          ? null
          : BotCommandScope.fromJson(json['scope'] as Map<String, dynamic>),
      languageCode: json['language_code'] as String?,
    );

Map<String, dynamic> _$DeleteMyCommandsToJson(DeleteMyCommands instance) =>
    <String, dynamic>{
      'scope': instance.scope?.toJson(),
      'language_code': instance.languageCode,
    };

DeleteStickerFromSet _$DeleteStickerFromSetFromJson(
  Map<String, dynamic> json,
) => DeleteStickerFromSet(sticker: json['sticker'] as String);

Map<String, dynamic> _$DeleteStickerFromSetToJson(
  DeleteStickerFromSet instance,
) => <String, dynamic>{'sticker': instance.sticker};

DeleteStickerSet _$DeleteStickerSetFromJson(Map<String, dynamic> json) =>
    DeleteStickerSet(name: json['name'] as String);

Map<String, dynamic> _$DeleteStickerSetToJson(DeleteStickerSet instance) =>
    <String, dynamic>{'name': instance.name};

DeleteStory _$DeleteStoryFromJson(Map<String, dynamic> json) => DeleteStory(
  businessConnectionId: json['business_connection_id'] as String,
  storyId: (json['story_id'] as num).toInt(),
);

Map<String, dynamic> _$DeleteStoryToJson(DeleteStory instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'story_id': instance.storyId,
    };

DeleteWebhook _$DeleteWebhookFromJson(Map<String, dynamic> json) =>
    DeleteWebhook(dropPendingUpdates: json['drop_pending_updates'] as bool?);

Map<String, dynamic> _$DeleteWebhookToJson(DeleteWebhook instance) =>
    <String, dynamic>{'drop_pending_updates': instance.dropPendingUpdates};

EditChatInviteLink _$EditChatInviteLinkFromJson(Map<String, dynamic> json) =>
    EditChatInviteLink(
      chatId: (json['chat_id'] as num).toInt(),
      inviteLink: json['invite_link'] as String,
      name: json['name'] as String?,
      expireDate: (json['expire_date'] as num?)?.toInt(),
      memberLimit: (json['member_limit'] as num?)?.toInt(),
      createsJoinRequest: json['creates_join_request'] as bool?,
    );

Map<String, dynamic> _$EditChatInviteLinkToJson(EditChatInviteLink instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'invite_link': instance.inviteLink,
      'name': instance.name,
      'expire_date': instance.expireDate,
      'member_limit': instance.memberLimit,
      'creates_join_request': instance.createsJoinRequest,
    };

EditChatSubscriptionInviteLink _$EditChatSubscriptionInviteLinkFromJson(
  Map<String, dynamic> json,
) => EditChatSubscriptionInviteLink(
  chatId: (json['chat_id'] as num).toInt(),
  inviteLink: json['invite_link'] as String,
  name: json['name'] as String?,
);

Map<String, dynamic> _$EditChatSubscriptionInviteLinkToJson(
  EditChatSubscriptionInviteLink instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'invite_link': instance.inviteLink,
  'name': instance.name,
};

EditForumTopic _$EditForumTopicFromJson(Map<String, dynamic> json) =>
    EditForumTopic(
      chatId: (json['chat_id'] as num).toInt(),
      messageThreadId: (json['message_thread_id'] as num).toInt(),
      name: json['name'] as String?,
      iconCustomEmojiId: json['icon_custom_emoji_id'] as String?,
    );

Map<String, dynamic> _$EditForumTopicToJson(EditForumTopic instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'name': instance.name,
      'icon_custom_emoji_id': instance.iconCustomEmojiId,
    };

EditGeneralForumTopic _$EditGeneralForumTopicFromJson(
  Map<String, dynamic> json,
) => EditGeneralForumTopic(
  chatId: (json['chat_id'] as num).toInt(),
  name: json['name'] as String,
);

Map<String, dynamic> _$EditGeneralForumTopicToJson(
  EditGeneralForumTopic instance,
) => <String, dynamic>{'chat_id': instance.chatId, 'name': instance.name};

EditMessageCaption _$EditMessageCaptionFromJson(Map<String, dynamic> json) =>
    EditMessageCaption(
      businessConnectionId: json['business_connection_id'] as String?,
      chatId: (json['chat_id'] as num?)?.toInt(),
      messageId: (json['message_id'] as num?)?.toInt(),
      inlineMessageId: json['inline_message_id'] as String?,
      caption: json['caption'] as String?,
      parseMode: json['parse_mode'] as String?,
      captionEntities: (json['caption_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
      replyMarkup: json['reply_markup'] == null
          ? null
          : InlineKeyboardMarkup.fromJson(
              json['reply_markup'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$EditMessageCaptionToJson(
  EditMessageCaption instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_id': instance.messageId,
  'inline_message_id': instance.inlineMessageId,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'reply_markup': instance.replyMarkup?.toJson(),
};

EditMessageChecklist _$EditMessageChecklistFromJson(
  Map<String, dynamic> json,
) => EditMessageChecklist(
  businessConnectionId: json['business_connection_id'] as String,
  chatId: (json['chat_id'] as num).toInt(),
  messageId: (json['message_id'] as num).toInt(),
  checklist: json['checklist'] as Map<String, dynamic>,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$EditMessageChecklistToJson(
  EditMessageChecklist instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_id': instance.messageId,
  'checklist': instance.checklist,
  'reply_markup': instance.replyMarkup?.toJson(),
};

EditMessageLiveLocation _$EditMessageLiveLocationFromJson(
  Map<String, dynamic> json,
) => EditMessageLiveLocation(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  businessConnectionId: json['business_connection_id'] as String?,
  chatId: (json['chat_id'] as num?)?.toInt(),
  messageId: (json['message_id'] as num?)?.toInt(),
  inlineMessageId: json['inline_message_id'] as String?,
  livePeriod: (json['live_period'] as num?)?.toInt(),
  horizontalAccuracy: (json['horizontal_accuracy'] as num?)?.toDouble(),
  heading: (json['heading'] as num?)?.toInt(),
  proximityAlertRadius: (json['proximity_alert_radius'] as num?)?.toInt(),
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$EditMessageLiveLocationToJson(
  EditMessageLiveLocation instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_id': instance.messageId,
  'inline_message_id': instance.inlineMessageId,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'live_period': instance.livePeriod,
  'horizontal_accuracy': instance.horizontalAccuracy,
  'heading': instance.heading,
  'proximity_alert_radius': instance.proximityAlertRadius,
  'reply_markup': instance.replyMarkup?.toJson(),
};

EditMessageMedia _$EditMessageMediaFromJson(Map<String, dynamic> json) =>
    EditMessageMedia(
      media: InputMedia.fromJson(json['media'] as Map<String, dynamic>),
      businessConnectionId: json['business_connection_id'] as String?,
      chatId: (json['chat_id'] as num?)?.toInt(),
      messageId: (json['message_id'] as num?)?.toInt(),
      inlineMessageId: json['inline_message_id'] as String?,
      replyMarkup: json['reply_markup'] == null
          ? null
          : InlineKeyboardMarkup.fromJson(
              json['reply_markup'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$EditMessageMediaToJson(EditMessageMedia instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_id': instance.messageId,
      'inline_message_id': instance.inlineMessageId,
      'media': instance.media.toJson(),
      'reply_markup': instance.replyMarkup?.toJson(),
    };

EditMessageReplyMarkup _$EditMessageReplyMarkupFromJson(
  Map<String, dynamic> json,
) => EditMessageReplyMarkup(
  businessConnectionId: json['business_connection_id'] as String?,
  chatId: (json['chat_id'] as num?)?.toInt(),
  messageId: (json['message_id'] as num?)?.toInt(),
  inlineMessageId: json['inline_message_id'] as String?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$EditMessageReplyMarkupToJson(
  EditMessageReplyMarkup instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_id': instance.messageId,
  'inline_message_id': instance.inlineMessageId,
  'reply_markup': instance.replyMarkup?.toJson(),
};

EditMessageText _$EditMessageTextFromJson(Map<String, dynamic> json) =>
    EditMessageText(
      text: json['text'] as String,
      businessConnectionId: json['business_connection_id'] as String?,
      chatId: (json['chat_id'] as num?)?.toInt(),
      messageId: (json['message_id'] as num?)?.toInt(),
      inlineMessageId: json['inline_message_id'] as String?,
      parseMode: json['parse_mode'] as String?,
      entities: (json['entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      linkPreviewOptions: json['link_preview_options'] == null
          ? null
          : LinkPreviewOptions.fromJson(
              json['link_preview_options'] as Map<String, dynamic>,
            ),
      replyMarkup: json['reply_markup'] == null
          ? null
          : InlineKeyboardMarkup.fromJson(
              json['reply_markup'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$EditMessageTextToJson(EditMessageText instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_id': instance.messageId,
      'inline_message_id': instance.inlineMessageId,
      'text': instance.text,
      'parse_mode': instance.parseMode,
      'entities': instance.entities?.map((e) => e.toJson()).toList(),
      'link_preview_options': instance.linkPreviewOptions?.toJson(),
      'reply_markup': instance.replyMarkup?.toJson(),
    };

EditStory _$EditStoryFromJson(Map<String, dynamic> json) => EditStory(
  businessConnectionId: json['business_connection_id'] as String,
  storyId: (json['story_id'] as num).toInt(),
  content: InputStoryContent.fromJson(json['content'] as Map<String, dynamic>),
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  areas: (json['areas'] as List<dynamic>?)
      ?.map((e) => StoryArea.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EditStoryToJson(EditStory instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'story_id': instance.storyId,
  'content': instance.content.toJson(),
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'areas': instance.areas?.map((e) => e.toJson()).toList(),
};

EditUserStarSubscription _$EditUserStarSubscriptionFromJson(
  Map<String, dynamic> json,
) => EditUserStarSubscription(
  userId: (json['user_id'] as num).toInt(),
  telegramPaymentChargeId: json['telegram_payment_charge_id'] as String,
  isCanceled: json['is_canceled'] as bool,
);

Map<String, dynamic> _$EditUserStarSubscriptionToJson(
  EditUserStarSubscription instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'telegram_payment_charge_id': instance.telegramPaymentChargeId,
  'is_canceled': instance.isCanceled,
};

ExportChatInviteLink _$ExportChatInviteLinkFromJson(
  Map<String, dynamic> json,
) => ExportChatInviteLink(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$ExportChatInviteLinkToJson(
  ExportChatInviteLink instance,
) => <String, dynamic>{'chat_id': instance.chatId};

ForwardMessage _$ForwardMessageFromJson(Map<String, dynamic> json) =>
    ForwardMessage(
      chatId: (json['chat_id'] as num).toInt(),
      fromChatId: (json['from_chat_id'] as num).toInt(),
      messageId: (json['message_id'] as num).toInt(),
      messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
      directMessagesTopicId: (json['direct_messages_topic_id'] as num?)
          ?.toInt(),
      videoStartTimestamp: (json['video_start_timestamp'] as num?)?.toInt(),
      disableNotification: json['disable_notification'] as bool?,
      protectContent: json['protect_content'] as bool?,
      suggestedPostParameters: json['suggested_post_parameters'] == null
          ? null
          : SuggestedPostParameters.fromJson(
              json['suggested_post_parameters'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ForwardMessageToJson(ForwardMessage instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'from_chat_id': instance.fromChatId,
      'video_start_timestamp': instance.videoStartTimestamp,
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
      'message_id': instance.messageId,
    };

ForwardMessages _$ForwardMessagesFromJson(Map<String, dynamic> json) =>
    ForwardMessages(
      chatId: (json['chat_id'] as num).toInt(),
      fromChatId: (json['from_chat_id'] as num).toInt(),
      messageIds: (json['message_ids'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
      directMessagesTopicId: (json['direct_messages_topic_id'] as num?)
          ?.toInt(),
      disableNotification: json['disable_notification'] as bool?,
      protectContent: json['protect_content'] as bool?,
    );

Map<String, dynamic> _$ForwardMessagesToJson(ForwardMessages instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'from_chat_id': instance.fromChatId,
      'message_ids': instance.messageIds,
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
    };

GetAvailableGifts _$GetAvailableGiftsFromJson(Map<String, dynamic> json) =>
    GetAvailableGifts();

Map<String, dynamic> _$GetAvailableGiftsToJson(GetAvailableGifts instance) =>
    <String, dynamic>{};

GetBusinessAccountGifts _$GetBusinessAccountGiftsFromJson(
  Map<String, dynamic> json,
) => GetBusinessAccountGifts(
  businessConnectionId: json['business_connection_id'] as String,
  excludeUnsaved: json['exclude_unsaved'] as bool?,
  excludeSaved: json['exclude_saved'] as bool?,
  excludeUnlimited: json['exclude_unlimited'] as bool?,
  excludeLimited: json['exclude_limited'] as bool?,
  excludeUnique: json['exclude_unique'] as bool?,
  sortByPrice: json['sort_by_price'] as bool?,
  offset: json['offset'] as String?,
  limit: (json['limit'] as num?)?.toInt(),
);

Map<String, dynamic> _$GetBusinessAccountGiftsToJson(
  GetBusinessAccountGifts instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'exclude_unsaved': instance.excludeUnsaved,
  'exclude_saved': instance.excludeSaved,
  'exclude_unlimited': instance.excludeUnlimited,
  'exclude_limited': instance.excludeLimited,
  'exclude_unique': instance.excludeUnique,
  'sort_by_price': instance.sortByPrice,
  'offset': instance.offset,
  'limit': instance.limit,
};

GetBusinessAccountStarBalance _$GetBusinessAccountStarBalanceFromJson(
  Map<String, dynamic> json,
) => GetBusinessAccountStarBalance(
  businessConnectionId: json['business_connection_id'] as String,
);

Map<String, dynamic> _$GetBusinessAccountStarBalanceToJson(
  GetBusinessAccountStarBalance instance,
) => <String, dynamic>{'business_connection_id': instance.businessConnectionId};

GetBusinessConnection _$GetBusinessConnectionFromJson(
  Map<String, dynamic> json,
) => GetBusinessConnection(
  businessConnectionId: json['business_connection_id'] as String,
);

Map<String, dynamic> _$GetBusinessConnectionToJson(
  GetBusinessConnection instance,
) => <String, dynamic>{'business_connection_id': instance.businessConnectionId};

GetChat _$GetChatFromJson(Map<String, dynamic> json) =>
    GetChat(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$GetChatToJson(GetChat instance) => <String, dynamic>{
  'chat_id': instance.chatId,
};

GetChatAdministrators _$GetChatAdministratorsFromJson(
  Map<String, dynamic> json,
) => GetChatAdministrators(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$GetChatAdministratorsToJson(
  GetChatAdministrators instance,
) => <String, dynamic>{'chat_id': instance.chatId};

GetChatMember _$GetChatMemberFromJson(Map<String, dynamic> json) =>
    GetChatMember(
      chatId: (json['chat_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
    );

Map<String, dynamic> _$GetChatMemberToJson(GetChatMember instance) =>
    <String, dynamic>{'chat_id': instance.chatId, 'user_id': instance.userId};

GetChatMemberCount _$GetChatMemberCountFromJson(Map<String, dynamic> json) =>
    GetChatMemberCount(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$GetChatMemberCountToJson(GetChatMemberCount instance) =>
    <String, dynamic>{'chat_id': instance.chatId};

GetChatMenuButton _$GetChatMenuButtonFromJson(Map<String, dynamic> json) =>
    GetChatMenuButton(chatId: (json['chat_id'] as num?)?.toInt());

Map<String, dynamic> _$GetChatMenuButtonToJson(GetChatMenuButton instance) =>
    <String, dynamic>{'chat_id': instance.chatId};

GetCustomEmojiStickers _$GetCustomEmojiStickersFromJson(
  Map<String, dynamic> json,
) => GetCustomEmojiStickers(
  customEmojiIds: (json['custom_emoji_ids'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$GetCustomEmojiStickersToJson(
  GetCustomEmojiStickers instance,
) => <String, dynamic>{'custom_emoji_ids': instance.customEmojiIds};

GetFile _$GetFileFromJson(Map<String, dynamic> json) =>
    GetFile(fileId: json['file_id'] as String);

Map<String, dynamic> _$GetFileToJson(GetFile instance) => <String, dynamic>{
  'file_id': instance.fileId,
};

GetForumTopicIconStickers _$GetForumTopicIconStickersFromJson(
  Map<String, dynamic> json,
) => GetForumTopicIconStickers();

Map<String, dynamic> _$GetForumTopicIconStickersToJson(
  GetForumTopicIconStickers instance,
) => <String, dynamic>{};

GetGameHighScores _$GetGameHighScoresFromJson(Map<String, dynamic> json) =>
    GetGameHighScores(
      userId: (json['user_id'] as num).toInt(),
      chatId: (json['chat_id'] as num?)?.toInt(),
      messageId: (json['message_id'] as num?)?.toInt(),
      inlineMessageId: json['inline_message_id'] as String?,
    );

Map<String, dynamic> _$GetGameHighScoresToJson(GetGameHighScores instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'chat_id': instance.chatId,
      'message_id': instance.messageId,
      'inline_message_id': instance.inlineMessageId,
    };

GetMe _$GetMeFromJson(Map<String, dynamic> json) => GetMe();

Map<String, dynamic> _$GetMeToJson(GetMe instance) => <String, dynamic>{};

GetMyCommands _$GetMyCommandsFromJson(Map<String, dynamic> json) =>
    GetMyCommands(
      scope: json['scope'] == null
          ? null
          : BotCommandScope.fromJson(json['scope'] as Map<String, dynamic>),
      languageCode: json['language_code'] as String?,
    );

Map<String, dynamic> _$GetMyCommandsToJson(GetMyCommands instance) =>
    <String, dynamic>{
      'scope': instance.scope?.toJson(),
      'language_code': instance.languageCode,
    };

GetMyDefaultAdministratorRights _$GetMyDefaultAdministratorRightsFromJson(
  Map<String, dynamic> json,
) =>
    GetMyDefaultAdministratorRights(forChannels: json['for_channels'] as bool?);

Map<String, dynamic> _$GetMyDefaultAdministratorRightsToJson(
  GetMyDefaultAdministratorRights instance,
) => <String, dynamic>{'for_channels': instance.forChannels};

GetMyDescription _$GetMyDescriptionFromJson(Map<String, dynamic> json) =>
    GetMyDescription(languageCode: json['language_code'] as String?);

Map<String, dynamic> _$GetMyDescriptionToJson(GetMyDescription instance) =>
    <String, dynamic>{'language_code': instance.languageCode};

GetMyName _$GetMyNameFromJson(Map<String, dynamic> json) =>
    GetMyName(languageCode: json['language_code'] as String?);

Map<String, dynamic> _$GetMyNameToJson(GetMyName instance) => <String, dynamic>{
  'language_code': instance.languageCode,
};

GetMyShortDescription _$GetMyShortDescriptionFromJson(
  Map<String, dynamic> json,
) => GetMyShortDescription(languageCode: json['language_code'] as String?);

Map<String, dynamic> _$GetMyShortDescriptionToJson(
  GetMyShortDescription instance,
) => <String, dynamic>{'language_code': instance.languageCode};

GetMyStarBalance _$GetMyStarBalanceFromJson(Map<String, dynamic> json) =>
    GetMyStarBalance();

Map<String, dynamic> _$GetMyStarBalanceToJson(GetMyStarBalance instance) =>
    <String, dynamic>{};

GetStarTransactions _$GetStarTransactionsFromJson(Map<String, dynamic> json) =>
    GetStarTransactions(
      offset: (json['offset'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GetStarTransactionsToJson(
  GetStarTransactions instance,
) => <String, dynamic>{'offset': instance.offset, 'limit': instance.limit};

GetStickerSet _$GetStickerSetFromJson(Map<String, dynamic> json) =>
    GetStickerSet(name: json['name'] as String);

Map<String, dynamic> _$GetStickerSetToJson(GetStickerSet instance) =>
    <String, dynamic>{'name': instance.name};

GetUpdates _$GetUpdatesFromJson(Map<String, dynamic> json) => GetUpdates(
  offset: (json['offset'] as num?)?.toInt(),
  limit: (json['limit'] as num?)?.toInt(),
  timeout: (json['timeout'] as num?)?.toInt(),
  allowedUpdates: (json['allowed_updates'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$GetUpdatesToJson(GetUpdates instance) =>
    <String, dynamic>{
      'offset': instance.offset,
      'limit': instance.limit,
      'timeout': instance.timeout,
      'allowed_updates': instance.allowedUpdates,
    };

GetUserChatBoosts _$GetUserChatBoostsFromJson(Map<String, dynamic> json) =>
    GetUserChatBoosts(
      chatId: (json['chat_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
    );

Map<String, dynamic> _$GetUserChatBoostsToJson(GetUserChatBoosts instance) =>
    <String, dynamic>{'chat_id': instance.chatId, 'user_id': instance.userId};

GetUserProfilePhotos _$GetUserProfilePhotosFromJson(
  Map<String, dynamic> json,
) => GetUserProfilePhotos(
  userId: (json['user_id'] as num).toInt(),
  offset: (json['offset'] as num?)?.toInt(),
  limit: (json['limit'] as num?)?.toInt(),
);

Map<String, dynamic> _$GetUserProfilePhotosToJson(
  GetUserProfilePhotos instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'offset': instance.offset,
  'limit': instance.limit,
};

GetWebhookInfo _$GetWebhookInfoFromJson(Map<String, dynamic> json) =>
    GetWebhookInfo();

Map<String, dynamic> _$GetWebhookInfoToJson(GetWebhookInfo instance) =>
    <String, dynamic>{};

GiftPremiumSubscription _$GiftPremiumSubscriptionFromJson(
  Map<String, dynamic> json,
) => GiftPremiumSubscription(
  userId: (json['user_id'] as num).toInt(),
  monthCount: (json['month_count'] as num).toInt(),
  starCount: (json['star_count'] as num).toInt(),
  text: json['text'] as String?,
  textParseMode: json['text_parse_mode'] as String?,
  textEntities: (json['text_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GiftPremiumSubscriptionToJson(
  GiftPremiumSubscription instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'month_count': instance.monthCount,
  'star_count': instance.starCount,
  'text': instance.text,
  'text_parse_mode': instance.textParseMode,
  'text_entities': instance.textEntities?.map((e) => e.toJson()).toList(),
};

HideGeneralForumTopic _$HideGeneralForumTopicFromJson(
  Map<String, dynamic> json,
) => HideGeneralForumTopic(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$HideGeneralForumTopicToJson(
  HideGeneralForumTopic instance,
) => <String, dynamic>{'chat_id': instance.chatId};

LeaveChat _$LeaveChatFromJson(Map<String, dynamic> json) =>
    LeaveChat(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$LeaveChatToJson(LeaveChat instance) => <String, dynamic>{
  'chat_id': instance.chatId,
};

LogOut _$LogOutFromJson(Map<String, dynamic> json) => LogOut();

Map<String, dynamic> _$LogOutToJson(LogOut instance) => <String, dynamic>{};

PinChatMessage _$PinChatMessageFromJson(Map<String, dynamic> json) =>
    PinChatMessage(
      chatId: (json['chat_id'] as num).toInt(),
      messageId: (json['message_id'] as num).toInt(),
      businessConnectionId: json['business_connection_id'] as String?,
      disableNotification: json['disable_notification'] as bool?,
    );

Map<String, dynamic> _$PinChatMessageToJson(PinChatMessage instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_id': instance.messageId,
      'disable_notification': instance.disableNotification,
    };

PostStory _$PostStoryFromJson(Map<String, dynamic> json) => PostStory(
  businessConnectionId: json['business_connection_id'] as String,
  content: InputStoryContent.fromJson(json['content'] as Map<String, dynamic>),
  activePeriod: (json['active_period'] as num).toInt(),
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  areas: (json['areas'] as List<dynamic>?)
      ?.map((e) => StoryArea.fromJson(e as Map<String, dynamic>))
      .toList(),
  postToChatPage: json['post_to_chat_page'] as bool?,
  protectContent: json['protect_content'] as bool?,
);

Map<String, dynamic> _$PostStoryToJson(PostStory instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'content': instance.content.toJson(),
  'active_period': instance.activePeriod,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'areas': instance.areas?.map((e) => e.toJson()).toList(),
  'post_to_chat_page': instance.postToChatPage,
  'protect_content': instance.protectContent,
};

PromoteChatMember _$PromoteChatMemberFromJson(Map<String, dynamic> json) =>
    PromoteChatMember(
      chatId: (json['chat_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      isAnonymous: json['is_anonymous'] as bool?,
      canManageChat: json['can_manage_chat'] as bool?,
      canDeleteMessages: json['can_delete_messages'] as bool?,
      canManageVideoChats: json['can_manage_video_chats'] as bool?,
      canRestrictMembers: json['can_restrict_members'] as bool?,
      canPromoteMembers: json['can_promote_members'] as bool?,
      canChangeInfo: json['can_change_info'] as bool?,
      canInviteUsers: json['can_invite_users'] as bool?,
      canPostStories: json['can_post_stories'] as bool?,
      canEditStories: json['can_edit_stories'] as bool?,
      canDeleteStories: json['can_delete_stories'] as bool?,
      canPostMessages: json['can_post_messages'] as bool?,
      canEditMessages: json['can_edit_messages'] as bool?,
      canPinMessages: json['can_pin_messages'] as bool?,
      canManageTopics: json['can_manage_topics'] as bool?,
      canManageDirectMessages: json['can_manage_direct_messages'] as bool?,
    );

Map<String, dynamic> _$PromoteChatMemberToJson(PromoteChatMember instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'user_id': instance.userId,
      'is_anonymous': instance.isAnonymous,
      'can_manage_chat': instance.canManageChat,
      'can_delete_messages': instance.canDeleteMessages,
      'can_manage_video_chats': instance.canManageVideoChats,
      'can_restrict_members': instance.canRestrictMembers,
      'can_promote_members': instance.canPromoteMembers,
      'can_change_info': instance.canChangeInfo,
      'can_invite_users': instance.canInviteUsers,
      'can_post_stories': instance.canPostStories,
      'can_edit_stories': instance.canEditStories,
      'can_delete_stories': instance.canDeleteStories,
      'can_post_messages': instance.canPostMessages,
      'can_edit_messages': instance.canEditMessages,
      'can_pin_messages': instance.canPinMessages,
      'can_manage_topics': instance.canManageTopics,
      'can_manage_direct_messages': instance.canManageDirectMessages,
    };

ReadBusinessMessage _$ReadBusinessMessageFromJson(Map<String, dynamic> json) =>
    ReadBusinessMessage(
      businessConnectionId: json['business_connection_id'] as String,
      chatId: (json['chat_id'] as num).toInt(),
      messageId: (json['message_id'] as num).toInt(),
    );

Map<String, dynamic> _$ReadBusinessMessageToJson(
  ReadBusinessMessage instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_id': instance.messageId,
};

RefundStarPayment _$RefundStarPaymentFromJson(Map<String, dynamic> json) =>
    RefundStarPayment(
      userId: (json['user_id'] as num).toInt(),
      telegramPaymentChargeId: json['telegram_payment_charge_id'] as String,
    );

Map<String, dynamic> _$RefundStarPaymentToJson(RefundStarPayment instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'telegram_payment_charge_id': instance.telegramPaymentChargeId,
    };

RemoveBusinessAccountProfilePhoto _$RemoveBusinessAccountProfilePhotoFromJson(
  Map<String, dynamic> json,
) => RemoveBusinessAccountProfilePhoto(
  businessConnectionId: json['business_connection_id'] as String,
  isPublic: json['is_public'] as bool?,
);

Map<String, dynamic> _$RemoveBusinessAccountProfilePhotoToJson(
  RemoveBusinessAccountProfilePhoto instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'is_public': instance.isPublic,
};

RemoveChatVerification _$RemoveChatVerificationFromJson(
  Map<String, dynamic> json,
) => RemoveChatVerification(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$RemoveChatVerificationToJson(
  RemoveChatVerification instance,
) => <String, dynamic>{'chat_id': instance.chatId};

RemoveUserVerification _$RemoveUserVerificationFromJson(
  Map<String, dynamic> json,
) => RemoveUserVerification(userId: (json['user_id'] as num).toInt());

Map<String, dynamic> _$RemoveUserVerificationToJson(
  RemoveUserVerification instance,
) => <String, dynamic>{'user_id': instance.userId};

ReopenForumTopic _$ReopenForumTopicFromJson(Map<String, dynamic> json) =>
    ReopenForumTopic(
      chatId: (json['chat_id'] as num).toInt(),
      messageThreadId: (json['message_thread_id'] as num).toInt(),
    );

Map<String, dynamic> _$ReopenForumTopicToJson(ReopenForumTopic instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
    };

ReopenGeneralForumTopic _$ReopenGeneralForumTopicFromJson(
  Map<String, dynamic> json,
) => ReopenGeneralForumTopic(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$ReopenGeneralForumTopicToJson(
  ReopenGeneralForumTopic instance,
) => <String, dynamic>{'chat_id': instance.chatId};

ReplaceStickerInSet _$ReplaceStickerInSetFromJson(Map<String, dynamic> json) =>
    ReplaceStickerInSet(
      userId: (json['user_id'] as num).toInt(),
      name: json['name'] as String,
      oldSticker: json['old_sticker'] as String,
      sticker: InputSticker.fromJson(json['sticker'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReplaceStickerInSetToJson(
  ReplaceStickerInSet instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'name': instance.name,
  'old_sticker': instance.oldSticker,
  'sticker': instance.sticker.toJson(),
};

RestrictChatMember _$RestrictChatMemberFromJson(Map<String, dynamic> json) =>
    RestrictChatMember(
      chatId: (json['chat_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      permissions: ChatPermissions.fromJson(
        json['permissions'] as Map<String, dynamic>,
      ),
      useIndependentChatPermissions:
          json['use_independent_chat_permissions'] as bool?,
      untilDate: (json['until_date'] as num?)?.toInt(),
    );

Map<String, dynamic> _$RestrictChatMemberToJson(
  RestrictChatMember instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'user_id': instance.userId,
  'permissions': instance.permissions.toJson(),
  'use_independent_chat_permissions': instance.useIndependentChatPermissions,
  'until_date': instance.untilDate,
};

RevokeChatInviteLink _$RevokeChatInviteLinkFromJson(
  Map<String, dynamic> json,
) => RevokeChatInviteLink(
  chatId: (json['chat_id'] as num).toInt(),
  inviteLink: json['invite_link'] as String,
);

Map<String, dynamic> _$RevokeChatInviteLinkToJson(
  RevokeChatInviteLink instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'invite_link': instance.inviteLink,
};

SavePreparedInlineMessage _$SavePreparedInlineMessageFromJson(
  Map<String, dynamic> json,
) => SavePreparedInlineMessage(
  userId: (json['user_id'] as num).toInt(),
  result: InlineQueryResult.fromJson(json['result'] as Map<String, dynamic>),
  allowUserChats: json['allow_user_chats'] as bool?,
  allowBotChats: json['allow_bot_chats'] as bool?,
  allowGroupChats: json['allow_group_chats'] as bool?,
  allowChannelChats: json['allow_channel_chats'] as bool?,
);

Map<String, dynamic> _$SavePreparedInlineMessageToJson(
  SavePreparedInlineMessage instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'result': instance.result.toJson(),
  'allow_user_chats': instance.allowUserChats,
  'allow_bot_chats': instance.allowBotChats,
  'allow_group_chats': instance.allowGroupChats,
  'allow_channel_chats': instance.allowChannelChats,
};

SendAnimation _$SendAnimationFromJson(Map<String, dynamic> json) =>
    SendAnimation(
      chatId: (json['chat_id'] as num).toInt(),
      animation: InputFile.fromJson(json['animation'] as Map<String, dynamic>),
      businessConnectionId: json['business_connection_id'] as String?,
      messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
      directMessagesTopicId: (json['direct_messages_topic_id'] as num?)
          ?.toInt(),
      duration: (json['duration'] as num?)?.toInt(),
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      thumbnail: json['thumbnail'] == null
          ? null
          : InputFile.fromJson(json['thumbnail'] as Map<String, dynamic>),
      caption: json['caption'] as String?,
      parseMode: json['parse_mode'] as String?,
      captionEntities: (json['caption_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
      hasSpoiler: json['has_spoiler'] as bool?,
      disableNotification: json['disable_notification'] as bool?,
      protectContent: json['protect_content'] as bool?,
      allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
      messageEffectId: json['message_effect_id'] as String?,
      suggestedPostParameters: json['suggested_post_parameters'] == null
          ? null
          : SuggestedPostParameters.fromJson(
              json['suggested_post_parameters'] as Map<String, dynamic>,
            ),
      replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
      replyMarkup: json['reply_markup'] == null
          ? null
          : InlineKeyboardMarkup.fromJson(
              json['reply_markup'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SendAnimationToJson(
  SendAnimation instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'animation': instance.animation.toJson(),
  'duration': instance.duration,
  'width': instance.width,
  'height': instance.height,
  'thumbnail': instance.thumbnail?.toJson(),
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'has_spoiler': instance.hasSpoiler,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendAudio _$SendAudioFromJson(Map<String, dynamic> json) => SendAudio(
  chatId: (json['chat_id'] as num).toInt(),
  audio: InputFile.fromJson(json['audio'] as Map<String, dynamic>),
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  duration: (json['duration'] as num?)?.toInt(),
  performer: json['performer'] as String?,
  title: json['title'] as String?,
  thumbnail: json['thumbnail'] == null
      ? null
      : InputFile.fromJson(json['thumbnail'] as Map<String, dynamic>),
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendAudioToJson(SendAudio instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'audio': instance.audio.toJson(),
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'duration': instance.duration,
  'performer': instance.performer,
  'title': instance.title,
  'thumbnail': instance.thumbnail?.toJson(),
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendChatAction _$SendChatActionFromJson(Map<String, dynamic> json) =>
    SendChatAction(
      chatId: (json['chat_id'] as num).toInt(),
      action: json['action'] as String,
      businessConnectionId: json['business_connection_id'] as String?,
      messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SendChatActionToJson(SendChatAction instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'action': instance.action,
    };

SendChecklist _$SendChecklistFromJson(Map<String, dynamic> json) =>
    SendChecklist(
      businessConnectionId: json['business_connection_id'] as String,
      chatId: (json['chat_id'] as num).toInt(),
      checklist: json['checklist'] as Map<String, dynamic>,
      disableNotification: json['disable_notification'] as bool?,
      protectContent: json['protect_content'] as bool?,
      messageEffectId: json['message_effect_id'] as String?,
      replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
      replyMarkup: json['reply_markup'] == null
          ? null
          : InlineKeyboardMarkup.fromJson(
              json['reply_markup'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SendChecklistToJson(SendChecklist instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'checklist': instance.checklist,
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'message_effect_id': instance.messageEffectId,
      'reply_parameters': instance.replyParameters,
      'reply_markup': instance.replyMarkup?.toJson(),
    };

SendContact _$SendContactFromJson(Map<String, dynamic> json) => SendContact(
  chatId: (json['chat_id'] as num).toInt(),
  phoneNumber: json['phone_number'] as String,
  firstName: json['first_name'] as String,
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  lastName: json['last_name'] as String?,
  vcard: json['vcard'] as String?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendContactToJson(SendContact instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'phone_number': instance.phoneNumber,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'vcard': instance.vcard,
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'allow_paid_broadcast': instance.allowPaidBroadcast,
      'message_effect_id': instance.messageEffectId,
      'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
      'reply_parameters': instance.replyParameters,
      'reply_markup': instance.replyMarkup?.toJson(),
    };

SendDice _$SendDiceFromJson(Map<String, dynamic> json) => SendDice(
  chatId: (json['chat_id'] as num).toInt(),
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  emoji: json['emoji'] as String?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendDiceToJson(SendDice instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'emoji': instance.emoji,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendDocument _$SendDocumentFromJson(Map<String, dynamic> json) => SendDocument(
  chatId: (json['chat_id'] as num).toInt(),
  document: InputFile.fromJson(json['document'] as Map<String, dynamic>),
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  thumbnail: json['thumbnail'] == null
      ? null
      : InputFile.fromJson(json['thumbnail'] as Map<String, dynamic>),
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  disableContentTypeDetection: json['disable_content_type_detection'] as bool?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendDocumentToJson(
  SendDocument instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'document': instance.document.toJson(),
  'thumbnail': instance.thumbnail?.toJson(),
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'disable_content_type_detection': instance.disableContentTypeDetection,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendGame _$SendGameFromJson(Map<String, dynamic> json) => SendGame(
  chatId: (json['chat_id'] as num).toInt(),
  gameShortName: json['game_short_name'] as String,
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendGameToJson(SendGame instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'game_short_name': instance.gameShortName,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendGift _$SendGiftFromJson(Map<String, dynamic> json) => SendGift(
  giftId: json['gift_id'] as String,
  userId: (json['user_id'] as num?)?.toInt(),
  chatId: (json['chat_id'] as num?)?.toInt(),
  payForUpgrade: json['pay_for_upgrade'] as bool?,
  text: json['text'] as String?,
  textParseMode: json['text_parse_mode'] as String?,
  textEntities: (json['text_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SendGiftToJson(SendGift instance) => <String, dynamic>{
  'user_id': instance.userId,
  'chat_id': instance.chatId,
  'gift_id': instance.giftId,
  'pay_for_upgrade': instance.payForUpgrade,
  'text': instance.text,
  'text_parse_mode': instance.textParseMode,
  'text_entities': instance.textEntities?.map((e) => e.toJson()).toList(),
};

SendInvoice _$SendInvoiceFromJson(Map<String, dynamic> json) => SendInvoice(
  chatId: (json['chat_id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String,
  payload: json['payload'] as String,
  currency: json['currency'] as String,
  prices: (json['prices'] as List<dynamic>)
      .map((e) => LabeledPrice.fromJson(e as Map<String, dynamic>))
      .toList(),
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  providerToken: json['provider_token'] as String?,
  maxTipAmount: (json['max_tip_amount'] as num?)?.toInt(),
  suggestedTipAmounts: (json['suggested_tip_amounts'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  startParameter: json['start_parameter'] as String?,
  providerData: json['provider_data'] as String?,
  photoUrl: json['photo_url'] as String?,
  photoSize: (json['photo_size'] as num?)?.toInt(),
  photoWidth: (json['photo_width'] as num?)?.toInt(),
  photoHeight: (json['photo_height'] as num?)?.toInt(),
  needName: json['need_name'] as bool?,
  needPhoneNumber: json['need_phone_number'] as bool?,
  needEmail: json['need_email'] as bool?,
  needShippingAddress: json['need_shipping_address'] as bool?,
  sendPhoneNumberToProvider: json['send_phone_number_to_provider'] as bool?,
  sendEmailToProvider: json['send_email_to_provider'] as bool?,
  isFlexible: json['is_flexible'] as bool?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendInvoiceToJson(SendInvoice instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'title': instance.title,
      'description': instance.description,
      'payload': instance.payload,
      'provider_token': instance.providerToken,
      'currency': instance.currency,
      'prices': instance.prices.map((e) => e.toJson()).toList(),
      'max_tip_amount': instance.maxTipAmount,
      'suggested_tip_amounts': instance.suggestedTipAmounts,
      'start_parameter': instance.startParameter,
      'provider_data': instance.providerData,
      'photo_url': instance.photoUrl,
      'photo_size': instance.photoSize,
      'photo_width': instance.photoWidth,
      'photo_height': instance.photoHeight,
      'need_name': instance.needName,
      'need_phone_number': instance.needPhoneNumber,
      'need_email': instance.needEmail,
      'need_shipping_address': instance.needShippingAddress,
      'send_phone_number_to_provider': instance.sendPhoneNumberToProvider,
      'send_email_to_provider': instance.sendEmailToProvider,
      'is_flexible': instance.isFlexible,
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'allow_paid_broadcast': instance.allowPaidBroadcast,
      'message_effect_id': instance.messageEffectId,
      'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
      'reply_parameters': instance.replyParameters,
      'reply_markup': instance.replyMarkup?.toJson(),
    };

SendLocation _$SendLocationFromJson(Map<String, dynamic> json) => SendLocation(
  chatId: (json['chat_id'] as num).toInt(),
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  horizontalAccuracy: (json['horizontal_accuracy'] as num?)?.toDouble(),
  livePeriod: (json['live_period'] as num?)?.toInt(),
  heading: (json['heading'] as num?)?.toInt(),
  proximityAlertRadius: (json['proximity_alert_radius'] as num?)?.toInt(),
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendLocationToJson(SendLocation instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'horizontal_accuracy': instance.horizontalAccuracy,
      'live_period': instance.livePeriod,
      'heading': instance.heading,
      'proximity_alert_radius': instance.proximityAlertRadius,
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'allow_paid_broadcast': instance.allowPaidBroadcast,
      'message_effect_id': instance.messageEffectId,
      'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
      'reply_parameters': instance.replyParameters,
      'reply_markup': instance.replyMarkup?.toJson(),
    };

SendMediaGroup _$SendMediaGroupFromJson(Map<String, dynamic> json) =>
    SendMediaGroup(
      chatId: (json['chat_id'] as num).toInt(),
      media: (json['media'] as List<dynamic>)
          .map((e) => InputMediaAudio.fromJson(e as Map<String, dynamic>))
          .toList(),
      businessConnectionId: json['business_connection_id'] as String?,
      messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
      directMessagesTopicId: (json['direct_messages_topic_id'] as num?)
          ?.toInt(),
      disableNotification: json['disable_notification'] as bool?,
      protectContent: json['protect_content'] as bool?,
      allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
      messageEffectId: json['message_effect_id'] as String?,
      replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$SendMediaGroupToJson(SendMediaGroup instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'media': instance.media.map((e) => e.toJson()).toList(),
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'allow_paid_broadcast': instance.allowPaidBroadcast,
      'message_effect_id': instance.messageEffectId,
      'reply_parameters': instance.replyParameters,
    };

SendMessage _$SendMessageFromJson(Map<String, dynamic> json) => SendMessage(
  chatId: (json['chat_id'] as num).toInt(),
  text: json['text'] as String,
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  parseMode: json['parse_mode'] as String?,
  entities: (json['entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  linkPreviewOptions: json['link_preview_options'] == null
      ? null
      : LinkPreviewOptions.fromJson(
          json['link_preview_options'] as Map<String, dynamic>,
        ),
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendMessageToJson(SendMessage instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'text': instance.text,
      'parse_mode': instance.parseMode,
      'entities': instance.entities?.map((e) => e.toJson()).toList(),
      'link_preview_options': instance.linkPreviewOptions?.toJson(),
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'allow_paid_broadcast': instance.allowPaidBroadcast,
      'message_effect_id': instance.messageEffectId,
      'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
      'reply_parameters': instance.replyParameters,
      'reply_markup': instance.replyMarkup?.toJson(),
    };

SendPaidMedia _$SendPaidMediaFromJson(Map<String, dynamic> json) =>
    SendPaidMedia(
      chatId: (json['chat_id'] as num).toInt(),
      starCount: (json['star_count'] as num).toInt(),
      media: (json['media'] as List<dynamic>)
          .map((e) => InputPaidMedia.fromJson(e as Map<String, dynamic>))
          .toList(),
      businessConnectionId: json['business_connection_id'] as String?,
      messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
      directMessagesTopicId: (json['direct_messages_topic_id'] as num?)
          ?.toInt(),
      payload: json['payload'] as String?,
      caption: json['caption'] as String?,
      parseMode: json['parse_mode'] as String?,
      captionEntities: (json['caption_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
      disableNotification: json['disable_notification'] as bool?,
      protectContent: json['protect_content'] as bool?,
      allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
      suggestedPostParameters: json['suggested_post_parameters'] == null
          ? null
          : SuggestedPostParameters.fromJson(
              json['suggested_post_parameters'] as Map<String, dynamic>,
            ),
      replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
      replyMarkup: json['reply_markup'] == null
          ? null
          : InlineKeyboardMarkup.fromJson(
              json['reply_markup'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SendPaidMediaToJson(
  SendPaidMedia instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'star_count': instance.starCount,
  'media': instance.media.map((e) => e.toJson()).toList(),
  'payload': instance.payload,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendPhoto _$SendPhotoFromJson(Map<String, dynamic> json) => SendPhoto(
  chatId: (json['chat_id'] as num).toInt(),
  photo: InputFile.fromJson(json['photo'] as Map<String, dynamic>),
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  hasSpoiler: json['has_spoiler'] as bool?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendPhotoToJson(SendPhoto instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'photo': instance.photo.toJson(),
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'has_spoiler': instance.hasSpoiler,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendPoll _$SendPollFromJson(Map<String, dynamic> json) => SendPoll(
  chatId: (json['chat_id'] as num).toInt(),
  question: json['question'] as String,
  options: (json['options'] as List<dynamic>)
      .map((e) => InputPollOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  questionParseMode: json['question_parse_mode'] as String?,
  questionEntities: (json['question_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  isAnonymous: json['is_anonymous'] as bool?,
  type: json['type'] as String?,
  allowsMultipleAnswers: json['allows_multiple_answers'] as bool?,
  correctOptionId: (json['correct_option_id'] as num?)?.toInt(),
  explanation: json['explanation'] as String?,
  explanationParseMode: json['explanation_parse_mode'] as String?,
  explanationEntities: (json['explanation_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  openPeriod: (json['open_period'] as num?)?.toInt(),
  closeDate: (json['close_date'] as num?)?.toInt(),
  isClosed: json['is_closed'] as bool?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendPollToJson(SendPoll instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'question': instance.question,
  'question_parse_mode': instance.questionParseMode,
  'question_entities': instance.questionEntities
      ?.map((e) => e.toJson())
      .toList(),
  'options': instance.options.map((e) => e.toJson()).toList(),
  'is_anonymous': instance.isAnonymous,
  'type': instance.type,
  'allows_multiple_answers': instance.allowsMultipleAnswers,
  'correct_option_id': instance.correctOptionId,
  'explanation': instance.explanation,
  'explanation_parse_mode': instance.explanationParseMode,
  'explanation_entities': instance.explanationEntities
      ?.map((e) => e.toJson())
      .toList(),
  'open_period': instance.openPeriod,
  'close_date': instance.closeDate,
  'is_closed': instance.isClosed,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendSticker _$SendStickerFromJson(Map<String, dynamic> json) => SendSticker(
  chatId: (json['chat_id'] as num).toInt(),
  sticker: InputFile.fromJson(json['sticker'] as Map<String, dynamic>),
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  emoji: json['emoji'] as String?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendStickerToJson(SendSticker instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'sticker': instance.sticker.toJson(),
      'emoji': instance.emoji,
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'allow_paid_broadcast': instance.allowPaidBroadcast,
      'message_effect_id': instance.messageEffectId,
      'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
      'reply_parameters': instance.replyParameters,
      'reply_markup': instance.replyMarkup?.toJson(),
    };

SendVenue _$SendVenueFromJson(Map<String, dynamic> json) => SendVenue(
  chatId: (json['chat_id'] as num).toInt(),
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  title: json['title'] as String,
  address: json['address'] as String,
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  foursquareId: json['foursquare_id'] as String?,
  foursquareType: json['foursquare_type'] as String?,
  googlePlaceId: json['google_place_id'] as String?,
  googlePlaceType: json['google_place_type'] as String?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendVenueToJson(SendVenue instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'title': instance.title,
  'address': instance.address,
  'foursquare_id': instance.foursquareId,
  'foursquare_type': instance.foursquareType,
  'google_place_id': instance.googlePlaceId,
  'google_place_type': instance.googlePlaceType,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendVideo _$SendVideoFromJson(Map<String, dynamic> json) => SendVideo(
  chatId: (json['chat_id'] as num).toInt(),
  video: InputFile.fromJson(json['video'] as Map<String, dynamic>),
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  duration: (json['duration'] as num?)?.toInt(),
  width: (json['width'] as num?)?.toInt(),
  height: (json['height'] as num?)?.toInt(),
  thumbnail: json['thumbnail'] == null
      ? null
      : InputFile.fromJson(json['thumbnail'] as Map<String, dynamic>),
  cover: json['cover'] == null
      ? null
      : InputFile.fromJson(json['cover'] as Map<String, dynamic>),
  startTimestamp: (json['start_timestamp'] as num?)?.toInt(),
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  hasSpoiler: json['has_spoiler'] as bool?,
  supportsStreaming: json['supports_streaming'] as bool?,
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendVideoToJson(SendVideo instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'video': instance.video.toJson(),
  'duration': instance.duration,
  'width': instance.width,
  'height': instance.height,
  'thumbnail': instance.thumbnail?.toJson(),
  'cover': instance.cover?.toJson(),
  'start_timestamp': instance.startTimestamp,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'has_spoiler': instance.hasSpoiler,
  'supports_streaming': instance.supportsStreaming,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SendVideoNote _$SendVideoNoteFromJson(Map<String, dynamic> json) =>
    SendVideoNote(
      chatId: (json['chat_id'] as num).toInt(),
      videoNote: InputFile.fromJson(json['video_note'] as Map<String, dynamic>),
      businessConnectionId: json['business_connection_id'] as String?,
      messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
      directMessagesTopicId: (json['direct_messages_topic_id'] as num?)
          ?.toInt(),
      duration: (json['duration'] as num?)?.toInt(),
      length: (json['length'] as num?)?.toInt(),
      thumbnail: json['thumbnail'] == null
          ? null
          : InputFile.fromJson(json['thumbnail'] as Map<String, dynamic>),
      disableNotification: json['disable_notification'] as bool?,
      protectContent: json['protect_content'] as bool?,
      allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
      messageEffectId: json['message_effect_id'] as String?,
      suggestedPostParameters: json['suggested_post_parameters'] == null
          ? null
          : SuggestedPostParameters.fromJson(
              json['suggested_post_parameters'] as Map<String, dynamic>,
            ),
      replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
      replyMarkup: json['reply_markup'] == null
          ? null
          : InlineKeyboardMarkup.fromJson(
              json['reply_markup'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SendVideoNoteToJson(SendVideoNote instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_thread_id': instance.messageThreadId,
      'direct_messages_topic_id': instance.directMessagesTopicId,
      'video_note': instance.videoNote.toJson(),
      'duration': instance.duration,
      'length': instance.length,
      'thumbnail': instance.thumbnail?.toJson(),
      'disable_notification': instance.disableNotification,
      'protect_content': instance.protectContent,
      'allow_paid_broadcast': instance.allowPaidBroadcast,
      'message_effect_id': instance.messageEffectId,
      'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
      'reply_parameters': instance.replyParameters,
      'reply_markup': instance.replyMarkup?.toJson(),
    };

SendVoice _$SendVoiceFromJson(Map<String, dynamic> json) => SendVoice(
  chatId: (json['chat_id'] as num).toInt(),
  voice: InputFile.fromJson(json['voice'] as Map<String, dynamic>),
  businessConnectionId: json['business_connection_id'] as String?,
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopicId: (json['direct_messages_topic_id'] as num?)?.toInt(),
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  duration: (json['duration'] as num?)?.toInt(),
  disableNotification: json['disable_notification'] as bool?,
  protectContent: json['protect_content'] as bool?,
  allowPaidBroadcast: json['allow_paid_broadcast'] as bool?,
  messageEffectId: json['message_effect_id'] as String?,
  suggestedPostParameters: json['suggested_post_parameters'] == null
      ? null
      : SuggestedPostParameters.fromJson(
          json['suggested_post_parameters'] as Map<String, dynamic>,
        ),
  replyParameters: json['reply_parameters'] as Map<String, dynamic>?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SendVoiceToJson(SendVoice instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic_id': instance.directMessagesTopicId,
  'voice': instance.voice.toJson(),
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'duration': instance.duration,
  'disable_notification': instance.disableNotification,
  'protect_content': instance.protectContent,
  'allow_paid_broadcast': instance.allowPaidBroadcast,
  'message_effect_id': instance.messageEffectId,
  'suggested_post_parameters': instance.suggestedPostParameters?.toJson(),
  'reply_parameters': instance.replyParameters,
  'reply_markup': instance.replyMarkup?.toJson(),
};

SetBusinessAccountBio _$SetBusinessAccountBioFromJson(
  Map<String, dynamic> json,
) => SetBusinessAccountBio(
  businessConnectionId: json['business_connection_id'] as String,
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$SetBusinessAccountBioToJson(
  SetBusinessAccountBio instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'bio': instance.bio,
};

SetBusinessAccountGiftSettings _$SetBusinessAccountGiftSettingsFromJson(
  Map<String, dynamic> json,
) => SetBusinessAccountGiftSettings(
  businessConnectionId: json['business_connection_id'] as String,
  showGiftButton: json['show_gift_button'] as bool,
  acceptedGiftTypes: AcceptedGiftTypes.fromJson(
    json['accepted_gift_types'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SetBusinessAccountGiftSettingsToJson(
  SetBusinessAccountGiftSettings instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'show_gift_button': instance.showGiftButton,
  'accepted_gift_types': instance.acceptedGiftTypes.toJson(),
};

SetBusinessAccountName _$SetBusinessAccountNameFromJson(
  Map<String, dynamic> json,
) => SetBusinessAccountName(
  businessConnectionId: json['business_connection_id'] as String,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String?,
);

Map<String, dynamic> _$SetBusinessAccountNameToJson(
  SetBusinessAccountName instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
};

SetBusinessAccountProfilePhoto _$SetBusinessAccountProfilePhotoFromJson(
  Map<String, dynamic> json,
) => SetBusinessAccountProfilePhoto(
  businessConnectionId: json['business_connection_id'] as String,
  photo: InputProfilePhoto.fromJson(json['photo'] as Map<String, dynamic>),
  isPublic: json['is_public'] as bool?,
);

Map<String, dynamic> _$SetBusinessAccountProfilePhotoToJson(
  SetBusinessAccountProfilePhoto instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'photo': instance.photo.toJson(),
  'is_public': instance.isPublic,
};

SetBusinessAccountUsername _$SetBusinessAccountUsernameFromJson(
  Map<String, dynamic> json,
) => SetBusinessAccountUsername(
  businessConnectionId: json['business_connection_id'] as String,
  username: json['username'] as String?,
);

Map<String, dynamic> _$SetBusinessAccountUsernameToJson(
  SetBusinessAccountUsername instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'username': instance.username,
};

SetChatAdministratorCustomTitle _$SetChatAdministratorCustomTitleFromJson(
  Map<String, dynamic> json,
) => SetChatAdministratorCustomTitle(
  chatId: (json['chat_id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  customTitle: json['custom_title'] as String,
);

Map<String, dynamic> _$SetChatAdministratorCustomTitleToJson(
  SetChatAdministratorCustomTitle instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'user_id': instance.userId,
  'custom_title': instance.customTitle,
};

SetChatDescription _$SetChatDescriptionFromJson(Map<String, dynamic> json) =>
    SetChatDescription(
      chatId: (json['chat_id'] as num).toInt(),
      description: json['description'] as String?,
    );

Map<String, dynamic> _$SetChatDescriptionToJson(SetChatDescription instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'description': instance.description,
    };

SetChatMenuButton _$SetChatMenuButtonFromJson(Map<String, dynamic> json) =>
    SetChatMenuButton(
      chatId: (json['chat_id'] as num?)?.toInt(),
      menuButton: json['menu_button'] == null
          ? null
          : MenuButton.fromJson(json['menu_button'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SetChatMenuButtonToJson(SetChatMenuButton instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'menu_button': instance.menuButton?.toJson(),
    };

SetChatPermissions _$SetChatPermissionsFromJson(Map<String, dynamic> json) =>
    SetChatPermissions(
      chatId: (json['chat_id'] as num).toInt(),
      permissions: ChatPermissions.fromJson(
        json['permissions'] as Map<String, dynamic>,
      ),
      useIndependentChatPermissions:
          json['use_independent_chat_permissions'] as bool?,
    );

Map<String, dynamic> _$SetChatPermissionsToJson(
  SetChatPermissions instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'permissions': instance.permissions.toJson(),
  'use_independent_chat_permissions': instance.useIndependentChatPermissions,
};

SetChatPhoto _$SetChatPhotoFromJson(Map<String, dynamic> json) => SetChatPhoto(
  chatId: (json['chat_id'] as num).toInt(),
  photo: InputFile.fromJson(json['photo'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SetChatPhotoToJson(SetChatPhoto instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'photo': instance.photo.toJson(),
    };

SetChatStickerSet _$SetChatStickerSetFromJson(Map<String, dynamic> json) =>
    SetChatStickerSet(
      chatId: (json['chat_id'] as num).toInt(),
      stickerSetName: json['sticker_set_name'] as String,
    );

Map<String, dynamic> _$SetChatStickerSetToJson(SetChatStickerSet instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'sticker_set_name': instance.stickerSetName,
    };

SetChatTitle _$SetChatTitleFromJson(Map<String, dynamic> json) => SetChatTitle(
  chatId: (json['chat_id'] as num).toInt(),
  title: json['title'] as String,
);

Map<String, dynamic> _$SetChatTitleToJson(SetChatTitle instance) =>
    <String, dynamic>{'chat_id': instance.chatId, 'title': instance.title};

SetCustomEmojiStickerSetThumbnail _$SetCustomEmojiStickerSetThumbnailFromJson(
  Map<String, dynamic> json,
) => SetCustomEmojiStickerSetThumbnail(
  name: json['name'] as String,
  customEmojiId: json['custom_emoji_id'] as String?,
);

Map<String, dynamic> _$SetCustomEmojiStickerSetThumbnailToJson(
  SetCustomEmojiStickerSetThumbnail instance,
) => <String, dynamic>{
  'name': instance.name,
  'custom_emoji_id': instance.customEmojiId,
};

SetGameScore _$SetGameScoreFromJson(Map<String, dynamic> json) => SetGameScore(
  userId: (json['user_id'] as num).toInt(),
  score: (json['score'] as num).toInt(),
  force: json['force'] as bool?,
  disableEditMessage: json['disable_edit_message'] as bool?,
  chatId: (json['chat_id'] as num?)?.toInt(),
  messageId: (json['message_id'] as num?)?.toInt(),
  inlineMessageId: json['inline_message_id'] as String?,
);

Map<String, dynamic> _$SetGameScoreToJson(SetGameScore instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'score': instance.score,
      'force': instance.force,
      'disable_edit_message': instance.disableEditMessage,
      'chat_id': instance.chatId,
      'message_id': instance.messageId,
      'inline_message_id': instance.inlineMessageId,
    };

SetMessageReaction _$SetMessageReactionFromJson(Map<String, dynamic> json) =>
    SetMessageReaction(
      chatId: (json['chat_id'] as num).toInt(),
      messageId: (json['message_id'] as num).toInt(),
      reaction: (json['reaction'] as List<dynamic>?)
          ?.map((e) => ReactionType.fromJson(e as Map<String, dynamic>))
          .toList(),
      isBig: json['is_big'] as bool?,
    );

Map<String, dynamic> _$SetMessageReactionToJson(SetMessageReaction instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'message_id': instance.messageId,
      'reaction': instance.reaction?.map((e) => e.toJson()).toList(),
      'is_big': instance.isBig,
    };

SetMyCommands _$SetMyCommandsFromJson(Map<String, dynamic> json) =>
    SetMyCommands(
      commands: (json['commands'] as List<dynamic>)
          .map((e) => BotCommand.fromJson(e as Map<String, dynamic>))
          .toList(),
      scope: json['scope'] == null
          ? null
          : BotCommandScope.fromJson(json['scope'] as Map<String, dynamic>),
      languageCode: json['language_code'] as String?,
    );

Map<String, dynamic> _$SetMyCommandsToJson(SetMyCommands instance) =>
    <String, dynamic>{
      'commands': instance.commands.map((e) => e.toJson()).toList(),
      'scope': instance.scope?.toJson(),
      'language_code': instance.languageCode,
    };

SetMyDefaultAdministratorRights _$SetMyDefaultAdministratorRightsFromJson(
  Map<String, dynamic> json,
) => SetMyDefaultAdministratorRights(
  rights: json['rights'] == null
      ? null
      : ChatAdministratorRights.fromJson(
          json['rights'] as Map<String, dynamic>,
        ),
  forChannels: json['for_channels'] as bool?,
);

Map<String, dynamic> _$SetMyDefaultAdministratorRightsToJson(
  SetMyDefaultAdministratorRights instance,
) => <String, dynamic>{
  'rights': instance.rights?.toJson(),
  'for_channels': instance.forChannels,
};

SetMyDescription _$SetMyDescriptionFromJson(Map<String, dynamic> json) =>
    SetMyDescription(
      description: json['description'] as String?,
      languageCode: json['language_code'] as String?,
    );

Map<String, dynamic> _$SetMyDescriptionToJson(SetMyDescription instance) =>
    <String, dynamic>{
      'description': instance.description,
      'language_code': instance.languageCode,
    };

SetMyName _$SetMyNameFromJson(Map<String, dynamic> json) => SetMyName(
  name: json['name'] as String?,
  languageCode: json['language_code'] as String?,
);

Map<String, dynamic> _$SetMyNameToJson(SetMyName instance) => <String, dynamic>{
  'name': instance.name,
  'language_code': instance.languageCode,
};

SetMyShortDescription _$SetMyShortDescriptionFromJson(
  Map<String, dynamic> json,
) => SetMyShortDescription(
  shortDescription: json['short_description'] as String?,
  languageCode: json['language_code'] as String?,
);

Map<String, dynamic> _$SetMyShortDescriptionToJson(
  SetMyShortDescription instance,
) => <String, dynamic>{
  'short_description': instance.shortDescription,
  'language_code': instance.languageCode,
};

SetPassportDataErrors _$SetPassportDataErrorsFromJson(
  Map<String, dynamic> json,
) => SetPassportDataErrors(
  userId: (json['user_id'] as num).toInt(),
  errors: (json['errors'] as List<dynamic>)
      .map((e) => PassportElementError.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SetPassportDataErrorsToJson(
  SetPassportDataErrors instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'errors': instance.errors.map((e) => e.toJson()).toList(),
};

SetStickerEmojiList _$SetStickerEmojiListFromJson(Map<String, dynamic> json) =>
    SetStickerEmojiList(
      sticker: json['sticker'] as String,
      emojiList: (json['emoji_list'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$SetStickerEmojiListToJson(
  SetStickerEmojiList instance,
) => <String, dynamic>{
  'sticker': instance.sticker,
  'emoji_list': instance.emojiList,
};

SetStickerKeywords _$SetStickerKeywordsFromJson(Map<String, dynamic> json) =>
    SetStickerKeywords(
      sticker: json['sticker'] as String,
      keywords: (json['keywords'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$SetStickerKeywordsToJson(SetStickerKeywords instance) =>
    <String, dynamic>{
      'sticker': instance.sticker,
      'keywords': instance.keywords,
    };

SetStickerMaskPosition _$SetStickerMaskPositionFromJson(
  Map<String, dynamic> json,
) => SetStickerMaskPosition(
  sticker: json['sticker'] as String,
  maskPosition: json['mask_position'] == null
      ? null
      : MaskPosition.fromJson(json['mask_position'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SetStickerMaskPositionToJson(
  SetStickerMaskPosition instance,
) => <String, dynamic>{
  'sticker': instance.sticker,
  'mask_position': instance.maskPosition?.toJson(),
};

SetStickerPositionInSet _$SetStickerPositionInSetFromJson(
  Map<String, dynamic> json,
) => SetStickerPositionInSet(
  sticker: json['sticker'] as String,
  position: (json['position'] as num).toInt(),
);

Map<String, dynamic> _$SetStickerPositionInSetToJson(
  SetStickerPositionInSet instance,
) => <String, dynamic>{
  'sticker': instance.sticker,
  'position': instance.position,
};

SetStickerSetThumbnail _$SetStickerSetThumbnailFromJson(
  Map<String, dynamic> json,
) => SetStickerSetThumbnail(
  name: json['name'] as String,
  userId: (json['user_id'] as num).toInt(),
  format: json['format'] as String,
  thumbnail: json['thumbnail'] == null
      ? null
      : InputFile.fromJson(json['thumbnail'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SetStickerSetThumbnailToJson(
  SetStickerSetThumbnail instance,
) => <String, dynamic>{
  'name': instance.name,
  'user_id': instance.userId,
  'thumbnail': instance.thumbnail?.toJson(),
  'format': instance.format,
};

SetStickerSetTitle _$SetStickerSetTitleFromJson(Map<String, dynamic> json) =>
    SetStickerSetTitle(
      name: json['name'] as String,
      title: json['title'] as String,
    );

Map<String, dynamic> _$SetStickerSetTitleToJson(SetStickerSetTitle instance) =>
    <String, dynamic>{'name': instance.name, 'title': instance.title};

SetUserEmojiStatus _$SetUserEmojiStatusFromJson(Map<String, dynamic> json) =>
    SetUserEmojiStatus(
      userId: (json['user_id'] as num).toInt(),
      emojiStatusCustomEmojiId: json['emoji_status_custom_emoji_id'] as String?,
      emojiStatusExpirationDate: (json['emoji_status_expiration_date'] as num?)
          ?.toInt(),
    );

Map<String, dynamic> _$SetUserEmojiStatusToJson(SetUserEmojiStatus instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'emoji_status_custom_emoji_id': instance.emojiStatusCustomEmojiId,
      'emoji_status_expiration_date': instance.emojiStatusExpirationDate,
    };

SetWebhook _$SetWebhookFromJson(Map<String, dynamic> json) => SetWebhook(
  url: json['url'] as String,
  certificate: json['certificate'] == null
      ? null
      : InputFile.fromJson(json['certificate'] as Map<String, dynamic>),
  ipAddress: json['ip_address'] as String?,
  maxConnections: (json['max_connections'] as num?)?.toInt(),
  allowedUpdates: (json['allowed_updates'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  dropPendingUpdates: json['drop_pending_updates'] as bool?,
  secretToken: json['secret_token'] as String?,
);

Map<String, dynamic> _$SetWebhookToJson(SetWebhook instance) =>
    <String, dynamic>{
      'url': instance.url,
      'certificate': instance.certificate?.toJson(),
      'ip_address': instance.ipAddress,
      'max_connections': instance.maxConnections,
      'allowed_updates': instance.allowedUpdates,
      'drop_pending_updates': instance.dropPendingUpdates,
      'secret_token': instance.secretToken,
    };

StopMessageLiveLocation _$StopMessageLiveLocationFromJson(
  Map<String, dynamic> json,
) => StopMessageLiveLocation(
  businessConnectionId: json['business_connection_id'] as String?,
  chatId: (json['chat_id'] as num?)?.toInt(),
  messageId: (json['message_id'] as num?)?.toInt(),
  inlineMessageId: json['inline_message_id'] as String?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$StopMessageLiveLocationToJson(
  StopMessageLiveLocation instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_id': instance.messageId,
  'inline_message_id': instance.inlineMessageId,
  'reply_markup': instance.replyMarkup?.toJson(),
};

StopPoll _$StopPollFromJson(Map<String, dynamic> json) => StopPoll(
  chatId: (json['chat_id'] as num).toInt(),
  messageId: (json['message_id'] as num).toInt(),
  businessConnectionId: json['business_connection_id'] as String?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$StopPollToJson(StopPoll instance) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat_id': instance.chatId,
  'message_id': instance.messageId,
  'reply_markup': instance.replyMarkup?.toJson(),
};

TransferBusinessAccountStars _$TransferBusinessAccountStarsFromJson(
  Map<String, dynamic> json,
) => TransferBusinessAccountStars(
  businessConnectionId: json['business_connection_id'] as String,
  starCount: (json['star_count'] as num).toInt(),
);

Map<String, dynamic> _$TransferBusinessAccountStarsToJson(
  TransferBusinessAccountStars instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'star_count': instance.starCount,
};

TransferGift _$TransferGiftFromJson(Map<String, dynamic> json) => TransferGift(
  businessConnectionId: json['business_connection_id'] as String,
  ownedGiftId: json['owned_gift_id'] as String,
  newOwnerChatId: (json['new_owner_chat_id'] as num).toInt(),
  starCount: (json['star_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$TransferGiftToJson(TransferGift instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'owned_gift_id': instance.ownedGiftId,
      'new_owner_chat_id': instance.newOwnerChatId,
      'star_count': instance.starCount,
    };

UnbanChatMember _$UnbanChatMemberFromJson(Map<String, dynamic> json) =>
    UnbanChatMember(
      chatId: (json['chat_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      onlyIfBanned: json['only_if_banned'] as bool?,
    );

Map<String, dynamic> _$UnbanChatMemberToJson(UnbanChatMember instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'user_id': instance.userId,
      'only_if_banned': instance.onlyIfBanned,
    };

UnbanChatSenderChat _$UnbanChatSenderChatFromJson(Map<String, dynamic> json) =>
    UnbanChatSenderChat(
      chatId: (json['chat_id'] as num).toInt(),
      senderChatId: (json['sender_chat_id'] as num).toInt(),
    );

Map<String, dynamic> _$UnbanChatSenderChatToJson(
  UnbanChatSenderChat instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'sender_chat_id': instance.senderChatId,
};

UnhideGeneralForumTopic _$UnhideGeneralForumTopicFromJson(
  Map<String, dynamic> json,
) => UnhideGeneralForumTopic(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$UnhideGeneralForumTopicToJson(
  UnhideGeneralForumTopic instance,
) => <String, dynamic>{'chat_id': instance.chatId};

UnpinAllChatMessages _$UnpinAllChatMessagesFromJson(
  Map<String, dynamic> json,
) => UnpinAllChatMessages(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$UnpinAllChatMessagesToJson(
  UnpinAllChatMessages instance,
) => <String, dynamic>{'chat_id': instance.chatId};

UnpinAllForumTopicMessages _$UnpinAllForumTopicMessagesFromJson(
  Map<String, dynamic> json,
) => UnpinAllForumTopicMessages(
  chatId: (json['chat_id'] as num).toInt(),
  messageThreadId: (json['message_thread_id'] as num).toInt(),
);

Map<String, dynamic> _$UnpinAllForumTopicMessagesToJson(
  UnpinAllForumTopicMessages instance,
) => <String, dynamic>{
  'chat_id': instance.chatId,
  'message_thread_id': instance.messageThreadId,
};

UnpinAllGeneralForumTopicMessages _$UnpinAllGeneralForumTopicMessagesFromJson(
  Map<String, dynamic> json,
) =>
    UnpinAllGeneralForumTopicMessages(chatId: (json['chat_id'] as num).toInt());

Map<String, dynamic> _$UnpinAllGeneralForumTopicMessagesToJson(
  UnpinAllGeneralForumTopicMessages instance,
) => <String, dynamic>{'chat_id': instance.chatId};

UnpinChatMessage _$UnpinChatMessageFromJson(Map<String, dynamic> json) =>
    UnpinChatMessage(
      chatId: (json['chat_id'] as num).toInt(),
      businessConnectionId: json['business_connection_id'] as String?,
      messageId: (json['message_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UnpinChatMessageToJson(UnpinChatMessage instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'chat_id': instance.chatId,
      'message_id': instance.messageId,
    };

UpgradeGift _$UpgradeGiftFromJson(Map<String, dynamic> json) => UpgradeGift(
  businessConnectionId: json['business_connection_id'] as String,
  ownedGiftId: json['owned_gift_id'] as String,
  keepOriginalDetails: json['keep_original_details'] as bool?,
  starCount: (json['star_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$UpgradeGiftToJson(UpgradeGift instance) =>
    <String, dynamic>{
      'business_connection_id': instance.businessConnectionId,
      'owned_gift_id': instance.ownedGiftId,
      'keep_original_details': instance.keepOriginalDetails,
      'star_count': instance.starCount,
    };

UploadStickerFile _$UploadStickerFileFromJson(Map<String, dynamic> json) =>
    UploadStickerFile(
      userId: (json['user_id'] as num).toInt(),
      sticker: InputFile.fromJson(json['sticker'] as Map<String, dynamic>),
      stickerFormat: json['sticker_format'] as String,
    );

Map<String, dynamic> _$UploadStickerFileToJson(UploadStickerFile instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'sticker': instance.sticker.toJson(),
      'sticker_format': instance.stickerFormat,
    };

VerifyChat _$VerifyChatFromJson(Map<String, dynamic> json) => VerifyChat(
  chatId: (json['chat_id'] as num).toInt(),
  customDescription: json['custom_description'] as String?,
);

Map<String, dynamic> _$VerifyChatToJson(VerifyChat instance) =>
    <String, dynamic>{
      'chat_id': instance.chatId,
      'custom_description': instance.customDescription,
    };

VerifyUser _$VerifyUserFromJson(Map<String, dynamic> json) => VerifyUser(
  userId: (json['user_id'] as num).toInt(),
  customDescription: json['custom_description'] as String?,
);

Map<String, dynamic> _$VerifyUserToJson(VerifyUser instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'custom_description': instance.customDescription,
    };

AcceptedGiftTypes _$AcceptedGiftTypesFromJson(Map<String, dynamic> json) =>
    AcceptedGiftTypes(
      unlimitedGifts: json['unlimited_gifts'] as bool,
      limitedGifts: json['limited_gifts'] as bool,
      uniqueGifts: json['unique_gifts'] as bool,
      premiumSubscription: json['premium_subscription'] as bool,
    );

Map<String, dynamic> _$AcceptedGiftTypesToJson(AcceptedGiftTypes instance) =>
    <String, dynamic>{
      'unlimited_gifts': instance.unlimitedGifts,
      'limited_gifts': instance.limitedGifts,
      'unique_gifts': instance.uniqueGifts,
      'premium_subscription': instance.premiumSubscription,
    };

AffiliateInfo _$AffiliateInfoFromJson(Map<String, dynamic> json) =>
    AffiliateInfo(
      commissionPerMille: (json['commission_per_mille'] as num).toInt(),
      amount: (json['amount'] as num).toInt(),
      affiliateUser: json['affiliate_user'] == null
          ? null
          : User.fromJson(json['affiliate_user'] as Map<String, dynamic>),
      affiliateChat: json['affiliate_chat'] == null
          ? null
          : Chat.fromJson(json['affiliate_chat'] as Map<String, dynamic>),
      nanostarAmount: (json['nanostar_amount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AffiliateInfoToJson(AffiliateInfo instance) =>
    <String, dynamic>{
      'affiliate_user': instance.affiliateUser?.toJson(),
      'affiliate_chat': instance.affiliateChat?.toJson(),
      'commission_per_mille': instance.commissionPerMille,
      'amount': instance.amount,
      'nanostar_amount': instance.nanostarAmount,
    };

Animation _$AnimationFromJson(Map<String, dynamic> json) => Animation(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  width: (json['width'] as num).toInt(),
  height: (json['height'] as num).toInt(),
  duration: (json['duration'] as num).toInt(),
  thumbnail: json['thumbnail'] == null
      ? null
      : PhotoSize.fromJson(json['thumbnail'] as Map<String, dynamic>),
  fileName: json['file_name'] as String?,
  mimeType: json['mime_type'] as String?,
  fileSize: (json['file_size'] as num?)?.toInt(),
);

Map<String, dynamic> _$AnimationToJson(Animation instance) => <String, dynamic>{
  'file_id': instance.fileId,
  'file_unique_id': instance.fileUniqueId,
  'width': instance.width,
  'height': instance.height,
  'duration': instance.duration,
  'thumbnail': instance.thumbnail?.toJson(),
  'file_name': instance.fileName,
  'mime_type': instance.mimeType,
  'file_size': instance.fileSize,
};

Audio _$AudioFromJson(Map<String, dynamic> json) => Audio(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  duration: (json['duration'] as num).toInt(),
  performer: json['performer'] as String?,
  title: json['title'] as String?,
  fileName: json['file_name'] as String?,
  mimeType: json['mime_type'] as String?,
  fileSize: (json['file_size'] as num?)?.toInt(),
  thumbnail: json['thumbnail'] == null
      ? null
      : PhotoSize.fromJson(json['thumbnail'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AudioToJson(Audio instance) => <String, dynamic>{
  'file_id': instance.fileId,
  'file_unique_id': instance.fileUniqueId,
  'duration': instance.duration,
  'performer': instance.performer,
  'title': instance.title,
  'file_name': instance.fileName,
  'mime_type': instance.mimeType,
  'file_size': instance.fileSize,
  'thumbnail': instance.thumbnail?.toJson(),
};

BackgroundFill _$BackgroundFillFromJson(Map<String, dynamic> json) =>
    BackgroundFill();

Map<String, dynamic> _$BackgroundFillToJson(BackgroundFill instance) =>
    <String, dynamic>{};

BackgroundFillFreeformGradient _$BackgroundFillFreeformGradientFromJson(
  Map<String, dynamic> json,
) => BackgroundFillFreeformGradient(
  type: json['type'] as String,
  colors: (json['colors'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$BackgroundFillFreeformGradientToJson(
  BackgroundFillFreeformGradient instance,
) => <String, dynamic>{'type': instance.type, 'colors': instance.colors};

BackgroundFillGradient _$BackgroundFillGradientFromJson(
  Map<String, dynamic> json,
) => BackgroundFillGradient(
  type: json['type'] as String,
  topColor: (json['top_color'] as num).toInt(),
  bottomColor: (json['bottom_color'] as num).toInt(),
  rotationAngle: (json['rotation_angle'] as num).toInt(),
);

Map<String, dynamic> _$BackgroundFillGradientToJson(
  BackgroundFillGradient instance,
) => <String, dynamic>{
  'type': instance.type,
  'top_color': instance.topColor,
  'bottom_color': instance.bottomColor,
  'rotation_angle': instance.rotationAngle,
};

BackgroundFillSolid _$BackgroundFillSolidFromJson(Map<String, dynamic> json) =>
    BackgroundFillSolid(
      type: json['type'] as String,
      color: (json['color'] as num).toInt(),
    );

Map<String, dynamic> _$BackgroundFillSolidToJson(
  BackgroundFillSolid instance,
) => <String, dynamic>{'type': instance.type, 'color': instance.color};

BackgroundType _$BackgroundTypeFromJson(Map<String, dynamic> json) =>
    BackgroundType();

Map<String, dynamic> _$BackgroundTypeToJson(BackgroundType instance) =>
    <String, dynamic>{};

BackgroundTypeChatTheme _$BackgroundTypeChatThemeFromJson(
  Map<String, dynamic> json,
) => BackgroundTypeChatTheme(
  type: json['type'] as String,
  themeName: json['theme_name'] as String,
);

Map<String, dynamic> _$BackgroundTypeChatThemeToJson(
  BackgroundTypeChatTheme instance,
) => <String, dynamic>{'type': instance.type, 'theme_name': instance.themeName};

BackgroundTypeFill _$BackgroundTypeFillFromJson(Map<String, dynamic> json) =>
    BackgroundTypeFill(
      type: json['type'] as String,
      fill: BackgroundFill.fromJson(json['fill'] as Map<String, dynamic>),
      darkThemeDimming: (json['dark_theme_dimming'] as num).toInt(),
    );

Map<String, dynamic> _$BackgroundTypeFillToJson(BackgroundTypeFill instance) =>
    <String, dynamic>{
      'type': instance.type,
      'fill': instance.fill.toJson(),
      'dark_theme_dimming': instance.darkThemeDimming,
    };

BackgroundTypePattern _$BackgroundTypePatternFromJson(
  Map<String, dynamic> json,
) => BackgroundTypePattern(
  type: json['type'] as String,
  document: Document.fromJson(json['document'] as Map<String, dynamic>),
  fill: BackgroundFill.fromJson(json['fill'] as Map<String, dynamic>),
  intensity: (json['intensity'] as num).toInt(),
  isInverted: json['is_inverted'] as bool?,
  isMoving: json['is_moving'] as bool?,
);

Map<String, dynamic> _$BackgroundTypePatternToJson(
  BackgroundTypePattern instance,
) => <String, dynamic>{
  'type': instance.type,
  'document': instance.document.toJson(),
  'fill': instance.fill.toJson(),
  'intensity': instance.intensity,
  'is_inverted': instance.isInverted,
  'is_moving': instance.isMoving,
};

BackgroundTypeWallpaper _$BackgroundTypeWallpaperFromJson(
  Map<String, dynamic> json,
) => BackgroundTypeWallpaper(
  type: json['type'] as String,
  document: Document.fromJson(json['document'] as Map<String, dynamic>),
  darkThemeDimming: (json['dark_theme_dimming'] as num).toInt(),
  isBlurred: json['is_blurred'] as bool?,
  isMoving: json['is_moving'] as bool?,
);

Map<String, dynamic> _$BackgroundTypeWallpaperToJson(
  BackgroundTypeWallpaper instance,
) => <String, dynamic>{
  'type': instance.type,
  'document': instance.document.toJson(),
  'dark_theme_dimming': instance.darkThemeDimming,
  'is_blurred': instance.isBlurred,
  'is_moving': instance.isMoving,
};

Birthdate _$BirthdateFromJson(Map<String, dynamic> json) => Birthdate(
  day: (json['day'] as num).toInt(),
  month: (json['month'] as num).toInt(),
  year: (json['year'] as num?)?.toInt(),
);

Map<String, dynamic> _$BirthdateToJson(Birthdate instance) => <String, dynamic>{
  'day': instance.day,
  'month': instance.month,
  'year': instance.year,
};

BotCommand _$BotCommandFromJson(Map<String, dynamic> json) => BotCommand(
  command: json['command'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$BotCommandToJson(BotCommand instance) =>
    <String, dynamic>{
      'command': instance.command,
      'description': instance.description,
    };

BotCommandScope _$BotCommandScopeFromJson(Map<String, dynamic> json) =>
    BotCommandScope();

Map<String, dynamic> _$BotCommandScopeToJson(BotCommandScope instance) =>
    <String, dynamic>{};

BotCommandScopeAllChatAdministrators
_$BotCommandScopeAllChatAdministratorsFromJson(Map<String, dynamic> json) =>
    BotCommandScopeAllChatAdministrators(type: json['type'] as String);

Map<String, dynamic> _$BotCommandScopeAllChatAdministratorsToJson(
  BotCommandScopeAllChatAdministrators instance,
) => <String, dynamic>{'type': instance.type};

BotCommandScopeAllGroupChats _$BotCommandScopeAllGroupChatsFromJson(
  Map<String, dynamic> json,
) => BotCommandScopeAllGroupChats(type: json['type'] as String);

Map<String, dynamic> _$BotCommandScopeAllGroupChatsToJson(
  BotCommandScopeAllGroupChats instance,
) => <String, dynamic>{'type': instance.type};

BotCommandScopeAllPrivateChats _$BotCommandScopeAllPrivateChatsFromJson(
  Map<String, dynamic> json,
) => BotCommandScopeAllPrivateChats(type: json['type'] as String);

Map<String, dynamic> _$BotCommandScopeAllPrivateChatsToJson(
  BotCommandScopeAllPrivateChats instance,
) => <String, dynamic>{'type': instance.type};

BotCommandScopeChat _$BotCommandScopeChatFromJson(Map<String, dynamic> json) =>
    BotCommandScopeChat(
      type: json['type'] as String,
      chatId: (json['chat_id'] as num).toInt(),
    );

Map<String, dynamic> _$BotCommandScopeChatToJson(
  BotCommandScopeChat instance,
) => <String, dynamic>{'type': instance.type, 'chat_id': instance.chatId};

BotCommandScopeChatAdministrators _$BotCommandScopeChatAdministratorsFromJson(
  Map<String, dynamic> json,
) => BotCommandScopeChatAdministrators(
  type: json['type'] as String,
  chatId: (json['chat_id'] as num).toInt(),
);

Map<String, dynamic> _$BotCommandScopeChatAdministratorsToJson(
  BotCommandScopeChatAdministrators instance,
) => <String, dynamic>{'type': instance.type, 'chat_id': instance.chatId};

BotCommandScopeChatMember _$BotCommandScopeChatMemberFromJson(
  Map<String, dynamic> json,
) => BotCommandScopeChatMember(
  type: json['type'] as String,
  chatId: (json['chat_id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
);

Map<String, dynamic> _$BotCommandScopeChatMemberToJson(
  BotCommandScopeChatMember instance,
) => <String, dynamic>{
  'type': instance.type,
  'chat_id': instance.chatId,
  'user_id': instance.userId,
};

BotCommandScopeDefault _$BotCommandScopeDefaultFromJson(
  Map<String, dynamic> json,
) => BotCommandScopeDefault(type: json['type'] as String);

Map<String, dynamic> _$BotCommandScopeDefaultToJson(
  BotCommandScopeDefault instance,
) => <String, dynamic>{'type': instance.type};

BotDescription _$BotDescriptionFromJson(Map<String, dynamic> json) =>
    BotDescription(description: json['description'] as String);

Map<String, dynamic> _$BotDescriptionToJson(BotDescription instance) =>
    <String, dynamic>{'description': instance.description};

BotName _$BotNameFromJson(Map<String, dynamic> json) =>
    BotName(name: json['name'] as String);

Map<String, dynamic> _$BotNameToJson(BotName instance) => <String, dynamic>{
  'name': instance.name,
};

BotShortDescription _$BotShortDescriptionFromJson(Map<String, dynamic> json) =>
    BotShortDescription(shortDescription: json['short_description'] as String);

Map<String, dynamic> _$BotShortDescriptionToJson(
  BotShortDescription instance,
) => <String, dynamic>{'short_description': instance.shortDescription};

BusinessBotRights _$BusinessBotRightsFromJson(Map<String, dynamic> json) =>
    BusinessBotRights(
      canReply: json['can_reply'] as bool?,
      canReadMessages: json['can_read_messages'] as bool?,
      canDeleteSentMessages: json['can_delete_sent_messages'] as bool?,
      canDeleteAllMessages: json['can_delete_all_messages'] as bool?,
      canEditName: json['can_edit_name'] as bool?,
      canEditBio: json['can_edit_bio'] as bool?,
      canEditProfilePhoto: json['can_edit_profile_photo'] as bool?,
      canEditUsername: json['can_edit_username'] as bool?,
      canChangeGiftSettings: json['can_change_gift_settings'] as bool?,
      canViewGiftsAndStars: json['can_view_gifts_and_stars'] as bool?,
      canConvertGiftsToStars: json['can_convert_gifts_to_stars'] as bool?,
      canTransferAndUpgradeGifts:
          json['can_transfer_and_upgrade_gifts'] as bool?,
      canTransferStars: json['can_transfer_stars'] as bool?,
      canManageStories: json['can_manage_stories'] as bool?,
    );

Map<String, dynamic> _$BusinessBotRightsToJson(BusinessBotRights instance) =>
    <String, dynamic>{
      'can_reply': instance.canReply,
      'can_read_messages': instance.canReadMessages,
      'can_delete_sent_messages': instance.canDeleteSentMessages,
      'can_delete_all_messages': instance.canDeleteAllMessages,
      'can_edit_name': instance.canEditName,
      'can_edit_bio': instance.canEditBio,
      'can_edit_profile_photo': instance.canEditProfilePhoto,
      'can_edit_username': instance.canEditUsername,
      'can_change_gift_settings': instance.canChangeGiftSettings,
      'can_view_gifts_and_stars': instance.canViewGiftsAndStars,
      'can_convert_gifts_to_stars': instance.canConvertGiftsToStars,
      'can_transfer_and_upgrade_gifts': instance.canTransferAndUpgradeGifts,
      'can_transfer_stars': instance.canTransferStars,
      'can_manage_stories': instance.canManageStories,
    };

BusinessConnection _$BusinessConnectionFromJson(Map<String, dynamic> json) =>
    BusinessConnection(
      id: json['id'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      userChatId: (json['user_chat_id'] as num).toInt(),
      date: (json['date'] as num).toInt(),
      isEnabled: json['is_enabled'] as bool,
      rights: json['rights'] == null
          ? null
          : BusinessBotRights.fromJson(json['rights'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BusinessConnectionToJson(BusinessConnection instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user.toJson(),
      'user_chat_id': instance.userChatId,
      'date': instance.date,
      'rights': instance.rights?.toJson(),
      'is_enabled': instance.isEnabled,
    };

BusinessIntro _$BusinessIntroFromJson(Map<String, dynamic> json) =>
    BusinessIntro(
      title: json['title'] as String?,
      message: json['message'] as String?,
      sticker: json['sticker'] == null
          ? null
          : Sticker.fromJson(json['sticker'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BusinessIntroToJson(BusinessIntro instance) =>
    <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
      'sticker': instance.sticker?.toJson(),
    };

BusinessLocation _$BusinessLocationFromJson(Map<String, dynamic> json) =>
    BusinessLocation(
      address: json['address'] as String,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BusinessLocationToJson(BusinessLocation instance) =>
    <String, dynamic>{
      'address': instance.address,
      'location': instance.location?.toJson(),
    };

BusinessMessagesDeleted _$BusinessMessagesDeletedFromJson(
  Map<String, dynamic> json,
) => BusinessMessagesDeleted(
  businessConnectionId: json['business_connection_id'] as String,
  chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
  messageIds: (json['message_ids'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$BusinessMessagesDeletedToJson(
  BusinessMessagesDeleted instance,
) => <String, dynamic>{
  'business_connection_id': instance.businessConnectionId,
  'chat': instance.chat.toJson(),
  'message_ids': instance.messageIds,
};

BusinessOpeningHours _$BusinessOpeningHoursFromJson(
  Map<String, dynamic> json,
) => BusinessOpeningHours(
  timeZoneName: json['time_zone_name'] as String,
  openingHours: (json['opening_hours'] as List<dynamic>)
      .map(
        (e) => BusinessOpeningHoursInterval.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$BusinessOpeningHoursToJson(
  BusinessOpeningHours instance,
) => <String, dynamic>{
  'time_zone_name': instance.timeZoneName,
  'opening_hours': instance.openingHours.map((e) => e.toJson()).toList(),
};

BusinessOpeningHoursInterval _$BusinessOpeningHoursIntervalFromJson(
  Map<String, dynamic> json,
) => BusinessOpeningHoursInterval(
  openingMinute: (json['opening_minute'] as num).toInt(),
  closingMinute: (json['closing_minute'] as num).toInt(),
);

Map<String, dynamic> _$BusinessOpeningHoursIntervalToJson(
  BusinessOpeningHoursInterval instance,
) => <String, dynamic>{
  'opening_minute': instance.openingMinute,
  'closing_minute': instance.closingMinute,
};

CallbackGame _$CallbackGameFromJson(Map<String, dynamic> json) =>
    CallbackGame();

Map<String, dynamic> _$CallbackGameToJson(CallbackGame instance) =>
    <String, dynamic>{};

CallbackQuery _$CallbackQueryFromJson(Map<String, dynamic> json) =>
    CallbackQuery(
      id: json['id'] as String,
      from: User.fromJson(json['from'] as Map<String, dynamic>),
      chatInstance: json['chat_instance'] as String,
      message: json['message'] == null
          ? null
          : MaybeInaccessibleMessage.fromJson(
              json['message'] as Map<String, dynamic>,
            ),
      inlineMessageId: json['inline_message_id'] as String?,
      data: json['data'] as String?,
      gameShortName: json['game_short_name'] as String?,
    );

Map<String, dynamic> _$CallbackQueryToJson(CallbackQuery instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from': instance.from.toJson(),
      'message': instance.message?.toJson(),
      'inline_message_id': instance.inlineMessageId,
      'chat_instance': instance.chatInstance,
      'data': instance.data,
      'game_short_name': instance.gameShortName,
    };

Chat _$ChatFromJson(Map<String, dynamic> json) => Chat(
  id: (json['id'] as num).toInt(),
  type: json['type'] as String,
  title: json['title'] as String?,
  username: json['username'] as String?,
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  isForum: json['is_forum'] as bool?,
  isDirectMessages: json['is_direct_messages'] as bool?,
);

Map<String, dynamic> _$ChatToJson(Chat instance) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'title': instance.title,
  'username': instance.username,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'is_forum': instance.isForum,
  'is_direct_messages': instance.isDirectMessages,
};

ChatAdministratorRights _$ChatAdministratorRightsFromJson(
  Map<String, dynamic> json,
) => ChatAdministratorRights(
  isAnonymous: json['is_anonymous'] as bool,
  canManageChat: json['can_manage_chat'] as bool,
  canDeleteMessages: json['can_delete_messages'] as bool,
  canManageVideoChats: json['can_manage_video_chats'] as bool,
  canRestrictMembers: json['can_restrict_members'] as bool,
  canPromoteMembers: json['can_promote_members'] as bool,
  canChangeInfo: json['can_change_info'] as bool,
  canInviteUsers: json['can_invite_users'] as bool,
  canPostStories: json['can_post_stories'] as bool,
  canEditStories: json['can_edit_stories'] as bool,
  canDeleteStories: json['can_delete_stories'] as bool,
  canPostMessages: json['can_post_messages'] as bool?,
  canEditMessages: json['can_edit_messages'] as bool?,
  canPinMessages: json['can_pin_messages'] as bool?,
  canManageTopics: json['can_manage_topics'] as bool?,
  canManageDirectMessages: json['can_manage_direct_messages'] as bool?,
);

Map<String, dynamic> _$ChatAdministratorRightsToJson(
  ChatAdministratorRights instance,
) => <String, dynamic>{
  'is_anonymous': instance.isAnonymous,
  'can_manage_chat': instance.canManageChat,
  'can_delete_messages': instance.canDeleteMessages,
  'can_manage_video_chats': instance.canManageVideoChats,
  'can_restrict_members': instance.canRestrictMembers,
  'can_promote_members': instance.canPromoteMembers,
  'can_change_info': instance.canChangeInfo,
  'can_invite_users': instance.canInviteUsers,
  'can_post_stories': instance.canPostStories,
  'can_edit_stories': instance.canEditStories,
  'can_delete_stories': instance.canDeleteStories,
  'can_post_messages': instance.canPostMessages,
  'can_edit_messages': instance.canEditMessages,
  'can_pin_messages': instance.canPinMessages,
  'can_manage_topics': instance.canManageTopics,
  'can_manage_direct_messages': instance.canManageDirectMessages,
};

ChatBackground _$ChatBackgroundFromJson(Map<String, dynamic> json) =>
    ChatBackground(
      type: BackgroundType.fromJson(json['type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatBackgroundToJson(ChatBackground instance) =>
    <String, dynamic>{'type': instance.type.toJson()};

ChatBoost _$ChatBoostFromJson(Map<String, dynamic> json) => ChatBoost(
  boostId: json['boost_id'] as String,
  addDate: (json['add_date'] as num).toInt(),
  expirationDate: (json['expiration_date'] as num).toInt(),
  source: ChatBoostSource.fromJson(json['source'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChatBoostToJson(ChatBoost instance) => <String, dynamic>{
  'boost_id': instance.boostId,
  'add_date': instance.addDate,
  'expiration_date': instance.expirationDate,
  'source': instance.source.toJson(),
};

ChatBoostAdded _$ChatBoostAddedFromJson(Map<String, dynamic> json) =>
    ChatBoostAdded(boostCount: (json['boost_count'] as num).toInt());

Map<String, dynamic> _$ChatBoostAddedToJson(ChatBoostAdded instance) =>
    <String, dynamic>{'boost_count': instance.boostCount};

ChatBoostRemoved _$ChatBoostRemovedFromJson(Map<String, dynamic> json) =>
    ChatBoostRemoved(
      chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
      boostId: json['boost_id'] as String,
      removeDate: (json['remove_date'] as num).toInt(),
      source: ChatBoostSource.fromJson(json['source'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatBoostRemovedToJson(ChatBoostRemoved instance) =>
    <String, dynamic>{
      'chat': instance.chat.toJson(),
      'boost_id': instance.boostId,
      'remove_date': instance.removeDate,
      'source': instance.source.toJson(),
    };

ChatBoostSource _$ChatBoostSourceFromJson(Map<String, dynamic> json) =>
    ChatBoostSource();

Map<String, dynamic> _$ChatBoostSourceToJson(ChatBoostSource instance) =>
    <String, dynamic>{};

ChatBoostSourceGiftCode _$ChatBoostSourceGiftCodeFromJson(
  Map<String, dynamic> json,
) => ChatBoostSourceGiftCode(
  source: json['source'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChatBoostSourceGiftCodeToJson(
  ChatBoostSourceGiftCode instance,
) => <String, dynamic>{
  'source': instance.source,
  'user': instance.user.toJson(),
};

ChatBoostSourceGiveaway _$ChatBoostSourceGiveawayFromJson(
  Map<String, dynamic> json,
) => ChatBoostSourceGiveaway(
  source: json['source'] as String,
  giveawayMessageId: (json['giveaway_message_id'] as num).toInt(),
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
  prizeStarCount: (json['prize_star_count'] as num?)?.toInt(),
  isUnclaimed: json['is_unclaimed'] as bool?,
);

Map<String, dynamic> _$ChatBoostSourceGiveawayToJson(
  ChatBoostSourceGiveaway instance,
) => <String, dynamic>{
  'source': instance.source,
  'giveaway_message_id': instance.giveawayMessageId,
  'user': instance.user?.toJson(),
  'prize_star_count': instance.prizeStarCount,
  'is_unclaimed': instance.isUnclaimed,
};

ChatBoostSourcePremium _$ChatBoostSourcePremiumFromJson(
  Map<String, dynamic> json,
) => ChatBoostSourcePremium(
  source: json['source'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChatBoostSourcePremiumToJson(
  ChatBoostSourcePremium instance,
) => <String, dynamic>{
  'source': instance.source,
  'user': instance.user.toJson(),
};

ChatBoostUpdated _$ChatBoostUpdatedFromJson(Map<String, dynamic> json) =>
    ChatBoostUpdated(
      chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
      boost: ChatBoost.fromJson(json['boost'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatBoostUpdatedToJson(ChatBoostUpdated instance) =>
    <String, dynamic>{
      'chat': instance.chat.toJson(),
      'boost': instance.boost.toJson(),
    };

ChatFullInfo _$ChatFullInfoFromJson(Map<String, dynamic> json) => ChatFullInfo(
  id: (json['id'] as num).toInt(),
  type: json['type'] as String,
  accentColorId: (json['accent_color_id'] as num).toInt(),
  maxReactionCount: (json['max_reaction_count'] as num).toInt(),
  acceptedGiftTypes: AcceptedGiftTypes.fromJson(
    json['accepted_gift_types'] as Map<String, dynamic>,
  ),
  title: json['title'] as String?,
  username: json['username'] as String?,
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  isForum: json['is_forum'] as bool?,
  isDirectMessages: json['is_direct_messages'] as bool?,
  photo: json['photo'] == null
      ? null
      : ChatPhoto.fromJson(json['photo'] as Map<String, dynamic>),
  activeUsernames: (json['active_usernames'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  birthdate: json['birthdate'] == null
      ? null
      : Birthdate.fromJson(json['birthdate'] as Map<String, dynamic>),
  businessIntro: json['business_intro'] == null
      ? null
      : BusinessIntro.fromJson(json['business_intro'] as Map<String, dynamic>),
  businessLocation: json['business_location'] == null
      ? null
      : BusinessLocation.fromJson(
          json['business_location'] as Map<String, dynamic>,
        ),
  businessOpeningHours: json['business_opening_hours'] == null
      ? null
      : BusinessOpeningHours.fromJson(
          json['business_opening_hours'] as Map<String, dynamic>,
        ),
  personalChat: json['personal_chat'] == null
      ? null
      : Chat.fromJson(json['personal_chat'] as Map<String, dynamic>),
  parentChat: json['parent_chat'] == null
      ? null
      : Chat.fromJson(json['parent_chat'] as Map<String, dynamic>),
  availableReactions: (json['available_reactions'] as List<dynamic>?)
      ?.map((e) => ReactionType.fromJson(e as Map<String, dynamic>))
      .toList(),
  backgroundCustomEmojiId: json['background_custom_emoji_id'] as String?,
  profileAccentColorId: (json['profile_accent_color_id'] as num?)?.toInt(),
  profileBackgroundCustomEmojiId:
      json['profile_background_custom_emoji_id'] as String?,
  emojiStatusCustomEmojiId: json['emoji_status_custom_emoji_id'] as String?,
  emojiStatusExpirationDate: (json['emoji_status_expiration_date'] as num?)
      ?.toInt(),
  bio: json['bio'] as String?,
  hasPrivateForwards: json['has_private_forwards'] as bool?,
  hasRestrictedVoiceAndVideoMessages:
      json['has_restricted_voice_and_video_messages'] as bool?,
  joinToSendMessages: json['join_to_send_messages'] as bool?,
  joinByRequest: json['join_by_request'] as bool?,
  description: json['description'] as String?,
  inviteLink: json['invite_link'] as String?,
  pinnedMessage: json['pinned_message'] == null
      ? null
      : Message.fromJson(json['pinned_message'] as Map<String, dynamic>),
  permissions: json['permissions'] == null
      ? null
      : ChatPermissions.fromJson(json['permissions'] as Map<String, dynamic>),
  canSendPaidMedia: json['can_send_paid_media'] as bool?,
  slowModeDelay: (json['slow_mode_delay'] as num?)?.toInt(),
  unrestrictBoostCount: (json['unrestrict_boost_count'] as num?)?.toInt(),
  messageAutoDeleteTime: (json['message_auto_delete_time'] as num?)?.toInt(),
  hasAggressiveAntiSpamEnabled:
      json['has_aggressive_anti_spam_enabled'] as bool?,
  hasHiddenMembers: json['has_hidden_members'] as bool?,
  hasProtectedContent: json['has_protected_content'] as bool?,
  hasVisibleHistory: json['has_visible_history'] as bool?,
  stickerSetName: json['sticker_set_name'] as String?,
  canSetStickerSet: json['can_set_sticker_set'] as bool?,
  customEmojiStickerSetName: json['custom_emoji_sticker_set_name'] as String?,
  linkedChatId: (json['linked_chat_id'] as num?)?.toInt(),
  location: json['location'] == null
      ? null
      : ChatLocation.fromJson(json['location'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ChatFullInfoToJson(
  ChatFullInfo instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'title': instance.title,
  'username': instance.username,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'is_forum': instance.isForum,
  'is_direct_messages': instance.isDirectMessages,
  'accent_color_id': instance.accentColorId,
  'max_reaction_count': instance.maxReactionCount,
  'photo': instance.photo?.toJson(),
  'active_usernames': instance.activeUsernames,
  'birthdate': instance.birthdate?.toJson(),
  'business_intro': instance.businessIntro?.toJson(),
  'business_location': instance.businessLocation?.toJson(),
  'business_opening_hours': instance.businessOpeningHours?.toJson(),
  'personal_chat': instance.personalChat?.toJson(),
  'parent_chat': instance.parentChat?.toJson(),
  'available_reactions': instance.availableReactions
      ?.map((e) => e.toJson())
      .toList(),
  'background_custom_emoji_id': instance.backgroundCustomEmojiId,
  'profile_accent_color_id': instance.profileAccentColorId,
  'profile_background_custom_emoji_id': instance.profileBackgroundCustomEmojiId,
  'emoji_status_custom_emoji_id': instance.emojiStatusCustomEmojiId,
  'emoji_status_expiration_date': instance.emojiStatusExpirationDate,
  'bio': instance.bio,
  'has_private_forwards': instance.hasPrivateForwards,
  'has_restricted_voice_and_video_messages':
      instance.hasRestrictedVoiceAndVideoMessages,
  'join_to_send_messages': instance.joinToSendMessages,
  'join_by_request': instance.joinByRequest,
  'description': instance.description,
  'invite_link': instance.inviteLink,
  'pinned_message': instance.pinnedMessage?.toJson(),
  'permissions': instance.permissions?.toJson(),
  'accepted_gift_types': instance.acceptedGiftTypes.toJson(),
  'can_send_paid_media': instance.canSendPaidMedia,
  'slow_mode_delay': instance.slowModeDelay,
  'unrestrict_boost_count': instance.unrestrictBoostCount,
  'message_auto_delete_time': instance.messageAutoDeleteTime,
  'has_aggressive_anti_spam_enabled': instance.hasAggressiveAntiSpamEnabled,
  'has_hidden_members': instance.hasHiddenMembers,
  'has_protected_content': instance.hasProtectedContent,
  'has_visible_history': instance.hasVisibleHistory,
  'sticker_set_name': instance.stickerSetName,
  'can_set_sticker_set': instance.canSetStickerSet,
  'custom_emoji_sticker_set_name': instance.customEmojiStickerSetName,
  'linked_chat_id': instance.linkedChatId,
  'location': instance.location?.toJson(),
};

ChatInviteLink _$ChatInviteLinkFromJson(Map<String, dynamic> json) =>
    ChatInviteLink(
      inviteLink: json['invite_link'] as String,
      creator: User.fromJson(json['creator'] as Map<String, dynamic>),
      createsJoinRequest: json['creates_join_request'] as bool,
      isPrimary: json['is_primary'] as bool,
      isRevoked: json['is_revoked'] as bool,
      name: json['name'] as String?,
      expireDate: (json['expire_date'] as num?)?.toInt(),
      memberLimit: (json['member_limit'] as num?)?.toInt(),
      pendingJoinRequestCount: (json['pending_join_request_count'] as num?)
          ?.toInt(),
      subscriptionPeriod: (json['subscription_period'] as num?)?.toInt(),
      subscriptionPrice: (json['subscription_price'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChatInviteLinkToJson(ChatInviteLink instance) =>
    <String, dynamic>{
      'invite_link': instance.inviteLink,
      'creator': instance.creator.toJson(),
      'creates_join_request': instance.createsJoinRequest,
      'is_primary': instance.isPrimary,
      'is_revoked': instance.isRevoked,
      'name': instance.name,
      'expire_date': instance.expireDate,
      'member_limit': instance.memberLimit,
      'pending_join_request_count': instance.pendingJoinRequestCount,
      'subscription_period': instance.subscriptionPeriod,
      'subscription_price': instance.subscriptionPrice,
    };

ChatJoinRequest _$ChatJoinRequestFromJson(Map<String, dynamic> json) =>
    ChatJoinRequest(
      chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
      from: User.fromJson(json['from'] as Map<String, dynamic>),
      userChatId: (json['user_chat_id'] as num).toInt(),
      date: (json['date'] as num).toInt(),
      bio: json['bio'] as String?,
      inviteLink: json['invite_link'] == null
          ? null
          : ChatInviteLink.fromJson(
              json['invite_link'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ChatJoinRequestToJson(ChatJoinRequest instance) =>
    <String, dynamic>{
      'chat': instance.chat.toJson(),
      'from': instance.from.toJson(),
      'user_chat_id': instance.userChatId,
      'date': instance.date,
      'bio': instance.bio,
      'invite_link': instance.inviteLink?.toJson(),
    };

ChatLocation _$ChatLocationFromJson(Map<String, dynamic> json) => ChatLocation(
  location: Location.fromJson(json['location'] as Map<String, dynamic>),
  address: json['address'] as String,
);

Map<String, dynamic> _$ChatLocationToJson(ChatLocation instance) =>
    <String, dynamic>{
      'location': instance.location.toJson(),
      'address': instance.address,
    };

ChatMember _$ChatMemberFromJson(Map<String, dynamic> json) => ChatMember();

Map<String, dynamic> _$ChatMemberToJson(ChatMember instance) =>
    <String, dynamic>{};

ChatMemberAdministrator _$ChatMemberAdministratorFromJson(
  Map<String, dynamic> json,
) => ChatMemberAdministrator(
  status: json['status'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  canBeEdited: json['can_be_edited'] as bool,
  isAnonymous: json['is_anonymous'] as bool,
  canManageChat: json['can_manage_chat'] as bool,
  canDeleteMessages: json['can_delete_messages'] as bool,
  canManageVideoChats: json['can_manage_video_chats'] as bool,
  canRestrictMembers: json['can_restrict_members'] as bool,
  canPromoteMembers: json['can_promote_members'] as bool,
  canChangeInfo: json['can_change_info'] as bool,
  canInviteUsers: json['can_invite_users'] as bool,
  canPostStories: json['can_post_stories'] as bool,
  canEditStories: json['can_edit_stories'] as bool,
  canDeleteStories: json['can_delete_stories'] as bool,
  canPostMessages: json['can_post_messages'] as bool?,
  canEditMessages: json['can_edit_messages'] as bool?,
  canPinMessages: json['can_pin_messages'] as bool?,
  canManageTopics: json['can_manage_topics'] as bool?,
  canManageDirectMessages: json['can_manage_direct_messages'] as bool?,
  customTitle: json['custom_title'] as String?,
);

Map<String, dynamic> _$ChatMemberAdministratorToJson(
  ChatMemberAdministrator instance,
) => <String, dynamic>{
  'status': instance.status,
  'user': instance.user.toJson(),
  'can_be_edited': instance.canBeEdited,
  'is_anonymous': instance.isAnonymous,
  'can_manage_chat': instance.canManageChat,
  'can_delete_messages': instance.canDeleteMessages,
  'can_manage_video_chats': instance.canManageVideoChats,
  'can_restrict_members': instance.canRestrictMembers,
  'can_promote_members': instance.canPromoteMembers,
  'can_change_info': instance.canChangeInfo,
  'can_invite_users': instance.canInviteUsers,
  'can_post_stories': instance.canPostStories,
  'can_edit_stories': instance.canEditStories,
  'can_delete_stories': instance.canDeleteStories,
  'can_post_messages': instance.canPostMessages,
  'can_edit_messages': instance.canEditMessages,
  'can_pin_messages': instance.canPinMessages,
  'can_manage_topics': instance.canManageTopics,
  'can_manage_direct_messages': instance.canManageDirectMessages,
  'custom_title': instance.customTitle,
};

ChatMemberBanned _$ChatMemberBannedFromJson(Map<String, dynamic> json) =>
    ChatMemberBanned(
      status: json['status'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      untilDate: (json['until_date'] as num).toInt(),
    );

Map<String, dynamic> _$ChatMemberBannedToJson(ChatMemberBanned instance) =>
    <String, dynamic>{
      'status': instance.status,
      'user': instance.user.toJson(),
      'until_date': instance.untilDate,
    };

ChatMemberLeft _$ChatMemberLeftFromJson(Map<String, dynamic> json) =>
    ChatMemberLeft(
      status: json['status'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatMemberLeftToJson(ChatMemberLeft instance) =>
    <String, dynamic>{
      'status': instance.status,
      'user': instance.user.toJson(),
    };

ChatMemberMember _$ChatMemberMemberFromJson(Map<String, dynamic> json) =>
    ChatMemberMember(
      status: json['status'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      untilDate: (json['until_date'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChatMemberMemberToJson(ChatMemberMember instance) =>
    <String, dynamic>{
      'status': instance.status,
      'user': instance.user.toJson(),
      'until_date': instance.untilDate,
    };

ChatMemberOwner _$ChatMemberOwnerFromJson(Map<String, dynamic> json) =>
    ChatMemberOwner(
      status: json['status'] as String,
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      isAnonymous: json['is_anonymous'] as bool,
      customTitle: json['custom_title'] as String?,
    );

Map<String, dynamic> _$ChatMemberOwnerToJson(ChatMemberOwner instance) =>
    <String, dynamic>{
      'status': instance.status,
      'user': instance.user.toJson(),
      'is_anonymous': instance.isAnonymous,
      'custom_title': instance.customTitle,
    };

ChatMemberRestricted _$ChatMemberRestrictedFromJson(
  Map<String, dynamic> json,
) => ChatMemberRestricted(
  status: json['status'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  isMember: json['is_member'] as bool,
  canSendMessages: json['can_send_messages'] as bool,
  canSendAudios: json['can_send_audios'] as bool,
  canSendDocuments: json['can_send_documents'] as bool,
  canSendPhotos: json['can_send_photos'] as bool,
  canSendVideos: json['can_send_videos'] as bool,
  canSendVideoNotes: json['can_send_video_notes'] as bool,
  canSendVoiceNotes: json['can_send_voice_notes'] as bool,
  canSendPolls: json['can_send_polls'] as bool,
  canSendOtherMessages: json['can_send_other_messages'] as bool,
  canAddWebPagePreviews: json['can_add_web_page_previews'] as bool,
  canChangeInfo: json['can_change_info'] as bool,
  canInviteUsers: json['can_invite_users'] as bool,
  canPinMessages: json['can_pin_messages'] as bool,
  canManageTopics: json['can_manage_topics'] as bool,
  untilDate: (json['until_date'] as num).toInt(),
);

Map<String, dynamic> _$ChatMemberRestrictedToJson(
  ChatMemberRestricted instance,
) => <String, dynamic>{
  'status': instance.status,
  'user': instance.user.toJson(),
  'is_member': instance.isMember,
  'can_send_messages': instance.canSendMessages,
  'can_send_audios': instance.canSendAudios,
  'can_send_documents': instance.canSendDocuments,
  'can_send_photos': instance.canSendPhotos,
  'can_send_videos': instance.canSendVideos,
  'can_send_video_notes': instance.canSendVideoNotes,
  'can_send_voice_notes': instance.canSendVoiceNotes,
  'can_send_polls': instance.canSendPolls,
  'can_send_other_messages': instance.canSendOtherMessages,
  'can_add_web_page_previews': instance.canAddWebPagePreviews,
  'can_change_info': instance.canChangeInfo,
  'can_invite_users': instance.canInviteUsers,
  'can_pin_messages': instance.canPinMessages,
  'can_manage_topics': instance.canManageTopics,
  'until_date': instance.untilDate,
};

ChatMemberUpdated _$ChatMemberUpdatedFromJson(Map<String, dynamic> json) =>
    ChatMemberUpdated(
      chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
      from: User.fromJson(json['from'] as Map<String, dynamic>),
      date: (json['date'] as num).toInt(),
      oldChatMember: ChatMember.fromJson(
        json['old_chat_member'] as Map<String, dynamic>,
      ),
      newChatMember: ChatMember.fromJson(
        json['new_chat_member'] as Map<String, dynamic>,
      ),
      inviteLink: json['invite_link'] == null
          ? null
          : ChatInviteLink.fromJson(
              json['invite_link'] as Map<String, dynamic>,
            ),
      viaJoinRequest: json['via_join_request'] as bool?,
      viaChatFolderInviteLink: json['via_chat_folder_invite_link'] as bool?,
    );

Map<String, dynamic> _$ChatMemberUpdatedToJson(ChatMemberUpdated instance) =>
    <String, dynamic>{
      'chat': instance.chat.toJson(),
      'from': instance.from.toJson(),
      'date': instance.date,
      'old_chat_member': instance.oldChatMember.toJson(),
      'new_chat_member': instance.newChatMember.toJson(),
      'invite_link': instance.inviteLink?.toJson(),
      'via_join_request': instance.viaJoinRequest,
      'via_chat_folder_invite_link': instance.viaChatFolderInviteLink,
    };

ChatPermissions _$ChatPermissionsFromJson(Map<String, dynamic> json) =>
    ChatPermissions(
      canSendMessages: json['can_send_messages'] as bool?,
      canSendAudios: json['can_send_audios'] as bool?,
      canSendDocuments: json['can_send_documents'] as bool?,
      canSendPhotos: json['can_send_photos'] as bool?,
      canSendVideos: json['can_send_videos'] as bool?,
      canSendVideoNotes: json['can_send_video_notes'] as bool?,
      canSendVoiceNotes: json['can_send_voice_notes'] as bool?,
      canSendPolls: json['can_send_polls'] as bool?,
      canSendOtherMessages: json['can_send_other_messages'] as bool?,
      canAddWebPagePreviews: json['can_add_web_page_previews'] as bool?,
      canChangeInfo: json['can_change_info'] as bool?,
      canInviteUsers: json['can_invite_users'] as bool?,
      canPinMessages: json['can_pin_messages'] as bool?,
      canManageTopics: json['can_manage_topics'] as bool?,
    );

Map<String, dynamic> _$ChatPermissionsToJson(ChatPermissions instance) =>
    <String, dynamic>{
      'can_send_messages': instance.canSendMessages,
      'can_send_audios': instance.canSendAudios,
      'can_send_documents': instance.canSendDocuments,
      'can_send_photos': instance.canSendPhotos,
      'can_send_videos': instance.canSendVideos,
      'can_send_video_notes': instance.canSendVideoNotes,
      'can_send_voice_notes': instance.canSendVoiceNotes,
      'can_send_polls': instance.canSendPolls,
      'can_send_other_messages': instance.canSendOtherMessages,
      'can_add_web_page_previews': instance.canAddWebPagePreviews,
      'can_change_info': instance.canChangeInfo,
      'can_invite_users': instance.canInviteUsers,
      'can_pin_messages': instance.canPinMessages,
      'can_manage_topics': instance.canManageTopics,
    };

ChatPhoto _$ChatPhotoFromJson(Map<String, dynamic> json) => ChatPhoto(
  smallFileId: json['small_file_id'] as String,
  smallFileUniqueId: json['small_file_unique_id'] as String,
  bigFileId: json['big_file_id'] as String,
  bigFileUniqueId: json['big_file_unique_id'] as String,
);

Map<String, dynamic> _$ChatPhotoToJson(ChatPhoto instance) => <String, dynamic>{
  'small_file_id': instance.smallFileId,
  'small_file_unique_id': instance.smallFileUniqueId,
  'big_file_id': instance.bigFileId,
  'big_file_unique_id': instance.bigFileUniqueId,
};

ChatShared _$ChatSharedFromJson(Map<String, dynamic> json) => ChatShared(
  requestId: (json['request_id'] as num).toInt(),
  chatId: (json['chat_id'] as num).toInt(),
  title: json['title'] as String?,
  username: json['username'] as String?,
  photo: (json['photo'] as List<dynamic>?)
      ?.map((e) => PhotoSize.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ChatSharedToJson(ChatShared instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'chat_id': instance.chatId,
      'title': instance.title,
      'username': instance.username,
      'photo': instance.photo?.map((e) => e.toJson()).toList(),
    };

Checklist _$ChecklistFromJson(Map<String, dynamic> json) => Checklist(
  title: json['title'] as String,
  tasks: (json['tasks'] as List<dynamic>)
      .map((e) => ChecklistTask.fromJson(e as Map<String, dynamic>))
      .toList(),
  titleEntities: (json['title_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  othersCanAddTasks: json['others_can_add_tasks'] as bool?,
  othersCanMarkTasksAsDone: json['others_can_mark_tasks_as_done'] as bool?,
);

Map<String, dynamic> _$ChecklistToJson(Checklist instance) => <String, dynamic>{
  'title': instance.title,
  'title_entities': instance.titleEntities?.map((e) => e.toJson()).toList(),
  'tasks': instance.tasks.map((e) => e.toJson()).toList(),
  'others_can_add_tasks': instance.othersCanAddTasks,
  'others_can_mark_tasks_as_done': instance.othersCanMarkTasksAsDone,
};

ChecklistTask _$ChecklistTaskFromJson(Map<String, dynamic> json) =>
    ChecklistTask(
      id: (json['id'] as num).toInt(),
      text: json['text'] as String,
      textEntities: (json['text_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      completedByUser: json['completed_by_user'] == null
          ? null
          : User.fromJson(json['completed_by_user'] as Map<String, dynamic>),
      completionDate: (json['completion_date'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChecklistTaskToJson(ChecklistTask instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'text_entities': instance.textEntities?.map((e) => e.toJson()).toList(),
      'completed_by_user': instance.completedByUser?.toJson(),
      'completion_date': instance.completionDate,
    };

ChecklistTasksAdded _$ChecklistTasksAddedFromJson(Map<String, dynamic> json) =>
    ChecklistTasksAdded(
      tasks: (json['tasks'] as List<dynamic>)
          .map((e) => ChecklistTask.fromJson(e as Map<String, dynamic>))
          .toList(),
      checklistMessage: json['checklist_message'] == null
          ? null
          : Message.fromJson(json['checklist_message'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChecklistTasksAddedToJson(
  ChecklistTasksAdded instance,
) => <String, dynamic>{
  'checklist_message': instance.checklistMessage?.toJson(),
  'tasks': instance.tasks.map((e) => e.toJson()).toList(),
};

ChecklistTasksDone _$ChecklistTasksDoneFromJson(Map<String, dynamic> json) =>
    ChecklistTasksDone(
      checklistMessage: json['checklist_message'] == null
          ? null
          : Message.fromJson(json['checklist_message'] as Map<String, dynamic>),
      markedAsDoneTaskIds: (json['marked_as_done_task_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      markedAsNotDoneTaskIds:
          (json['marked_as_not_done_task_ids'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList(),
    );

Map<String, dynamic> _$ChecklistTasksDoneToJson(ChecklistTasksDone instance) =>
    <String, dynamic>{
      'checklist_message': instance.checklistMessage?.toJson(),
      'marked_as_done_task_ids': instance.markedAsDoneTaskIds,
      'marked_as_not_done_task_ids': instance.markedAsNotDoneTaskIds,
    };

ChosenInlineResult _$ChosenInlineResultFromJson(Map<String, dynamic> json) =>
    ChosenInlineResult(
      resultId: json['result_id'] as String,
      from: User.fromJson(json['from'] as Map<String, dynamic>),
      query: json['query'] as String,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      inlineMessageId: json['inline_message_id'] as String?,
    );

Map<String, dynamic> _$ChosenInlineResultToJson(ChosenInlineResult instance) =>
    <String, dynamic>{
      'result_id': instance.resultId,
      'from': instance.from.toJson(),
      'location': instance.location?.toJson(),
      'inline_message_id': instance.inlineMessageId,
      'query': instance.query,
    };

Contact _$ContactFromJson(Map<String, dynamic> json) => Contact(
  phoneNumber: json['phone_number'] as String,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String?,
  userId: (json['user_id'] as num?)?.toInt(),
  vcard: json['vcard'] as String?,
);

Map<String, dynamic> _$ContactToJson(Contact instance) => <String, dynamic>{
  'phone_number': instance.phoneNumber,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'user_id': instance.userId,
  'vcard': instance.vcard,
};

CopyTextButton _$CopyTextButtonFromJson(Map<String, dynamic> json) =>
    CopyTextButton(text: json['text'] as String);

Map<String, dynamic> _$CopyTextButtonToJson(CopyTextButton instance) =>
    <String, dynamic>{'text': instance.text};

Dice _$DiceFromJson(Map<String, dynamic> json) =>
    Dice(emoji: json['emoji'] as String, value: (json['value'] as num).toInt());

Map<String, dynamic> _$DiceToJson(Dice instance) => <String, dynamic>{
  'emoji': instance.emoji,
  'value': instance.value,
};

DirectMessagePriceChanged _$DirectMessagePriceChangedFromJson(
  Map<String, dynamic> json,
) => DirectMessagePriceChanged(
  areDirectMessagesEnabled: json['are_direct_messages_enabled'] as bool,
  directMessageStarCount: (json['direct_message_star_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$DirectMessagePriceChangedToJson(
  DirectMessagePriceChanged instance,
) => <String, dynamic>{
  'are_direct_messages_enabled': instance.areDirectMessagesEnabled,
  'direct_message_star_count': instance.directMessageStarCount,
};

DirectMessagesTopic _$DirectMessagesTopicFromJson(Map<String, dynamic> json) =>
    DirectMessagesTopic(
      topicId: (json['topic_id'] as num).toInt(),
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DirectMessagesTopicToJson(
  DirectMessagesTopic instance,
) => <String, dynamic>{
  'topic_id': instance.topicId,
  'user': instance.user?.toJson(),
};

Document _$DocumentFromJson(Map<String, dynamic> json) => Document(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  thumbnail: json['thumbnail'] == null
      ? null
      : PhotoSize.fromJson(json['thumbnail'] as Map<String, dynamic>),
  fileName: json['file_name'] as String?,
  mimeType: json['mime_type'] as String?,
  fileSize: (json['file_size'] as num?)?.toInt(),
);

Map<String, dynamic> _$DocumentToJson(Document instance) => <String, dynamic>{
  'file_id': instance.fileId,
  'file_unique_id': instance.fileUniqueId,
  'thumbnail': instance.thumbnail?.toJson(),
  'file_name': instance.fileName,
  'mime_type': instance.mimeType,
  'file_size': instance.fileSize,
};

EncryptedCredentials _$EncryptedCredentialsFromJson(
  Map<String, dynamic> json,
) => EncryptedCredentials(
  data: json['data'] as String,
  hash: json['hash'] as String,
  secret: json['secret'] as String,
);

Map<String, dynamic> _$EncryptedCredentialsToJson(
  EncryptedCredentials instance,
) => <String, dynamic>{
  'data': instance.data,
  'hash': instance.hash,
  'secret': instance.secret,
};

EncryptedPassportElement _$EncryptedPassportElementFromJson(
  Map<String, dynamic> json,
) => EncryptedPassportElement(
  type: json['type'] as String,
  hash: json['hash'] as String,
  data: json['data'] as String?,
  phoneNumber: json['phone_number'] as String?,
  email: json['email'] as String?,
  files: (json['files'] as List<dynamic>?)
      ?.map((e) => PassportFile.fromJson(e as Map<String, dynamic>))
      .toList(),
  frontSide: json['front_side'] == null
      ? null
      : PassportFile.fromJson(json['front_side'] as Map<String, dynamic>),
  reverseSide: json['reverse_side'] == null
      ? null
      : PassportFile.fromJson(json['reverse_side'] as Map<String, dynamic>),
  selfie: json['selfie'] == null
      ? null
      : PassportFile.fromJson(json['selfie'] as Map<String, dynamic>),
  translation: (json['translation'] as List<dynamic>?)
      ?.map((e) => PassportFile.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EncryptedPassportElementToJson(
  EncryptedPassportElement instance,
) => <String, dynamic>{
  'type': instance.type,
  'data': instance.data,
  'phone_number': instance.phoneNumber,
  'email': instance.email,
  'files': instance.files?.map((e) => e.toJson()).toList(),
  'front_side': instance.frontSide?.toJson(),
  'reverse_side': instance.reverseSide?.toJson(),
  'selfie': instance.selfie?.toJson(),
  'translation': instance.translation?.map((e) => e.toJson()).toList(),
  'hash': instance.hash,
};

ExternalReplyInfo _$ExternalReplyInfoFromJson(Map<String, dynamic> json) =>
    ExternalReplyInfo(
      origin: MessageOrigin.fromJson(json['origin'] as Map<String, dynamic>),
      chat: json['chat'] == null
          ? null
          : Chat.fromJson(json['chat'] as Map<String, dynamic>),
      messageId: (json['message_id'] as num?)?.toInt(),
      linkPreviewOptions: json['link_preview_options'] == null
          ? null
          : LinkPreviewOptions.fromJson(
              json['link_preview_options'] as Map<String, dynamic>,
            ),
      animation: json['animation'] == null
          ? null
          : Animation.fromJson(json['animation'] as Map<String, dynamic>),
      audio: json['audio'] == null
          ? null
          : Audio.fromJson(json['audio'] as Map<String, dynamic>),
      document: json['document'] == null
          ? null
          : Document.fromJson(json['document'] as Map<String, dynamic>),
      paidMedia: json['paid_media'] == null
          ? null
          : PaidMediaInfo.fromJson(json['paid_media'] as Map<String, dynamic>),
      photo: (json['photo'] as List<dynamic>?)
          ?.map((e) => PhotoSize.fromJson(e as Map<String, dynamic>))
          .toList(),
      sticker: json['sticker'] == null
          ? null
          : Sticker.fromJson(json['sticker'] as Map<String, dynamic>),
      story: json['story'] == null
          ? null
          : Story.fromJson(json['story'] as Map<String, dynamic>),
      video: json['video'] == null
          ? null
          : Video.fromJson(json['video'] as Map<String, dynamic>),
      videoNote: json['video_note'] == null
          ? null
          : VideoNote.fromJson(json['video_note'] as Map<String, dynamic>),
      voice: json['voice'] == null
          ? null
          : Voice.fromJson(json['voice'] as Map<String, dynamic>),
      hasMediaSpoiler: json['has_media_spoiler'] as bool?,
      checklist: json['checklist'] == null
          ? null
          : Checklist.fromJson(json['checklist'] as Map<String, dynamic>),
      contact: json['contact'] == null
          ? null
          : Contact.fromJson(json['contact'] as Map<String, dynamic>),
      dice: json['dice'] == null
          ? null
          : Dice.fromJson(json['dice'] as Map<String, dynamic>),
      game: json['game'] == null
          ? null
          : Game.fromJson(json['game'] as Map<String, dynamic>),
      giveaway: json['giveaway'] == null
          ? null
          : Giveaway.fromJson(json['giveaway'] as Map<String, dynamic>),
      giveawayWinners: json['giveaway_winners'] == null
          ? null
          : GiveawayWinners.fromJson(
              json['giveaway_winners'] as Map<String, dynamic>,
            ),
      invoice: json['invoice'] == null
          ? null
          : Invoice.fromJson(json['invoice'] as Map<String, dynamic>),
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      poll: json['poll'] == null
          ? null
          : Poll.fromJson(json['poll'] as Map<String, dynamic>),
      venue: json['venue'] == null
          ? null
          : Venue.fromJson(json['venue'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ExternalReplyInfoToJson(ExternalReplyInfo instance) =>
    <String, dynamic>{
      'origin': instance.origin.toJson(),
      'chat': instance.chat?.toJson(),
      'message_id': instance.messageId,
      'link_preview_options': instance.linkPreviewOptions?.toJson(),
      'animation': instance.animation?.toJson(),
      'audio': instance.audio?.toJson(),
      'document': instance.document?.toJson(),
      'paid_media': instance.paidMedia?.toJson(),
      'photo': instance.photo?.map((e) => e.toJson()).toList(),
      'sticker': instance.sticker?.toJson(),
      'story': instance.story?.toJson(),
      'video': instance.video?.toJson(),
      'video_note': instance.videoNote?.toJson(),
      'voice': instance.voice?.toJson(),
      'has_media_spoiler': instance.hasMediaSpoiler,
      'checklist': instance.checklist?.toJson(),
      'contact': instance.contact?.toJson(),
      'dice': instance.dice?.toJson(),
      'game': instance.game?.toJson(),
      'giveaway': instance.giveaway?.toJson(),
      'giveaway_winners': instance.giveawayWinners?.toJson(),
      'invoice': instance.invoice?.toJson(),
      'location': instance.location?.toJson(),
      'poll': instance.poll?.toJson(),
      'venue': instance.venue?.toJson(),
    };

File _$FileFromJson(Map<String, dynamic> json) => File(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  fileSize: (json['file_size'] as num?)?.toInt(),
  filePath: json['file_path'] as String?,
);

Map<String, dynamic> _$FileToJson(File instance) => <String, dynamic>{
  'file_id': instance.fileId,
  'file_unique_id': instance.fileUniqueId,
  'file_size': instance.fileSize,
  'file_path': instance.filePath,
};

ForceReply _$ForceReplyFromJson(Map<String, dynamic> json) => ForceReply(
  forceReply: json['force_reply'] as bool,
  inputFieldPlaceholder: json['input_field_placeholder'] as String?,
  selective: json['selective'] as bool?,
);

Map<String, dynamic> _$ForceReplyToJson(ForceReply instance) =>
    <String, dynamic>{
      'force_reply': instance.forceReply,
      'input_field_placeholder': instance.inputFieldPlaceholder,
      'selective': instance.selective,
    };

ForumTopic _$ForumTopicFromJson(Map<String, dynamic> json) => ForumTopic(
  messageThreadId: (json['message_thread_id'] as num).toInt(),
  name: json['name'] as String,
  iconColor: (json['icon_color'] as num).toInt(),
  iconCustomEmojiId: json['icon_custom_emoji_id'] as String?,
);

Map<String, dynamic> _$ForumTopicToJson(ForumTopic instance) =>
    <String, dynamic>{
      'message_thread_id': instance.messageThreadId,
      'name': instance.name,
      'icon_color': instance.iconColor,
      'icon_custom_emoji_id': instance.iconCustomEmojiId,
    };

ForumTopicClosed _$ForumTopicClosedFromJson(Map<String, dynamic> json) =>
    ForumTopicClosed();

Map<String, dynamic> _$ForumTopicClosedToJson(ForumTopicClosed instance) =>
    <String, dynamic>{};

ForumTopicCreated _$ForumTopicCreatedFromJson(Map<String, dynamic> json) =>
    ForumTopicCreated(
      name: json['name'] as String,
      iconColor: (json['icon_color'] as num).toInt(),
      iconCustomEmojiId: json['icon_custom_emoji_id'] as String?,
    );

Map<String, dynamic> _$ForumTopicCreatedToJson(ForumTopicCreated instance) =>
    <String, dynamic>{
      'name': instance.name,
      'icon_color': instance.iconColor,
      'icon_custom_emoji_id': instance.iconCustomEmojiId,
    };

ForumTopicEdited _$ForumTopicEditedFromJson(Map<String, dynamic> json) =>
    ForumTopicEdited(
      name: json['name'] as String?,
      iconCustomEmojiId: json['icon_custom_emoji_id'] as String?,
    );

Map<String, dynamic> _$ForumTopicEditedToJson(ForumTopicEdited instance) =>
    <String, dynamic>{
      'name': instance.name,
      'icon_custom_emoji_id': instance.iconCustomEmojiId,
    };

ForumTopicReopened _$ForumTopicReopenedFromJson(Map<String, dynamic> json) =>
    ForumTopicReopened();

Map<String, dynamic> _$ForumTopicReopenedToJson(ForumTopicReopened instance) =>
    <String, dynamic>{};

Game _$GameFromJson(Map<String, dynamic> json) => Game(
  title: json['title'] as String,
  description: json['description'] as String,
  photo: (json['photo'] as List<dynamic>)
      .map((e) => PhotoSize.fromJson(e as Map<String, dynamic>))
      .toList(),
  text: json['text'] as String?,
  textEntities: (json['text_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  animation: json['animation'] == null
      ? null
      : Animation.fromJson(json['animation'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GameToJson(Game instance) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'photo': instance.photo.map((e) => e.toJson()).toList(),
  'text': instance.text,
  'text_entities': instance.textEntities?.map((e) => e.toJson()).toList(),
  'animation': instance.animation?.toJson(),
};

GameHighScore _$GameHighScoreFromJson(Map<String, dynamic> json) =>
    GameHighScore(
      position: (json['position'] as num).toInt(),
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      score: (json['score'] as num).toInt(),
    );

Map<String, dynamic> _$GameHighScoreToJson(GameHighScore instance) =>
    <String, dynamic>{
      'position': instance.position,
      'user': instance.user.toJson(),
      'score': instance.score,
    };

GeneralForumTopicHidden _$GeneralForumTopicHiddenFromJson(
  Map<String, dynamic> json,
) => GeneralForumTopicHidden();

Map<String, dynamic> _$GeneralForumTopicHiddenToJson(
  GeneralForumTopicHidden instance,
) => <String, dynamic>{};

GeneralForumTopicUnhidden _$GeneralForumTopicUnhiddenFromJson(
  Map<String, dynamic> json,
) => GeneralForumTopicUnhidden();

Map<String, dynamic> _$GeneralForumTopicUnhiddenToJson(
  GeneralForumTopicUnhidden instance,
) => <String, dynamic>{};

Gift _$GiftFromJson(Map<String, dynamic> json) => Gift(
  id: json['id'] as String,
  sticker: Sticker.fromJson(json['sticker'] as Map<String, dynamic>),
  starCount: (json['star_count'] as num).toInt(),
  upgradeStarCount: (json['upgrade_star_count'] as num?)?.toInt(),
  totalCount: (json['total_count'] as num?)?.toInt(),
  remainingCount: (json['remaining_count'] as num?)?.toInt(),
  publisherChat: json['publisher_chat'] == null
      ? null
      : Chat.fromJson(json['publisher_chat'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GiftToJson(Gift instance) => <String, dynamic>{
  'id': instance.id,
  'sticker': instance.sticker.toJson(),
  'star_count': instance.starCount,
  'upgrade_star_count': instance.upgradeStarCount,
  'total_count': instance.totalCount,
  'remaining_count': instance.remainingCount,
  'publisher_chat': instance.publisherChat?.toJson(),
};

GiftInfo _$GiftInfoFromJson(Map<String, dynamic> json) => GiftInfo(
  gift: Gift.fromJson(json['gift'] as Map<String, dynamic>),
  ownedGiftId: json['owned_gift_id'] as String?,
  convertStarCount: (json['convert_star_count'] as num?)?.toInt(),
  prepaidUpgradeStarCount: (json['prepaid_upgrade_star_count'] as num?)
      ?.toInt(),
  canBeUpgraded: json['can_be_upgraded'] as bool?,
  text: json['text'] as String?,
  entities: (json['entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  isPrivate: json['is_private'] as bool?,
);

Map<String, dynamic> _$GiftInfoToJson(GiftInfo instance) => <String, dynamic>{
  'gift': instance.gift.toJson(),
  'owned_gift_id': instance.ownedGiftId,
  'convert_star_count': instance.convertStarCount,
  'prepaid_upgrade_star_count': instance.prepaidUpgradeStarCount,
  'can_be_upgraded': instance.canBeUpgraded,
  'text': instance.text,
  'entities': instance.entities?.map((e) => e.toJson()).toList(),
  'is_private': instance.isPrivate,
};

Gifts _$GiftsFromJson(Map<String, dynamic> json) => Gifts(
  gifts: (json['gifts'] as List<dynamic>)
      .map((e) => Gift.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GiftsToJson(Gifts instance) => <String, dynamic>{
  'gifts': instance.gifts.map((e) => e.toJson()).toList(),
};

Giveaway _$GiveawayFromJson(Map<String, dynamic> json) => Giveaway(
  chats: (json['chats'] as List<dynamic>)
      .map((e) => Chat.fromJson(e as Map<String, dynamic>))
      .toList(),
  winnersSelectionDate: (json['winners_selection_date'] as num).toInt(),
  winnerCount: (json['winner_count'] as num).toInt(),
  onlyNewMembers: json['only_new_members'] as bool?,
  hasPublicWinners: json['has_public_winners'] as bool?,
  prizeDescription: json['prize_description'] as String?,
  countryCodes: (json['country_codes'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  prizeStarCount: (json['prize_star_count'] as num?)?.toInt(),
  premiumSubscriptionMonthCount:
      (json['premium_subscription_month_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$GiveawayToJson(Giveaway instance) => <String, dynamic>{
  'chats': instance.chats.map((e) => e.toJson()).toList(),
  'winners_selection_date': instance.winnersSelectionDate,
  'winner_count': instance.winnerCount,
  'only_new_members': instance.onlyNewMembers,
  'has_public_winners': instance.hasPublicWinners,
  'prize_description': instance.prizeDescription,
  'country_codes': instance.countryCodes,
  'prize_star_count': instance.prizeStarCount,
  'premium_subscription_month_count': instance.premiumSubscriptionMonthCount,
};

GiveawayCompleted _$GiveawayCompletedFromJson(Map<String, dynamic> json) =>
    GiveawayCompleted(
      winnerCount: (json['winner_count'] as num).toInt(),
      unclaimedPrizeCount: (json['unclaimed_prize_count'] as num?)?.toInt(),
      giveawayMessage: json['giveaway_message'] == null
          ? null
          : Message.fromJson(json['giveaway_message'] as Map<String, dynamic>),
      isStarGiveaway: json['is_star_giveaway'] as bool?,
    );

Map<String, dynamic> _$GiveawayCompletedToJson(GiveawayCompleted instance) =>
    <String, dynamic>{
      'winner_count': instance.winnerCount,
      'unclaimed_prize_count': instance.unclaimedPrizeCount,
      'giveaway_message': instance.giveawayMessage?.toJson(),
      'is_star_giveaway': instance.isStarGiveaway,
    };

GiveawayCreated _$GiveawayCreatedFromJson(Map<String, dynamic> json) =>
    GiveawayCreated(
      prizeStarCount: (json['prize_star_count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GiveawayCreatedToJson(GiveawayCreated instance) =>
    <String, dynamic>{'prize_star_count': instance.prizeStarCount};

GiveawayWinners _$GiveawayWinnersFromJson(Map<String, dynamic> json) =>
    GiveawayWinners(
      chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
      giveawayMessageId: (json['giveaway_message_id'] as num).toInt(),
      winnersSelectionDate: (json['winners_selection_date'] as num).toInt(),
      winnerCount: (json['winner_count'] as num).toInt(),
      winners: (json['winners'] as List<dynamic>)
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList(),
      additionalChatCount: (json['additional_chat_count'] as num?)?.toInt(),
      prizeStarCount: (json['prize_star_count'] as num?)?.toInt(),
      premiumSubscriptionMonthCount:
          (json['premium_subscription_month_count'] as num?)?.toInt(),
      unclaimedPrizeCount: (json['unclaimed_prize_count'] as num?)?.toInt(),
      onlyNewMembers: json['only_new_members'] as bool?,
      wasRefunded: json['was_refunded'] as bool?,
      prizeDescription: json['prize_description'] as String?,
    );

Map<String, dynamic> _$GiveawayWinnersToJson(
  GiveawayWinners instance,
) => <String, dynamic>{
  'chat': instance.chat.toJson(),
  'giveaway_message_id': instance.giveawayMessageId,
  'winners_selection_date': instance.winnersSelectionDate,
  'winner_count': instance.winnerCount,
  'winners': instance.winners.map((e) => e.toJson()).toList(),
  'additional_chat_count': instance.additionalChatCount,
  'prize_star_count': instance.prizeStarCount,
  'premium_subscription_month_count': instance.premiumSubscriptionMonthCount,
  'unclaimed_prize_count': instance.unclaimedPrizeCount,
  'only_new_members': instance.onlyNewMembers,
  'was_refunded': instance.wasRefunded,
  'prize_description': instance.prizeDescription,
};

InaccessibleMessage _$InaccessibleMessageFromJson(Map<String, dynamic> json) =>
    InaccessibleMessage(
      chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
      messageId: (json['message_id'] as num).toInt(),
      date: (json['date'] as num).toInt(),
    );

Map<String, dynamic> _$InaccessibleMessageToJson(
  InaccessibleMessage instance,
) => <String, dynamic>{
  'chat': instance.chat.toJson(),
  'message_id': instance.messageId,
  'date': instance.date,
};

InlineKeyboardButton _$InlineKeyboardButtonFromJson(
  Map<String, dynamic> json,
) => InlineKeyboardButton(
  text: json['text'] as String,
  url: json['url'] as String?,
  callbackData: json['callback_data'] as String?,
  webApp: json['web_app'] == null
      ? null
      : WebAppInfo.fromJson(json['web_app'] as Map<String, dynamic>),
  loginUrl: json['login_url'] == null
      ? null
      : LoginUrl.fromJson(json['login_url'] as Map<String, dynamic>),
  switchInlineQuery: json['switch_inline_query'] as String?,
  switchInlineQueryCurrentChat:
      json['switch_inline_query_current_chat'] as String?,
  switchInlineQueryChosenChat: json['switch_inline_query_chosen_chat'] == null
      ? null
      : SwitchInlineQueryChosenChat.fromJson(
          json['switch_inline_query_chosen_chat'] as Map<String, dynamic>,
        ),
  copyText: json['copy_text'] == null
      ? null
      : CopyTextButton.fromJson(json['copy_text'] as Map<String, dynamic>),
  callbackGame: json['callback_game'] == null
      ? null
      : CallbackGame.fromJson(json['callback_game'] as Map<String, dynamic>),
  pay: json['pay'] as bool?,
);

Map<String, dynamic> _$InlineKeyboardButtonToJson(
  InlineKeyboardButton instance,
) => <String, dynamic>{
  'text': instance.text,
  'url': instance.url,
  'callback_data': instance.callbackData,
  'web_app': instance.webApp?.toJson(),
  'login_url': instance.loginUrl?.toJson(),
  'switch_inline_query': instance.switchInlineQuery,
  'switch_inline_query_current_chat': instance.switchInlineQueryCurrentChat,
  'switch_inline_query_chosen_chat': instance.switchInlineQueryChosenChat
      ?.toJson(),
  'copy_text': instance.copyText?.toJson(),
  'callback_game': instance.callbackGame?.toJson(),
  'pay': instance.pay,
};

InlineKeyboardMarkup _$InlineKeyboardMarkupFromJson(
  Map<String, dynamic> json,
) => InlineKeyboardMarkup(
  inlineKeyboard: (json['inline_keyboard'] as List<dynamic>)
      .map(
        (e) => (e as List<dynamic>)
            .map(
              (e) => InlineKeyboardButton.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      )
      .toList(),
);

Map<String, dynamic> _$InlineKeyboardMarkupToJson(
  InlineKeyboardMarkup instance,
) => <String, dynamic>{
  'inline_keyboard': instance.inlineKeyboard
      .map((e) => e.map((e) => e.toJson()).toList())
      .toList(),
};

InlineQuery _$InlineQueryFromJson(Map<String, dynamic> json) => InlineQuery(
  id: json['id'] as String,
  from: User.fromJson(json['from'] as Map<String, dynamic>),
  query: json['query'] as String,
  offset: json['offset'] as String,
  chatType: json['chat_type'] as String?,
  location: json['location'] == null
      ? null
      : Location.fromJson(json['location'] as Map<String, dynamic>),
);

Map<String, dynamic> _$InlineQueryToJson(InlineQuery instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from': instance.from.toJson(),
      'query': instance.query,
      'offset': instance.offset,
      'chat_type': instance.chatType,
      'location': instance.location?.toJson(),
    };

InlineQueryResult _$InlineQueryResultFromJson(Map<String, dynamic> json) =>
    InlineQueryResult();

Map<String, dynamic> _$InlineQueryResultToJson(InlineQueryResult instance) =>
    <String, dynamic>{};

InlineQueryResultArticle _$InlineQueryResultArticleFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultArticle(
  type: json['type'] as String,
  id: json['id'] as String,
  title: json['title'] as String,
  inputMessageContent: InputMessageContent.fromJson(
    json['input_message_content'] as Map<String, dynamic>,
  ),
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  url: json['url'] as String?,
  description: json['description'] as String?,
  thumbnailUrl: json['thumbnail_url'] as String?,
  thumbnailWidth: (json['thumbnail_width'] as num?)?.toInt(),
  thumbnailHeight: (json['thumbnail_height'] as num?)?.toInt(),
);

Map<String, dynamic> _$InlineQueryResultArticleToJson(
  InlineQueryResultArticle instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'title': instance.title,
  'input_message_content': instance.inputMessageContent.toJson(),
  'reply_markup': instance.replyMarkup?.toJson(),
  'url': instance.url,
  'description': instance.description,
  'thumbnail_url': instance.thumbnailUrl,
  'thumbnail_width': instance.thumbnailWidth,
  'thumbnail_height': instance.thumbnailHeight,
};

InlineQueryResultAudio _$InlineQueryResultAudioFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultAudio(
  type: json['type'] as String,
  id: json['id'] as String,
  audioUrl: json['audio_url'] as String,
  title: json['title'] as String,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  performer: json['performer'] as String?,
  audioDuration: (json['audio_duration'] as num?)?.toInt(),
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultAudioToJson(
  InlineQueryResultAudio instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'audio_url': instance.audioUrl,
  'title': instance.title,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'performer': instance.performer,
  'audio_duration': instance.audioDuration,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultCachedAudio _$InlineQueryResultCachedAudioFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultCachedAudio(
  type: json['type'] as String,
  id: json['id'] as String,
  audioFileId: json['audio_file_id'] as String,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultCachedAudioToJson(
  InlineQueryResultCachedAudio instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'audio_file_id': instance.audioFileId,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultCachedDocument _$InlineQueryResultCachedDocumentFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultCachedDocument(
  type: json['type'] as String,
  id: json['id'] as String,
  title: json['title'] as String,
  documentFileId: json['document_file_id'] as String,
  description: json['description'] as String?,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultCachedDocumentToJson(
  InlineQueryResultCachedDocument instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'title': instance.title,
  'document_file_id': instance.documentFileId,
  'description': instance.description,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultCachedGif _$InlineQueryResultCachedGifFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultCachedGif(
  type: json['type'] as String,
  id: json['id'] as String,
  gifFileId: json['gif_file_id'] as String,
  title: json['title'] as String?,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultCachedGifToJson(
  InlineQueryResultCachedGif instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'gif_file_id': instance.gifFileId,
  'title': instance.title,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultCachedMpeg4Gif _$InlineQueryResultCachedMpeg4GifFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultCachedMpeg4Gif(
  type: json['type'] as String,
  id: json['id'] as String,
  mpeg4FileId: json['mpeg4_file_id'] as String,
  title: json['title'] as String?,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultCachedMpeg4GifToJson(
  InlineQueryResultCachedMpeg4Gif instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'mpeg4_file_id': instance.mpeg4FileId,
  'title': instance.title,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultCachedPhoto _$InlineQueryResultCachedPhotoFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultCachedPhoto(
  type: json['type'] as String,
  id: json['id'] as String,
  photoFileId: json['photo_file_id'] as String,
  title: json['title'] as String?,
  description: json['description'] as String?,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultCachedPhotoToJson(
  InlineQueryResultCachedPhoto instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'photo_file_id': instance.photoFileId,
  'title': instance.title,
  'description': instance.description,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultCachedSticker _$InlineQueryResultCachedStickerFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultCachedSticker(
  type: json['type'] as String,
  id: json['id'] as String,
  stickerFileId: json['sticker_file_id'] as String,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultCachedStickerToJson(
  InlineQueryResultCachedSticker instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'sticker_file_id': instance.stickerFileId,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultCachedVideo _$InlineQueryResultCachedVideoFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultCachedVideo(
  type: json['type'] as String,
  id: json['id'] as String,
  videoFileId: json['video_file_id'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultCachedVideoToJson(
  InlineQueryResultCachedVideo instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'video_file_id': instance.videoFileId,
  'title': instance.title,
  'description': instance.description,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultCachedVoice _$InlineQueryResultCachedVoiceFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultCachedVoice(
  type: json['type'] as String,
  id: json['id'] as String,
  voiceFileId: json['voice_file_id'] as String,
  title: json['title'] as String,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultCachedVoiceToJson(
  InlineQueryResultCachedVoice instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'voice_file_id': instance.voiceFileId,
  'title': instance.title,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultContact _$InlineQueryResultContactFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultContact(
  type: json['type'] as String,
  id: json['id'] as String,
  phoneNumber: json['phone_number'] as String,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String?,
  vcard: json['vcard'] as String?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
  thumbnailUrl: json['thumbnail_url'] as String?,
  thumbnailWidth: (json['thumbnail_width'] as num?)?.toInt(),
  thumbnailHeight: (json['thumbnail_height'] as num?)?.toInt(),
);

Map<String, dynamic> _$InlineQueryResultContactToJson(
  InlineQueryResultContact instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'phone_number': instance.phoneNumber,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'vcard': instance.vcard,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
  'thumbnail_url': instance.thumbnailUrl,
  'thumbnail_width': instance.thumbnailWidth,
  'thumbnail_height': instance.thumbnailHeight,
};

InlineQueryResultDocument _$InlineQueryResultDocumentFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultDocument(
  type: json['type'] as String,
  id: json['id'] as String,
  title: json['title'] as String,
  documentUrl: json['document_url'] as String,
  mimeType: json['mime_type'] as String,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  description: json['description'] as String?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
  thumbnailUrl: json['thumbnail_url'] as String?,
  thumbnailWidth: (json['thumbnail_width'] as num?)?.toInt(),
  thumbnailHeight: (json['thumbnail_height'] as num?)?.toInt(),
);

Map<String, dynamic> _$InlineQueryResultDocumentToJson(
  InlineQueryResultDocument instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'title': instance.title,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'document_url': instance.documentUrl,
  'mime_type': instance.mimeType,
  'description': instance.description,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
  'thumbnail_url': instance.thumbnailUrl,
  'thumbnail_width': instance.thumbnailWidth,
  'thumbnail_height': instance.thumbnailHeight,
};

InlineQueryResultGame _$InlineQueryResultGameFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultGame(
  type: json['type'] as String,
  id: json['id'] as String,
  gameShortName: json['game_short_name'] as String,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultGameToJson(
  InlineQueryResultGame instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'game_short_name': instance.gameShortName,
  'reply_markup': instance.replyMarkup?.toJson(),
};

InlineQueryResultGif _$InlineQueryResultGifFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultGif(
  type: json['type'] as String,
  id: json['id'] as String,
  gifUrl: json['gif_url'] as String,
  thumbnailUrl: json['thumbnail_url'] as String,
  gifWidth: (json['gif_width'] as num?)?.toInt(),
  gifHeight: (json['gif_height'] as num?)?.toInt(),
  gifDuration: (json['gif_duration'] as num?)?.toInt(),
  thumbnailMimeType: json['thumbnail_mime_type'] as String?,
  title: json['title'] as String?,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultGifToJson(
  InlineQueryResultGif instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'gif_url': instance.gifUrl,
  'gif_width': instance.gifWidth,
  'gif_height': instance.gifHeight,
  'gif_duration': instance.gifDuration,
  'thumbnail_url': instance.thumbnailUrl,
  'thumbnail_mime_type': instance.thumbnailMimeType,
  'title': instance.title,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultLocation _$InlineQueryResultLocationFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultLocation(
  type: json['type'] as String,
  id: json['id'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  title: json['title'] as String,
  horizontalAccuracy: (json['horizontal_accuracy'] as num?)?.toDouble(),
  livePeriod: (json['live_period'] as num?)?.toInt(),
  heading: (json['heading'] as num?)?.toInt(),
  proximityAlertRadius: (json['proximity_alert_radius'] as num?)?.toInt(),
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
  thumbnailUrl: json['thumbnail_url'] as String?,
  thumbnailWidth: (json['thumbnail_width'] as num?)?.toInt(),
  thumbnailHeight: (json['thumbnail_height'] as num?)?.toInt(),
);

Map<String, dynamic> _$InlineQueryResultLocationToJson(
  InlineQueryResultLocation instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'title': instance.title,
  'horizontal_accuracy': instance.horizontalAccuracy,
  'live_period': instance.livePeriod,
  'heading': instance.heading,
  'proximity_alert_radius': instance.proximityAlertRadius,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
  'thumbnail_url': instance.thumbnailUrl,
  'thumbnail_width': instance.thumbnailWidth,
  'thumbnail_height': instance.thumbnailHeight,
};

InlineQueryResultMpeg4Gif _$InlineQueryResultMpeg4GifFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultMpeg4Gif(
  type: json['type'] as String,
  id: json['id'] as String,
  mpeg4Url: json['mpeg4_url'] as String,
  thumbnailUrl: json['thumbnail_url'] as String,
  mpeg4Width: (json['mpeg4_width'] as num?)?.toInt(),
  mpeg4Height: (json['mpeg4_height'] as num?)?.toInt(),
  mpeg4Duration: (json['mpeg4_duration'] as num?)?.toInt(),
  thumbnailMimeType: json['thumbnail_mime_type'] as String?,
  title: json['title'] as String?,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultMpeg4GifToJson(
  InlineQueryResultMpeg4Gif instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'mpeg4_url': instance.mpeg4Url,
  'mpeg4_width': instance.mpeg4Width,
  'mpeg4_height': instance.mpeg4Height,
  'mpeg4_duration': instance.mpeg4Duration,
  'thumbnail_url': instance.thumbnailUrl,
  'thumbnail_mime_type': instance.thumbnailMimeType,
  'title': instance.title,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultPhoto _$InlineQueryResultPhotoFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultPhoto(
  type: json['type'] as String,
  id: json['id'] as String,
  photoUrl: json['photo_url'] as String,
  thumbnailUrl: json['thumbnail_url'] as String,
  photoWidth: (json['photo_width'] as num?)?.toInt(),
  photoHeight: (json['photo_height'] as num?)?.toInt(),
  title: json['title'] as String?,
  description: json['description'] as String?,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultPhotoToJson(
  InlineQueryResultPhoto instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'photo_url': instance.photoUrl,
  'thumbnail_url': instance.thumbnailUrl,
  'photo_width': instance.photoWidth,
  'photo_height': instance.photoHeight,
  'title': instance.title,
  'description': instance.description,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultVenue _$InlineQueryResultVenueFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultVenue(
  type: json['type'] as String,
  id: json['id'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  title: json['title'] as String,
  address: json['address'] as String,
  foursquareId: json['foursquare_id'] as String?,
  foursquareType: json['foursquare_type'] as String?,
  googlePlaceId: json['google_place_id'] as String?,
  googlePlaceType: json['google_place_type'] as String?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
  thumbnailUrl: json['thumbnail_url'] as String?,
  thumbnailWidth: (json['thumbnail_width'] as num?)?.toInt(),
  thumbnailHeight: (json['thumbnail_height'] as num?)?.toInt(),
);

Map<String, dynamic> _$InlineQueryResultVenueToJson(
  InlineQueryResultVenue instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'title': instance.title,
  'address': instance.address,
  'foursquare_id': instance.foursquareId,
  'foursquare_type': instance.foursquareType,
  'google_place_id': instance.googlePlaceId,
  'google_place_type': instance.googlePlaceType,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
  'thumbnail_url': instance.thumbnailUrl,
  'thumbnail_width': instance.thumbnailWidth,
  'thumbnail_height': instance.thumbnailHeight,
};

InlineQueryResultVideo _$InlineQueryResultVideoFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultVideo(
  type: json['type'] as String,
  id: json['id'] as String,
  videoUrl: json['video_url'] as String,
  mimeType: json['mime_type'] as String,
  thumbnailUrl: json['thumbnail_url'] as String,
  title: json['title'] as String,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  videoWidth: (json['video_width'] as num?)?.toInt(),
  videoHeight: (json['video_height'] as num?)?.toInt(),
  videoDuration: (json['video_duration'] as num?)?.toInt(),
  description: json['description'] as String?,
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultVideoToJson(
  InlineQueryResultVideo instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'video_url': instance.videoUrl,
  'mime_type': instance.mimeType,
  'thumbnail_url': instance.thumbnailUrl,
  'title': instance.title,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'video_width': instance.videoWidth,
  'video_height': instance.videoHeight,
  'video_duration': instance.videoDuration,
  'description': instance.description,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultVoice _$InlineQueryResultVoiceFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultVoice(
  type: json['type'] as String,
  id: json['id'] as String,
  voiceUrl: json['voice_url'] as String,
  title: json['title'] as String,
  caption: json['caption'] as String?,
  parseMode: json['parse_mode'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  voiceDuration: (json['voice_duration'] as num?)?.toInt(),
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
  inputMessageContent: json['input_message_content'] == null
      ? null
      : InputMessageContent.fromJson(
          json['input_message_content'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InlineQueryResultVoiceToJson(
  InlineQueryResultVoice instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'voice_url': instance.voiceUrl,
  'title': instance.title,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'voice_duration': instance.voiceDuration,
  'reply_markup': instance.replyMarkup?.toJson(),
  'input_message_content': instance.inputMessageContent?.toJson(),
};

InlineQueryResultsButton _$InlineQueryResultsButtonFromJson(
  Map<String, dynamic> json,
) => InlineQueryResultsButton(
  text: json['text'] as String,
  webApp: json['web_app'] == null
      ? null
      : WebAppInfo.fromJson(json['web_app'] as Map<String, dynamic>),
  startParameter: json['start_parameter'] as String?,
);

Map<String, dynamic> _$InlineQueryResultsButtonToJson(
  InlineQueryResultsButton instance,
) => <String, dynamic>{
  'text': instance.text,
  'web_app': instance.webApp?.toJson(),
  'start_parameter': instance.startParameter,
};

InputChecklist _$InputChecklistFromJson(Map<String, dynamic> json) =>
    InputChecklist(
      title: json['title'] as String,
      tasks: (json['tasks'] as List<dynamic>)
          .map((e) => InputChecklistTask.fromJson(e as Map<String, dynamic>))
          .toList(),
      parseMode: json['parse_mode'] as String?,
      titleEntities: (json['title_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      othersCanAddTasks: json['others_can_add_tasks'] as bool?,
      othersCanMarkTasksAsDone: json['others_can_mark_tasks_as_done'] as bool?,
    );

Map<String, dynamic> _$InputChecklistToJson(InputChecklist instance) =>
    <String, dynamic>{
      'title': instance.title,
      'parse_mode': instance.parseMode,
      'title_entities': instance.titleEntities?.map((e) => e.toJson()).toList(),
      'tasks': instance.tasks.map((e) => e.toJson()).toList(),
      'others_can_add_tasks': instance.othersCanAddTasks,
      'others_can_mark_tasks_as_done': instance.othersCanMarkTasksAsDone,
    };

InputChecklistTask _$InputChecklistTaskFromJson(Map<String, dynamic> json) =>
    InputChecklistTask(
      id: (json['id'] as num).toInt(),
      text: json['text'] as String,
      parseMode: json['parse_mode'] as String?,
      textEntities: (json['text_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InputChecklistTaskToJson(InputChecklistTask instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'parse_mode': instance.parseMode,
      'text_entities': instance.textEntities?.map((e) => e.toJson()).toList(),
    };

InputContactMessageContent _$InputContactMessageContentFromJson(
  Map<String, dynamic> json,
) => InputContactMessageContent(
  phoneNumber: json['phone_number'] as String,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String?,
  vcard: json['vcard'] as String?,
);

Map<String, dynamic> _$InputContactMessageContentToJson(
  InputContactMessageContent instance,
) => <String, dynamic>{
  'phone_number': instance.phoneNumber,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'vcard': instance.vcard,
};

InputFile _$InputFileFromJson(Map<String, dynamic> json) => InputFile();

Map<String, dynamic> _$InputFileToJson(InputFile instance) =>
    <String, dynamic>{};

InputInvoiceMessageContent _$InputInvoiceMessageContentFromJson(
  Map<String, dynamic> json,
) => InputInvoiceMessageContent(
  title: json['title'] as String,
  description: json['description'] as String,
  payload: json['payload'] as String,
  currency: json['currency'] as String,
  prices: (json['prices'] as List<dynamic>)
      .map((e) => LabeledPrice.fromJson(e as Map<String, dynamic>))
      .toList(),
  providerToken: json['provider_token'] as String?,
  maxTipAmount: (json['max_tip_amount'] as num?)?.toInt(),
  suggestedTipAmounts: (json['suggested_tip_amounts'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  providerData: json['provider_data'] as String?,
  photoUrl: json['photo_url'] as String?,
  photoSize: (json['photo_size'] as num?)?.toInt(),
  photoWidth: (json['photo_width'] as num?)?.toInt(),
  photoHeight: (json['photo_height'] as num?)?.toInt(),
  needName: json['need_name'] as bool?,
  needPhoneNumber: json['need_phone_number'] as bool?,
  needEmail: json['need_email'] as bool?,
  needShippingAddress: json['need_shipping_address'] as bool?,
  sendPhoneNumberToProvider: json['send_phone_number_to_provider'] as bool?,
  sendEmailToProvider: json['send_email_to_provider'] as bool?,
  isFlexible: json['is_flexible'] as bool?,
);

Map<String, dynamic> _$InputInvoiceMessageContentToJson(
  InputInvoiceMessageContent instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'payload': instance.payload,
  'provider_token': instance.providerToken,
  'currency': instance.currency,
  'prices': instance.prices.map((e) => e.toJson()).toList(),
  'max_tip_amount': instance.maxTipAmount,
  'suggested_tip_amounts': instance.suggestedTipAmounts,
  'provider_data': instance.providerData,
  'photo_url': instance.photoUrl,
  'photo_size': instance.photoSize,
  'photo_width': instance.photoWidth,
  'photo_height': instance.photoHeight,
  'need_name': instance.needName,
  'need_phone_number': instance.needPhoneNumber,
  'need_email': instance.needEmail,
  'need_shipping_address': instance.needShippingAddress,
  'send_phone_number_to_provider': instance.sendPhoneNumberToProvider,
  'send_email_to_provider': instance.sendEmailToProvider,
  'is_flexible': instance.isFlexible,
};

InputLocationMessageContent _$InputLocationMessageContentFromJson(
  Map<String, dynamic> json,
) => InputLocationMessageContent(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  horizontalAccuracy: (json['horizontal_accuracy'] as num?)?.toDouble(),
  livePeriod: (json['live_period'] as num?)?.toInt(),
  heading: (json['heading'] as num?)?.toInt(),
  proximityAlertRadius: (json['proximity_alert_radius'] as num?)?.toInt(),
);

Map<String, dynamic> _$InputLocationMessageContentToJson(
  InputLocationMessageContent instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'horizontal_accuracy': instance.horizontalAccuracy,
  'live_period': instance.livePeriod,
  'heading': instance.heading,
  'proximity_alert_radius': instance.proximityAlertRadius,
};

InputMedia _$InputMediaFromJson(Map<String, dynamic> json) => InputMedia();

Map<String, dynamic> _$InputMediaToJson(InputMedia instance) =>
    <String, dynamic>{};

InputMediaAnimation _$InputMediaAnimationFromJson(Map<String, dynamic> json) =>
    InputMediaAnimation(
      type: json['type'] as String,
      media: json['media'] as String,
      thumbnail: json['thumbnail'] as String?,
      caption: json['caption'] as String?,
      parseMode: json['parse_mode'] as String?,
      captionEntities: (json['caption_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      duration: (json['duration'] as num?)?.toInt(),
      hasSpoiler: json['has_spoiler'] as bool?,
    );

Map<String, dynamic> _$InputMediaAnimationToJson(
  InputMediaAnimation instance,
) => <String, dynamic>{
  'type': instance.type,
  'media': instance.media,
  'thumbnail': instance.thumbnail,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'width': instance.width,
  'height': instance.height,
  'duration': instance.duration,
  'has_spoiler': instance.hasSpoiler,
};

InputMediaAudio _$InputMediaAudioFromJson(Map<String, dynamic> json) =>
    InputMediaAudio(
      type: json['type'] as String,
      media: json['media'] as String,
      thumbnail: json['thumbnail'] as String?,
      caption: json['caption'] as String?,
      parseMode: json['parse_mode'] as String?,
      captionEntities: (json['caption_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      duration: (json['duration'] as num?)?.toInt(),
      performer: json['performer'] as String?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$InputMediaAudioToJson(
  InputMediaAudio instance,
) => <String, dynamic>{
  'type': instance.type,
  'media': instance.media,
  'thumbnail': instance.thumbnail,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'duration': instance.duration,
  'performer': instance.performer,
  'title': instance.title,
};

InputMediaDocument _$InputMediaDocumentFromJson(Map<String, dynamic> json) =>
    InputMediaDocument(
      type: json['type'] as String,
      media: json['media'] as String,
      thumbnail: json['thumbnail'] as String?,
      caption: json['caption'] as String?,
      parseMode: json['parse_mode'] as String?,
      captionEntities: (json['caption_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      disableContentTypeDetection:
          json['disable_content_type_detection'] as bool?,
    );

Map<String, dynamic> _$InputMediaDocumentToJson(
  InputMediaDocument instance,
) => <String, dynamic>{
  'type': instance.type,
  'media': instance.media,
  'thumbnail': instance.thumbnail,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'disable_content_type_detection': instance.disableContentTypeDetection,
};

InputMediaPhoto _$InputMediaPhotoFromJson(Map<String, dynamic> json) =>
    InputMediaPhoto(
      type: json['type'] as String,
      media: json['media'] as String,
      caption: json['caption'] as String?,
      parseMode: json['parse_mode'] as String?,
      captionEntities: (json['caption_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
      hasSpoiler: json['has_spoiler'] as bool?,
    );

Map<String, dynamic> _$InputMediaPhotoToJson(
  InputMediaPhoto instance,
) => <String, dynamic>{
  'type': instance.type,
  'media': instance.media,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'has_spoiler': instance.hasSpoiler,
};

InputMediaVideo _$InputMediaVideoFromJson(Map<String, dynamic> json) =>
    InputMediaVideo(
      type: json['type'] as String,
      media: json['media'] as String,
      thumbnail: json['thumbnail'] as String?,
      cover: json['cover'] as String?,
      startTimestamp: (json['start_timestamp'] as num?)?.toInt(),
      caption: json['caption'] as String?,
      parseMode: json['parse_mode'] as String?,
      captionEntities: (json['caption_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      duration: (json['duration'] as num?)?.toInt(),
      supportsStreaming: json['supports_streaming'] as bool?,
      hasSpoiler: json['has_spoiler'] as bool?,
    );

Map<String, dynamic> _$InputMediaVideoToJson(
  InputMediaVideo instance,
) => <String, dynamic>{
  'type': instance.type,
  'media': instance.media,
  'thumbnail': instance.thumbnail,
  'cover': instance.cover,
  'start_timestamp': instance.startTimestamp,
  'caption': instance.caption,
  'parse_mode': instance.parseMode,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'width': instance.width,
  'height': instance.height,
  'duration': instance.duration,
  'supports_streaming': instance.supportsStreaming,
  'has_spoiler': instance.hasSpoiler,
};

InputMessageContent _$InputMessageContentFromJson(Map<String, dynamic> json) =>
    InputMessageContent();

Map<String, dynamic> _$InputMessageContentToJson(
  InputMessageContent instance,
) => <String, dynamic>{};

InputPaidMedia _$InputPaidMediaFromJson(Map<String, dynamic> json) =>
    InputPaidMedia();

Map<String, dynamic> _$InputPaidMediaToJson(InputPaidMedia instance) =>
    <String, dynamic>{};

InputPaidMediaPhoto _$InputPaidMediaPhotoFromJson(Map<String, dynamic> json) =>
    InputPaidMediaPhoto(
      type: json['type'] as String,
      media: json['media'] as String,
    );

Map<String, dynamic> _$InputPaidMediaPhotoToJson(
  InputPaidMediaPhoto instance,
) => <String, dynamic>{'type': instance.type, 'media': instance.media};

InputPaidMediaVideo _$InputPaidMediaVideoFromJson(Map<String, dynamic> json) =>
    InputPaidMediaVideo(
      type: json['type'] as String,
      media: json['media'] as String,
      thumbnail: json['thumbnail'] as String?,
      cover: json['cover'] as String?,
      startTimestamp: (json['start_timestamp'] as num?)?.toInt(),
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      duration: (json['duration'] as num?)?.toInt(),
      supportsStreaming: json['supports_streaming'] as bool?,
    );

Map<String, dynamic> _$InputPaidMediaVideoToJson(
  InputPaidMediaVideo instance,
) => <String, dynamic>{
  'type': instance.type,
  'media': instance.media,
  'thumbnail': instance.thumbnail,
  'cover': instance.cover,
  'start_timestamp': instance.startTimestamp,
  'width': instance.width,
  'height': instance.height,
  'duration': instance.duration,
  'supports_streaming': instance.supportsStreaming,
};

InputPollOption _$InputPollOptionFromJson(Map<String, dynamic> json) =>
    InputPollOption(
      text: json['text'] as String,
      textParseMode: json['text_parse_mode'] as String?,
      textEntities: (json['text_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InputPollOptionToJson(InputPollOption instance) =>
    <String, dynamic>{
      'text': instance.text,
      'text_parse_mode': instance.textParseMode,
      'text_entities': instance.textEntities?.map((e) => e.toJson()).toList(),
    };

InputProfilePhoto _$InputProfilePhotoFromJson(Map<String, dynamic> json) =>
    InputProfilePhoto();

Map<String, dynamic> _$InputProfilePhotoToJson(InputProfilePhoto instance) =>
    <String, dynamic>{};

InputProfilePhotoAnimated _$InputProfilePhotoAnimatedFromJson(
  Map<String, dynamic> json,
) => InputProfilePhotoAnimated(
  type: json['type'] as String,
  animation: json['animation'] as String,
  mainFrameTimestamp: (json['main_frame_timestamp'] as num?)?.toDouble(),
);

Map<String, dynamic> _$InputProfilePhotoAnimatedToJson(
  InputProfilePhotoAnimated instance,
) => <String, dynamic>{
  'type': instance.type,
  'animation': instance.animation,
  'main_frame_timestamp': instance.mainFrameTimestamp,
};

InputProfilePhotoStatic _$InputProfilePhotoStaticFromJson(
  Map<String, dynamic> json,
) => InputProfilePhotoStatic(
  type: json['type'] as String,
  photo: json['photo'] as String,
);

Map<String, dynamic> _$InputProfilePhotoStaticToJson(
  InputProfilePhotoStatic instance,
) => <String, dynamic>{'type': instance.type, 'photo': instance.photo};

InputSticker _$InputStickerFromJson(Map<String, dynamic> json) => InputSticker(
  sticker: json['sticker'] as String,
  format: json['format'] as String,
  emojiList: (json['emoji_list'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  maskPosition: json['mask_position'] == null
      ? null
      : MaskPosition.fromJson(json['mask_position'] as Map<String, dynamic>),
  keywords: (json['keywords'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$InputStickerToJson(InputSticker instance) =>
    <String, dynamic>{
      'sticker': instance.sticker,
      'format': instance.format,
      'emoji_list': instance.emojiList,
      'mask_position': instance.maskPosition?.toJson(),
      'keywords': instance.keywords,
    };

InputStoryContent _$InputStoryContentFromJson(Map<String, dynamic> json) =>
    InputStoryContent();

Map<String, dynamic> _$InputStoryContentToJson(InputStoryContent instance) =>
    <String, dynamic>{};

InputStoryContentPhoto _$InputStoryContentPhotoFromJson(
  Map<String, dynamic> json,
) => InputStoryContentPhoto(
  type: json['type'] as String,
  photo: json['photo'] as String,
);

Map<String, dynamic> _$InputStoryContentPhotoToJson(
  InputStoryContentPhoto instance,
) => <String, dynamic>{'type': instance.type, 'photo': instance.photo};

InputStoryContentVideo _$InputStoryContentVideoFromJson(
  Map<String, dynamic> json,
) => InputStoryContentVideo(
  type: json['type'] as String,
  video: json['video'] as String,
  duration: (json['duration'] as num?)?.toDouble(),
  coverFrameTimestamp: (json['cover_frame_timestamp'] as num?)?.toDouble(),
  isAnimation: json['is_animation'] as bool?,
);

Map<String, dynamic> _$InputStoryContentVideoToJson(
  InputStoryContentVideo instance,
) => <String, dynamic>{
  'type': instance.type,
  'video': instance.video,
  'duration': instance.duration,
  'cover_frame_timestamp': instance.coverFrameTimestamp,
  'is_animation': instance.isAnimation,
};

InputTextMessageContent _$InputTextMessageContentFromJson(
  Map<String, dynamic> json,
) => InputTextMessageContent(
  messageText: json['message_text'] as String,
  parseMode: json['parse_mode'] as String?,
  entities: (json['entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  linkPreviewOptions: json['link_preview_options'] == null
      ? null
      : LinkPreviewOptions.fromJson(
          json['link_preview_options'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$InputTextMessageContentToJson(
  InputTextMessageContent instance,
) => <String, dynamic>{
  'message_text': instance.messageText,
  'parse_mode': instance.parseMode,
  'entities': instance.entities?.map((e) => e.toJson()).toList(),
  'link_preview_options': instance.linkPreviewOptions?.toJson(),
};

InputVenueMessageContent _$InputVenueMessageContentFromJson(
  Map<String, dynamic> json,
) => InputVenueMessageContent(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  title: json['title'] as String,
  address: json['address'] as String,
  foursquareId: json['foursquare_id'] as String?,
  foursquareType: json['foursquare_type'] as String?,
  googlePlaceId: json['google_place_id'] as String?,
  googlePlaceType: json['google_place_type'] as String?,
);

Map<String, dynamic> _$InputVenueMessageContentToJson(
  InputVenueMessageContent instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'title': instance.title,
  'address': instance.address,
  'foursquare_id': instance.foursquareId,
  'foursquare_type': instance.foursquareType,
  'google_place_id': instance.googlePlaceId,
  'google_place_type': instance.googlePlaceType,
};

Invoice _$InvoiceFromJson(Map<String, dynamic> json) => Invoice(
  title: json['title'] as String,
  description: json['description'] as String,
  startParameter: json['start_parameter'] as String,
  currency: json['currency'] as String,
  totalAmount: (json['total_amount'] as num).toInt(),
);

Map<String, dynamic> _$InvoiceToJson(Invoice instance) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'start_parameter': instance.startParameter,
  'currency': instance.currency,
  'total_amount': instance.totalAmount,
};

KeyboardButton _$KeyboardButtonFromJson(Map<String, dynamic> json) =>
    KeyboardButton(
      text: json['text'] as String,
      requestUsers: json['request_users'] == null
          ? null
          : KeyboardButtonRequestUsers.fromJson(
              json['request_users'] as Map<String, dynamic>,
            ),
      requestChat: json['request_chat'] == null
          ? null
          : KeyboardButtonRequestChat.fromJson(
              json['request_chat'] as Map<String, dynamic>,
            ),
      requestContact: json['request_contact'] as bool?,
      requestLocation: json['request_location'] as bool?,
      requestPoll: json['request_poll'] == null
          ? null
          : KeyboardButtonPollType.fromJson(
              json['request_poll'] as Map<String, dynamic>,
            ),
      webApp: json['web_app'] == null
          ? null
          : WebAppInfo.fromJson(json['web_app'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KeyboardButtonToJson(KeyboardButton instance) =>
    <String, dynamic>{
      'text': instance.text,
      'request_users': instance.requestUsers?.toJson(),
      'request_chat': instance.requestChat?.toJson(),
      'request_contact': instance.requestContact,
      'request_location': instance.requestLocation,
      'request_poll': instance.requestPoll?.toJson(),
      'web_app': instance.webApp?.toJson(),
    };

KeyboardButtonPollType _$KeyboardButtonPollTypeFromJson(
  Map<String, dynamic> json,
) => KeyboardButtonPollType(type: json['type'] as String?);

Map<String, dynamic> _$KeyboardButtonPollTypeToJson(
  KeyboardButtonPollType instance,
) => <String, dynamic>{'type': instance.type};

KeyboardButtonRequestChat _$KeyboardButtonRequestChatFromJson(
  Map<String, dynamic> json,
) => KeyboardButtonRequestChat(
  requestId: (json['request_id'] as num).toInt(),
  chatIsChannel: json['chat_is_channel'] as bool,
  chatIsForum: json['chat_is_forum'] as bool?,
  chatHasUsername: json['chat_has_username'] as bool?,
  chatIsCreated: json['chat_is_created'] as bool?,
  userAdministratorRights: json['user_administrator_rights'] == null
      ? null
      : ChatAdministratorRights.fromJson(
          json['user_administrator_rights'] as Map<String, dynamic>,
        ),
  botAdministratorRights: json['bot_administrator_rights'] == null
      ? null
      : ChatAdministratorRights.fromJson(
          json['bot_administrator_rights'] as Map<String, dynamic>,
        ),
  botIsMember: json['bot_is_member'] as bool?,
  requestTitle: json['request_title'] as bool?,
  requestUsername: json['request_username'] as bool?,
  requestPhoto: json['request_photo'] as bool?,
);

Map<String, dynamic> _$KeyboardButtonRequestChatToJson(
  KeyboardButtonRequestChat instance,
) => <String, dynamic>{
  'request_id': instance.requestId,
  'chat_is_channel': instance.chatIsChannel,
  'chat_is_forum': instance.chatIsForum,
  'chat_has_username': instance.chatHasUsername,
  'chat_is_created': instance.chatIsCreated,
  'user_administrator_rights': instance.userAdministratorRights?.toJson(),
  'bot_administrator_rights': instance.botAdministratorRights?.toJson(),
  'bot_is_member': instance.botIsMember,
  'request_title': instance.requestTitle,
  'request_username': instance.requestUsername,
  'request_photo': instance.requestPhoto,
};

KeyboardButtonRequestUsers _$KeyboardButtonRequestUsersFromJson(
  Map<String, dynamic> json,
) => KeyboardButtonRequestUsers(
  requestId: (json['request_id'] as num).toInt(),
  userIsBot: json['user_is_bot'] as bool?,
  userIsPremium: json['user_is_premium'] as bool?,
  maxQuantity: (json['max_quantity'] as num?)?.toInt(),
  requestName: json['request_name'] as bool?,
  requestUsername: json['request_username'] as bool?,
  requestPhoto: json['request_photo'] as bool?,
);

Map<String, dynamic> _$KeyboardButtonRequestUsersToJson(
  KeyboardButtonRequestUsers instance,
) => <String, dynamic>{
  'request_id': instance.requestId,
  'user_is_bot': instance.userIsBot,
  'user_is_premium': instance.userIsPremium,
  'max_quantity': instance.maxQuantity,
  'request_name': instance.requestName,
  'request_username': instance.requestUsername,
  'request_photo': instance.requestPhoto,
};

LabeledPrice _$LabeledPriceFromJson(Map<String, dynamic> json) => LabeledPrice(
  label: json['label'] as String,
  amount: (json['amount'] as num).toInt(),
);

Map<String, dynamic> _$LabeledPriceToJson(LabeledPrice instance) =>
    <String, dynamic>{'label': instance.label, 'amount': instance.amount};

LinkPreviewOptions _$LinkPreviewOptionsFromJson(Map<String, dynamic> json) =>
    LinkPreviewOptions(
      isDisabled: json['is_disabled'] as bool?,
      url: json['url'] as String?,
      preferSmallMedia: json['prefer_small_media'] as bool?,
      preferLargeMedia: json['prefer_large_media'] as bool?,
      showAboveText: json['show_above_text'] as bool?,
    );

Map<String, dynamic> _$LinkPreviewOptionsToJson(LinkPreviewOptions instance) =>
    <String, dynamic>{
      'is_disabled': instance.isDisabled,
      'url': instance.url,
      'prefer_small_media': instance.preferSmallMedia,
      'prefer_large_media': instance.preferLargeMedia,
      'show_above_text': instance.showAboveText,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  horizontalAccuracy: (json['horizontal_accuracy'] as num?)?.toDouble(),
  livePeriod: (json['live_period'] as num?)?.toInt(),
  heading: (json['heading'] as num?)?.toInt(),
  proximityAlertRadius: (json['proximity_alert_radius'] as num?)?.toInt(),
);

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'horizontal_accuracy': instance.horizontalAccuracy,
  'live_period': instance.livePeriod,
  'heading': instance.heading,
  'proximity_alert_radius': instance.proximityAlertRadius,
};

LocationAddress _$LocationAddressFromJson(Map<String, dynamic> json) =>
    LocationAddress(
      countryCode: json['country_code'] as String,
      state: json['state'] as String?,
      city: json['city'] as String?,
      street: json['street'] as String?,
    );

Map<String, dynamic> _$LocationAddressToJson(LocationAddress instance) =>
    <String, dynamic>{
      'country_code': instance.countryCode,
      'state': instance.state,
      'city': instance.city,
      'street': instance.street,
    };

LoginUrl _$LoginUrlFromJson(Map<String, dynamic> json) => LoginUrl(
  url: json['url'] as String,
  forwardText: json['forward_text'] as String?,
  botUsername: json['bot_username'] as String?,
  requestWriteAccess: json['request_write_access'] as bool?,
);

Map<String, dynamic> _$LoginUrlToJson(LoginUrl instance) => <String, dynamic>{
  'url': instance.url,
  'forward_text': instance.forwardText,
  'bot_username': instance.botUsername,
  'request_write_access': instance.requestWriteAccess,
};

MaskPosition _$MaskPositionFromJson(Map<String, dynamic> json) => MaskPosition(
  point: json['point'] as String,
  xShift: (json['x_shift'] as num).toDouble(),
  yShift: (json['y_shift'] as num).toDouble(),
  scale: (json['scale'] as num).toDouble(),
);

Map<String, dynamic> _$MaskPositionToJson(MaskPosition instance) =>
    <String, dynamic>{
      'point': instance.point,
      'x_shift': instance.xShift,
      'y_shift': instance.yShift,
      'scale': instance.scale,
    };

MaybeInaccessibleMessage _$MaybeInaccessibleMessageFromJson(
  Map<String, dynamic> json,
) => MaybeInaccessibleMessage();

Map<String, dynamic> _$MaybeInaccessibleMessageToJson(
  MaybeInaccessibleMessage instance,
) => <String, dynamic>{};

MenuButton _$MenuButtonFromJson(Map<String, dynamic> json) => MenuButton();

Map<String, dynamic> _$MenuButtonToJson(MenuButton instance) =>
    <String, dynamic>{};

MenuButtonCommands _$MenuButtonCommandsFromJson(Map<String, dynamic> json) =>
    MenuButtonCommands(type: json['type'] as String);

Map<String, dynamic> _$MenuButtonCommandsToJson(MenuButtonCommands instance) =>
    <String, dynamic>{'type': instance.type};

MenuButtonDefault _$MenuButtonDefaultFromJson(Map<String, dynamic> json) =>
    MenuButtonDefault(type: json['type'] as String);

Map<String, dynamic> _$MenuButtonDefaultToJson(MenuButtonDefault instance) =>
    <String, dynamic>{'type': instance.type};

MenuButtonWebApp _$MenuButtonWebAppFromJson(Map<String, dynamic> json) =>
    MenuButtonWebApp(
      type: json['type'] as String,
      text: json['text'] as String,
      webApp: WebAppInfo.fromJson(json['web_app'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MenuButtonWebAppToJson(MenuButtonWebApp instance) =>
    <String, dynamic>{
      'type': instance.type,
      'text': instance.text,
      'web_app': instance.webApp.toJson(),
    };

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
  messageId: (json['message_id'] as num).toInt(),
  date: (json['date'] as num).toInt(),
  chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
  messageThreadId: (json['message_thread_id'] as num?)?.toInt(),
  directMessagesTopic: json['direct_messages_topic'] == null
      ? null
      : DirectMessagesTopic.fromJson(
          json['direct_messages_topic'] as Map<String, dynamic>,
        ),
  from: json['from'] == null
      ? null
      : User.fromJson(json['from'] as Map<String, dynamic>),
  senderChat: json['sender_chat'] == null
      ? null
      : Chat.fromJson(json['sender_chat'] as Map<String, dynamic>),
  senderBoostCount: (json['sender_boost_count'] as num?)?.toInt(),
  senderBusinessBot: json['sender_business_bot'] == null
      ? null
      : User.fromJson(json['sender_business_bot'] as Map<String, dynamic>),
  businessConnectionId: json['business_connection_id'] as String?,
  forwardOrigin: json['forward_origin'] == null
      ? null
      : MessageOrigin.fromJson(json['forward_origin'] as Map<String, dynamic>),
  isTopicMessage: json['is_topic_message'] as bool?,
  isAutomaticForward: json['is_automatic_forward'] as bool?,
  replyToMessage: json['reply_to_message'] == null
      ? null
      : Message.fromJson(json['reply_to_message'] as Map<String, dynamic>),
  externalReply: json['external_reply'] == null
      ? null
      : ExternalReplyInfo.fromJson(
          json['external_reply'] as Map<String, dynamic>,
        ),
  quote: json['quote'] == null
      ? null
      : TextQuote.fromJson(json['quote'] as Map<String, dynamic>),
  replyToStory: json['reply_to_story'] == null
      ? null
      : Story.fromJson(json['reply_to_story'] as Map<String, dynamic>),
  replyToChecklistTaskId: (json['reply_to_checklist_task_id'] as num?)?.toInt(),
  viaBot: json['via_bot'] == null
      ? null
      : User.fromJson(json['via_bot'] as Map<String, dynamic>),
  editDate: (json['edit_date'] as num?)?.toInt(),
  hasProtectedContent: json['has_protected_content'] as bool?,
  isFromOffline: json['is_from_offline'] as bool?,
  isPaidPost: json['is_paid_post'] as bool?,
  mediaGroupId: json['media_group_id'] as String?,
  authorSignature: json['author_signature'] as String?,
  paidStarCount: (json['paid_star_count'] as num?)?.toInt(),
  text: json['text'] as String?,
  entities: (json['entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  linkPreviewOptions: json['link_preview_options'] == null
      ? null
      : LinkPreviewOptions.fromJson(
          json['link_preview_options'] as Map<String, dynamic>,
        ),
  suggestedPostInfo: json['suggested_post_info'] == null
      ? null
      : SuggestedPostInfo.fromJson(
          json['suggested_post_info'] as Map<String, dynamic>,
        ),
  effectId: json['effect_id'] as String?,
  animation: json['animation'] == null
      ? null
      : Animation.fromJson(json['animation'] as Map<String, dynamic>),
  audio: json['audio'] == null
      ? null
      : Audio.fromJson(json['audio'] as Map<String, dynamic>),
  document: json['document'] == null
      ? null
      : Document.fromJson(json['document'] as Map<String, dynamic>),
  paidMedia: json['paid_media'] == null
      ? null
      : PaidMediaInfo.fromJson(json['paid_media'] as Map<String, dynamic>),
  photo: (json['photo'] as List<dynamic>?)
      ?.map((e) => PhotoSize.fromJson(e as Map<String, dynamic>))
      .toList(),
  sticker: json['sticker'] == null
      ? null
      : Sticker.fromJson(json['sticker'] as Map<String, dynamic>),
  story: json['story'] == null
      ? null
      : Story.fromJson(json['story'] as Map<String, dynamic>),
  video: json['video'] == null
      ? null
      : Video.fromJson(json['video'] as Map<String, dynamic>),
  videoNote: json['video_note'] == null
      ? null
      : VideoNote.fromJson(json['video_note'] as Map<String, dynamic>),
  voice: json['voice'] == null
      ? null
      : Voice.fromJson(json['voice'] as Map<String, dynamic>),
  caption: json['caption'] as String?,
  captionEntities: (json['caption_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  showCaptionAboveMedia: json['show_caption_above_media'] as bool?,
  hasMediaSpoiler: json['has_media_spoiler'] as bool?,
  checklist: json['checklist'] == null
      ? null
      : Checklist.fromJson(json['checklist'] as Map<String, dynamic>),
  contact: json['contact'] == null
      ? null
      : Contact.fromJson(json['contact'] as Map<String, dynamic>),
  dice: json['dice'] == null
      ? null
      : Dice.fromJson(json['dice'] as Map<String, dynamic>),
  game: json['game'] == null
      ? null
      : Game.fromJson(json['game'] as Map<String, dynamic>),
  poll: json['poll'] == null
      ? null
      : Poll.fromJson(json['poll'] as Map<String, dynamic>),
  venue: json['venue'] == null
      ? null
      : Venue.fromJson(json['venue'] as Map<String, dynamic>),
  location: json['location'] == null
      ? null
      : Location.fromJson(json['location'] as Map<String, dynamic>),
  newChatMembers: (json['new_chat_members'] as List<dynamic>?)
      ?.map((e) => User.fromJson(e as Map<String, dynamic>))
      .toList(),
  leftChatMember: json['left_chat_member'] == null
      ? null
      : User.fromJson(json['left_chat_member'] as Map<String, dynamic>),
  newChatTitle: json['new_chat_title'] as String?,
  newChatPhoto: (json['new_chat_photo'] as List<dynamic>?)
      ?.map((e) => PhotoSize.fromJson(e as Map<String, dynamic>))
      .toList(),
  deleteChatPhoto: json['delete_chat_photo'] as bool?,
  groupChatCreated: json['group_chat_created'] as bool?,
  supergroupChatCreated: json['supergroup_chat_created'] as bool?,
  channelChatCreated: json['channel_chat_created'] as bool?,
  messageAutoDeleteTimerChanged:
      json['message_auto_delete_timer_changed'] == null
      ? null
      : MessageAutoDeleteTimerChanged.fromJson(
          json['message_auto_delete_timer_changed'] as Map<String, dynamic>,
        ),
  migrateToChatId: (json['migrate_to_chat_id'] as num?)?.toInt(),
  migrateFromChatId: (json['migrate_from_chat_id'] as num?)?.toInt(),
  pinnedMessage: json['pinned_message'] == null
      ? null
      : MaybeInaccessibleMessage.fromJson(
          json['pinned_message'] as Map<String, dynamic>,
        ),
  invoice: json['invoice'] == null
      ? null
      : Invoice.fromJson(json['invoice'] as Map<String, dynamic>),
  successfulPayment: json['successful_payment'] == null
      ? null
      : SuccessfulPayment.fromJson(
          json['successful_payment'] as Map<String, dynamic>,
        ),
  refundedPayment: json['refunded_payment'] == null
      ? null
      : RefundedPayment.fromJson(
          json['refunded_payment'] as Map<String, dynamic>,
        ),
  usersShared: json['users_shared'] == null
      ? null
      : UsersShared.fromJson(json['users_shared'] as Map<String, dynamic>),
  chatShared: json['chat_shared'] == null
      ? null
      : ChatShared.fromJson(json['chat_shared'] as Map<String, dynamic>),
  gift: json['gift'] == null
      ? null
      : GiftInfo.fromJson(json['gift'] as Map<String, dynamic>),
  uniqueGift: json['unique_gift'] == null
      ? null
      : UniqueGiftInfo.fromJson(json['unique_gift'] as Map<String, dynamic>),
  connectedWebsite: json['connected_website'] as String?,
  writeAccessAllowed: json['write_access_allowed'] == null
      ? null
      : WriteAccessAllowed.fromJson(
          json['write_access_allowed'] as Map<String, dynamic>,
        ),
  passportData: json['passport_data'] == null
      ? null
      : PassportData.fromJson(json['passport_data'] as Map<String, dynamic>),
  proximityAlertTriggered: json['proximity_alert_triggered'] == null
      ? null
      : ProximityAlertTriggered.fromJson(
          json['proximity_alert_triggered'] as Map<String, dynamic>,
        ),
  boostAdded: json['boost_added'] == null
      ? null
      : ChatBoostAdded.fromJson(json['boost_added'] as Map<String, dynamic>),
  chatBackgroundSet: json['chat_background_set'] == null
      ? null
      : ChatBackground.fromJson(
          json['chat_background_set'] as Map<String, dynamic>,
        ),
  checklistTasksDone: json['checklist_tasks_done'] == null
      ? null
      : ChecklistTasksDone.fromJson(
          json['checklist_tasks_done'] as Map<String, dynamic>,
        ),
  checklistTasksAdded: json['checklist_tasks_added'] == null
      ? null
      : ChecklistTasksAdded.fromJson(
          json['checklist_tasks_added'] as Map<String, dynamic>,
        ),
  directMessagePriceChanged: json['direct_message_price_changed'] == null
      ? null
      : DirectMessagePriceChanged.fromJson(
          json['direct_message_price_changed'] as Map<String, dynamic>,
        ),
  forumTopicCreated: json['forum_topic_created'] == null
      ? null
      : ForumTopicCreated.fromJson(
          json['forum_topic_created'] as Map<String, dynamic>,
        ),
  forumTopicEdited: json['forum_topic_edited'] == null
      ? null
      : ForumTopicEdited.fromJson(
          json['forum_topic_edited'] as Map<String, dynamic>,
        ),
  forumTopicClosed: json['forum_topic_closed'] == null
      ? null
      : ForumTopicClosed.fromJson(
          json['forum_topic_closed'] as Map<String, dynamic>,
        ),
  forumTopicReopened: json['forum_topic_reopened'] == null
      ? null
      : ForumTopicReopened.fromJson(
          json['forum_topic_reopened'] as Map<String, dynamic>,
        ),
  generalForumTopicHidden: json['general_forum_topic_hidden'] == null
      ? null
      : GeneralForumTopicHidden.fromJson(
          json['general_forum_topic_hidden'] as Map<String, dynamic>,
        ),
  generalForumTopicUnhidden: json['general_forum_topic_unhidden'] == null
      ? null
      : GeneralForumTopicUnhidden.fromJson(
          json['general_forum_topic_unhidden'] as Map<String, dynamic>,
        ),
  giveawayCreated: json['giveaway_created'] == null
      ? null
      : GiveawayCreated.fromJson(
          json['giveaway_created'] as Map<String, dynamic>,
        ),
  giveaway: json['giveaway'] == null
      ? null
      : Giveaway.fromJson(json['giveaway'] as Map<String, dynamic>),
  giveawayWinners: json['giveaway_winners'] == null
      ? null
      : GiveawayWinners.fromJson(
          json['giveaway_winners'] as Map<String, dynamic>,
        ),
  giveawayCompleted: json['giveaway_completed'] == null
      ? null
      : GiveawayCompleted.fromJson(
          json['giveaway_completed'] as Map<String, dynamic>,
        ),
  paidMessagePriceChanged: json['paid_message_price_changed'] == null
      ? null
      : PaidMessagePriceChanged.fromJson(
          json['paid_message_price_changed'] as Map<String, dynamic>,
        ),
  suggestedPostApproved: json['suggested_post_approved'] == null
      ? null
      : SuggestedPostApproved.fromJson(
          json['suggested_post_approved'] as Map<String, dynamic>,
        ),
  suggestedPostApprovalFailed: json['suggested_post_approval_failed'] == null
      ? null
      : SuggestedPostApprovalFailed.fromJson(
          json['suggested_post_approval_failed'] as Map<String, dynamic>,
        ),
  suggestedPostDeclined: json['suggested_post_declined'] == null
      ? null
      : SuggestedPostDeclined.fromJson(
          json['suggested_post_declined'] as Map<String, dynamic>,
        ),
  suggestedPostPaid: json['suggested_post_paid'] == null
      ? null
      : SuggestedPostPaid.fromJson(
          json['suggested_post_paid'] as Map<String, dynamic>,
        ),
  suggestedPostRefunded: json['suggested_post_refunded'] == null
      ? null
      : SuggestedPostRefunded.fromJson(
          json['suggested_post_refunded'] as Map<String, dynamic>,
        ),
  videoChatScheduled: json['video_chat_scheduled'] == null
      ? null
      : VideoChatScheduled.fromJson(
          json['video_chat_scheduled'] as Map<String, dynamic>,
        ),
  videoChatStarted: json['video_chat_started'] == null
      ? null
      : VideoChatStarted.fromJson(
          json['video_chat_started'] as Map<String, dynamic>,
        ),
  videoChatEnded: json['video_chat_ended'] == null
      ? null
      : VideoChatEnded.fromJson(
          json['video_chat_ended'] as Map<String, dynamic>,
        ),
  videoChatParticipantsInvited: json['video_chat_participants_invited'] == null
      ? null
      : VideoChatParticipantsInvited.fromJson(
          json['video_chat_participants_invited'] as Map<String, dynamic>,
        ),
  webAppData: json['web_app_data'] == null
      ? null
      : WebAppData.fromJson(json['web_app_data'] as Map<String, dynamic>),
  replyMarkup: json['reply_markup'] == null
      ? null
      : InlineKeyboardMarkup.fromJson(
          json['reply_markup'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
  'message_id': instance.messageId,
  'message_thread_id': instance.messageThreadId,
  'direct_messages_topic': instance.directMessagesTopic?.toJson(),
  'from': instance.from?.toJson(),
  'sender_chat': instance.senderChat?.toJson(),
  'sender_boost_count': instance.senderBoostCount,
  'sender_business_bot': instance.senderBusinessBot?.toJson(),
  'date': instance.date,
  'business_connection_id': instance.businessConnectionId,
  'chat': instance.chat.toJson(),
  'forward_origin': instance.forwardOrigin?.toJson(),
  'is_topic_message': instance.isTopicMessage,
  'is_automatic_forward': instance.isAutomaticForward,
  'reply_to_message': instance.replyToMessage?.toJson(),
  'external_reply': instance.externalReply?.toJson(),
  'quote': instance.quote?.toJson(),
  'reply_to_story': instance.replyToStory?.toJson(),
  'reply_to_checklist_task_id': instance.replyToChecklistTaskId,
  'via_bot': instance.viaBot?.toJson(),
  'edit_date': instance.editDate,
  'has_protected_content': instance.hasProtectedContent,
  'is_from_offline': instance.isFromOffline,
  'is_paid_post': instance.isPaidPost,
  'media_group_id': instance.mediaGroupId,
  'author_signature': instance.authorSignature,
  'paid_star_count': instance.paidStarCount,
  'text': instance.text,
  'entities': instance.entities?.map((e) => e.toJson()).toList(),
  'link_preview_options': instance.linkPreviewOptions?.toJson(),
  'suggested_post_info': instance.suggestedPostInfo?.toJson(),
  'effect_id': instance.effectId,
  'animation': instance.animation?.toJson(),
  'audio': instance.audio?.toJson(),
  'document': instance.document?.toJson(),
  'paid_media': instance.paidMedia?.toJson(),
  'photo': instance.photo?.map((e) => e.toJson()).toList(),
  'sticker': instance.sticker?.toJson(),
  'story': instance.story?.toJson(),
  'video': instance.video?.toJson(),
  'video_note': instance.videoNote?.toJson(),
  'voice': instance.voice?.toJson(),
  'caption': instance.caption,
  'caption_entities': instance.captionEntities?.map((e) => e.toJson()).toList(),
  'show_caption_above_media': instance.showCaptionAboveMedia,
  'has_media_spoiler': instance.hasMediaSpoiler,
  'checklist': instance.checklist?.toJson(),
  'contact': instance.contact?.toJson(),
  'dice': instance.dice?.toJson(),
  'game': instance.game?.toJson(),
  'poll': instance.poll?.toJson(),
  'venue': instance.venue?.toJson(),
  'location': instance.location?.toJson(),
  'new_chat_members': instance.newChatMembers?.map((e) => e.toJson()).toList(),
  'left_chat_member': instance.leftChatMember?.toJson(),
  'new_chat_title': instance.newChatTitle,
  'new_chat_photo': instance.newChatPhoto?.map((e) => e.toJson()).toList(),
  'delete_chat_photo': instance.deleteChatPhoto,
  'group_chat_created': instance.groupChatCreated,
  'supergroup_chat_created': instance.supergroupChatCreated,
  'channel_chat_created': instance.channelChatCreated,
  'message_auto_delete_timer_changed': instance.messageAutoDeleteTimerChanged
      ?.toJson(),
  'migrate_to_chat_id': instance.migrateToChatId,
  'migrate_from_chat_id': instance.migrateFromChatId,
  'pinned_message': instance.pinnedMessage?.toJson(),
  'invoice': instance.invoice?.toJson(),
  'successful_payment': instance.successfulPayment?.toJson(),
  'refunded_payment': instance.refundedPayment?.toJson(),
  'users_shared': instance.usersShared?.toJson(),
  'chat_shared': instance.chatShared?.toJson(),
  'gift': instance.gift?.toJson(),
  'unique_gift': instance.uniqueGift?.toJson(),
  'connected_website': instance.connectedWebsite,
  'write_access_allowed': instance.writeAccessAllowed?.toJson(),
  'passport_data': instance.passportData?.toJson(),
  'proximity_alert_triggered': instance.proximityAlertTriggered?.toJson(),
  'boost_added': instance.boostAdded?.toJson(),
  'chat_background_set': instance.chatBackgroundSet?.toJson(),
  'checklist_tasks_done': instance.checklistTasksDone?.toJson(),
  'checklist_tasks_added': instance.checklistTasksAdded?.toJson(),
  'direct_message_price_changed': instance.directMessagePriceChanged?.toJson(),
  'forum_topic_created': instance.forumTopicCreated?.toJson(),
  'forum_topic_edited': instance.forumTopicEdited?.toJson(),
  'forum_topic_closed': instance.forumTopicClosed?.toJson(),
  'forum_topic_reopened': instance.forumTopicReopened?.toJson(),
  'general_forum_topic_hidden': instance.generalForumTopicHidden?.toJson(),
  'general_forum_topic_unhidden': instance.generalForumTopicUnhidden?.toJson(),
  'giveaway_created': instance.giveawayCreated?.toJson(),
  'giveaway': instance.giveaway?.toJson(),
  'giveaway_winners': instance.giveawayWinners?.toJson(),
  'giveaway_completed': instance.giveawayCompleted?.toJson(),
  'paid_message_price_changed': instance.paidMessagePriceChanged?.toJson(),
  'suggested_post_approved': instance.suggestedPostApproved?.toJson(),
  'suggested_post_approval_failed': instance.suggestedPostApprovalFailed
      ?.toJson(),
  'suggested_post_declined': instance.suggestedPostDeclined?.toJson(),
  'suggested_post_paid': instance.suggestedPostPaid?.toJson(),
  'suggested_post_refunded': instance.suggestedPostRefunded?.toJson(),
  'video_chat_scheduled': instance.videoChatScheduled?.toJson(),
  'video_chat_started': instance.videoChatStarted?.toJson(),
  'video_chat_ended': instance.videoChatEnded?.toJson(),
  'video_chat_participants_invited': instance.videoChatParticipantsInvited
      ?.toJson(),
  'web_app_data': instance.webAppData?.toJson(),
  'reply_markup': instance.replyMarkup?.toJson(),
};

MessageAutoDeleteTimerChanged _$MessageAutoDeleteTimerChangedFromJson(
  Map<String, dynamic> json,
) => MessageAutoDeleteTimerChanged(
  messageAutoDeleteTime: (json['message_auto_delete_time'] as num).toInt(),
);

Map<String, dynamic> _$MessageAutoDeleteTimerChangedToJson(
  MessageAutoDeleteTimerChanged instance,
) => <String, dynamic>{
  'message_auto_delete_time': instance.messageAutoDeleteTime,
};

MessageEntity _$MessageEntityFromJson(Map<String, dynamic> json) =>
    MessageEntity(
      type: json['type'] as String,
      offset: (json['offset'] as num).toInt(),
      length: (json['length'] as num).toInt(),
      url: json['url'] as String?,
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      language: json['language'] as String?,
      customEmojiId: json['custom_emoji_id'] as String?,
    );

Map<String, dynamic> _$MessageEntityToJson(MessageEntity instance) =>
    <String, dynamic>{
      'type': instance.type,
      'offset': instance.offset,
      'length': instance.length,
      'url': instance.url,
      'user': instance.user?.toJson(),
      'language': instance.language,
      'custom_emoji_id': instance.customEmojiId,
    };

MessageId _$MessageIdFromJson(Map<String, dynamic> json) =>
    MessageId(messageId: (json['message_id'] as num).toInt());

Map<String, dynamic> _$MessageIdToJson(MessageId instance) => <String, dynamic>{
  'message_id': instance.messageId,
};

MessageOrigin _$MessageOriginFromJson(Map<String, dynamic> json) =>
    MessageOrigin();

Map<String, dynamic> _$MessageOriginToJson(MessageOrigin instance) =>
    <String, dynamic>{};

MessageOriginChannel _$MessageOriginChannelFromJson(
  Map<String, dynamic> json,
) => MessageOriginChannel(
  type: json['type'] as String,
  date: (json['date'] as num).toInt(),
  chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
  messageId: (json['message_id'] as num).toInt(),
  authorSignature: json['author_signature'] as String?,
);

Map<String, dynamic> _$MessageOriginChannelToJson(
  MessageOriginChannel instance,
) => <String, dynamic>{
  'type': instance.type,
  'date': instance.date,
  'chat': instance.chat.toJson(),
  'message_id': instance.messageId,
  'author_signature': instance.authorSignature,
};

MessageOriginChat _$MessageOriginChatFromJson(Map<String, dynamic> json) =>
    MessageOriginChat(
      type: json['type'] as String,
      date: (json['date'] as num).toInt(),
      senderChat: Chat.fromJson(json['sender_chat'] as Map<String, dynamic>),
      authorSignature: json['author_signature'] as String?,
    );

Map<String, dynamic> _$MessageOriginChatToJson(MessageOriginChat instance) =>
    <String, dynamic>{
      'type': instance.type,
      'date': instance.date,
      'sender_chat': instance.senderChat.toJson(),
      'author_signature': instance.authorSignature,
    };

MessageOriginHiddenUser _$MessageOriginHiddenUserFromJson(
  Map<String, dynamic> json,
) => MessageOriginHiddenUser(
  type: json['type'] as String,
  date: (json['date'] as num).toInt(),
  senderUserName: json['sender_user_name'] as String,
);

Map<String, dynamic> _$MessageOriginHiddenUserToJson(
  MessageOriginHiddenUser instance,
) => <String, dynamic>{
  'type': instance.type,
  'date': instance.date,
  'sender_user_name': instance.senderUserName,
};

MessageOriginUser _$MessageOriginUserFromJson(Map<String, dynamic> json) =>
    MessageOriginUser(
      type: json['type'] as String,
      date: (json['date'] as num).toInt(),
      senderUser: User.fromJson(json['sender_user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MessageOriginUserToJson(MessageOriginUser instance) =>
    <String, dynamic>{
      'type': instance.type,
      'date': instance.date,
      'sender_user': instance.senderUser.toJson(),
    };

MessageReactionCountUpdated _$MessageReactionCountUpdatedFromJson(
  Map<String, dynamic> json,
) => MessageReactionCountUpdated(
  chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
  messageId: (json['message_id'] as num).toInt(),
  date: (json['date'] as num).toInt(),
  reactions: (json['reactions'] as List<dynamic>)
      .map((e) => ReactionCount.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MessageReactionCountUpdatedToJson(
  MessageReactionCountUpdated instance,
) => <String, dynamic>{
  'chat': instance.chat.toJson(),
  'message_id': instance.messageId,
  'date': instance.date,
  'reactions': instance.reactions.map((e) => e.toJson()).toList(),
};

MessageReactionUpdated _$MessageReactionUpdatedFromJson(
  Map<String, dynamic> json,
) => MessageReactionUpdated(
  chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
  messageId: (json['message_id'] as num).toInt(),
  date: (json['date'] as num).toInt(),
  oldReaction: (json['old_reaction'] as List<dynamic>)
      .map((e) => ReactionType.fromJson(e as Map<String, dynamic>))
      .toList(),
  newReaction: (json['new_reaction'] as List<dynamic>)
      .map((e) => ReactionType.fromJson(e as Map<String, dynamic>))
      .toList(),
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
  actorChat: json['actor_chat'] == null
      ? null
      : Chat.fromJson(json['actor_chat'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MessageReactionUpdatedToJson(
  MessageReactionUpdated instance,
) => <String, dynamic>{
  'chat': instance.chat.toJson(),
  'message_id': instance.messageId,
  'user': instance.user?.toJson(),
  'actor_chat': instance.actorChat?.toJson(),
  'date': instance.date,
  'old_reaction': instance.oldReaction.map((e) => e.toJson()).toList(),
  'new_reaction': instance.newReaction.map((e) => e.toJson()).toList(),
};

OrderInfo _$OrderInfoFromJson(Map<String, dynamic> json) => OrderInfo(
  name: json['name'] as String?,
  phoneNumber: json['phone_number'] as String?,
  email: json['email'] as String?,
  shippingAddress: json['shipping_address'] == null
      ? null
      : ShippingAddress.fromJson(
          json['shipping_address'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$OrderInfoToJson(OrderInfo instance) => <String, dynamic>{
  'name': instance.name,
  'phone_number': instance.phoneNumber,
  'email': instance.email,
  'shipping_address': instance.shippingAddress?.toJson(),
};

OwnedGift _$OwnedGiftFromJson(Map<String, dynamic> json) => OwnedGift();

Map<String, dynamic> _$OwnedGiftToJson(OwnedGift instance) =>
    <String, dynamic>{};

OwnedGiftRegular _$OwnedGiftRegularFromJson(Map<String, dynamic> json) =>
    OwnedGiftRegular(
      type: json['type'] as String,
      gift: Gift.fromJson(json['gift'] as Map<String, dynamic>),
      sendDate: (json['send_date'] as num).toInt(),
      ownedGiftId: json['owned_gift_id'] as String?,
      senderUser: json['sender_user'] == null
          ? null
          : User.fromJson(json['sender_user'] as Map<String, dynamic>),
      text: json['text'] as String?,
      entities: (json['entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      isPrivate: json['is_private'] as bool?,
      isSaved: json['is_saved'] as bool?,
      canBeUpgraded: json['can_be_upgraded'] as bool?,
      wasRefunded: json['was_refunded'] as bool?,
      convertStarCount: (json['convert_star_count'] as num?)?.toInt(),
      prepaidUpgradeStarCount: (json['prepaid_upgrade_star_count'] as num?)
          ?.toInt(),
    );

Map<String, dynamic> _$OwnedGiftRegularToJson(OwnedGiftRegular instance) =>
    <String, dynamic>{
      'type': instance.type,
      'gift': instance.gift.toJson(),
      'owned_gift_id': instance.ownedGiftId,
      'sender_user': instance.senderUser?.toJson(),
      'send_date': instance.sendDate,
      'text': instance.text,
      'entities': instance.entities?.map((e) => e.toJson()).toList(),
      'is_private': instance.isPrivate,
      'is_saved': instance.isSaved,
      'can_be_upgraded': instance.canBeUpgraded,
      'was_refunded': instance.wasRefunded,
      'convert_star_count': instance.convertStarCount,
      'prepaid_upgrade_star_count': instance.prepaidUpgradeStarCount,
    };

OwnedGiftUnique _$OwnedGiftUniqueFromJson(Map<String, dynamic> json) =>
    OwnedGiftUnique(
      type: json['type'] as String,
      gift: UniqueGift.fromJson(json['gift'] as Map<String, dynamic>),
      sendDate: (json['send_date'] as num).toInt(),
      ownedGiftId: json['owned_gift_id'] as String?,
      senderUser: json['sender_user'] == null
          ? null
          : User.fromJson(json['sender_user'] as Map<String, dynamic>),
      isSaved: json['is_saved'] as bool?,
      canBeTransferred: json['can_be_transferred'] as bool?,
      transferStarCount: (json['transfer_star_count'] as num?)?.toInt(),
      nextTransferDate: (json['next_transfer_date'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OwnedGiftUniqueToJson(OwnedGiftUnique instance) =>
    <String, dynamic>{
      'type': instance.type,
      'gift': instance.gift.toJson(),
      'owned_gift_id': instance.ownedGiftId,
      'sender_user': instance.senderUser?.toJson(),
      'send_date': instance.sendDate,
      'is_saved': instance.isSaved,
      'can_be_transferred': instance.canBeTransferred,
      'transfer_star_count': instance.transferStarCount,
      'next_transfer_date': instance.nextTransferDate,
    };

OwnedGifts _$OwnedGiftsFromJson(Map<String, dynamic> json) => OwnedGifts(
  totalCount: (json['total_count'] as num).toInt(),
  gifts: (json['gifts'] as List<dynamic>)
      .map((e) => OwnedGift.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextOffset: json['next_offset'] as String?,
);

Map<String, dynamic> _$OwnedGiftsToJson(OwnedGifts instance) =>
    <String, dynamic>{
      'total_count': instance.totalCount,
      'gifts': instance.gifts.map((e) => e.toJson()).toList(),
      'next_offset': instance.nextOffset,
    };

PaidMedia _$PaidMediaFromJson(Map<String, dynamic> json) => PaidMedia();

Map<String, dynamic> _$PaidMediaToJson(PaidMedia instance) =>
    <String, dynamic>{};

PaidMediaInfo _$PaidMediaInfoFromJson(Map<String, dynamic> json) =>
    PaidMediaInfo(
      starCount: (json['star_count'] as num).toInt(),
      paidMedia: (json['paid_media'] as List<dynamic>)
          .map((e) => PaidMedia.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PaidMediaInfoToJson(PaidMediaInfo instance) =>
    <String, dynamic>{
      'star_count': instance.starCount,
      'paid_media': instance.paidMedia.map((e) => e.toJson()).toList(),
    };

PaidMediaPhoto _$PaidMediaPhotoFromJson(Map<String, dynamic> json) =>
    PaidMediaPhoto(
      type: json['type'] as String,
      photo: (json['photo'] as List<dynamic>)
          .map((e) => PhotoSize.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PaidMediaPhotoToJson(PaidMediaPhoto instance) =>
    <String, dynamic>{
      'type': instance.type,
      'photo': instance.photo.map((e) => e.toJson()).toList(),
    };

PaidMediaPreview _$PaidMediaPreviewFromJson(Map<String, dynamic> json) =>
    PaidMediaPreview(
      type: json['type'] as String,
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      duration: (json['duration'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PaidMediaPreviewToJson(PaidMediaPreview instance) =>
    <String, dynamic>{
      'type': instance.type,
      'width': instance.width,
      'height': instance.height,
      'duration': instance.duration,
    };

PaidMediaPurchased _$PaidMediaPurchasedFromJson(Map<String, dynamic> json) =>
    PaidMediaPurchased(
      from: User.fromJson(json['from'] as Map<String, dynamic>),
      paidMediaPayload: json['paid_media_payload'] as String,
    );

Map<String, dynamic> _$PaidMediaPurchasedToJson(PaidMediaPurchased instance) =>
    <String, dynamic>{
      'from': instance.from.toJson(),
      'paid_media_payload': instance.paidMediaPayload,
    };

PaidMediaVideo _$PaidMediaVideoFromJson(Map<String, dynamic> json) =>
    PaidMediaVideo(
      type: json['type'] as String,
      video: Video.fromJson(json['video'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PaidMediaVideoToJson(PaidMediaVideo instance) =>
    <String, dynamic>{'type': instance.type, 'video': instance.video.toJson()};

PaidMessagePriceChanged _$PaidMessagePriceChangedFromJson(
  Map<String, dynamic> json,
) => PaidMessagePriceChanged(
  paidMessageStarCount: (json['paid_message_star_count'] as num).toInt(),
);

Map<String, dynamic> _$PaidMessagePriceChangedToJson(
  PaidMessagePriceChanged instance,
) => <String, dynamic>{
  'paid_message_star_count': instance.paidMessageStarCount,
};

PassportData _$PassportDataFromJson(Map<String, dynamic> json) => PassportData(
  data: (json['data'] as List<dynamic>)
      .map((e) => EncryptedPassportElement.fromJson(e as Map<String, dynamic>))
      .toList(),
  credentials: EncryptedCredentials.fromJson(
    json['credentials'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PassportDataToJson(PassportData instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'credentials': instance.credentials.toJson(),
    };

PassportElementError _$PassportElementErrorFromJson(
  Map<String, dynamic> json,
) => PassportElementError();

Map<String, dynamic> _$PassportElementErrorToJson(
  PassportElementError instance,
) => <String, dynamic>{};

PassportElementErrorDataField _$PassportElementErrorDataFieldFromJson(
  Map<String, dynamic> json,
) => PassportElementErrorDataField(
  source: json['source'] as String,
  type: json['type'] as String,
  fieldName: json['field_name'] as String,
  dataHash: json['data_hash'] as String,
  message: json['message'] as String,
);

Map<String, dynamic> _$PassportElementErrorDataFieldToJson(
  PassportElementErrorDataField instance,
) => <String, dynamic>{
  'source': instance.source,
  'type': instance.type,
  'field_name': instance.fieldName,
  'data_hash': instance.dataHash,
  'message': instance.message,
};

PassportElementErrorFile _$PassportElementErrorFileFromJson(
  Map<String, dynamic> json,
) => PassportElementErrorFile(
  source: json['source'] as String,
  type: json['type'] as String,
  fileHash: json['file_hash'] as String,
  message: json['message'] as String,
);

Map<String, dynamic> _$PassportElementErrorFileToJson(
  PassportElementErrorFile instance,
) => <String, dynamic>{
  'source': instance.source,
  'type': instance.type,
  'file_hash': instance.fileHash,
  'message': instance.message,
};

PassportElementErrorFiles _$PassportElementErrorFilesFromJson(
  Map<String, dynamic> json,
) => PassportElementErrorFiles(
  source: json['source'] as String,
  type: json['type'] as String,
  fileHashes: (json['file_hashes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  message: json['message'] as String,
);

Map<String, dynamic> _$PassportElementErrorFilesToJson(
  PassportElementErrorFiles instance,
) => <String, dynamic>{
  'source': instance.source,
  'type': instance.type,
  'file_hashes': instance.fileHashes,
  'message': instance.message,
};

PassportElementErrorFrontSide _$PassportElementErrorFrontSideFromJson(
  Map<String, dynamic> json,
) => PassportElementErrorFrontSide(
  source: json['source'] as String,
  type: json['type'] as String,
  fileHash: json['file_hash'] as String,
  message: json['message'] as String,
);

Map<String, dynamic> _$PassportElementErrorFrontSideToJson(
  PassportElementErrorFrontSide instance,
) => <String, dynamic>{
  'source': instance.source,
  'type': instance.type,
  'file_hash': instance.fileHash,
  'message': instance.message,
};

PassportElementErrorReverseSide _$PassportElementErrorReverseSideFromJson(
  Map<String, dynamic> json,
) => PassportElementErrorReverseSide(
  source: json['source'] as String,
  type: json['type'] as String,
  fileHash: json['file_hash'] as String,
  message: json['message'] as String,
);

Map<String, dynamic> _$PassportElementErrorReverseSideToJson(
  PassportElementErrorReverseSide instance,
) => <String, dynamic>{
  'source': instance.source,
  'type': instance.type,
  'file_hash': instance.fileHash,
  'message': instance.message,
};

PassportElementErrorSelfie _$PassportElementErrorSelfieFromJson(
  Map<String, dynamic> json,
) => PassportElementErrorSelfie(
  source: json['source'] as String,
  type: json['type'] as String,
  fileHash: json['file_hash'] as String,
  message: json['message'] as String,
);

Map<String, dynamic> _$PassportElementErrorSelfieToJson(
  PassportElementErrorSelfie instance,
) => <String, dynamic>{
  'source': instance.source,
  'type': instance.type,
  'file_hash': instance.fileHash,
  'message': instance.message,
};

PassportElementErrorTranslationFile
_$PassportElementErrorTranslationFileFromJson(Map<String, dynamic> json) =>
    PassportElementErrorTranslationFile(
      source: json['source'] as String,
      type: json['type'] as String,
      fileHash: json['file_hash'] as String,
      message: json['message'] as String,
    );

Map<String, dynamic> _$PassportElementErrorTranslationFileToJson(
  PassportElementErrorTranslationFile instance,
) => <String, dynamic>{
  'source': instance.source,
  'type': instance.type,
  'file_hash': instance.fileHash,
  'message': instance.message,
};

PassportElementErrorTranslationFiles
_$PassportElementErrorTranslationFilesFromJson(Map<String, dynamic> json) =>
    PassportElementErrorTranslationFiles(
      source: json['source'] as String,
      type: json['type'] as String,
      fileHashes: (json['file_hashes'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$PassportElementErrorTranslationFilesToJson(
  PassportElementErrorTranslationFiles instance,
) => <String, dynamic>{
  'source': instance.source,
  'type': instance.type,
  'file_hashes': instance.fileHashes,
  'message': instance.message,
};

PassportElementErrorUnspecified _$PassportElementErrorUnspecifiedFromJson(
  Map<String, dynamic> json,
) => PassportElementErrorUnspecified(
  source: json['source'] as String,
  type: json['type'] as String,
  elementHash: json['element_hash'] as String,
  message: json['message'] as String,
);

Map<String, dynamic> _$PassportElementErrorUnspecifiedToJson(
  PassportElementErrorUnspecified instance,
) => <String, dynamic>{
  'source': instance.source,
  'type': instance.type,
  'element_hash': instance.elementHash,
  'message': instance.message,
};

PassportFile _$PassportFileFromJson(Map<String, dynamic> json) => PassportFile(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  fileSize: (json['file_size'] as num).toInt(),
  fileDate: (json['file_date'] as num).toInt(),
);

Map<String, dynamic> _$PassportFileToJson(PassportFile instance) =>
    <String, dynamic>{
      'file_id': instance.fileId,
      'file_unique_id': instance.fileUniqueId,
      'file_size': instance.fileSize,
      'file_date': instance.fileDate,
    };

PhotoSize _$PhotoSizeFromJson(Map<String, dynamic> json) => PhotoSize(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  width: (json['width'] as num).toInt(),
  height: (json['height'] as num).toInt(),
  fileSize: (json['file_size'] as num?)?.toInt(),
);

Map<String, dynamic> _$PhotoSizeToJson(PhotoSize instance) => <String, dynamic>{
  'file_id': instance.fileId,
  'file_unique_id': instance.fileUniqueId,
  'width': instance.width,
  'height': instance.height,
  'file_size': instance.fileSize,
};

Poll _$PollFromJson(Map<String, dynamic> json) => Poll(
  id: json['id'] as String,
  question: json['question'] as String,
  options: (json['options'] as List<dynamic>)
      .map((e) => PollOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalVoterCount: (json['total_voter_count'] as num).toInt(),
  isClosed: json['is_closed'] as bool,
  isAnonymous: json['is_anonymous'] as bool,
  type: json['type'] as String,
  allowsMultipleAnswers: json['allows_multiple_answers'] as bool,
  questionEntities: (json['question_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  correctOptionId: (json['correct_option_id'] as num?)?.toInt(),
  explanation: json['explanation'] as String?,
  explanationEntities: (json['explanation_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  openPeriod: (json['open_period'] as num?)?.toInt(),
  closeDate: (json['close_date'] as num?)?.toInt(),
);

Map<String, dynamic> _$PollToJson(Poll instance) => <String, dynamic>{
  'id': instance.id,
  'question': instance.question,
  'question_entities': instance.questionEntities
      ?.map((e) => e.toJson())
      .toList(),
  'options': instance.options.map((e) => e.toJson()).toList(),
  'total_voter_count': instance.totalVoterCount,
  'is_closed': instance.isClosed,
  'is_anonymous': instance.isAnonymous,
  'type': instance.type,
  'allows_multiple_answers': instance.allowsMultipleAnswers,
  'correct_option_id': instance.correctOptionId,
  'explanation': instance.explanation,
  'explanation_entities': instance.explanationEntities
      ?.map((e) => e.toJson())
      .toList(),
  'open_period': instance.openPeriod,
  'close_date': instance.closeDate,
};

PollAnswer _$PollAnswerFromJson(Map<String, dynamic> json) => PollAnswer(
  pollId: json['poll_id'] as String,
  optionIds: (json['option_ids'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  voterChat: json['voter_chat'] == null
      ? null
      : Chat.fromJson(json['voter_chat'] as Map<String, dynamic>),
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PollAnswerToJson(PollAnswer instance) =>
    <String, dynamic>{
      'poll_id': instance.pollId,
      'voter_chat': instance.voterChat?.toJson(),
      'user': instance.user?.toJson(),
      'option_ids': instance.optionIds,
    };

PollOption _$PollOptionFromJson(Map<String, dynamic> json) => PollOption(
  text: json['text'] as String,
  voterCount: (json['voter_count'] as num).toInt(),
  textEntities: (json['text_entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PollOptionToJson(PollOption instance) =>
    <String, dynamic>{
      'text': instance.text,
      'text_entities': instance.textEntities?.map((e) => e.toJson()).toList(),
      'voter_count': instance.voterCount,
    };

PreCheckoutQuery _$PreCheckoutQueryFromJson(Map<String, dynamic> json) =>
    PreCheckoutQuery(
      id: json['id'] as String,
      from: User.fromJson(json['from'] as Map<String, dynamic>),
      currency: json['currency'] as String,
      totalAmount: (json['total_amount'] as num).toInt(),
      invoicePayload: json['invoice_payload'] as String,
      shippingOptionId: json['shipping_option_id'] as String?,
      orderInfo: json['order_info'] == null
          ? null
          : OrderInfo.fromJson(json['order_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PreCheckoutQueryToJson(PreCheckoutQuery instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from': instance.from.toJson(),
      'currency': instance.currency,
      'total_amount': instance.totalAmount,
      'invoice_payload': instance.invoicePayload,
      'shipping_option_id': instance.shippingOptionId,
      'order_info': instance.orderInfo?.toJson(),
    };

PreparedInlineMessage _$PreparedInlineMessageFromJson(
  Map<String, dynamic> json,
) => PreparedInlineMessage(
  id: json['id'] as String,
  expirationDate: (json['expiration_date'] as num).toInt(),
);

Map<String, dynamic> _$PreparedInlineMessageToJson(
  PreparedInlineMessage instance,
) => <String, dynamic>{
  'id': instance.id,
  'expiration_date': instance.expirationDate,
};

ProximityAlertTriggered _$ProximityAlertTriggeredFromJson(
  Map<String, dynamic> json,
) => ProximityAlertTriggered(
  traveler: User.fromJson(json['traveler'] as Map<String, dynamic>),
  watcher: User.fromJson(json['watcher'] as Map<String, dynamic>),
  distance: (json['distance'] as num).toInt(),
);

Map<String, dynamic> _$ProximityAlertTriggeredToJson(
  ProximityAlertTriggered instance,
) => <String, dynamic>{
  'traveler': instance.traveler.toJson(),
  'watcher': instance.watcher.toJson(),
  'distance': instance.distance,
};

ReactionCount _$ReactionCountFromJson(Map<String, dynamic> json) =>
    ReactionCount(
      type: ReactionType.fromJson(json['type'] as Map<String, dynamic>),
      totalCount: (json['total_count'] as num).toInt(),
    );

Map<String, dynamic> _$ReactionCountToJson(ReactionCount instance) =>
    <String, dynamic>{
      'type': instance.type.toJson(),
      'total_count': instance.totalCount,
    };

ReactionType _$ReactionTypeFromJson(Map<String, dynamic> json) =>
    ReactionType();

Map<String, dynamic> _$ReactionTypeToJson(ReactionType instance) =>
    <String, dynamic>{};

ReactionTypeCustomEmoji _$ReactionTypeCustomEmojiFromJson(
  Map<String, dynamic> json,
) => ReactionTypeCustomEmoji(
  type: json['type'] as String,
  customEmojiId: json['custom_emoji_id'] as String,
);

Map<String, dynamic> _$ReactionTypeCustomEmojiToJson(
  ReactionTypeCustomEmoji instance,
) => <String, dynamic>{
  'type': instance.type,
  'custom_emoji_id': instance.customEmojiId,
};

ReactionTypeEmoji _$ReactionTypeEmojiFromJson(Map<String, dynamic> json) =>
    ReactionTypeEmoji(
      type: json['type'] as String,
      emoji: json['emoji'] as String,
    );

Map<String, dynamic> _$ReactionTypeEmojiToJson(ReactionTypeEmoji instance) =>
    <String, dynamic>{'type': instance.type, 'emoji': instance.emoji};

ReactionTypePaid _$ReactionTypePaidFromJson(Map<String, dynamic> json) =>
    ReactionTypePaid(type: json['type'] as String);

Map<String, dynamic> _$ReactionTypePaidToJson(ReactionTypePaid instance) =>
    <String, dynamic>{'type': instance.type};

RefundedPayment _$RefundedPaymentFromJson(Map<String, dynamic> json) =>
    RefundedPayment(
      currency: json['currency'] as String,
      totalAmount: (json['total_amount'] as num).toInt(),
      invoicePayload: json['invoice_payload'] as String,
      telegramPaymentChargeId: json['telegram_payment_charge_id'] as String,
      providerPaymentChargeId: json['provider_payment_charge_id'] as String?,
    );

Map<String, dynamic> _$RefundedPaymentToJson(RefundedPayment instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'total_amount': instance.totalAmount,
      'invoice_payload': instance.invoicePayload,
      'telegram_payment_charge_id': instance.telegramPaymentChargeId,
      'provider_payment_charge_id': instance.providerPaymentChargeId,
    };

ReplyKeyboardMarkup _$ReplyKeyboardMarkupFromJson(Map<String, dynamic> json) =>
    ReplyKeyboardMarkup(
      keyboard: (json['keyboard'] as List<dynamic>)
          .map(
            (e) => (e as List<dynamic>)
                .map((e) => KeyboardButton.fromJson(e as Map<String, dynamic>))
                .toList(),
          )
          .toList(),
      isPersistent: json['is_persistent'] as bool?,
      resizeKeyboard: json['resize_keyboard'] as bool?,
      oneTimeKeyboard: json['one_time_keyboard'] as bool?,
      inputFieldPlaceholder: json['input_field_placeholder'] as String?,
      selective: json['selective'] as bool?,
    );

Map<String, dynamic> _$ReplyKeyboardMarkupToJson(
  ReplyKeyboardMarkup instance,
) => <String, dynamic>{
  'keyboard': instance.keyboard
      .map((e) => e.map((e) => e.toJson()).toList())
      .toList(),
  'is_persistent': instance.isPersistent,
  'resize_keyboard': instance.resizeKeyboard,
  'one_time_keyboard': instance.oneTimeKeyboard,
  'input_field_placeholder': instance.inputFieldPlaceholder,
  'selective': instance.selective,
};

ReplyKeyboardRemove _$ReplyKeyboardRemoveFromJson(Map<String, dynamic> json) =>
    ReplyKeyboardRemove(
      removeKeyboard: json['remove_keyboard'] as bool,
      selective: json['selective'] as bool?,
    );

Map<String, dynamic> _$ReplyKeyboardRemoveToJson(
  ReplyKeyboardRemove instance,
) => <String, dynamic>{
  'remove_keyboard': instance.removeKeyboard,
  'selective': instance.selective,
};

ReplyParameters _$ReplyParametersFromJson(Map<String, dynamic> json) =>
    ReplyParameters(
      messageId: (json['message_id'] as num).toInt(),
      chatId: (json['chat_id'] as num?)?.toInt(),
      allowSendingWithoutReply: json['allow_sending_without_reply'] as bool?,
      quote: json['quote'] as String?,
      quoteParseMode: json['quote_parse_mode'] as String?,
      quoteEntities: (json['quote_entities'] as List<dynamic>?)
          ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      quotePosition: (json['quote_position'] as num?)?.toInt(),
      checklistTaskId: (json['checklist_task_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ReplyParametersToJson(ReplyParameters instance) =>
    <String, dynamic>{
      'message_id': instance.messageId,
      'chat_id': instance.chatId,
      'allow_sending_without_reply': instance.allowSendingWithoutReply,
      'quote': instance.quote,
      'quote_parse_mode': instance.quoteParseMode,
      'quote_entities': instance.quoteEntities?.map((e) => e.toJson()).toList(),
      'quote_position': instance.quotePosition,
      'checklist_task_id': instance.checklistTaskId,
    };

ResponseParameters _$ResponseParametersFromJson(Map<String, dynamic> json) =>
    ResponseParameters(
      migrateToChatId: (json['migrate_to_chat_id'] as num?)?.toInt(),
      retryAfter: (json['retry_after'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ResponseParametersToJson(ResponseParameters instance) =>
    <String, dynamic>{
      'migrate_to_chat_id': instance.migrateToChatId,
      'retry_after': instance.retryAfter,
    };

RevenueWithdrawalState _$RevenueWithdrawalStateFromJson(
  Map<String, dynamic> json,
) => RevenueWithdrawalState();

Map<String, dynamic> _$RevenueWithdrawalStateToJson(
  RevenueWithdrawalState instance,
) => <String, dynamic>{};

RevenueWithdrawalStateFailed _$RevenueWithdrawalStateFailedFromJson(
  Map<String, dynamic> json,
) => RevenueWithdrawalStateFailed(type: json['type'] as String);

Map<String, dynamic> _$RevenueWithdrawalStateFailedToJson(
  RevenueWithdrawalStateFailed instance,
) => <String, dynamic>{'type': instance.type};

RevenueWithdrawalStatePending _$RevenueWithdrawalStatePendingFromJson(
  Map<String, dynamic> json,
) => RevenueWithdrawalStatePending(type: json['type'] as String);

Map<String, dynamic> _$RevenueWithdrawalStatePendingToJson(
  RevenueWithdrawalStatePending instance,
) => <String, dynamic>{'type': instance.type};

RevenueWithdrawalStateSucceeded _$RevenueWithdrawalStateSucceededFromJson(
  Map<String, dynamic> json,
) => RevenueWithdrawalStateSucceeded(
  type: json['type'] as String,
  date: (json['date'] as num).toInt(),
  url: json['url'] as String,
);

Map<String, dynamic> _$RevenueWithdrawalStateSucceededToJson(
  RevenueWithdrawalStateSucceeded instance,
) => <String, dynamic>{
  'type': instance.type,
  'date': instance.date,
  'url': instance.url,
};

SentWebAppMessage _$SentWebAppMessageFromJson(Map<String, dynamic> json) =>
    SentWebAppMessage(inlineMessageId: json['inline_message_id'] as String?);

Map<String, dynamic> _$SentWebAppMessageToJson(SentWebAppMessage instance) =>
    <String, dynamic>{'inline_message_id': instance.inlineMessageId};

SharedUser _$SharedUserFromJson(Map<String, dynamic> json) => SharedUser(
  userId: (json['user_id'] as num).toInt(),
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  username: json['username'] as String?,
  photo: (json['photo'] as List<dynamic>?)
      ?.map((e) => PhotoSize.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SharedUserToJson(SharedUser instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'username': instance.username,
      'photo': instance.photo?.map((e) => e.toJson()).toList(),
    };

ShippingAddress _$ShippingAddressFromJson(Map<String, dynamic> json) =>
    ShippingAddress(
      countryCode: json['country_code'] as String,
      state: json['state'] as String,
      city: json['city'] as String,
      streetLine1: json['street_line1'] as String,
      streetLine2: json['street_line2'] as String,
      postCode: json['post_code'] as String,
    );

Map<String, dynamic> _$ShippingAddressToJson(ShippingAddress instance) =>
    <String, dynamic>{
      'country_code': instance.countryCode,
      'state': instance.state,
      'city': instance.city,
      'street_line1': instance.streetLine1,
      'street_line2': instance.streetLine2,
      'post_code': instance.postCode,
    };

ShippingOption _$ShippingOptionFromJson(Map<String, dynamic> json) =>
    ShippingOption(
      id: json['id'] as String,
      title: json['title'] as String,
      prices: (json['prices'] as List<dynamic>)
          .map((e) => LabeledPrice.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ShippingOptionToJson(ShippingOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'prices': instance.prices.map((e) => e.toJson()).toList(),
    };

ShippingQuery _$ShippingQueryFromJson(Map<String, dynamic> json) =>
    ShippingQuery(
      id: json['id'] as String,
      from: User.fromJson(json['from'] as Map<String, dynamic>),
      invoicePayload: json['invoice_payload'] as String,
      shippingAddress: ShippingAddress.fromJson(
        json['shipping_address'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ShippingQueryToJson(ShippingQuery instance) =>
    <String, dynamic>{
      'id': instance.id,
      'from': instance.from.toJson(),
      'invoice_payload': instance.invoicePayload,
      'shipping_address': instance.shippingAddress.toJson(),
    };

StarAmount _$StarAmountFromJson(Map<String, dynamic> json) => StarAmount(
  amount: (json['amount'] as num).toInt(),
  nanostarAmount: (json['nanostar_amount'] as num?)?.toInt(),
);

Map<String, dynamic> _$StarAmountToJson(StarAmount instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'nanostar_amount': instance.nanostarAmount,
    };

StarTransaction _$StarTransactionFromJson(Map<String, dynamic> json) =>
    StarTransaction(
      id: json['id'] as String,
      amount: (json['amount'] as num).toInt(),
      date: (json['date'] as num).toInt(),
      nanostarAmount: (json['nanostar_amount'] as num?)?.toInt(),
      source: json['source'] == null
          ? null
          : TransactionPartner.fromJson(json['source'] as Map<String, dynamic>),
      receiver: json['receiver'] == null
          ? null
          : TransactionPartner.fromJson(
              json['receiver'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$StarTransactionToJson(StarTransaction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'nanostar_amount': instance.nanostarAmount,
      'date': instance.date,
      'source': instance.source?.toJson(),
      'receiver': instance.receiver?.toJson(),
    };

StarTransactions _$StarTransactionsFromJson(Map<String, dynamic> json) =>
    StarTransactions(
      transactions: (json['transactions'] as List<dynamic>)
          .map((e) => StarTransaction.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$StarTransactionsToJson(StarTransactions instance) =>
    <String, dynamic>{
      'transactions': instance.transactions.map((e) => e.toJson()).toList(),
    };

Sticker _$StickerFromJson(Map<String, dynamic> json) => Sticker(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  type: json['type'] as String,
  width: (json['width'] as num).toInt(),
  height: (json['height'] as num).toInt(),
  isAnimated: json['is_animated'] as bool,
  isVideo: json['is_video'] as bool,
  thumbnail: json['thumbnail'] == null
      ? null
      : PhotoSize.fromJson(json['thumbnail'] as Map<String, dynamic>),
  emoji: json['emoji'] as String?,
  setName: json['set_name'] as String?,
  premiumAnimation: json['premium_animation'] == null
      ? null
      : File.fromJson(json['premium_animation'] as Map<String, dynamic>),
  maskPosition: json['mask_position'] == null
      ? null
      : MaskPosition.fromJson(json['mask_position'] as Map<String, dynamic>),
  customEmojiId: json['custom_emoji_id'] as String?,
  needsRepainting: json['needs_repainting'] as bool?,
  fileSize: (json['file_size'] as num?)?.toInt(),
);

Map<String, dynamic> _$StickerToJson(Sticker instance) => <String, dynamic>{
  'file_id': instance.fileId,
  'file_unique_id': instance.fileUniqueId,
  'type': instance.type,
  'width': instance.width,
  'height': instance.height,
  'is_animated': instance.isAnimated,
  'is_video': instance.isVideo,
  'thumbnail': instance.thumbnail?.toJson(),
  'emoji': instance.emoji,
  'set_name': instance.setName,
  'premium_animation': instance.premiumAnimation?.toJson(),
  'mask_position': instance.maskPosition?.toJson(),
  'custom_emoji_id': instance.customEmojiId,
  'needs_repainting': instance.needsRepainting,
  'file_size': instance.fileSize,
};

StickerSet _$StickerSetFromJson(Map<String, dynamic> json) => StickerSet(
  name: json['name'] as String,
  title: json['title'] as String,
  stickerType: json['sticker_type'] as String,
  stickers: (json['stickers'] as List<dynamic>)
      .map((e) => Sticker.fromJson(e as Map<String, dynamic>))
      .toList(),
  thumbnail: json['thumbnail'] == null
      ? null
      : PhotoSize.fromJson(json['thumbnail'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StickerSetToJson(StickerSet instance) =>
    <String, dynamic>{
      'name': instance.name,
      'title': instance.title,
      'sticker_type': instance.stickerType,
      'stickers': instance.stickers.map((e) => e.toJson()).toList(),
      'thumbnail': instance.thumbnail?.toJson(),
    };

Story _$StoryFromJson(Map<String, dynamic> json) => Story(
  chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
  id: (json['id'] as num).toInt(),
);

Map<String, dynamic> _$StoryToJson(Story instance) => <String, dynamic>{
  'chat': instance.chat.toJson(),
  'id': instance.id,
};

StoryArea _$StoryAreaFromJson(Map<String, dynamic> json) => StoryArea(
  position: StoryAreaPosition.fromJson(
    json['position'] as Map<String, dynamic>,
  ),
  type: StoryAreaType.fromJson(json['type'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StoryAreaToJson(StoryArea instance) => <String, dynamic>{
  'position': instance.position.toJson(),
  'type': instance.type.toJson(),
};

StoryAreaPosition _$StoryAreaPositionFromJson(Map<String, dynamic> json) =>
    StoryAreaPosition(
      xPercentage: (json['x_percentage'] as num).toDouble(),
      yPercentage: (json['y_percentage'] as num).toDouble(),
      widthPercentage: (json['width_percentage'] as num).toDouble(),
      heightPercentage: (json['height_percentage'] as num).toDouble(),
      rotationAngle: (json['rotation_angle'] as num).toDouble(),
      cornerRadiusPercentage: (json['corner_radius_percentage'] as num)
          .toDouble(),
    );

Map<String, dynamic> _$StoryAreaPositionToJson(StoryAreaPosition instance) =>
    <String, dynamic>{
      'x_percentage': instance.xPercentage,
      'y_percentage': instance.yPercentage,
      'width_percentage': instance.widthPercentage,
      'height_percentage': instance.heightPercentage,
      'rotation_angle': instance.rotationAngle,
      'corner_radius_percentage': instance.cornerRadiusPercentage,
    };

StoryAreaType _$StoryAreaTypeFromJson(Map<String, dynamic> json) =>
    StoryAreaType();

Map<String, dynamic> _$StoryAreaTypeToJson(StoryAreaType instance) =>
    <String, dynamic>{};

StoryAreaTypeLink _$StoryAreaTypeLinkFromJson(Map<String, dynamic> json) =>
    StoryAreaTypeLink(type: json['type'] as String, url: json['url'] as String);

Map<String, dynamic> _$StoryAreaTypeLinkToJson(StoryAreaTypeLink instance) =>
    <String, dynamic>{'type': instance.type, 'url': instance.url};

StoryAreaTypeLocation _$StoryAreaTypeLocationFromJson(
  Map<String, dynamic> json,
) => StoryAreaTypeLocation(
  type: json['type'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  address: json['address'] == null
      ? null
      : LocationAddress.fromJson(json['address'] as Map<String, dynamic>),
);

Map<String, dynamic> _$StoryAreaTypeLocationToJson(
  StoryAreaTypeLocation instance,
) => <String, dynamic>{
  'type': instance.type,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'address': instance.address?.toJson(),
};

StoryAreaTypeSuggestedReaction _$StoryAreaTypeSuggestedReactionFromJson(
  Map<String, dynamic> json,
) => StoryAreaTypeSuggestedReaction(
  type: json['type'] as String,
  reactionType: ReactionType.fromJson(
    json['reaction_type'] as Map<String, dynamic>,
  ),
  isDark: json['is_dark'] as bool?,
  isFlipped: json['is_flipped'] as bool?,
);

Map<String, dynamic> _$StoryAreaTypeSuggestedReactionToJson(
  StoryAreaTypeSuggestedReaction instance,
) => <String, dynamic>{
  'type': instance.type,
  'reaction_type': instance.reactionType.toJson(),
  'is_dark': instance.isDark,
  'is_flipped': instance.isFlipped,
};

StoryAreaTypeUniqueGift _$StoryAreaTypeUniqueGiftFromJson(
  Map<String, dynamic> json,
) => StoryAreaTypeUniqueGift(
  type: json['type'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$StoryAreaTypeUniqueGiftToJson(
  StoryAreaTypeUniqueGift instance,
) => <String, dynamic>{'type': instance.type, 'name': instance.name};

StoryAreaTypeWeather _$StoryAreaTypeWeatherFromJson(
  Map<String, dynamic> json,
) => StoryAreaTypeWeather(
  type: json['type'] as String,
  temperature: (json['temperature'] as num).toDouble(),
  emoji: json['emoji'] as String,
  backgroundColor: (json['background_color'] as num).toInt(),
);

Map<String, dynamic> _$StoryAreaTypeWeatherToJson(
  StoryAreaTypeWeather instance,
) => <String, dynamic>{
  'type': instance.type,
  'temperature': instance.temperature,
  'emoji': instance.emoji,
  'background_color': instance.backgroundColor,
};

SuccessfulPayment _$SuccessfulPaymentFromJson(Map<String, dynamic> json) =>
    SuccessfulPayment(
      currency: json['currency'] as String,
      totalAmount: (json['total_amount'] as num).toInt(),
      invoicePayload: json['invoice_payload'] as String,
      telegramPaymentChargeId: json['telegram_payment_charge_id'] as String,
      providerPaymentChargeId: json['provider_payment_charge_id'] as String,
      subscriptionExpirationDate: (json['subscription_expiration_date'] as num?)
          ?.toInt(),
      isRecurring: json['is_recurring'] as bool?,
      isFirstRecurring: json['is_first_recurring'] as bool?,
      shippingOptionId: json['shipping_option_id'] as String?,
      orderInfo: json['order_info'] == null
          ? null
          : OrderInfo.fromJson(json['order_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SuccessfulPaymentToJson(SuccessfulPayment instance) =>
    <String, dynamic>{
      'currency': instance.currency,
      'total_amount': instance.totalAmount,
      'invoice_payload': instance.invoicePayload,
      'subscription_expiration_date': instance.subscriptionExpirationDate,
      'is_recurring': instance.isRecurring,
      'is_first_recurring': instance.isFirstRecurring,
      'shipping_option_id': instance.shippingOptionId,
      'order_info': instance.orderInfo?.toJson(),
      'telegram_payment_charge_id': instance.telegramPaymentChargeId,
      'provider_payment_charge_id': instance.providerPaymentChargeId,
    };

SuggestedPostApprovalFailed _$SuggestedPostApprovalFailedFromJson(
  Map<String, dynamic> json,
) => SuggestedPostApprovalFailed(
  price: SuggestedPostPrice.fromJson(json['price'] as Map<String, dynamic>),
  suggestedPostMessage: json['suggested_post_message'] == null
      ? null
      : Message.fromJson(
          json['suggested_post_message'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SuggestedPostApprovalFailedToJson(
  SuggestedPostApprovalFailed instance,
) => <String, dynamic>{
  'suggested_post_message': instance.suggestedPostMessage?.toJson(),
  'price': instance.price.toJson(),
};

SuggestedPostApproved _$SuggestedPostApprovedFromJson(
  Map<String, dynamic> json,
) => SuggestedPostApproved(
  sendDate: (json['send_date'] as num).toInt(),
  suggestedPostMessage: json['suggested_post_message'] == null
      ? null
      : Message.fromJson(
          json['suggested_post_message'] as Map<String, dynamic>,
        ),
  price: json['price'] == null
      ? null
      : SuggestedPostPrice.fromJson(json['price'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SuggestedPostApprovedToJson(
  SuggestedPostApproved instance,
) => <String, dynamic>{
  'suggested_post_message': instance.suggestedPostMessage?.toJson(),
  'price': instance.price?.toJson(),
  'send_date': instance.sendDate,
};

SuggestedPostDeclined _$SuggestedPostDeclinedFromJson(
  Map<String, dynamic> json,
) => SuggestedPostDeclined(
  suggestedPostMessage: json['suggested_post_message'] == null
      ? null
      : Message.fromJson(
          json['suggested_post_message'] as Map<String, dynamic>,
        ),
  comment: json['comment'] as String?,
);

Map<String, dynamic> _$SuggestedPostDeclinedToJson(
  SuggestedPostDeclined instance,
) => <String, dynamic>{
  'suggested_post_message': instance.suggestedPostMessage?.toJson(),
  'comment': instance.comment,
};

SuggestedPostInfo _$SuggestedPostInfoFromJson(Map<String, dynamic> json) =>
    SuggestedPostInfo(
      state: json['state'] as String,
      price: json['price'] == null
          ? null
          : SuggestedPostPrice.fromJson(json['price'] as Map<String, dynamic>),
      sendDate: (json['send_date'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SuggestedPostInfoToJson(SuggestedPostInfo instance) =>
    <String, dynamic>{
      'state': instance.state,
      'price': instance.price?.toJson(),
      'send_date': instance.sendDate,
    };

SuggestedPostPaid _$SuggestedPostPaidFromJson(Map<String, dynamic> json) =>
    SuggestedPostPaid(
      currency: json['currency'] as String,
      suggestedPostMessage: json['suggested_post_message'] == null
          ? null
          : Message.fromJson(
              json['suggested_post_message'] as Map<String, dynamic>,
            ),
      amount: (json['amount'] as num?)?.toInt(),
      starAmount: json['star_amount'] == null
          ? null
          : StarAmount.fromJson(json['star_amount'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SuggestedPostPaidToJson(SuggestedPostPaid instance) =>
    <String, dynamic>{
      'suggested_post_message': instance.suggestedPostMessage?.toJson(),
      'currency': instance.currency,
      'amount': instance.amount,
      'star_amount': instance.starAmount?.toJson(),
    };

SuggestedPostParameters _$SuggestedPostParametersFromJson(
  Map<String, dynamic> json,
) => SuggestedPostParameters(
  price: json['price'] == null
      ? null
      : SuggestedPostPrice.fromJson(json['price'] as Map<String, dynamic>),
  sendDate: (json['send_date'] as num?)?.toInt(),
);

Map<String, dynamic> _$SuggestedPostParametersToJson(
  SuggestedPostParameters instance,
) => <String, dynamic>{
  'price': instance.price?.toJson(),
  'send_date': instance.sendDate,
};

SuggestedPostPrice _$SuggestedPostPriceFromJson(Map<String, dynamic> json) =>
    SuggestedPostPrice(
      currency: json['currency'] as String,
      amount: (json['amount'] as num).toInt(),
    );

Map<String, dynamic> _$SuggestedPostPriceToJson(SuggestedPostPrice instance) =>
    <String, dynamic>{'currency': instance.currency, 'amount': instance.amount};

SuggestedPostRefunded _$SuggestedPostRefundedFromJson(
  Map<String, dynamic> json,
) => SuggestedPostRefunded(
  reason: json['reason'] as String,
  suggestedPostMessage: json['suggested_post_message'] == null
      ? null
      : Message.fromJson(
          json['suggested_post_message'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SuggestedPostRefundedToJson(
  SuggestedPostRefunded instance,
) => <String, dynamic>{
  'suggested_post_message': instance.suggestedPostMessage?.toJson(),
  'reason': instance.reason,
};

SwitchInlineQueryChosenChat _$SwitchInlineQueryChosenChatFromJson(
  Map<String, dynamic> json,
) => SwitchInlineQueryChosenChat(
  query: json['query'] as String?,
  allowUserChats: json['allow_user_chats'] as bool?,
  allowBotChats: json['allow_bot_chats'] as bool?,
  allowGroupChats: json['allow_group_chats'] as bool?,
  allowChannelChats: json['allow_channel_chats'] as bool?,
);

Map<String, dynamic> _$SwitchInlineQueryChosenChatToJson(
  SwitchInlineQueryChosenChat instance,
) => <String, dynamic>{
  'query': instance.query,
  'allow_user_chats': instance.allowUserChats,
  'allow_bot_chats': instance.allowBotChats,
  'allow_group_chats': instance.allowGroupChats,
  'allow_channel_chats': instance.allowChannelChats,
};

TextQuote _$TextQuoteFromJson(Map<String, dynamic> json) => TextQuote(
  text: json['text'] as String,
  position: (json['position'] as num).toInt(),
  entities: (json['entities'] as List<dynamic>?)
      ?.map((e) => MessageEntity.fromJson(e as Map<String, dynamic>))
      .toList(),
  isManual: json['is_manual'] as bool?,
);

Map<String, dynamic> _$TextQuoteToJson(TextQuote instance) => <String, dynamic>{
  'text': instance.text,
  'entities': instance.entities?.map((e) => e.toJson()).toList(),
  'position': instance.position,
  'is_manual': instance.isManual,
};

TransactionPartner _$TransactionPartnerFromJson(Map<String, dynamic> json) =>
    TransactionPartner();

Map<String, dynamic> _$TransactionPartnerToJson(TransactionPartner instance) =>
    <String, dynamic>{};

TransactionPartnerAffiliateProgram _$TransactionPartnerAffiliateProgramFromJson(
  Map<String, dynamic> json,
) => TransactionPartnerAffiliateProgram(
  type: json['type'] as String,
  commissionPerMille: (json['commission_per_mille'] as num).toInt(),
  sponsorUser: json['sponsor_user'] == null
      ? null
      : User.fromJson(json['sponsor_user'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TransactionPartnerAffiliateProgramToJson(
  TransactionPartnerAffiliateProgram instance,
) => <String, dynamic>{
  'type': instance.type,
  'sponsor_user': instance.sponsorUser?.toJson(),
  'commission_per_mille': instance.commissionPerMille,
};

TransactionPartnerChat _$TransactionPartnerChatFromJson(
  Map<String, dynamic> json,
) => TransactionPartnerChat(
  type: json['type'] as String,
  chat: Chat.fromJson(json['chat'] as Map<String, dynamic>),
  gift: json['gift'] == null
      ? null
      : Gift.fromJson(json['gift'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TransactionPartnerChatToJson(
  TransactionPartnerChat instance,
) => <String, dynamic>{
  'type': instance.type,
  'chat': instance.chat.toJson(),
  'gift': instance.gift?.toJson(),
};

TransactionPartnerFragment _$TransactionPartnerFragmentFromJson(
  Map<String, dynamic> json,
) => TransactionPartnerFragment(
  type: json['type'] as String,
  withdrawalState: json['withdrawal_state'] == null
      ? null
      : RevenueWithdrawalState.fromJson(
          json['withdrawal_state'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$TransactionPartnerFragmentToJson(
  TransactionPartnerFragment instance,
) => <String, dynamic>{
  'type': instance.type,
  'withdrawal_state': instance.withdrawalState?.toJson(),
};

TransactionPartnerOther _$TransactionPartnerOtherFromJson(
  Map<String, dynamic> json,
) => TransactionPartnerOther(type: json['type'] as String);

Map<String, dynamic> _$TransactionPartnerOtherToJson(
  TransactionPartnerOther instance,
) => <String, dynamic>{'type': instance.type};

TransactionPartnerTelegramAds _$TransactionPartnerTelegramAdsFromJson(
  Map<String, dynamic> json,
) => TransactionPartnerTelegramAds(type: json['type'] as String);

Map<String, dynamic> _$TransactionPartnerTelegramAdsToJson(
  TransactionPartnerTelegramAds instance,
) => <String, dynamic>{'type': instance.type};

TransactionPartnerTelegramApi _$TransactionPartnerTelegramApiFromJson(
  Map<String, dynamic> json,
) => TransactionPartnerTelegramApi(
  type: json['type'] as String,
  requestCount: (json['request_count'] as num).toInt(),
);

Map<String, dynamic> _$TransactionPartnerTelegramApiToJson(
  TransactionPartnerTelegramApi instance,
) => <String, dynamic>{
  'type': instance.type,
  'request_count': instance.requestCount,
};

TransactionPartnerUser _$TransactionPartnerUserFromJson(
  Map<String, dynamic> json,
) => TransactionPartnerUser(
  type: json['type'] as String,
  transactionType: json['transaction_type'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  affiliate: json['affiliate'] == null
      ? null
      : AffiliateInfo.fromJson(json['affiliate'] as Map<String, dynamic>),
  invoicePayload: json['invoice_payload'] as String?,
  subscriptionPeriod: (json['subscription_period'] as num?)?.toInt(),
  paidMedia: (json['paid_media'] as List<dynamic>?)
      ?.map((e) => PaidMedia.fromJson(e as Map<String, dynamic>))
      .toList(),
  paidMediaPayload: json['paid_media_payload'] as String?,
  gift: json['gift'] == null
      ? null
      : Gift.fromJson(json['gift'] as Map<String, dynamic>),
  premiumSubscriptionDuration: (json['premium_subscription_duration'] as num?)
      ?.toInt(),
);

Map<String, dynamic> _$TransactionPartnerUserToJson(
  TransactionPartnerUser instance,
) => <String, dynamic>{
  'type': instance.type,
  'transaction_type': instance.transactionType,
  'user': instance.user.toJson(),
  'affiliate': instance.affiliate?.toJson(),
  'invoice_payload': instance.invoicePayload,
  'subscription_period': instance.subscriptionPeriod,
  'paid_media': instance.paidMedia?.map((e) => e.toJson()).toList(),
  'paid_media_payload': instance.paidMediaPayload,
  'gift': instance.gift?.toJson(),
  'premium_subscription_duration': instance.premiumSubscriptionDuration,
};

UniqueGift _$UniqueGiftFromJson(Map<String, dynamic> json) => UniqueGift(
  baseName: json['base_name'] as String,
  name: json['name'] as String,
  number: (json['number'] as num).toInt(),
  model: UniqueGiftModel.fromJson(json['model'] as Map<String, dynamic>),
  symbol: UniqueGiftSymbol.fromJson(json['symbol'] as Map<String, dynamic>),
  backdrop: UniqueGiftBackdrop.fromJson(
    json['backdrop'] as Map<String, dynamic>,
  ),
  publisherChat: json['publisher_chat'] == null
      ? null
      : Chat.fromJson(json['publisher_chat'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UniqueGiftToJson(UniqueGift instance) =>
    <String, dynamic>{
      'base_name': instance.baseName,
      'name': instance.name,
      'number': instance.number,
      'model': instance.model.toJson(),
      'symbol': instance.symbol.toJson(),
      'backdrop': instance.backdrop.toJson(),
      'publisher_chat': instance.publisherChat?.toJson(),
    };

UniqueGiftBackdrop _$UniqueGiftBackdropFromJson(Map<String, dynamic> json) =>
    UniqueGiftBackdrop(
      name: json['name'] as String,
      colors: UniqueGiftBackdropColors.fromJson(
        json['colors'] as Map<String, dynamic>,
      ),
      rarityPerMille: (json['rarity_per_mille'] as num).toInt(),
    );

Map<String, dynamic> _$UniqueGiftBackdropToJson(UniqueGiftBackdrop instance) =>
    <String, dynamic>{
      'name': instance.name,
      'colors': instance.colors.toJson(),
      'rarity_per_mille': instance.rarityPerMille,
    };

UniqueGiftBackdropColors _$UniqueGiftBackdropColorsFromJson(
  Map<String, dynamic> json,
) => UniqueGiftBackdropColors(
  centerColor: (json['center_color'] as num).toInt(),
  edgeColor: (json['edge_color'] as num).toInt(),
  symbolColor: (json['symbol_color'] as num).toInt(),
  textColor: (json['text_color'] as num).toInt(),
);

Map<String, dynamic> _$UniqueGiftBackdropColorsToJson(
  UniqueGiftBackdropColors instance,
) => <String, dynamic>{
  'center_color': instance.centerColor,
  'edge_color': instance.edgeColor,
  'symbol_color': instance.symbolColor,
  'text_color': instance.textColor,
};

UniqueGiftInfo _$UniqueGiftInfoFromJson(Map<String, dynamic> json) =>
    UniqueGiftInfo(
      gift: UniqueGift.fromJson(json['gift'] as Map<String, dynamic>),
      origin: json['origin'] as String,
      lastResaleStarCount: (json['last_resale_star_count'] as num?)?.toInt(),
      ownedGiftId: json['owned_gift_id'] as String?,
      transferStarCount: (json['transfer_star_count'] as num?)?.toInt(),
      nextTransferDate: (json['next_transfer_date'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UniqueGiftInfoToJson(UniqueGiftInfo instance) =>
    <String, dynamic>{
      'gift': instance.gift.toJson(),
      'origin': instance.origin,
      'last_resale_star_count': instance.lastResaleStarCount,
      'owned_gift_id': instance.ownedGiftId,
      'transfer_star_count': instance.transferStarCount,
      'next_transfer_date': instance.nextTransferDate,
    };

UniqueGiftModel _$UniqueGiftModelFromJson(Map<String, dynamic> json) =>
    UniqueGiftModel(
      name: json['name'] as String,
      sticker: Sticker.fromJson(json['sticker'] as Map<String, dynamic>),
      rarityPerMille: (json['rarity_per_mille'] as num).toInt(),
    );

Map<String, dynamic> _$UniqueGiftModelToJson(UniqueGiftModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'sticker': instance.sticker.toJson(),
      'rarity_per_mille': instance.rarityPerMille,
    };

UniqueGiftSymbol _$UniqueGiftSymbolFromJson(Map<String, dynamic> json) =>
    UniqueGiftSymbol(
      name: json['name'] as String,
      sticker: Sticker.fromJson(json['sticker'] as Map<String, dynamic>),
      rarityPerMille: (json['rarity_per_mille'] as num).toInt(),
    );

Map<String, dynamic> _$UniqueGiftSymbolToJson(UniqueGiftSymbol instance) =>
    <String, dynamic>{
      'name': instance.name,
      'sticker': instance.sticker.toJson(),
      'rarity_per_mille': instance.rarityPerMille,
    };

Update _$UpdateFromJson(Map<String, dynamic> json) => Update(
  updateId: (json['update_id'] as num).toInt(),
  message: json['message'] == null
      ? null
      : Message.fromJson(json['message'] as Map<String, dynamic>),
  editedMessage: json['edited_message'] == null
      ? null
      : Message.fromJson(json['edited_message'] as Map<String, dynamic>),
  channelPost: json['channel_post'] == null
      ? null
      : Message.fromJson(json['channel_post'] as Map<String, dynamic>),
  editedChannelPost: json['edited_channel_post'] == null
      ? null
      : Message.fromJson(json['edited_channel_post'] as Map<String, dynamic>),
  businessConnection: json['business_connection'] == null
      ? null
      : BusinessConnection.fromJson(
          json['business_connection'] as Map<String, dynamic>,
        ),
  businessMessage: json['business_message'] == null
      ? null
      : Message.fromJson(json['business_message'] as Map<String, dynamic>),
  editedBusinessMessage: json['edited_business_message'] == null
      ? null
      : Message.fromJson(
          json['edited_business_message'] as Map<String, dynamic>,
        ),
  deletedBusinessMessages: json['deleted_business_messages'] == null
      ? null
      : BusinessMessagesDeleted.fromJson(
          json['deleted_business_messages'] as Map<String, dynamic>,
        ),
  messageReaction: json['message_reaction'] == null
      ? null
      : MessageReactionUpdated.fromJson(
          json['message_reaction'] as Map<String, dynamic>,
        ),
  messageReactionCount: json['message_reaction_count'] == null
      ? null
      : MessageReactionCountUpdated.fromJson(
          json['message_reaction_count'] as Map<String, dynamic>,
        ),
  inlineQuery: json['inline_query'] == null
      ? null
      : InlineQuery.fromJson(json['inline_query'] as Map<String, dynamic>),
  chosenInlineResult: json['chosen_inline_result'] == null
      ? null
      : ChosenInlineResult.fromJson(
          json['chosen_inline_result'] as Map<String, dynamic>,
        ),
  callbackQuery: json['callback_query'] == null
      ? null
      : CallbackQuery.fromJson(json['callback_query'] as Map<String, dynamic>),
  shippingQuery: json['shipping_query'] == null
      ? null
      : ShippingQuery.fromJson(json['shipping_query'] as Map<String, dynamic>),
  preCheckoutQuery: json['pre_checkout_query'] == null
      ? null
      : PreCheckoutQuery.fromJson(
          json['pre_checkout_query'] as Map<String, dynamic>,
        ),
  purchasedPaidMedia: json['purchased_paid_media'] == null
      ? null
      : PaidMediaPurchased.fromJson(
          json['purchased_paid_media'] as Map<String, dynamic>,
        ),
  poll: json['poll'] == null
      ? null
      : Poll.fromJson(json['poll'] as Map<String, dynamic>),
  pollAnswer: json['poll_answer'] == null
      ? null
      : PollAnswer.fromJson(json['poll_answer'] as Map<String, dynamic>),
  myChatMember: json['my_chat_member'] == null
      ? null
      : ChatMemberUpdated.fromJson(
          json['my_chat_member'] as Map<String, dynamic>,
        ),
  chatMember: json['chat_member'] == null
      ? null
      : ChatMemberUpdated.fromJson(json['chat_member'] as Map<String, dynamic>),
  chatJoinRequest: json['chat_join_request'] == null
      ? null
      : ChatJoinRequest.fromJson(
          json['chat_join_request'] as Map<String, dynamic>,
        ),
  chatBoost: json['chat_boost'] == null
      ? null
      : ChatBoostUpdated.fromJson(json['chat_boost'] as Map<String, dynamic>),
  removedChatBoost: json['removed_chat_boost'] == null
      ? null
      : ChatBoostRemoved.fromJson(
          json['removed_chat_boost'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$UpdateToJson(Update instance) => <String, dynamic>{
  'update_id': instance.updateId,
  'message': instance.message?.toJson(),
  'edited_message': instance.editedMessage?.toJson(),
  'channel_post': instance.channelPost?.toJson(),
  'edited_channel_post': instance.editedChannelPost?.toJson(),
  'business_connection': instance.businessConnection?.toJson(),
  'business_message': instance.businessMessage?.toJson(),
  'edited_business_message': instance.editedBusinessMessage?.toJson(),
  'deleted_business_messages': instance.deletedBusinessMessages?.toJson(),
  'message_reaction': instance.messageReaction?.toJson(),
  'message_reaction_count': instance.messageReactionCount?.toJson(),
  'inline_query': instance.inlineQuery?.toJson(),
  'chosen_inline_result': instance.chosenInlineResult?.toJson(),
  'callback_query': instance.callbackQuery?.toJson(),
  'shipping_query': instance.shippingQuery?.toJson(),
  'pre_checkout_query': instance.preCheckoutQuery?.toJson(),
  'purchased_paid_media': instance.purchasedPaidMedia?.toJson(),
  'poll': instance.poll?.toJson(),
  'poll_answer': instance.pollAnswer?.toJson(),
  'my_chat_member': instance.myChatMember?.toJson(),
  'chat_member': instance.chatMember?.toJson(),
  'chat_join_request': instance.chatJoinRequest?.toJson(),
  'chat_boost': instance.chatBoost?.toJson(),
  'removed_chat_boost': instance.removedChatBoost?.toJson(),
};

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: (json['id'] as num).toInt(),
  isBot: json['is_bot'] as bool,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String?,
  username: json['username'] as String?,
  languageCode: json['language_code'] as String?,
  isPremium: json['is_premium'] as bool?,
  addedToAttachmentMenu: json['added_to_attachment_menu'] as bool?,
  canJoinGroups: json['can_join_groups'] as bool?,
  canReadAllGroupMessages: json['can_read_all_group_messages'] as bool?,
  supportsInlineQueries: json['supports_inline_queries'] as bool?,
  canConnectToBusiness: json['can_connect_to_business'] as bool?,
  hasMainWebApp: json['has_main_web_app'] as bool?,
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'is_bot': instance.isBot,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'username': instance.username,
  'language_code': instance.languageCode,
  'is_premium': instance.isPremium,
  'added_to_attachment_menu': instance.addedToAttachmentMenu,
  'can_join_groups': instance.canJoinGroups,
  'can_read_all_group_messages': instance.canReadAllGroupMessages,
  'supports_inline_queries': instance.supportsInlineQueries,
  'can_connect_to_business': instance.canConnectToBusiness,
  'has_main_web_app': instance.hasMainWebApp,
};

UserChatBoosts _$UserChatBoostsFromJson(Map<String, dynamic> json) =>
    UserChatBoosts(
      boosts: (json['boosts'] as List<dynamic>)
          .map((e) => ChatBoost.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserChatBoostsToJson(UserChatBoosts instance) =>
    <String, dynamic>{
      'boosts': instance.boosts.map((e) => e.toJson()).toList(),
    };

UserProfilePhotos _$UserProfilePhotosFromJson(Map<String, dynamic> json) =>
    UserProfilePhotos(
      totalCount: (json['total_count'] as num).toInt(),
      photos: (json['photos'] as List<dynamic>)
          .map(
            (e) => (e as List<dynamic>)
                .map((e) => PhotoSize.fromJson(e as Map<String, dynamic>))
                .toList(),
          )
          .toList(),
    );

Map<String, dynamic> _$UserProfilePhotosToJson(UserProfilePhotos instance) =>
    <String, dynamic>{
      'total_count': instance.totalCount,
      'photos': instance.photos
          .map((e) => e.map((e) => e.toJson()).toList())
          .toList(),
    };

UsersShared _$UsersSharedFromJson(Map<String, dynamic> json) => UsersShared(
  requestId: (json['request_id'] as num).toInt(),
  users: (json['users'] as List<dynamic>)
      .map((e) => SharedUser.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$UsersSharedToJson(UsersShared instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'users': instance.users.map((e) => e.toJson()).toList(),
    };

Venue _$VenueFromJson(Map<String, dynamic> json) => Venue(
  location: Location.fromJson(json['location'] as Map<String, dynamic>),
  title: json['title'] as String,
  address: json['address'] as String,
  foursquareId: json['foursquare_id'] as String?,
  foursquareType: json['foursquare_type'] as String?,
  googlePlaceId: json['google_place_id'] as String?,
  googlePlaceType: json['google_place_type'] as String?,
);

Map<String, dynamic> _$VenueToJson(Venue instance) => <String, dynamic>{
  'location': instance.location.toJson(),
  'title': instance.title,
  'address': instance.address,
  'foursquare_id': instance.foursquareId,
  'foursquare_type': instance.foursquareType,
  'google_place_id': instance.googlePlaceId,
  'google_place_type': instance.googlePlaceType,
};

Video _$VideoFromJson(Map<String, dynamic> json) => Video(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  width: (json['width'] as num).toInt(),
  height: (json['height'] as num).toInt(),
  duration: (json['duration'] as num).toInt(),
  thumbnail: json['thumbnail'] == null
      ? null
      : PhotoSize.fromJson(json['thumbnail'] as Map<String, dynamic>),
  cover: (json['cover'] as List<dynamic>?)
      ?.map((e) => PhotoSize.fromJson(e as Map<String, dynamic>))
      .toList(),
  startTimestamp: (json['start_timestamp'] as num?)?.toInt(),
  fileName: json['file_name'] as String?,
  mimeType: json['mime_type'] as String?,
  fileSize: (json['file_size'] as num?)?.toInt(),
);

Map<String, dynamic> _$VideoToJson(Video instance) => <String, dynamic>{
  'file_id': instance.fileId,
  'file_unique_id': instance.fileUniqueId,
  'width': instance.width,
  'height': instance.height,
  'duration': instance.duration,
  'thumbnail': instance.thumbnail?.toJson(),
  'cover': instance.cover?.map((e) => e.toJson()).toList(),
  'start_timestamp': instance.startTimestamp,
  'file_name': instance.fileName,
  'mime_type': instance.mimeType,
  'file_size': instance.fileSize,
};

VideoChatEnded _$VideoChatEndedFromJson(Map<String, dynamic> json) =>
    VideoChatEnded(duration: (json['duration'] as num).toInt());

Map<String, dynamic> _$VideoChatEndedToJson(VideoChatEnded instance) =>
    <String, dynamic>{'duration': instance.duration};

VideoChatParticipantsInvited _$VideoChatParticipantsInvitedFromJson(
  Map<String, dynamic> json,
) => VideoChatParticipantsInvited(
  users: (json['users'] as List<dynamic>)
      .map((e) => User.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$VideoChatParticipantsInvitedToJson(
  VideoChatParticipantsInvited instance,
) => <String, dynamic>{'users': instance.users.map((e) => e.toJson()).toList()};

VideoChatScheduled _$VideoChatScheduledFromJson(Map<String, dynamic> json) =>
    VideoChatScheduled(startDate: (json['start_date'] as num).toInt());

Map<String, dynamic> _$VideoChatScheduledToJson(VideoChatScheduled instance) =>
    <String, dynamic>{'start_date': instance.startDate};

VideoChatStarted _$VideoChatStartedFromJson(Map<String, dynamic> json) =>
    VideoChatStarted();

Map<String, dynamic> _$VideoChatStartedToJson(VideoChatStarted instance) =>
    <String, dynamic>{};

VideoNote _$VideoNoteFromJson(Map<String, dynamic> json) => VideoNote(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  length: (json['length'] as num).toInt(),
  duration: (json['duration'] as num).toInt(),
  thumbnail: json['thumbnail'] == null
      ? null
      : PhotoSize.fromJson(json['thumbnail'] as Map<String, dynamic>),
  fileSize: (json['file_size'] as num?)?.toInt(),
);

Map<String, dynamic> _$VideoNoteToJson(VideoNote instance) => <String, dynamic>{
  'file_id': instance.fileId,
  'file_unique_id': instance.fileUniqueId,
  'length': instance.length,
  'duration': instance.duration,
  'thumbnail': instance.thumbnail?.toJson(),
  'file_size': instance.fileSize,
};

Voice _$VoiceFromJson(Map<String, dynamic> json) => Voice(
  fileId: json['file_id'] as String,
  fileUniqueId: json['file_unique_id'] as String,
  duration: (json['duration'] as num).toInt(),
  mimeType: json['mime_type'] as String?,
  fileSize: (json['file_size'] as num?)?.toInt(),
);

Map<String, dynamic> _$VoiceToJson(Voice instance) => <String, dynamic>{
  'file_id': instance.fileId,
  'file_unique_id': instance.fileUniqueId,
  'duration': instance.duration,
  'mime_type': instance.mimeType,
  'file_size': instance.fileSize,
};

WebAppData _$WebAppDataFromJson(Map<String, dynamic> json) => WebAppData(
  data: json['data'] as String,
  buttonText: json['button_text'] as String,
);

Map<String, dynamic> _$WebAppDataToJson(WebAppData instance) =>
    <String, dynamic>{
      'data': instance.data,
      'button_text': instance.buttonText,
    };

WebAppInfo _$WebAppInfoFromJson(Map<String, dynamic> json) =>
    WebAppInfo(url: json['url'] as String);

Map<String, dynamic> _$WebAppInfoToJson(WebAppInfo instance) =>
    <String, dynamic>{'url': instance.url};

WebhookInfo _$WebhookInfoFromJson(Map<String, dynamic> json) => WebhookInfo(
  url: json['url'] as String,
  hasCustomCertificate: json['has_custom_certificate'] as bool,
  pendingUpdateCount: (json['pending_update_count'] as num).toInt(),
  ipAddress: json['ip_address'] as String?,
  lastErrorDate: (json['last_error_date'] as num?)?.toInt(),
  lastErrorMessage: json['last_error_message'] as String?,
  lastSynchronizationErrorDate:
      (json['last_synchronization_error_date'] as num?)?.toInt(),
  maxConnections: (json['max_connections'] as num?)?.toInt(),
  allowedUpdates: (json['allowed_updates'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$WebhookInfoToJson(WebhookInfo instance) =>
    <String, dynamic>{
      'url': instance.url,
      'has_custom_certificate': instance.hasCustomCertificate,
      'pending_update_count': instance.pendingUpdateCount,
      'ip_address': instance.ipAddress,
      'last_error_date': instance.lastErrorDate,
      'last_error_message': instance.lastErrorMessage,
      'last_synchronization_error_date': instance.lastSynchronizationErrorDate,
      'max_connections': instance.maxConnections,
      'allowed_updates': instance.allowedUpdates,
    };

WriteAccessAllowed _$WriteAccessAllowedFromJson(Map<String, dynamic> json) =>
    WriteAccessAllowed(
      fromRequest: json['from_request'] as bool?,
      webAppName: json['web_app_name'] as String?,
      fromAttachmentMenu: json['from_attachment_menu'] as bool?,
    );

Map<String, dynamic> _$WriteAccessAllowedToJson(WriteAccessAllowed instance) =>
    <String, dynamic>{
      'from_request': instance.fromRequest,
      'web_app_name': instance.webAppName,
      'from_attachment_menu': instance.fromAttachmentMenu,
    };
