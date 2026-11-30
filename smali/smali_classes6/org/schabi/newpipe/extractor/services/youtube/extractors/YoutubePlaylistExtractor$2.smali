.class Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$2;
.super Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeStreamInfoItemLockupExtractor;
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
    .param p2, "lockupViewModel"    # Lcom/grack/nanojson/JsonObject;
    .param p3, "timeAgoParser"    # Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;

    .line 496
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$2;->this$0:Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor;

    iput-boolean p4, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$2;->val$isCoursePlaylist:Z

    iput-object p5, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$2;->val$playlistExtractor:Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;

    invoke-direct {p0, p2, p3}, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeStreamInfoItemLockupExtractor;-><init>(Lcom/grack/nanojson/JsonObject;Lorg/schabi/newpipe/extractor/localization/TimeAgoParser;)V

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

    .line 504
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$2;->val$isCoursePlaylist:Z

    if-eqz v0, :cond_0

    .line 505
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$2;->val$playlistExtractor:Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;

    invoke-virtual {v0}, Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;->getUploaderName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 507
    :cond_0
    invoke-super {p0}, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeStreamInfoItemLockupExtractor;->getUploaderName()Ljava/lang/String;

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

    .line 512
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$2;->val$isCoursePlaylist:Z

    if-eqz v0, :cond_0

    .line 513
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$2;->val$playlistExtractor:Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;

    invoke-virtual {v0}, Lorg/schabi/newpipe/extractor/playlist/PlaylistExtractor;->getUploaderUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 515
    :cond_0
    invoke-super {p0}, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubeStreamInfoItemLockupExtractor;->getUploaderUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isChannelOrCoursePlaylistLockupItem()Z
    .locals 1

    .line 499
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/services/youtube/extractors/YoutubePlaylistExtractor$2;->val$isCoursePlaylist:Z

    return v0
.end method
