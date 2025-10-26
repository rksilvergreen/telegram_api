part of '../telegram_api.dart';

/// Describes a transaction with payment for paid broadcasting.
@JsonSerializable()
class TransactionPartnerTelegramApi extends TransactionPartner {
  /// Type of the transaction partner, always "telegram_api"
  final String type;

  /// The number of successful requests that exceeded regular limits and were therefore billed
  @JsonKey(name: 'request_count')
  final int requestCount;

  /// Constructs a [TransactionPartnerTelegramApi] instance.
  const TransactionPartnerTelegramApi({ required this.requestCount}) : type = 'telegram_api';

  /// Creates a [TransactionPartnerTelegramApi] instance from a JSON map.
  factory TransactionPartnerTelegramApi.fromJson(Map<String, dynamic> json) =>
      _$TransactionPartnerTelegramApiFromJson(json);

  /// Converts a [TransactionPartnerTelegramApi] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$TransactionPartnerTelegramApiToJson(this);
}
