.class public final Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showLyricsPage(Lbr/com/thomas/assistente/Track;Lbr/com/thomas/assistente/RemoteLyrics;ZLjava/lang/String;Ljava/lang/String;)V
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
        "br/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1",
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
.field final synthetic $autoScroll:Landroid/widget/Switch;

.field final synthetic $body:Landroid/widget/TextView;

.field final synthetic $page:Landroid/widget/LinearLayout;

.field final synthetic $plainScroll:Landroid/widget/ScrollView;

.field final synthetic $scrollStart:J

.field final synthetic $track:Lbr/com/thomas/assistente/Track;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/MainActivity;Landroid/widget/LinearLayout;Landroid/widget/Switch;Lbr/com/thomas/assistente/Track;JLandroid/widget/TextView;Landroid/widget/ScrollView;)V
    .locals 0
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;
    .param p2, "$page"    # Landroid/widget/LinearLayout;
    .param p3, "$autoScroll"    # Landroid/widget/Switch;
    .param p4, "$track"    # Lbr/com/thomas/assistente/Track;
    .param p5, "$scrollStart"    # J
    .param p7, "$body"    # Landroid/widget/TextView;
    .param p8, "$plainScroll"    # Landroid/widget/ScrollView;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$page:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$autoScroll:Landroid/widget/Switch;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$track:Lbr/com/thomas/assistente/Track;

    iput-wide p5, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$scrollStart:J

    iput-object p7, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$body:Landroid/widget/TextView;

    iput-object p8, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$plainScroll:Landroid/widget/ScrollView;

    .line 5983
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 5985
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getLyricsScreen$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$page:Landroid/widget/LinearLayout;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$autoScroll:Landroid/widget/Switch;

    invoke-virtual {v0}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 5986
    :cond_0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$track:Lbr/com/thomas/assistente/Track;

    invoke-virtual {v0}, Lbr/com/thomas/assistente/Track;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    .line 5987
    .local v0, "duration":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$scrollStart:J

    sub-long/2addr v2, v4

    long-to-float v2, v2

    long-to-float v3, v0

    div-float/2addr v2, v3

    .line 5988
    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    .line 5987
    nop

    .line 5989
    .local v2, "ratio":F
    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$body:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getHeight()I

    move-result v3

    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$plainScroll:Landroid/widget/ScrollView;

    invoke-virtual {v5}, Landroid/widget/ScrollView;->getHeight()I

    move-result v5

    sub-int/2addr v3, v5

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    .line 5990
    .local v3, "maxScroll":I
    iget-object v6, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->$plainScroll:Landroid/widget/ScrollView;

    int-to-float v7, v3

    mul-float/2addr v7, v2

    float-to-int v7, v7

    invoke-virtual {v6, v5, v7}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 5991
    cmpg-float v4, v2, v4

    if-gez v4, :cond_1

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$showLyricsPage$autoTick$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v4}, Lbr/com/thomas/assistente/MainActivity;->access$getPlayerHandler$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/os/Handler;

    move-result-object v4

    move-object v5, p0

    check-cast v5, Ljava/lang/Runnable;

    const-wide/16 v6, 0x1f4

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 5992
    :cond_1
    return-void

    .line 5985
    .end local v0    # "duration":J
    .end local v2    # "ratio":F
    .end local v3    # "maxScroll":I
    :cond_2
    :goto_0
    return-void
.end method
