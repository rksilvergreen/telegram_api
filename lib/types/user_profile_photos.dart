part of '../telegram_api.dart';

/// This object represent a user's profile pictures.
@JsonSerializable()
class UserProfilePhotos {
  /// Total number of profile pictures the target user has
  @JsonKey(name: 'total_count')
  final int totalCount;

  /// Requested profile pictures (in up to 4 sizes each)
  final List<Map<String, dynamic>> photos;

  /// Constructs a [UserProfilePhotos] instance.
  const UserProfilePhotos({required this.totalCount, required this.photos});

  /// Creates a [UserProfilePhotos] instance from a JSON map.
  factory UserProfilePhotos.fromJson(Map<String, dynamic> json) => _$UserProfilePhotosFromJson(json);

  /// Converts a [UserProfilePhotos] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UserProfilePhotosToJson(this);
}
