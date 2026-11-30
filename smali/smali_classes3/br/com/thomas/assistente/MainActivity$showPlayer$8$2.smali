.class public final Lbr/com/thomas/assistente/MainActivity$showPlayer$8$2;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showPlayer(Lbr/com/thomas/assistente/Track;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showPlayer$8$2",
        "Landroid/widget/SeekBar$OnSeekBarChangeListener;",
        "onProgressChanged",
        "",
        "seekBar",
        "Landroid/widget/SeekBar;",
        "progress",
        "",
        "fromUser",
        "",
        "onStartTrackingTouch",
        "onStopTrackingTouch",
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
.field final synthetic $dragThumb:Landroid/graphics/drawable/Drawable;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Landroid/graphics/drawable/Drawable;Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0
    .param p1, "$dragThumb"    # Landroid/graphics/drawable/Drawable;
    .param p2, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showPlayer$8$2;->$dragThumb:Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showPlayer$8$2;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 5540
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .line 5541
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .line 5542
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showPlayer$8$2;->$dragThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 8
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .line 5543
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showPlayer$8$2;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getMediaController$p(Lbr/com/thomas/assistente/MainActivity;)Landroidx/media3/session/MediaController;

    move-result-object v0

    .local v0, "p":Landroidx/media3/session/MediaController;
    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getDuration()J

    move-result-wide v3

    invoke-static {v3, v4, v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v3

    goto :goto_0

    :cond_0
    move-wide v3, v1

    .local v3, "duration":J
    :goto_0
    const/4 v5, 0x0

    if-eqz v0, :cond_2

    cmp-long v1, v3, v1

    if-lez v1, :cond_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v5

    :goto_1
    int-to-long v1, v1

    mul-long/2addr v1, v3

    const/16 v6, 0x3e8

    int-to-long v6, v6

    div-long/2addr v1, v6

    invoke-virtual {v0, v1, v2}, Landroidx/media3/session/MediaController;->seekTo(J)V

    :cond_2
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showPlayer$8$2;->$dragThumb:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_3

    invoke-virtual {v1, v5}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_3
    return-void
.end method
