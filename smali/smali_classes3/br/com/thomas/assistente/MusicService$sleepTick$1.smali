.class public final Lbr/com/thomas/assistente/MusicService$sleepTick$1;
.super Ljava/lang/Object;
.source "MusicService.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MusicService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "br/com/thomas/assistente/MusicService$sleepTick$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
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
.field final synthetic this$0:Lbr/com/thomas/assistente/MusicService;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/MusicService;)V
    .locals 0
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MusicService;

    iput-object p1, p0, Lbr/com/thomas/assistente/MusicService$sleepTick$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 36
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$sleepTick$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->access$getSession$p(Lbr/com/thomas/assistente/MusicService;)Landroidx/media3/session/MediaSession;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 37
    .local v0, "player":Landroidx/media3/common/Player;
    :cond_0
    invoke-interface {v0}, Landroidx/media3/common/Player;->getDuration()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    invoke-interface {v0}, Landroidx/media3/common/Player;->getDuration()J

    move-result-wide v1

    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentPosition()J

    move-result-wide v5

    sub-long/2addr v1, v5

    goto :goto_0

    :cond_1
    const-wide v1, 0x7fffffffffffffffL

    .line 38
    .local v1, "remaining":J
    :goto_0
    iget-object v5, p0, Lbr/com/thomas/assistente/MusicService$sleepTick$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v5}, Lbr/com/thomas/assistente/MusicService;->access$getSleepEndOfTrack$p(Lbr/com/thomas/assistente/MusicService;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v0}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v5

    if-eqz v5, :cond_2

    const-wide/16 v5, 0x1388

    cmp-long v5, v1, v5

    if-lez v5, :cond_3

    :cond_2
    iget-object v5, p0, Lbr/com/thomas/assistente/MusicService$sleepTick$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v5}, Lbr/com/thomas/assistente/MusicService;->access$getSleepAt$p(Lbr/com/thomas/assistente/MusicService;)J

    move-result-wide v5

    cmp-long v5, v5, v3

    if-lez v5, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-object v7, p0, Lbr/com/thomas/assistente/MusicService$sleepTick$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v7}, Lbr/com/thomas/assistente/MusicService;->access$getSleepAt$p(Lbr/com/thomas/assistente/MusicService;)J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-ltz v5, :cond_4

    :cond_3
    iget-object v3, p0, Lbr/com/thomas/assistente/MusicService$sleepTick$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v3}, Lbr/com/thomas/assistente/MusicService;->access$fadeAndPause(Lbr/com/thomas/assistente/MusicService;)V

    goto :goto_1

    .line 39
    :cond_4
    iget-object v5, p0, Lbr/com/thomas/assistente/MusicService$sleepTick$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v5}, Lbr/com/thomas/assistente/MusicService;->access$getSleepAt$p(Lbr/com/thomas/assistente/MusicService;)J

    move-result-wide v5

    cmp-long v3, v5, v3

    if-lez v3, :cond_5

    iget-object v3, p0, Lbr/com/thomas/assistente/MusicService$sleepTick$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v3}, Lbr/com/thomas/assistente/MusicService;->access$getHandler$p(Lbr/com/thomas/assistente/MusicService;)Landroid/os/Handler;

    move-result-object v3

    move-object v4, p0

    check-cast v4, Ljava/lang/Runnable;

    const-wide/16 v5, 0x3e8

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 40
    :cond_5
    :goto_1
    return-void

    .line 36
    .end local v0    # "player":Landroidx/media3/common/Player;
    .end local v1    # "remaining":J
    :cond_6
    :goto_2
    return-void
.end method
