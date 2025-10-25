part of '../telegram_api.dart';

/// Use this method to get a list of profile pictures for a user. Returns a UserProfilePhotos object.
@JsonSerializable()
class GetUserProfilePhotos {
  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Sequential number of the first photo to be returned. By default, all photos are returned.
  final int? offset;

  /// Limits the number of photos to be retrieved. Values between 1-100 are accepted. Defaults to 100.
  final int? limit;

  /// Constructs a [GetUserProfilePhotos] instance.
  const GetUserProfilePhotos({required this.userId, this.offset, this.limit});

  /// Creates a [GetUserProfilePhotos] instance from a JSON map.
  factory GetUserProfilePhotos.fromJson(Map<String, dynamic> json) => _$GetUserProfilePhotosFromJson(json);

  /// Converts a [GetUserProfilePhotos] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetUserProfilePhotosToJson(this);
}
