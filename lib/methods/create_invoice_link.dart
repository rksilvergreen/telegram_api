part of '../telegram_api.dart';

/// Use this method to create a link for an invoice. Returns the created invoice link as String on success.
@JsonSerializable()
class CreateInvoiceLink {
  /// Unique identifier of the business connection on behalf of which the link will be created. For payments in Telegram Stars only.
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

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

  /// The number of seconds the subscription will be active for before the next payment. The currency must be set to "XTR" (Telegram Stars) if the parameter is used. Currently, it must always be 2592000 (30 days) if specified. Any number of subscriptions can be active for a given bot at the same time, including multiple concurrent subscriptions from the same user. Subscription price must no exceed 10000 Telegram Stars.
  @JsonKey(name: 'subscription_period')
  final int? subscriptionPeriod;

  /// The maximum accepted amount for tips in the smallest units of the currency (integer, not float/double). For example, for a maximum tip of US$ 1.45 pass max_tip_amount = 145. See the exp parameter in currencies.json, it shows the number of digits past the decimal point for each currency (2 for the majority of currencies). Defaults to 0. Not supported for payments in Telegram Stars.
  @JsonKey(name: 'max_tip_amount')
  final int? maxTipAmount;

  /// A JSON-serialized array of suggested amounts of tips in the smallest units of the currency (integer, not float/double). At most 4 suggested tip amounts can be specified. The suggested tip amounts must be positive, passed in a strictly increased order and must not exceed max_tip_amount.
  @JsonKey(name: 'suggested_tip_amounts')
  final List<int>? suggestedTipAmounts;

  /// JSON-serialized data about the invoice, which will be shared with the payment provider. A detailed description of required fields should be provided by the payment provider.
  @JsonKey(name: 'provider_data')
  final String? providerData;

  /// URL of the product photo for the invoice. Can be a photo of the goods or a marketing image for a service.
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

  /// Constructs a [CreateInvoiceLink] instance.
  const CreateInvoiceLink({
    required this.title,
    required this.description,
    required this.payload,
    required this.currency,
    required this.prices,
    this.businessConnectionId,
    this.providerToken,
    this.subscriptionPeriod,
    this.maxTipAmount,
    this.suggestedTipAmounts,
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
  });

  /// Creates a [CreateInvoiceLink] instance from a JSON map.
  factory CreateInvoiceLink.fromJson(Map<String, dynamic> json) => _$CreateInvoiceLinkFromJson(json);

  /// Converts a [CreateInvoiceLink] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CreateInvoiceLinkToJson(this);
}
