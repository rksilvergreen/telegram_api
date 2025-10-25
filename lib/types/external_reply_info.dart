part of '../telegram_api.dart';

/// This object contains information about a message that is being replied to, which may come from another chat or forum topic.
@JsonSerializable()
class ExternalReplyInfo {
  /// Origin of the message replied to by the given message
  final Map<String, dynamic> origin;

  /// Optional. Chat the original message belongs to. Available only if the chat is a supergroup or a channel.
  final Chat? chat;

  /// Optional. Unique message identifier inside the original chat. Available only if the original chat is a supergroup or a channel.
  @JsonKey(name: 'message_id')
  final int? messageId;

  /// Optional. Options used for link preview generation for the original message, if it is a text message
  @JsonKey(name: 'link_preview_options')
  final Map<String, dynamic>? linkPreviewOptions;

  /// Optional. Message is an animation, information about the animation
  final Map<String, dynamic>? animation;

  /// Optional. Message is an audio file, information about the file
  final Map<String, dynamic>? audio;

  /// Optional. Message is a general file, information about the file
  final Map<String, dynamic>? document;

  /// Optional. Message contains paid media; information about the paid media
  @JsonKey(name: 'paid_media')
  final Map<String, dynamic>? paidMedia;

  /// Optional. Message is a photo, available sizes of the photo
  final List<Map<String, dynamic>>? photo;

  /// Optional. Message is a sticker, information about the sticker
  final Map<String, dynamic>? sticker;

  /// Optional. Message is a forwarded story
  final Map<String, dynamic>? story;

  /// Optional. Message is a video, information about the video
  final Map<String, dynamic>? video;

  /// Optional. Message is a video note, information about the video message
  @JsonKey(name: 'video_note')
  final Map<String, dynamic>? videoNote;

  /// Optional. Message is a voice message, information about the file
  final Map<String, dynamic>? voice;

  /// Optional. True, if the message media is covered by a spoiler animation
  @JsonKey(name: 'has_media_spoiler')
  final bool? hasMediaSpoiler;

  /// Optional. Message is a checklist
  final Map<String, dynamic>? checklist;

  /// Optional. Message is a shared contact, information about the contact
  final Contact? contact;

  /// Optional. Message is a dice with random value
  final Dice? dice;

  /// Optional. Message is a game, information about the game. More about games: https://core.telegram.org/bots/api#games
  final Map<String, dynamic>? game;

  /// Optional. Message is a scheduled giveaway, information about the giveaway
  final Map<String, dynamic>? giveaway;

  /// Optional. A giveaway with public winners was completed
  @JsonKey(name: 'giveaway_winners')
  final Map<String, dynamic>? giveawayWinners;

  /// Optional. Message is an invoice for a payment, information about the invoice. More about payments: https://core.telegram.org/bots/api#payments
  final Map<String, dynamic>? invoice;

  /// Optional. Message is a shared location, information about the location
  final Location? location;

  /// Optional. Message is a native poll, information about the poll
  final Map<String, dynamic>? poll;

  /// Optional. Message is a venue, information about the venue
  final Venue? venue;

  /// Constructs a [ExternalReplyInfo] instance.
  const ExternalReplyInfo({
    required this.origin,
    this.chat,
    this.messageId,
    this.linkPreviewOptions,
    this.animation,
    this.audio,
    this.document,
    this.paidMedia,
    this.photo,
    this.sticker,
    this.story,
    this.video,
    this.videoNote,
    this.voice,
    this.hasMediaSpoiler,
    this.checklist,
    this.contact,
    this.dice,
    this.game,
    this.giveaway,
    this.giveawayWinners,
    this.invoice,
    this.location,
    this.poll,
    this.venue,
  });

  /// Creates a [ExternalReplyInfo] instance from a JSON map.
  factory ExternalReplyInfo.fromJson(Map<String, dynamic> json) => _$ExternalReplyInfoFromJson(json);

  /// Converts a [ExternalReplyInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ExternalReplyInfoToJson(this);
}
