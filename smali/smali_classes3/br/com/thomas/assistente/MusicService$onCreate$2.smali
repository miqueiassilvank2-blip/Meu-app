.class public final Lbr/com/thomas/assistente/MusicService$onCreate$2;
.super Ljava/lang/Object;
.source "MusicService.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MusicService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMusicService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicService.kt\nbr/com/thomas/assistente/MusicService$onCreate$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,267:1\n1#2:268\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\t*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u001a\u0010\u0008\u001a\u00020\u00032\u0008\u0010\t\u001a\u0004\u0018\u00010\n2\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J \u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u000f\u001a\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0010\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0007H\u0016J\u0010\u0010\u0014\u001a\u00020\u00032\u0006\u0010\u0015\u001a\u00020\u0007H\u0016J\u0010\u0010\u0016\u001a\u00020\u00032\u0006\u0010\u0017\u001a\u00020\u0011H\u0016J\u0010\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u0019\u001a\u00020\u0007H\u0016\u00a8\u0006\u001a"
    }
    d2 = {
        "br/com/thomas/assistente/MusicService$onCreate$2",
        "Landroidx/media3/common/Player$Listener;",
        "onTimelineChanged",
        "",
        "timeline",
        "Landroidx/media3/common/Timeline;",
        "reason",
        "",
        "onMediaItemTransition",
        "mediaItem",
        "Landroidx/media3/common/MediaItem;",
        "onPositionDiscontinuity",
        "oldPosition",
        "Landroidx/media3/common/Player$PositionInfo;",
        "newPosition",
        "onIsPlayingChanged",
        "isPlaying",
        "",
        "onPlaybackStateChanged",
        "playbackState",
        "onRepeatModeChanged",
        "repeatMode",
        "onShuffleModeEnabledChanged",
        "shuffleModeEnabled",
        "onAudioSessionIdChanged",
        "audioSessionId",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $player:Landroidx/media3/exoplayer/ExoPlayer;

.field final synthetic this$0:Lbr/com/thomas/assistente/MusicService;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/MusicService;Landroidx/media3/exoplayer/ExoPlayer;)V
    .locals 0
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MusicService;
    .param p2, "$player"    # Landroidx/media3/exoplayer/ExoPlayer;

    iput-object p1, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    iput-object p2, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioSessionIdChanged(I)V
    .locals 1
    .param p1, "audioSessionId"    # I

    .line 93
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$getEqualizerManager$p(Lbr/com/thomas/assistente/MusicService;)Lbr/com/thomas/assistente/EqualizerManager;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lbr/com/thomas/assistente/EqualizerManager;->attach(I)V

    .line 94
    :cond_0
    return-void
.end method

.method public onIsPlayingChanged(Z)V
    .locals 8
    .param p1, "isPlaying"    # Z

    .line 77
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$savePlaybackState(Lbr/com/thomas/assistente/MusicService;)V

    .line 78
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 79
    .local v0, "id":Ljava/lang/Long;
    :goto_0
    iget-object v2, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    if-eqz v0, :cond_1

    iget-object v3, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    move-object v4, v0

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    .line 268
    nop

    .local v4, "it\\1":J
    const/4 v6, 0x0

    .line 79
    .local v6, "$i$a$-let-MusicService$onCreate$2$onIsPlayingChanged$1\\1\\79\\0":I
    invoke-static {v3}, Lbr/com/thomas/assistente/MusicService;->access$getActiveTracks$p(Lbr/com/thomas/assistente/MusicService;)Ljava/util/Map;

    move-result-object v3

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbr/com/thomas/assistente/Track;

    .end local v4    # "it\\1":J
    .end local v6    # "$i$a$-let-MusicService$onCreate$2$onIsPlayingChanged$1\\1\\79\\0":I
    goto :goto_1

    :cond_1
    move-object v3, v1

    :goto_1
    invoke-static {v2, v3, p1, v1}, Lbr/com/thomas/assistente/MusicService;->access$updateWidget(Lbr/com/thomas/assistente/MusicService;Lbr/com/thomas/assistente/Track;ZLandroid/graphics/Bitmap;)V

    .line 80
    return-void
.end method

.method public onMediaItemTransition(Landroidx/media3/common/MediaItem;I)V
    .locals 4
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "reason"    # I

    .line 74
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$samplePlayback(Lbr/com/thomas/assistente/MusicService;)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    if-eqz p1, :cond_0

    iget-object v1, p1, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MusicService;->access$setCountedTrackId$p(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MusicService;->access$setCountedPlayedMs$p(Lbr/com/thomas/assistente/MusicService;J)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lbr/com/thomas/assistente/MusicService;->access$setCountRecorded$p(Lbr/com/thomas/assistente/MusicService;Z)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MusicService;->access$setLastSamplePosition$p(Lbr/com/thomas/assistente/MusicService;J)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MusicService;->access$setLastSampleAt$p(Lbr/com/thomas/assistente/MusicService;J)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$refreshArtwork(Lbr/com/thomas/assistente/MusicService;)V

    return-void
.end method

.method public onPlaybackStateChanged(I)V
    .locals 4
    .param p1, "playbackState"    # I

    .line 82
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 83
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getRepeatMode()I

    move-result v0

    if-nez v0, :cond_0

    .line 84
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getMediaItemCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 85
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(IJ)V

    .line 86
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->pause()V

    .line 88
    :cond_0
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$savePlaybackState(Lbr/com/thomas/assistente/MusicService;)V

    .line 89
    return-void
.end method

.method public onPositionDiscontinuity(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V
    .locals 3
    .param p1, "oldPosition"    # Landroidx/media3/common/Player$PositionInfo;
    .param p2, "newPosition"    # Landroidx/media3/common/Player$PositionInfo;
    .param p3, "reason"    # I

    const-string v0, "oldPosition"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "newPosition"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$samplePlayback(Lbr/com/thomas/assistente/MusicService;)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    iget-wide v1, p2, Landroidx/media3/common/Player$PositionInfo;->positionMs:J

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MusicService;->access$setLastSamplePosition$p(Lbr/com/thomas/assistente/MusicService;J)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MusicService;->access$setLastSampleAt$p(Lbr/com/thomas/assistente/MusicService;J)V

    return-void
.end method

.method public onRepeatModeChanged(I)V
    .locals 1
    .param p1, "repeatMode"    # I

    .line 90
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$savePlaybackState(Lbr/com/thomas/assistente/MusicService;)V

    return-void
.end method

.method public onShuffleModeEnabledChanged(Z)V
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z

    .line 91
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$savePlaybackState(Lbr/com/thomas/assistente/MusicService;)V

    return-void
.end method

.method public onTimelineChanged(Landroidx/media3/common/Timeline;I)V
    .locals 2
    .param p1, "timeline"    # Landroidx/media3/common/Timeline;
    .param p2, "reason"    # I

    const-string v0, "timeline"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$getRestoringTimeline$p(Lbr/com/thomas/assistente/MusicService;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MusicService;->access$setRestoringTimeline$p(Lbr/com/thomas/assistente/MusicService;Z)V

    goto :goto_0

    .line 71
    :cond_0
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MusicService;->access$setUserQueueSet$p(Lbr/com/thomas/assistente/MusicService;Z)V

    .line 72
    :goto_0
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$onCreate$2;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$savePlaybackState(Lbr/com/thomas/assistente/MusicService;)V

    .line 73
    return-void
.end method
