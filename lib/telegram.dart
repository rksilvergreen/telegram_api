part of 'telegram_api.dart';

/// Main Telegram Bot API client class
class Telegram {
  static const String baseUrl = 'https://api.telegram.org';

  final String? botToken;
  final http.Client httpClient;

  /// Creates a new Telegram client instance
  Telegram({this.botToken, http.Client? httpClient}) : httpClient = httpClient ?? http.Client();

  /// Makes an HTTP POST request to the Telegram Bot API
  Future<Map<String, dynamic>> _makeRequest(
    String method,
    Map<String, dynamic>? parameters, {
    String? overrideBotToken,
  }) async {
    final token = overrideBotToken ?? botToken;
    if (token == null) {
      throw TelegramException('Bot token is required. Provide it in constructor or as method parameter.');
    }

    final url = Uri.parse('$baseUrl/bot$token/$method');

    final response = await httpClient.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: parameters != null ? jsonEncode(parameters) : null,
    );

    if (response.statusCode != 200) {
      throw TelegramException('HTTP ${response.statusCode}: ${response.body}');
    }

    final responseData = jsonDecode(response.body) as Map<String, dynamic>;

    if (!responseData['ok']) {
      throw TelegramException('API Error: ${responseData['description']}');
    }

    return responseData['result'] as Map<String, dynamic>;
  }

  /// Use this method to add sticker to set.
  Future<bool> addStickerToSet(AddStickerToSet params, {String? botToken}) async {
    final result = await _makeRequest('addStickerToSet', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to answer callback query.
  Future<bool> answerCallbackQuery(AnswerCallbackQuery params, {String? botToken}) async {
    final result = await _makeRequest('answerCallbackQuery', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to answer inline query.
  Future<bool> answerInlineQuery(AnswerInlineQuery params, {String? botToken}) async {
    final result = await _makeRequest('answerInlineQuery', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to answer pre checkout query.
  Future<bool> answerPreCheckoutQuery(AnswerPreCheckoutQuery params, {String? botToken}) async {
    final result = await _makeRequest('answerPreCheckoutQuery', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to answer shipping query.
  Future<bool> answerShippingQuery(AnswerShippingQuery params, {String? botToken}) async {
    final result = await _makeRequest('answerShippingQuery', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to answer web app query.
  Future<SentWebAppMessage> answerWebAppQuery(AnswerWebAppQuery params, {String? botToken}) async {
    final result = await _makeRequest('answerWebAppQuery', params.toJson(), overrideBotToken: botToken);
    return SentWebAppMessage.fromJson(result);
  }

  /// Use this method to approve chat join request.
  Future<bool> approveChatJoinRequest(ApproveChatJoinRequest params, {String? botToken}) async {
    final result = await _makeRequest('approveChatJoinRequest', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to approve suggested post.
  Future<bool> approveSuggestedPost(ApproveSuggestedPost params, {String? botToken}) async {
    final result = await _makeRequest('approveSuggestedPost', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to ban chat member.
  Future<bool> banChatMember(BanChatMember params, {String? botToken}) async {
    final result = await _makeRequest('banChatMember', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to ban chat sender chat.
  Future<bool> banChatSenderChat(BanChatSenderChat params, {String? botToken}) async {
    final result = await _makeRequest('banChatSenderChat', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to close.
  Future<bool> close(Close params, {String? botToken}) async {
    final result = await _makeRequest('close', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to close forum topic.
  Future<bool> closeForumTopic(CloseForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('closeForumTopic', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to close general forum topic.
  Future<bool> closeGeneralForumTopic(CloseGeneralForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('closeGeneralForumTopic', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to convert gift to stars.
  Future<bool> convertGiftToStars(ConvertGiftToStars params, {String? botToken}) async {
    final result = await _makeRequest('convertGiftToStars', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to copy message.
  Future<MessageId> copyMessage(CopyMessage params, {String? botToken}) async {
    final result = await _makeRequest('copyMessage', params.toJson(), overrideBotToken: botToken);
    return MessageId.fromJson(result);
  }

  /// Use this method to copy messages.
  Future<List<MessageId>> copyMessages(CopyMessages params, {String? botToken}) async {
    final result = await _makeRequest('copyMessages', params.toJson(), overrideBotToken: botToken);
    final items = <MessageId>[];
    for (final itemData in result as List) {
      items.add(MessageId.fromJson(itemData as Map<String, dynamic>));
    }
    return items;
  }

  /// Use this method to create chat invite link.
  Future<ChatInviteLink> createChatInviteLink(CreateChatInviteLink params, {String? botToken}) async {
    final result = await _makeRequest('createChatInviteLink', params.toJson(), overrideBotToken: botToken);
    return ChatInviteLink.fromJson(result);
  }

  /// Use this method to create chat subscription invite link.
  Future<Map<String, dynamic>> createChatSubscriptionInviteLink(
    CreateChatSubscriptionInviteLink params, {
    String? botToken,
  }) async {
    final result = await _makeRequest('createChatSubscriptionInviteLink', params.toJson(), overrideBotToken: botToken);
    return Map<String, dynamic>.from(result);
  }

  /// Use this method to create forum topic.
  Future<ForumTopic> createForumTopic(CreateForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('createForumTopic', params.toJson(), overrideBotToken: botToken);
    return ForumTopic.fromJson(result);
  }

  /// Use this method to create invoice link.
  Future<String> createInvoiceLink(CreateInvoiceLink params, {String? botToken}) async {
    final result = await _makeRequest('createInvoiceLink', params.toJson(), overrideBotToken: botToken);
    return result as String;
  }

  /// Use this method to create new sticker set.
  Future<bool> createNewStickerSet(CreateNewStickerSet params, {String? botToken}) async {
    final result = await _makeRequest('createNewStickerSet', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to decline chat join request.
  Future<bool> declineChatJoinRequest(DeclineChatJoinRequest params, {String? botToken}) async {
    final result = await _makeRequest('declineChatJoinRequest', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to decline suggested post.
  Future<bool> declineSuggestedPost(DeclineSuggestedPost params, {String? botToken}) async {
    final result = await _makeRequest('declineSuggestedPost', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete business messages.
  Future<bool> deleteBusinessMessages(DeleteBusinessMessages params, {String? botToken}) async {
    final result = await _makeRequest('deleteBusinessMessages', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete chat photo.
  Future<bool> deleteChatPhoto(DeleteChatPhoto params, {String? botToken}) async {
    final result = await _makeRequest('deleteChatPhoto', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete chat sticker set.
  Future<bool> deleteChatStickerSet(DeleteChatStickerSet params, {String? botToken}) async {
    final result = await _makeRequest('deleteChatStickerSet', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete forum topic.
  Future<bool> deleteForumTopic(DeleteForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('deleteForumTopic', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete message.
  Future<bool> deleteMessage(DeleteMessage params, {String? botToken}) async {
    final result = await _makeRequest('deleteMessage', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete messages.
  Future<bool> deleteMessages(DeleteMessages params, {String? botToken}) async {
    final result = await _makeRequest('deleteMessages', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete my commands.
  Future<bool> deleteMyCommands(DeleteMyCommands params, {String? botToken}) async {
    final result = await _makeRequest('deleteMyCommands', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete sticker from set.
  Future<bool> deleteStickerFromSet(DeleteStickerFromSet params, {String? botToken}) async {
    final result = await _makeRequest('deleteStickerFromSet', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete sticker set.
  Future<bool> deleteStickerSet(DeleteStickerSet params, {String? botToken}) async {
    final result = await _makeRequest('deleteStickerSet', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete story.
  Future<bool> deleteStory(DeleteStory params, {String? botToken}) async {
    final result = await _makeRequest('deleteStory', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to delete webhook.
  Future<bool> deleteWebhook(DeleteWebhook params, {String? botToken}) async {
    final result = await _makeRequest('deleteWebhook', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to edit chat invite link.
  Future<ChatInviteLink> editChatInviteLink(EditChatInviteLink params, {String? botToken}) async {
    final result = await _makeRequest('editChatInviteLink', params.toJson(), overrideBotToken: botToken);
    return ChatInviteLink.fromJson(result);
  }

  /// Use this method to edit chat subscription invite link.
  Future<Map<String, dynamic>> editChatSubscriptionInviteLink(
    EditChatSubscriptionInviteLink params, {
    String? botToken,
  }) async {
    final result = await _makeRequest('editChatSubscriptionInviteLink', params.toJson(), overrideBotToken: botToken);
    return Map<String, dynamic>.from(result);
  }

  /// Use this method to edit forum topic.
  Future<bool> editForumTopic(EditForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('editForumTopic', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to edit general forum topic.
  Future<bool> editGeneralForumTopic(EditGeneralForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('editGeneralForumTopic', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to edit message caption.
  Future<Message> editMessageCaption(EditMessageCaption params, {String? botToken}) async {
    final result = await _makeRequest('editMessageCaption', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to edit message checklist.
  Future<Message> editMessageChecklist(EditMessageChecklist params, {String? botToken}) async {
    final result = await _makeRequest('editMessageChecklist', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to edit message live location.
  Future<Message> editMessageLiveLocation(EditMessageLiveLocation params, {String? botToken}) async {
    final result = await _makeRequest('editMessageLiveLocation', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to edit message media.
  Future<Message> editMessageMedia(EditMessageMedia params, {String? botToken}) async {
    final result = await _makeRequest('editMessageMedia', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to edit message reply markup.
  Future<Message> editMessageReplyMarkup(EditMessageReplyMarkup params, {String? botToken}) async {
    final result = await _makeRequest('editMessageReplyMarkup', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to edit message text.
  Future<Message> editMessageText(EditMessageText params, {String? botToken}) async {
    final result = await _makeRequest('editMessageText', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to edit story.
  Future<bool> editStory(EditStory params, {String? botToken}) async {
    final result = await _makeRequest('editStory', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to edit user star subscription.
  Future<bool> editUserStarSubscription(EditUserStarSubscription params, {String? botToken}) async {
    final result = await _makeRequest('editUserStarSubscription', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to export chat invite link.
  Future<String> exportChatInviteLink(ExportChatInviteLink params, {String? botToken}) async {
    final result = await _makeRequest('exportChatInviteLink', params.toJson(), overrideBotToken: botToken);
    return result as String;
  }

  /// Use this method to forward message.
  Future<Message> forwardMessage(ForwardMessage params, {String? botToken}) async {
    final result = await _makeRequest('forwardMessage', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to forward messages.
  Future<List<MessageId>> forwardMessages(ForwardMessages params, {String? botToken}) async {
    final result = await _makeRequest('forwardMessages', params.toJson(), overrideBotToken: botToken);
    final items = <MessageId>[];
    for (final itemData in result as List) {
      items.add(MessageId.fromJson(itemData as Map<String, dynamic>));
    }
    return items;
  }

  /// Use this method to get available gifts.
  Future<Gifts> getAvailableGifts(GetAvailableGifts params, {String? botToken}) async {
    final result = await _makeRequest('getAvailableGifts', params.toJson(), overrideBotToken: botToken);
    return Gifts.fromJson(result);
  }

  /// Use this method to get business account gifts.
  Future<OwnedGifts> getBusinessAccountGifts(GetBusinessAccountGifts params, {String? botToken}) async {
    final result = await _makeRequest('getBusinessAccountGifts', params.toJson(), overrideBotToken: botToken);
    return OwnedGifts.fromJson(result);
  }

  /// Use this method to get business account star balance.
  Future<StarAmount> getBusinessAccountStarBalance(GetBusinessAccountStarBalance params, {String? botToken}) async {
    final result = await _makeRequest('getBusinessAccountStarBalance', params.toJson(), overrideBotToken: botToken);
    return StarAmount.fromJson(result);
  }

  /// Use this method to get business connection.
  Future<BusinessConnection> getBusinessConnection(GetBusinessConnection params, {String? botToken}) async {
    final result = await _makeRequest('getBusinessConnection', params.toJson(), overrideBotToken: botToken);
    return BusinessConnection.fromJson(result);
  }

  /// Use this method to get chat.
  Future<ChatFullInfo> getChat(GetChat params, {String? botToken}) async {
    final result = await _makeRequest('getChat', params.toJson(), overrideBotToken: botToken);
    return ChatFullInfo.fromJson(result);
  }

  /// Use this method to get chat administrators.
  Future<List<ChatMember>> getChatAdministrators(GetChatAdministrators params, {String? botToken}) async {
    final result = await _makeRequest('getChatAdministrators', params.toJson(), overrideBotToken: botToken);
    final items = <ChatMember>[];
    for (final itemData in result as List) {
      items.add(ChatMember.fromJson(itemData as Map<String, dynamic>));
    }
    return items;
  }

  /// Use this method to get chat member.
  Future<ChatMember> getChatMember(GetChatMember params, {String? botToken}) async {
    final result = await _makeRequest('getChatMember', params.toJson(), overrideBotToken: botToken);
    return ChatMember.fromJson(result);
  }

  /// Use this method to get chat member count.
  Future<int> getChatMemberCount(GetChatMemberCount params, {String? botToken}) async {
    final result = await _makeRequest('getChatMemberCount', params.toJson(), overrideBotToken: botToken);
    return result as int;
  }

  /// Use this method to get chat menu button.
  Future<MenuButton> getChatMenuButton(GetChatMenuButton params, {String? botToken}) async {
    final result = await _makeRequest('getChatMenuButton', params.toJson(), overrideBotToken: botToken);
    return MenuButton.fromJson(result);
  }

  /// Use this method to get custom emoji stickers.
  Future<List<Sticker>> getCustomEmojiStickers(GetCustomEmojiStickers params, {String? botToken}) async {
    final result = await _makeRequest('getCustomEmojiStickers', params.toJson(), overrideBotToken: botToken);
    final items = <Sticker>[];
    for (final itemData in result as List) {
      items.add(Sticker.fromJson(itemData as Map<String, dynamic>));
    }
    return items;
  }

  /// Use this method to get file.
  Future<File> getFile(GetFile params, {String? botToken}) async {
    final result = await _makeRequest('getFile', params.toJson(), overrideBotToken: botToken);
    return File.fromJson(result);
  }

  /// Use this method to get forum topic icon stickers.
  Future<List<Sticker>> getForumTopicIconStickers(GetForumTopicIconStickers params, {String? botToken}) async {
    final result = await _makeRequest('getForumTopicIconStickers', params.toJson(), overrideBotToken: botToken);
    final items = <Sticker>[];
    for (final itemData in result as List) {
      items.add(Sticker.fromJson(itemData as Map<String, dynamic>));
    }
    return items;
  }

  /// Use this method to get game high scores.
  Future<List<GameHighScore>> getGameHighScores(GetGameHighScores params, {String? botToken}) async {
    final result = await _makeRequest('getGameHighScores', params.toJson(), overrideBotToken: botToken);
    final items = <GameHighScore>[];
    for (final itemData in result as List) {
      items.add(GameHighScore.fromJson(itemData as Map<String, dynamic>));
    }
    return items;
  }

  /// A simple method for testing your bot's authentication token.
  /// Returns basic information about the bot in form of a User object.
  Future<User> getMe(GetMe params, {String? botToken}) async {
    final result = await _makeRequest('getMe', params.toJson(), overrideBotToken: botToken);

    return User.fromJson(result);
  }

  /// Use this method to get my commands.
  Future<List<BotCommand>> getMyCommands(GetMyCommands params, {String? botToken}) async {
    final result = await _makeRequest('getMyCommands', params.toJson(), overrideBotToken: botToken);
    final items = <BotCommand>[];
    for (final itemData in result as List) {
      items.add(BotCommand.fromJson(itemData as Map<String, dynamic>));
    }
    return items;
  }

  /// Use this method to get my default administrator rights.
  Future<ChatAdministratorRights> getMyDefaultAdministratorRights(
    GetMyDefaultAdministratorRights params, {
    String? botToken,
  }) async {
    final result = await _makeRequest('getMyDefaultAdministratorRights', params.toJson(), overrideBotToken: botToken);
    return ChatAdministratorRights.fromJson(result);
  }

  /// Use this method to get my description.
  Future<BotDescription> getMyDescription(GetMyDescription params, {String? botToken}) async {
    final result = await _makeRequest('getMyDescription', params.toJson(), overrideBotToken: botToken);
    return BotDescription.fromJson(result);
  }

  /// Use this method to get my name.
  Future<BotName> getMyName(GetMyName params, {String? botToken}) async {
    final result = await _makeRequest('getMyName', params.toJson(), overrideBotToken: botToken);
    return BotName.fromJson(result);
  }

  /// Use this method to get my short description.
  Future<BotShortDescription> getMyShortDescription(GetMyShortDescription params, {String? botToken}) async {
    final result = await _makeRequest('getMyShortDescription', params.toJson(), overrideBotToken: botToken);
    return BotShortDescription.fromJson(result);
  }

  /// Use this method to get my star balance.
  Future<StarAmount> getMyStarBalance(GetMyStarBalance params, {String? botToken}) async {
    final result = await _makeRequest('getMyStarBalance', params.toJson(), overrideBotToken: botToken);
    return StarAmount.fromJson(result);
  }

  /// Use this method to get star transactions.
  Future<StarTransactions> getStarTransactions(GetStarTransactions params, {String? botToken}) async {
    final result = await _makeRequest('getStarTransactions', params.toJson(), overrideBotToken: botToken);
    return StarTransactions.fromJson(result);
  }

  /// Use this method to get sticker set.
  Future<StickerSet> getStickerSet(GetStickerSet params, {String? botToken}) async {
    final result = await _makeRequest('getStickerSet', params.toJson(), overrideBotToken: botToken);
    return StickerSet.fromJson(result);
  }

  /// Use this method to receive incoming updates using long polling.
  /// Returns an Array of Update objects.
  Future<List<Update>> getUpdates(GetUpdates params, {String? botToken}) async {
    final result = await _makeRequest('getUpdates', params.toJson(), overrideBotToken: botToken);

    final updates = <Update>[];
    for (final updateData in result as List) {
      updates.add(Update.fromJson(updateData as Map<String, dynamic>));
    }

    return updates;
  }

  /// Use this method to get user chat boosts.
  Future<UserChatBoosts> getUserChatBoosts(GetUserChatBoosts params, {String? botToken}) async {
    final result = await _makeRequest('getUserChatBoosts', params.toJson(), overrideBotToken: botToken);
    return UserChatBoosts.fromJson(result);
  }

  /// Use this method to get user profile photos.
  Future<UserProfilePhotos> getUserProfilePhotos(GetUserProfilePhotos params, {String? botToken}) async {
    final result = await _makeRequest('getUserProfilePhotos', params.toJson(), overrideBotToken: botToken);
    return UserProfilePhotos.fromJson(result);
  }

  /// Use this method to get webhook info.
  Future<WebhookInfo> getWebhookInfo(GetWebhookInfo params, {String? botToken}) async {
    final result = await _makeRequest('getWebhookInfo', params.toJson(), overrideBotToken: botToken);
    return WebhookInfo.fromJson(result);
  }

  /// Use this method to gift premium subscription.
  Future<bool> giftPremiumSubscription(GiftPremiumSubscription params, {String? botToken}) async {
    final result = await _makeRequest('giftPremiumSubscription', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to hide general forum topic.
  Future<bool> hideGeneralForumTopic(HideGeneralForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('hideGeneralForumTopic', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to leave chat.
  Future<bool> leaveChat(LeaveChat params, {String? botToken}) async {
    final result = await _makeRequest('leaveChat', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to log out.
  Future<bool> logOut(LogOut params, {String? botToken}) async {
    final result = await _makeRequest('logOut', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to pin chat message.
  Future<bool> pinChatMessage(PinChatMessage params, {String? botToken}) async {
    final result = await _makeRequest('pinChatMessage', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to post story.
  Future<Story> postStory(PostStory params, {String? botToken}) async {
    final result = await _makeRequest('postStory', params.toJson(), overrideBotToken: botToken);
    return Story.fromJson(result);
  }

  /// Use this method to promote chat member.
  Future<bool> promoteChatMember(PromoteChatMember params, {String? botToken}) async {
    final result = await _makeRequest('promoteChatMember', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to read business message.
  Future<bool> readBusinessMessage(ReadBusinessMessage params, {String? botToken}) async {
    final result = await _makeRequest('readBusinessMessage', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to refund star payment.
  Future<bool> refundStarPayment(RefundStarPayment params, {String? botToken}) async {
    final result = await _makeRequest('refundStarPayment', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to remove business account profile photo.
  Future<bool> removeBusinessAccountProfilePhoto(RemoveBusinessAccountProfilePhoto params, {String? botToken}) async {
    final result = await _makeRequest('removeBusinessAccountProfilePhoto', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to remove chat verification.
  Future<bool> removeChatVerification(RemoveChatVerification params, {String? botToken}) async {
    final result = await _makeRequest('removeChatVerification', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to remove user verification.
  Future<bool> removeUserVerification(RemoveUserVerification params, {String? botToken}) async {
    final result = await _makeRequest('removeUserVerification', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to reopen forum topic.
  Future<bool> reopenForumTopic(ReopenForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('reopenForumTopic', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to reopen general forum topic.
  Future<bool> reopenGeneralForumTopic(ReopenGeneralForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('reopenGeneralForumTopic', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to replace sticker in set.
  Future<bool> replaceStickerInSet(ReplaceStickerInSet params, {String? botToken}) async {
    final result = await _makeRequest('replaceStickerInSet', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to restrict chat member.
  Future<bool> restrictChatMember(RestrictChatMember params, {String? botToken}) async {
    final result = await _makeRequest('restrictChatMember', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to revoke chat invite link.
  Future<ChatInviteLink> revokeChatInviteLink(RevokeChatInviteLink params, {String? botToken}) async {
    final result = await _makeRequest('revokeChatInviteLink', params.toJson(), overrideBotToken: botToken);
    return ChatInviteLink.fromJson(result);
  }

  /// Use this method to save prepared inline message.
  Future<bool> savePreparedInlineMessage(SavePreparedInlineMessage params, {String? botToken}) async {
    final result = await _makeRequest('savePreparedInlineMessage', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to send animation.
  Future<Message> sendAnimation(SendAnimation params, {String? botToken}) async {
    final result = await _makeRequest('sendAnimation', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send audio.
  Future<Message> sendAudio(SendAudio params, {String? botToken}) async {
    final result = await _makeRequest('sendAudio', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send chat action.
  Future<bool> sendChatAction(SendChatAction params, {String? botToken}) async {
    final result = await _makeRequest('sendChatAction', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to send checklist.
  Future<Message> sendChecklist(SendChecklist params, {String? botToken}) async {
    final result = await _makeRequest('sendChecklist', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send contact.
  Future<Message> sendContact(SendContact params, {String? botToken}) async {
    final result = await _makeRequest('sendContact', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send dice.
  Future<Message> sendDice(SendDice params, {String? botToken}) async {
    final result = await _makeRequest('sendDice', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send document.
  Future<Message> sendDocument(SendDocument params, {String? botToken}) async {
    final result = await _makeRequest('sendDocument', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send game.
  Future<Message> sendGame(SendGame params, {String? botToken}) async {
    final result = await _makeRequest('sendGame', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send gift.
  Future<Message> sendGift(SendGift params, {String? botToken}) async {
    final result = await _makeRequest('sendGift', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send invoice.
  Future<Message> sendInvoice(SendInvoice params, {String? botToken}) async {
    final result = await _makeRequest('sendInvoice', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send location.
  Future<Message> sendLocation(SendLocation params, {String? botToken}) async {
    final result = await _makeRequest('sendLocation', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send media group.
  Future<List<Message>> sendMediaGroup(SendMediaGroup params, {String? botToken}) async {
    final result = await _makeRequest('sendMediaGroup', params.toJson(), overrideBotToken: botToken);
    final items = <Message>[];
    for (final itemData in result as List) {
      items.add(Message.fromJson(itemData as Map<String, dynamic>));
    }
    return items;
  }

  /// Use this method to send text messages.
  /// On success, the sent Message is returned.
  Future<Message> sendMessage(SendMessage params, {String? botToken}) async {
    final result = await _makeRequest('sendMessage', params.toJson(), overrideBotToken: botToken);

    return Message.fromJson(result);
  }

  /// Use this method to send paid media.
  Future<Message> sendPaidMedia(SendPaidMedia params, {String? botToken}) async {
    final result = await _makeRequest('sendPaidMedia', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send photo.
  Future<Message> sendPhoto(SendPhoto params, {String? botToken}) async {
    final result = await _makeRequest('sendPhoto', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send poll.
  Future<Message> sendPoll(SendPoll params, {String? botToken}) async {
    final result = await _makeRequest('sendPoll', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send sticker.
  Future<Message> sendSticker(SendSticker params, {String? botToken}) async {
    final result = await _makeRequest('sendSticker', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send venue.
  Future<Message> sendVenue(SendVenue params, {String? botToken}) async {
    final result = await _makeRequest('sendVenue', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send video.
  Future<Message> sendVideo(SendVideo params, {String? botToken}) async {
    final result = await _makeRequest('sendVideo', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send video note.
  Future<Message> sendVideoNote(SendVideoNote params, {String? botToken}) async {
    final result = await _makeRequest('sendVideoNote', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to send voice.
  Future<Message> sendVoice(SendVoice params, {String? botToken}) async {
    final result = await _makeRequest('sendVoice', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to set business account bio.
  Future<bool> setBusinessAccountBio(SetBusinessAccountBio params, {String? botToken}) async {
    final result = await _makeRequest('setBusinessAccountBio', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set business account gift settings.
  Future<bool> setBusinessAccountGiftSettings(SetBusinessAccountGiftSettings params, {String? botToken}) async {
    final result = await _makeRequest('setBusinessAccountGiftSettings', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set business account name.
  Future<bool> setBusinessAccountName(SetBusinessAccountName params, {String? botToken}) async {
    final result = await _makeRequest('setBusinessAccountName', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set business account profile photo.
  Future<bool> setBusinessAccountProfilePhoto(SetBusinessAccountProfilePhoto params, {String? botToken}) async {
    final result = await _makeRequest('setBusinessAccountProfilePhoto', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set business account username.
  Future<bool> setBusinessAccountUsername(SetBusinessAccountUsername params, {String? botToken}) async {
    final result = await _makeRequest('setBusinessAccountUsername', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set chat administrator custom title.
  Future<bool> setChatAdministratorCustomTitle(SetChatAdministratorCustomTitle params, {String? botToken}) async {
    final result = await _makeRequest('setChatAdministratorCustomTitle', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set chat description.
  Future<bool> setChatDescription(SetChatDescription params, {String? botToken}) async {
    final result = await _makeRequest('setChatDescription', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set chat menu button.
  Future<bool> setChatMenuButton(SetChatMenuButton params, {String? botToken}) async {
    final result = await _makeRequest('setChatMenuButton', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set chat permissions.
  Future<bool> setChatPermissions(SetChatPermissions params, {String? botToken}) async {
    final result = await _makeRequest('setChatPermissions', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set chat photo.
  Future<bool> setChatPhoto(SetChatPhoto params, {String? botToken}) async {
    final result = await _makeRequest('setChatPhoto', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set chat sticker set.
  Future<bool> setChatStickerSet(SetChatStickerSet params, {String? botToken}) async {
    final result = await _makeRequest('setChatStickerSet', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set chat title.
  Future<bool> setChatTitle(SetChatTitle params, {String? botToken}) async {
    final result = await _makeRequest('setChatTitle', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set custom emoji sticker set thumbnail.
  Future<bool> setCustomEmojiStickerSetThumbnail(SetCustomEmojiStickerSetThumbnail params, {String? botToken}) async {
    final result = await _makeRequest('setCustomEmojiStickerSetThumbnail', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set game score.
  Future<Message> setGameScore(SetGameScore params, {String? botToken}) async {
    final result = await _makeRequest('setGameScore', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to set message reaction.
  Future<bool> setMessageReaction(SetMessageReaction params, {String? botToken}) async {
    final result = await _makeRequest('setMessageReaction', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set my commands.
  Future<bool> setMyCommands(SetMyCommands params, {String? botToken}) async {
    final result = await _makeRequest('setMyCommands', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set my default administrator rights.
  Future<bool> setMyDefaultAdministratorRights(SetMyDefaultAdministratorRights params, {String? botToken}) async {
    final result = await _makeRequest('setMyDefaultAdministratorRights', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set my description.
  Future<bool> setMyDescription(SetMyDescription params, {String? botToken}) async {
    final result = await _makeRequest('setMyDescription', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set my name.
  Future<bool> setMyName(SetMyName params, {String? botToken}) async {
    final result = await _makeRequest('setMyName', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set my short description.
  Future<bool> setMyShortDescription(SetMyShortDescription params, {String? botToken}) async {
    final result = await _makeRequest('setMyShortDescription', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set passport data errors.
  Future<bool> setPassportDataErrors(SetPassportDataErrors params, {String? botToken}) async {
    final result = await _makeRequest('setPassportDataErrors', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set sticker emoji list.
  Future<bool> setStickerEmojiList(SetStickerEmojiList params, {String? botToken}) async {
    final result = await _makeRequest('setStickerEmojiList', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set sticker keywords.
  Future<bool> setStickerKeywords(SetStickerKeywords params, {String? botToken}) async {
    final result = await _makeRequest('setStickerKeywords', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set sticker mask position.
  Future<bool> setStickerMaskPosition(SetStickerMaskPosition params, {String? botToken}) async {
    final result = await _makeRequest('setStickerMaskPosition', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set sticker position in set.
  Future<bool> setStickerPositionInSet(SetStickerPositionInSet params, {String? botToken}) async {
    final result = await _makeRequest('setStickerPositionInSet', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set sticker set thumbnail.
  Future<bool> setStickerSetThumbnail(SetStickerSetThumbnail params, {String? botToken}) async {
    final result = await _makeRequest('setStickerSetThumbnail', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set sticker set title.
  Future<bool> setStickerSetTitle(SetStickerSetTitle params, {String? botToken}) async {
    final result = await _makeRequest('setStickerSetTitle', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set user emoji status.
  Future<bool> setUserEmojiStatus(SetUserEmojiStatus params, {String? botToken}) async {
    final result = await _makeRequest('setUserEmojiStatus', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to set webhook.
  Future<bool> setWebhook(SetWebhook params, {String? botToken}) async {
    final result = await _makeRequest('setWebhook', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to stop message live location.
  Future<Message> stopMessageLiveLocation(StopMessageLiveLocation params, {String? botToken}) async {
    final result = await _makeRequest('stopMessageLiveLocation', params.toJson(), overrideBotToken: botToken);
    return Message.fromJson(result);
  }

  /// Use this method to stop poll.
  Future<Poll> stopPoll(StopPoll params, {String? botToken}) async {
    final result = await _makeRequest('stopPoll', params.toJson(), overrideBotToken: botToken);
    return Poll.fromJson(result);
  }

  /// Use this method to transfer business account stars.
  Future<bool> transferBusinessAccountStars(TransferBusinessAccountStars params, {String? botToken}) async {
    final result = await _makeRequest('transferBusinessAccountStars', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to transfer gift.
  Future<bool> transferGift(TransferGift params, {String? botToken}) async {
    final result = await _makeRequest('transferGift', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to unban chat member.
  Future<bool> unbanChatMember(UnbanChatMember params, {String? botToken}) async {
    final result = await _makeRequest('unbanChatMember', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to unban chat sender chat.
  Future<bool> unbanChatSenderChat(UnbanChatSenderChat params, {String? botToken}) async {
    final result = await _makeRequest('unbanChatSenderChat', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to unhide general forum topic.
  Future<bool> unhideGeneralForumTopic(UnhideGeneralForumTopic params, {String? botToken}) async {
    final result = await _makeRequest('unhideGeneralForumTopic', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to unpin all chat messages.
  Future<bool> unpinAllChatMessages(UnpinAllChatMessages params, {String? botToken}) async {
    final result = await _makeRequest('unpinAllChatMessages', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to unpin all forum topic messages.
  Future<bool> unpinAllForumTopicMessages(UnpinAllForumTopicMessages params, {String? botToken}) async {
    final result = await _makeRequest('unpinAllForumTopicMessages', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to unpin all general forum topic messages.
  Future<bool> unpinAllGeneralForumTopicMessages(UnpinAllGeneralForumTopicMessages params, {String? botToken}) async {
    final result = await _makeRequest('unpinAllGeneralForumTopicMessages', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to unpin chat message.
  Future<bool> unpinChatMessage(UnpinChatMessage params, {String? botToken}) async {
    final result = await _makeRequest('unpinChatMessage', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to upgrade gift.
  Future<bool> upgradeGift(UpgradeGift params, {String? botToken}) async {
    final result = await _makeRequest('upgradeGift', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to upload sticker file.
  Future<File> uploadStickerFile(UploadStickerFile params, {String? botToken}) async {
    final result = await _makeRequest('uploadStickerFile', params.toJson(), overrideBotToken: botToken);
    return File.fromJson(result);
  }

  /// Use this method to verify chat.
  Future<bool> verifyChat(VerifyChat params, {String? botToken}) async {
    final result = await _makeRequest('verifyChat', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Use this method to verify user.
  Future<bool> verifyUser(VerifyUser params, {String? botToken}) async {
    final result = await _makeRequest('verifyUser', params.toJson(), overrideBotToken: botToken);
    return result as bool;
  }

  /// Creates a webhook listener for receiving Telegram updates.
  /// This method sets up an HTTP server to listen for webhook calls from Telegram.
  ///
  /// [port] - The port to listen on (default: 8080)
  /// [path] - The webhook path (default: '/webhook')
  /// [onUpdate] - Callback function called when an update is received
  /// [onError] - Optional error handler
  ///
  /// Returns a [WebhookListener] instance that can be used to start/stop the listener.
  WebhookListener createWebhookListener({
    int port = 8080,
    String path = '/webhook',
    required void Function(Update update) onUpdate,
    void Function(Object error)? onError,
  }) {
    return WebhookListener(port: port, path: path, onUpdate: onUpdate, onError: onError);
  }
}

/// Exception thrown when Telegram API calls fail
class TelegramException implements Exception {
  final String message;

  TelegramException(this.message);

  @override
  String toString() => 'TelegramException: $message';
}

/// Webhook listener for receiving Telegram updates via HTTP webhook.
///
/// This class provides a simple HTTP server that listens for webhook calls
/// from Telegram and processes incoming updates.
class WebhookListener {
  final int port;
  final String path;
  final void Function(Update update) onUpdate;
  final void Function(Object error)? onError;

  HttpServer? _server;
  bool _isRunning = false;

  /// Creates a new webhook listener.
  WebhookListener({required this.port, required this.path, required this.onUpdate, this.onError});

  /// Starts the webhook listener.
  ///
  /// Returns a Future that completes when the server is started.
  /// Throws an exception if the server fails to start.
  Future<void> start() async {
    if (_isRunning) {
      throw TelegramException('Webhook listener is already running');
    }

    try {
      _server = await HttpServer.bind(InternetAddress.anyIPv4, port);
      _isRunning = true;

      print('Webhook listener started on port $port, path: $path');

      _server!.listen((HttpRequest request) async {
        try {
          await _handleRequest(request);
        } catch (e) {
          onError?.call(e);
        }
      });
    } catch (e) {
      throw TelegramException('Failed to start webhook listener: $e');
    }
  }

  /// Stops the webhook listener.
  ///
  /// Returns a Future that completes when the server is stopped.
  Future<void> stop() async {
    if (!_isRunning) {
      return;
    }

    try {
      await _server?.close();
      _server = null;
      _isRunning = false;
      print('Webhook listener stopped');
    } catch (e) {
      throw TelegramException('Failed to stop webhook listener: $e');
    }
  }

  /// Whether the webhook listener is currently running.
  bool get isRunning => _isRunning;

  /// The URL where the webhook is listening.
  String get webhookUrl => 'http://0.0.0.0:$port$path';

  /// Handles incoming HTTP requests.
  Future<void> _handleRequest(HttpRequest request) async {
    // Only handle POST requests to the configured path
    if (request.method != 'POST' || request.uri.path != path) {
      request.response.statusCode = 404;
      request.response.write('Not Found');
      await request.response.close();
      return;
    }

    try {
      // Read the request body
      final body = await utf8.decoder.bind(request).join();

      // Parse the JSON
      final jsonData = jsonDecode(body) as Map<String, dynamic>;

      // Create Update object from JSON
      final update = Update.fromJson(jsonData);

      // Call the update handler
      onUpdate(update);

      // Send success response
      request.response.statusCode = 200;
      request.response.write('OK');
      await request.response.close();
    } catch (e) {
      onError?.call(e);

      // Send error response
      request.response.statusCode = 500;
      request.response.write('Internal Server Error');
      await request.response.close();
    }
  }
}
