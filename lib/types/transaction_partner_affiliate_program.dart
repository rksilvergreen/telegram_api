part of '../telegram_api.dart';

/// Describes the affiliate program that issued the affiliate commission received via this transaction.
@JsonSerializable()
class TransactionPartnerAffiliateProgram extends TransactionPartner {
  /// Type of the transaction partner, always "affiliate_program"
  final String type;

  /// Optional. Information about the bot that sponsored the affiliate program
  @JsonKey(name: 'sponsor_user')
  final User? sponsorUser;

  /// The number of Telegram Stars received by the bot for each 1000 Telegram Stars received by the affiliate program sponsor from referred users
  @JsonKey(name: 'commission_per_mille')
  final int commissionPerMille;

  /// Constructs a [TransactionPartnerAffiliateProgram] instance.
  const TransactionPartnerAffiliateProgram({ required this.commissionPerMille, this.sponsorUser}) : type = 'affiliate_program';

  /// Creates a [TransactionPartnerAffiliateProgram] instance from a JSON map.
  factory TransactionPartnerAffiliateProgram.fromJson(Map<String, dynamic> json) =>
      _$TransactionPartnerAffiliateProgramFromJson(json);

  /// Converts a [TransactionPartnerAffiliateProgram] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$TransactionPartnerAffiliateProgramToJson(this);
}
