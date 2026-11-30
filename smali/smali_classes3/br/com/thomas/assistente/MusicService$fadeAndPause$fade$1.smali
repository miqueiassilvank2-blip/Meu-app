.class public final Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;
.super Ljava/lang/Object;
.source "MusicService.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MusicService;->fadeAndPause()V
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
        "br/com/thomas/assistente/MusicService$fadeAndPause$fade$1",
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
.field final synthetic $original:F

.field final synthetic $p:Landroidx/media3/common/Player;

.field final synthetic $started:J

.field final synthetic this$0:Lbr/com/thomas/assistente/MusicService;


# direct methods
.method constructor <init>(JLandroidx/media3/common/Player;FLbr/com/thomas/assistente/MusicService;)V
    .locals 0
    .param p1, "$started"    # J
    .param p3, "$p"    # Landroidx/media3/common/Player;
    .param p4, "$original"    # F
    .param p5, "$receiver"    # Lbr/com/thomas/assistente/MusicService;

    iput-wide p1, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->$started:J

    iput-object p3, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->$p:Landroidx/media3/common/Player;

    iput p4, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->$original:F

    iput-object p5, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 153
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->$started:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    const v1, 0x459c4000    # 5000.0f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 154
    .local v0, "fraction":F
    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->$p:Landroidx/media3/common/Player;

    iget v3, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->$original:F

    sub-float v4, v2, v0

    mul-float/2addr v3, v4

    invoke-interface {v1, v3}, Landroidx/media3/common/Player;->setVolume(F)V

    .line 155
    cmpg-float v1, v0, v2

    if-gez v1, :cond_0

    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    invoke-static {v1}, Lbr/com/thomas/assistente/MusicService;->access$getHandler$p(Lbr/com/thomas/assistente/MusicService;)Landroid/os/Handler;

    move-result-object v1

    move-object v2, p0

    check-cast v2, Ljava/lang/Runnable;

    const-wide/16 v3, 0x32

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->$p:Landroidx/media3/common/Player;

    invoke-interface {v1}, Landroidx/media3/common/Player;->pause()V

    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->$p:Landroidx/media3/common/Player;

    iget v2, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->$original:F

    invoke-interface {v1, v2}, Landroidx/media3/common/Player;->setVolume(F)V

    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;->this$0:Lbr/com/thomas/assistente/MusicService;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lbr/com/thomas/assistente/MusicService;->access$setFading$p(Lbr/com/thomas/assistente/MusicService;Z)V

    .line 156
    :goto_0
    return-void
.end method
