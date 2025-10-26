part of '../telegram_api.dart';

/// Describes a Telegram Star transaction. Note that if the buyer initiates a chargeback with the payment provider from whom they acquired Stars (e.g., Apple, Google) following this transaction, the refunded Stars will be deducted from the bot's balance. This is outside of Telegram's control.
@JsonSerializable()
class StarTransaction {
  /// Unique identifier of the transaction. Coincides with the identifier of the original transaction for refund transactions. Coincides with SuccessfulPayment.telegram_payment_charge_id for successful incoming payments from users.
  final String id;

  /// Integer amount of Telegram Stars transferred by the transaction
  final int amount;

  /// Optional. The number of 1/1000000000 shares of Telegram Stars transferred by the transaction; from 0 to 999999999
  @JsonKey(name: 'nanostar_amount')
  final int? nanostarAmount;

  /// Date the transaction was created in Unix time
  final int date;

  /// Optional. Source of an incoming transaction (e.g., a user purchasing goods or services, Fragment refunding a failed withdrawal). Only for incoming transactions
  final TransactionPartner? source;

  /// Optional. Receiver of an outgoing transaction (e.g., a user for a purchase refund, Fragment for a withdrawal). Only for outgoing transactions
  final TransactionPartner? receiver;

  /// Constructs a [StarTransaction] instance.
  const StarTransaction({
    required this.id,
    required this.amount,
    required this.date,
    this.nanostarAmount,
    this.source,
    this.receiver,
  });

  /// Creates a [StarTransaction] instance from a JSON map.
  factory StarTransaction.fromJson(Map<String, dynamic> json) => _$StarTransactionFromJson(json);

  /// Converts a [StarTransaction] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StarTransactionToJson(this);
}
