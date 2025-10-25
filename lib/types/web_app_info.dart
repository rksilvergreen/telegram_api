part of '../telegram_api.dart';

/// Describes a Web App.
@JsonSerializable()
class WebAppInfo {
  /// An HTTPS URL of a Web App to be opened with additional data as specified in Initializing Web Apps
  final String url;

  /// Constructs a [WebAppInfo] instance.
  const WebAppInfo({required this.url});

  /// Creates a [WebAppInfo] instance from a JSON map.
  factory WebAppInfo.fromJson(Map<String, dynamic> json) => _$WebAppInfoFromJson(json);

  /// Converts a [WebAppInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$WebAppInfoToJson(this);
}
