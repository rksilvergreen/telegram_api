part of '../telegram_api.dart';

/// Describes why a request was unsuccessful.
@JsonSerializable()
class ResponseParameters {
  /// Optional. The group has been migrated to a supergroup with the specified identifier. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a signed 64-bit integer or double-precision float type are safe for storing this identifier.
  @JsonKey(name: 'migrate_to_chat_id')
  final int? migrateToChatId;

  /// Optional. In case of exceeding flood control, the number of seconds left to wait before the request can be repeated
  @JsonKey(name: 'retry_after')
  final int? retryAfter;

  /// Constructs a [ResponseParameters] instance.
  const ResponseParameters({this.migrateToChatId, this.retryAfter});

  /// Creates a [ResponseParameters] instance from a JSON map.
  factory ResponseParameters.fromJson(Map<String, dynamic> json) => _$ResponseParametersFromJson(json);

  /// Converts a [ResponseParameters] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ResponseParametersToJson(this);
}
