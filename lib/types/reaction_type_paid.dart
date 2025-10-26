part of '../telegram_api.dart';

/// The reaction is paid.
@JsonSerializable()
class ReactionTypePaid extends ReactionType {
  /// Type of the reaction, always "paid"
  final String type;

  /// Constructs a [ReactionTypePaid] instance.
  const ReactionTypePaid() : type = 'paid';

  /// Creates a [ReactionTypePaid] instance from a JSON map.
  factory ReactionTypePaid.fromJson(Map<String, dynamic> json) => _$ReactionTypePaidFromJson(json);

  /// Converts a [ReactionTypePaid] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ReactionTypePaidToJson(this);
}
