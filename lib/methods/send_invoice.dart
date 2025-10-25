part of '../telegram_api.dart';

/// Use this method to send invoices. On success, the sent Message is returned.
@JsonSerializable()
class SendInvoice {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Identifier of the direct messages topic to which the message will be sent; required if the message is sent to a direct messages chat
  @JsonKey(name: 'direct_messages_topic_id')
  final int? directMessagesTopicId;

  /// Product name, 1-32 characters
  final String title;

  /// Product description, 1-255 characters
  final String description;

  /// Bot-defined invoice payload, 1-128 bytes. This will not be displayed to the user, use it for your internal processes.
  final String payload;

  /// Payment provider token, obtained via @BotFather. Pass an empty string for payments in Telegram Stars.
  @JsonKey(name: 'provider_token')
  final String? providerToken;

  /// Three-letter ISO 4217 currency code, see more on currencies. Pass "XTR" for payments in Telegram Stars.
  final String currency;

  /// Price breakdown, a JSON-serialized list of components (e.g. product price, tax, discount, delivery cost, delivery tax, bonus, etc.). Must contain exactly one item for payments in Telegram Stars.
  final List<LabeledPrice> prices;

  /// The maximum accepted amount for tips in the smallest units of the currency (integer, not float/double). For example, for a maximum tip of US$ 1.45 pass max_tip_amount = 145. See the exp parameter in currencies.json, it shows the number of digits past the decimal point for each currency (2 for the majority of currencies). Defaults to 0. Not supported for payments in Telegram Stars.
  @JsonKey(name: 'max_tip_amount')
  final int? maxTipAmount;

  /// A JSON-serialized array of suggested amounts of tips in the smallest units of the currency (integer, not float/double). At most 4 suggested tip amounts can be specified. The suggested tip amounts must be positive, passed in a strictly increased order and must not exceed max_tip_amount.
  @JsonKey(name: 'suggested_tip_amounts')
  final List<int>? suggestedTipAmounts;

  /// Unique deep-linking parameter. If left empty, forwarded copies of the sent message will have a Pay button, allowing multiple users to pay directly from the forwarded message, using the same invoice. If non-empty, forwarded copies of the sent message will have a URL button with a deep link to the bot (instead of a Pay button), with the value used as the start parameter
  @JsonKey(name: 'start_parameter')
  final String? startParameter;

  /// JSON-serialized data about the invoice, which will be shared with the payment provider. A detailed description of required fields should be provided by the payment provider.
  @JsonKey(name: 'provider_data')
  final String? providerData;

  /// URL of the product photo for the invoice. Can be a photo of the goods or a marketing image for a service. People like it better when they see what they are paying for.
  @JsonKey(name: 'photo_url')
  final String? photoUrl;

  /// Photo size in bytes
  @JsonKey(name: 'photo_size')
  final int? photoSize;

  /// Photo width
  @JsonKey(name: 'photo_width')
  final int? photoWidth;

  /// Photo height
  @JsonKey(name: 'photo_height')
  final int? photoHeight;

  /// Pass True if you require the user's full name to complete the order. Ignored for payments in Telegram Stars.
  @JsonKey(name: 'need_name')
  final bool? needName;

  /// Pass True if you require the user's phone number to complete the order. Ignored for payments in Telegram Stars.
  @JsonKey(name: 'need_phone_number')
  final bool? needPhoneNumber;

  /// Pass True if you require the user's email address to complete the order. Ignored for payments in Telegram Stars.
  @JsonKey(name: 'need_email')
  final bool? needEmail;

  /// Pass True if you require the user's shipping address to complete the order. Ignored for payments in Telegram Stars.
  @JsonKey(name: 'need_shipping_address')
  final bool? needShippingAddress;

  /// Pass True if the user's phone number should be sent to the provider. Ignored for payments in Telegram Stars.
  @JsonKey(name: 'send_phone_number_to_provider')
  final bool? sendPhoneNumberToProvider;

  /// Pass True if the user's email address should be sent to the provider. Ignored for payments in Telegram Stars.
  @JsonKey(name: 'send_email_to_provider')
  final bool? sendEmailToProvider;

  /// Pass True if the final price depends on the shipping method. Ignored for payments in Telegram Stars.
  @JsonKey(name: 'is_flexible')
  final bool? isFlexible;

  /// Sends the message silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the sent message from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Pass True to allow up to 1000 messages per second, ignoring broadcasting limits for a fee of 0.1 Telegram Stars per message. The relevant Stars will be withdrawn from the bot's balance
  @JsonKey(name: 'allow_paid_broadcast')
  final bool? allowPaidBroadcast;

  /// Unique identifier of the message effect to be added to the message; for private chats only
  @JsonKey(name: 'message_effect_id')
  final String? messageEffectId;

  /// A JSON-serialized object containing the parameters of the suggested post to send; for direct messages chats only. If the message is sent as a reply to another suggested post, then that suggested post is automatically declined.
  @JsonKey(name: 'suggested_post_parameters')
  final SuggestedPostParameters? suggestedPostParameters;

  /// Description of the message to reply to
  @JsonKey(name: 'reply_parameters')
  final Map<String, dynamic>? replyParameters;

  /// A JSON-serialized object for an inline keyboard. If empty, one 'Pay total price' button will be shown. If not empty, the first button must be a Pay button.
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [SendInvoice] instance.
  const SendInvoice({
    required this.chatId,
    required this.title,
    required this.description,
    required this.payload,
    required this.currency,
    required this.prices,
    this.messageThreadId,
    this.directMessagesTopicId,
    this.providerToken,
    this.maxTipAmount,
    this.suggestedTipAmounts,
    this.startParameter,
    this.providerData,
    this.photoUrl,
    this.photoSize,
    this.photoWidth,
    this.photoHeight,
    this.needName,
    this.needPhoneNumber,
    this.needEmail,
    this.needShippingAddress,
    this.sendPhoneNumberToProvider,
    this.sendEmailToProvider,
    this.isFlexible,
    this.disableNotification,
    this.protectContent,
    this.allowPaidBroadcast,
    this.messageEffectId,
    this.suggestedPostParameters,
    this.replyParameters,
    this.replyMarkup,
  });

  /// Creates a [SendInvoice] instance from a JSON map.
  factory SendInvoice.fromJson(Map<String, dynamic> json) => _$SendInvoiceFromJson(json);

  /// Converts a [SendInvoice] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendInvoiceToJson(this);
}
