part of '../telegram_api.dart';

/// Describes a transaction with a user.
@JsonSerializable()
class TransactionPartnerUser extends TransactionPartner {
  /// Type of the transaction partner, always "user"
  final String type;

  /// Type of the transaction, currently one of "invoice_payment" for payments via invoices, "paid_media_payment" for payments for paid media, "gift_purchase" for gifts sent by the bot, "premium_purchase" for Telegram Premium subscriptions gifted by the bot, "business_account_transfer" for direct transfers from managed business accounts
  @JsonKey(name: 'transaction_type')
  final String transactionType;

  /// Information about the user
  final User user;

  /// Optional. Information about the affiliate that received a commission via this transaction. Can be available only for "invoice_payment" and "paid_media_payment" transactions.
  final AffiliateInfo? affiliate;

  /// Optional. Bot-specified invoice payload. Can be available only for "invoice_payment" transactions.
  @JsonKey(name: 'invoice_payload')
  final String? invoicePayload;

  /// Optional. The duration of the paid subscription. Can be available only for "invoice_payment" transactions.
  @JsonKey(name: 'subscription_period')
  final int? subscriptionPeriod;

  /// Optional. Information about the paid media bought by the user; for "paid_media_payment" transactions only
  @JsonKey(name: 'paid_media')
  final List<PaidMedia>? paidMedia;

  /// Optional. Bot-specified paid media payload. Can be available only for "paid_media_payment" transactions.
  @JsonKey(name: 'paid_media_payload')
  final String? paidMediaPayload;

  /// Optional. The gift sent to the user by the bot; for "gift_purchase" transactions only
  final Gift? gift;

  /// Optional. Number of months the gifted Telegram Premium subscription will be active for; for "premium_purchase" transactions only
  @JsonKey(name: 'premium_subscription_duration')
  final int? premiumSubscriptionDuration;

  /// Constructs a [TransactionPartnerUser] instance.
  const TransactionPartnerUser({
    
    required this.transactionType,
    required this.user,
    this.affiliate,
    this.invoicePayload,
    this.subscriptionPeriod,
    this.paidMedia,
    this.paidMediaPayload,
    this.gift,
    this.premiumSubscriptionDuration,
  }) : type = 'user';

  /// Creates a [TransactionPartnerUser] instance from a JSON map.
  factory TransactionPartnerUser.fromJson(Map<String, dynamic> json) => _$TransactionPartnerUserFromJson(json);

  /// Converts a [TransactionPartnerUser] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$TransactionPartnerUserToJson(this);
}
