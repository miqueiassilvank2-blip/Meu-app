.class Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$1;
.super Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeStreamInfoItemExtractor;
.source "YoutubePlaylistExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor;->lambda$collectStreamsFrom$8$org-schabi-newpipe-extractor-services-youtube-extractors-YoutubePlaylistExtractor(Lorg/schabi/newpipe/extractor/stream/StreamInfoItemsCollector;Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;ZLorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;Lcom/grack/nanojson/JsonObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor;

.field final synthetic val$isCoursePlaylist:Z

.field final synthetic val$playlistExtractor:Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;


# direct methods
.method constructor <init>(Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor;Lcom/grack/nanojson/JsonObject;Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;ZLorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;)V
    .locals 0
    .param p1, "this$0"    # Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor;
    .param p2, "videoInfoItem"    # Lcom/grack/nanojson/JsonObject;
    .param p3, "timeAgoParser"    # Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;

    .line 467
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$1;->this$0:Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor;

    iput-boolean p4, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$1;->val$isCoursePlaylist:Z

    iput-object p5, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$1;->val$playlistExtractor:Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;

    invoke-direct {p0, p2, p3}, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeStreamInfoItemExtractor;-><init>(Lcom/grack/nanojson/JsonObject;Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;)V

    return-void
.end method


# virtual methods
.method public getUploaderName()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/schabi/newpipe/extractor/exceptions/ParsingException;
        }
    .end annotation

    .line 470
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$1;->val$isCoursePlaylist:Z

    if-eqz v0, :cond_0

    .line 471
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$1;->val$playlistExtractor:Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;

    invoke-virtual {v0}, Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;->getUploaderName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 473
    :cond_0
    invoke-super {p0}, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeStreamInfoItemExtractor;->getUploaderName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUploaderUrl()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/schabi/newpipe/extractor/exceptions/ParsingException;
        }
    .end annotation

    .line 478
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$1;->val$isCoursePlaylist:Z

    if-eqz v0, :cond_0

    .line 479
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$1;->val$playlistExtractor:Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;

    invoke-virtual {v0}, Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;->getUploaderUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 481
    :cond_0
    invoke-super {p0}, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeStreamInfoItemExtractor;->getUploaderUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
