.class final Lbr/com/thomas/assistente/MainActivity$TrackHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TrackHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0015\u0010\u0014\u001a\u00060\u0015R\u00020\u0016\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u000e\u0010\u0019\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u001a\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\rR\u000e\u0010\u001c\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u001d\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\rR\u0011\u0010\u001f\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\r\u00a8\u0006!"
    }
    d2 = {
        "Lbr/com/thomas/assistente/MainActivity$TrackHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "view",
        "Landroid/view/View;",
        "<init>",
        "(Lbr/com/thomas/assistente/MainActivity;Landroid/view/View;)V",
        "row",
        "Landroid/widget/LinearLayout;",
        "getRow",
        "()Landroid/widget/LinearLayout;",
        "selectMark",
        "Landroid/widget/TextView;",
        "getSelectMark",
        "()Landroid/widget/TextView;",
        "coverFrame",
        "Landroid/widget/FrameLayout;",
        "cover",
        "Landroid/widget/ImageView;",
        "getCover",
        "()Landroid/widget/ImageView;",
        "playingIndicator",
        "Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;",
        "Lbr/com/thomas/assistente/MainActivity;",
        "getPlayingIndicator",
        "()Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;",
        "info",
        "title",
        "getTitle",
        "subtitle",
        "lyric",
        "getLyric",
        "artist",
        "getArtist",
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
.field private final artist:Landroid/widget/TextView;

.field private final cover:Landroid/widget/ImageView;

.field private final coverFrame:Landroid/widget/FrameLayout;

.field private final info:Landroid/widget/LinearLayout;

.field private final lyric:Landroid/widget/TextView;

.field private final playingIndicator:Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;

.field private final row:Landroid/widget/LinearLayout;

.field private final selectMark:Landroid/widget/TextView;

.field private final subtitle:Landroid/widget/LinearLayout;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;

.field private final title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Landroid/view/View;)V
    .locals 5
    .param p1, "this$0"    # Lbr/com/thomas/assistente/MainActivity;
    .param p2, "view"    # Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    const-string v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5321
    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 5322
    move-object v0, p2

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->row:Landroid/widget/LinearLayout;

    .line 5323
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->row:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->selectMark:Landroid/widget/TextView;

    .line 5324
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->row:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type android.widget.FrameLayout"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->coverFrame:Landroid/widget/FrameLayout;

    .line 5325
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->coverFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type android.widget.ImageView"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->cover:Landroid/widget/ImageView;

    .line 5326
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->coverFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type br.com.thomas.assistente.MainActivity.SoundBarsIndicator"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->playingIndicator:Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;

    .line 5327
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->row:Landroid/widget/LinearLayout;

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type android.widget.LinearLayout"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->info:Landroid/widget/LinearLayout;

    .line 5328
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->info:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->title:Landroid/widget/TextView;

    .line 5329
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->info:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->subtitle:Landroid/widget/LinearLayout;

    .line 5330
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->subtitle:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->lyric:Landroid/widget/TextView;

    .line 5331
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->subtitle:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->artist:Landroid/widget/TextView;

    .line 5321
    return-void
.end method


# virtual methods
.method public final getArtist()Landroid/widget/TextView;
    .locals 1

    .line 5331
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->artist:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getCover()Landroid/widget/ImageView;
    .locals 1

    .line 5325
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->cover:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getLyric()Landroid/widget/TextView;
    .locals 1

    .line 5330
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->lyric:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getPlayingIndicator()Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;
    .locals 1

    .line 5326
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->playingIndicator:Lbr/com/thomas/assistente/MainActivity$SoundBarsIndicator;

    return-object v0
.end method

.method public final getRow()Landroid/widget/LinearLayout;
    .locals 1

    .line 5322
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->row:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public final getSelectMark()Landroid/widget/TextView;
    .locals 1

    .line 5323
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->selectMark:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTitle()Landroid/widget/TextView;
    .locals 1

    .line 5328
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackHolder;->title:Landroid/widget/TextView;

    return-object v0
.end method
