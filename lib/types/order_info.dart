part of '../telegram_api.dart';

/// This object represents information about an order.
@JsonSerializable()
class OrderInfo {
  /// Optional. User name
  final String? name;

  /// Optional. User's phone number
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;

  /// Optional. User email
  final String? email;

  /// Optional. User shipping address
  @JsonKey(name: 'shipping_address')
  final ShippingAddress? shippingAddress;

  /// Constructs a [OrderInfo] instance.
  const OrderInfo({this.name, this.phoneNumber, this.email, this.shippingAddress});

  /// Creates a [OrderInfo] instance from a JSON map.
  factory OrderInfo.fromJson(Map<String, dynamic> json) => _$OrderInfoFromJson(json);

  /// Converts a [OrderInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$OrderInfoToJson(this);
}
