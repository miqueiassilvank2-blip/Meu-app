.class public final Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showQueue()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u001a\u0010\u0008\u001a\u00020\u00032\u0008\u0010\t\u001a\u0004\u0018\u00010\n2\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showQueue$listener$1",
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
.field final synthetic $currentArt:Lbr/com/thomas/assistente/SafeImageView;

.field final synthetic $currentArtist:Landroid/widget/TextView;

.field final synthetic $currentTitle:Landroid/widget/TextView;

.field final synthetic $dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $moreLabel:Landroid/widget/TextView;

.field final synthetic $p:Landroidx/media3/session/MediaController;

.field final synthetic $recycler:Landroidx/recyclerview/widget/RecyclerView;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Landroidx/media3/session/MediaController;Landroid/widget/TextView;Landroid/widget/TextView;Lbr/com/thomas/assistente/SafeImageView;Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/List;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0
    .param p1, "$p"    # Landroidx/media3/session/MediaController;
    .param p2, "$currentTitle"    # Landroid/widget/TextView;
    .param p3, "$currentArtist"    # Landroid/widget/TextView;
    .param p4, "$currentArt"    # Lbr/com/thomas/assistente/SafeImageView;
    .param p5, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;
    .param p6, "$dragging"    # Lkotlin/jvm/internal/Ref$BooleanRef;
    .param p7, "$entries"    # Ljava/util/List;
    .param p8, "$moreLabel"    # Landroid/widget/TextView;
    .param p9, "$recycler"    # Landroidx/recyclerview/widget/RecyclerView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/session/MediaController;",
            "Landroid/widget/TextView;",
            "Landroid/widget/TextView;",
            "Lbr/com/thomas/assistente/SafeImageView;",
            "Lbr/com/thomas/assistente/MainActivity;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;",
            ">;",
            "Landroid/widget/TextView;",
            "Landroidx/recyclerview/widget/RecyclerView;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$p:Landroidx/media3/session/MediaController;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$currentTitle:Landroid/widget/TextView;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$currentArtist:Landroid/widget/TextView;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$currentArt:Lbr/com/thomas/assistente/SafeImageView;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p6, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p7, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$entries:Ljava/util/List;

    iput-object p8, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$moreLabel:Landroid/widget/TextView;

    iput-object p9, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$recycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 5819
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMediaItemTransition(Landroidx/media3/common/MediaItem;I)V
    .locals 9
    .param p1, "mediaItem"    # Landroidx/media3/common/MediaItem;
    .param p2, "reason"    # I

    .line 5819
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$p:Landroidx/media3/session/MediaController;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$currentTitle:Landroid/widget/TextView;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$currentArtist:Landroid/widget/TextView;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$currentArt:Lbr/com/thomas/assistente/SafeImageView;

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v6, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$entries:Ljava/util/List;

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$moreLabel:Landroid/widget/TextView;

    iget-object v8, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$recycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static/range {v0 .. v8}, Lbr/com/thomas/assistente/MainActivity;->access$showQueue$refresh(Landroidx/media3/session/MediaController;Landroid/widget/TextView;Landroid/widget/TextView;Lbr/com/thomas/assistente/SafeImageView;Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/List;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public onTimelineChanged(Landroidx/media3/common/Timeline;I)V
    .locals 10
    .param p1, "timeline"    # Landroidx/media3/common/Timeline;
    .param p2, "reason"    # I

    const-string v0, "timeline"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5819
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$p:Landroidx/media3/session/MediaController;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$currentTitle:Landroid/widget/TextView;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$currentArtist:Landroid/widget/TextView;

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$currentArt:Lbr/com/thomas/assistente/SafeImageView;

    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v6, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$entries:Ljava/util/List;

    iget-object v8, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$moreLabel:Landroid/widget/TextView;

    iget-object v9, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;->$recycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static/range {v1 .. v9}, Lbr/com/thomas/assistente/MainActivity;->access$showQueue$refresh(Landroidx/media3/session/MediaController;Landroid/widget/TextView;Landroid/widget/TextView;Lbr/com/thomas/assistente/SafeImageView;Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/List;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method
