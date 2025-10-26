part of '../telegram_api.dart';

/// This object contains information about an incoming shipping query.
@JsonSerializable()
class ShippingQuery {
  /// Unique query identifier
  final String id;

  /// User who sent the query
  final User from;

  /// Bot-specified invoice payload
  @JsonKey(name: 'invoice_payload')
  final String invoicePayload;

  /// User specified shipping address
  @JsonKey(name: 'shipping_address')
  final ShippingAddress shippingAddress;

  /// Constructs a [ShippingQuery] instance.
  const ShippingQuery({
    required this.id,
    required this.from,
    required this.invoicePayload,
    required this.shippingAddress,
  });

  /// Creates a [ShippingQuery] instance from a JSON map.
  factory ShippingQuery.fromJson(Map<String, dynamic> json) => _$ShippingQueryFromJson(json);

  /// Converts a [ShippingQuery] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ShippingQueryToJson(this);
}
