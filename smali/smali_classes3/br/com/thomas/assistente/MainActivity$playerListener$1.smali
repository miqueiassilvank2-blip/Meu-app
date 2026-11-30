.class public final Lbr/com/thomas/assistente/MainActivity$playerListener$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001a\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\u0007H\u0016J\u0010\u0010\r\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\nH\u0016J\u0010\u0010\u000f\u001a\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u0007H\u0016J\u0010\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0012\u001a\u00020\u0013H\u0016\u00a8\u0006\u0014"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$playerListener$1",
        "Landroidx/media3/common/Player$Listener;",
        "onMediaItemTransition",
        "",
        "mediaItem",
        "Landroidx/media3/common/MediaItem;",
        "reason",
        "",
        "onIsPlayingChanged",
        "isPlaying",
        "",
        "onPlaybackStateChanged",
        "playbackState",
        "onShuffleModeEnabledChanged",
        "shuffleModeEnabled",
        "onRepeatModeChanged",
        "repeatModeValue",
        "onPlayerError",
        "error",
        "Landroidx/media3/common/PlaybackException;",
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
.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIsPlayingChanged(Z)V
    .locals 1
    .param p1, "isPlaying"    # Z

    .line 75
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, p1}, Lbr/com/thomas/assistente/MainActivity;->access$setCurrentIsPlaying$p(Lbr/com/thomas/assistente/MainActivity;Z)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, p1}, Lbr/com/thomas/assistente/MainActivity;->access$updatePlaybackAppearance(Lbr/com/thomas/assistente/MainActivity;Z)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$updateTrackRows(Lbr/com/thomas/assistente/MainActivity;)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$updateSearchPreviewRows(Lbr/com/thomas/assistente/MainActivity;)V

    return-void
.end method

.method public onMediaItemTransition(Landroidx/media3/common/MediaItem;I)V
    .locals 5
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "reason"    # I

    .line 69
    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    iget-object v2, p1, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz v2, :cond_0

    const-string v3, "preview:"

    const/4 v4, 0x2

    invoke-static {v2, v3, v1, v4, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    move v1, v3

    :cond_0
    if-nez v1, :cond_1

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getPreviewQueueSnapshot$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 70
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1, v0}, Lbr/com/thomas/assistente/MainActivity;->access$setPreviewQueueSnapshot$p(Lbr/com/thomas/assistente/MainActivity;Ljava/util/List;)V

    .line 71
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1, v0}, Lbr/com/thomas/assistente/MainActivity;->access$setPreviewItem$p(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/YouTubeSearch$Item;)V

    .line 73
    :cond_1
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$updatePlayerTrack(Lbr/com/thomas/assistente/MainActivity;)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$updateSearchPreviewRows(Lbr/com/thomas/assistente/MainActivity;)V

    .line 74
    return-void
.end method

.method public onPlaybackStateChanged(I)V
    .locals 6
    .param p1, "playbackState"    # I

    .line 77
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$refreshProgress(Lbr/com/thomas/assistente/MainActivity;)V

    .line 78
    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getMediaController$p(Lbr/com/thomas/assistente/MainActivity;)Landroidx/media3/session/MediaController;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const-string v5, "preview:"

    invoke-static {v0, v5, v1, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_2

    .line 79
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getPreviewSequence$p(Lbr/com/thomas/assistente/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, v2}, Lbr/com/thomas/assistente/MainActivity;->access$playAdjacentPreview(Lbr/com/thomas/assistente/MainActivity;I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, v2}, Lbr/com/thomas/assistente/MainActivity;->access$stopPreview(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 81
    :cond_2
    :goto_0
    return-void
.end method

.method public onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .locals 7
    .param p1, "error"    # Landroidx/media3/common/PlaybackException;

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getPreviewItem$p(Lbr/com/thomas/assistente/MainActivity;)Lbr/com/thomas/assistente/YouTubeSearch$Item;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 92
    .local v0, "item":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    :cond_0
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getMediaController$p(Lbr/com/thomas/assistente/MainActivity;)Landroidx/media3/session/MediaController;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/media3/session/MediaController;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, v1, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz v1, :cond_1

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-string v6, "preview:"

    invoke-static {v1, v6, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-ne v1, v2, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-nez v1, :cond_2

    return-void

    .line 93
    :cond_2
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getPreviewRetried$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1, v0, v2}, Lbr/com/thomas/assistente/MainActivity;->access$loadSearchPreview(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/YouTubeSearch$Item;Z)V

    goto :goto_1

    .line 95
    :cond_3
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v1, Landroid/content/Context;

    const-string v4, "N\u00e3o foi poss\u00edvel ouvir agora"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 96
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1, v2}, Lbr/com/thomas/assistente/MainActivity;->access$stopPreview(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 98
    :goto_1
    return-void
.end method

.method public onRepeatModeChanged(I)V
    .locals 1
    .param p1, "repeatModeValue"    # I

    .line 87
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, p1}, Lbr/com/thomas/assistente/MainActivity;->access$setRepeatMode$p(Lbr/com/thomas/assistente/MainActivity;I)V

    .line 88
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$updateModeIcon(Lbr/com/thomas/assistente/MainActivity;)V

    .line 89
    return-void
.end method

.method public onShuffleModeEnabledChanged(Z)V
    .locals 1
    .param p1, "shuffleModeEnabled"    # Z

    .line 83
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, p1}, Lbr/com/thomas/assistente/MainActivity;->access$setShuffleMode$p(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 84
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$playerListener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$updateModeIcon(Lbr/com/thomas/assistente/MainActivity;)V

    .line 85
    return-void
.end method
