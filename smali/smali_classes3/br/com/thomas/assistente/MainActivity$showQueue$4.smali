.class public final Lbr/com/thomas/assistente/MainActivity$showQueue$4;
.super Landroidx/recyclerview/widget/ItemTouchHelper$SimpleCallback;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showQueue()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$showQueue$4\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,6841:1\n1#2:6842\n1563#3:6843\n1634#3,3:6844\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$showQueue$4\n*L\n5816#1:6843\n5816#1:6844,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J \u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0008H\u0016J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u001a\u0010\u000e\u001a\u00020\u000b2\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u000f\u001a\u00020\rH\u0016J\u0018\u0010\u0010\u001a\u00020\u000b2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\u0011"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showQueue$4",
        "Landroidx/recyclerview/widget/ItemTouchHelper$SimpleCallback;",
        "isLongPressDragEnabled",
        "",
        "onMove",
        "rv",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "vh",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "target",
        "onSwiped",
        "",
        "direction",
        "",
        "onSelectedChanged",
        "actionState",
        "clearView",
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
.field final synthetic $adapter:Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;

.field final synthetic $currentArt:Lbr/com/thomas/assistente/SafeImageView;

.field final synthetic $currentArtist:Landroid/widget/TextView;

.field final synthetic $currentTitle:Landroid/widget/TextView;

.field final synthetic $dragCurrentId:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $dragSnapshot:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $dragSourceIndex:Lkotlin/jvm/internal/Ref$IntRef;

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
.method constructor <init>(Ljava/util/List;Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;Landroidx/media3/session/MediaController;Lbr/com/thomas/assistente/MainActivity;Landroid/widget/TextView;Landroid/widget/TextView;Lbr/com/thomas/assistente/SafeImageView;Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$IntRef;)V
    .locals 2
    .param p1, "$entries"    # Ljava/util/List;
    .param p2, "$adapter"    # Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;
    .param p3, "$p"    # Landroidx/media3/session/MediaController;
    .param p4, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;
    .param p5, "$currentTitle"    # Landroid/widget/TextView;
    .param p6, "$currentArtist"    # Landroid/widget/TextView;
    .param p7, "$currentArt"    # Lbr/com/thomas/assistente/SafeImageView;
    .param p8, "$dragging"    # Lkotlin/jvm/internal/Ref$BooleanRef;
    .param p9, "$moreLabel"    # Landroid/widget/TextView;
    .param p10, "$recycler"    # Landroidx/recyclerview/widget/RecyclerView;
    .param p11, "$dragSnapshot"    # Lkotlin/jvm/internal/Ref$ObjectRef;
    .param p12, "$dragCurrentId"    # Lkotlin/jvm/internal/Ref$ObjectRef;
    .param p13, "$dragSourceIndex"    # Lkotlin/jvm/internal/Ref$IntRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;",
            ">;",
            "Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;",
            "Landroidx/media3/session/MediaController;",
            "Lbr/com/thomas/assistente/MainActivity;",
            "Landroid/widget/TextView;",
            "Landroid/widget/TextView;",
            "Lbr/com/thomas/assistente/SafeImageView;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Landroid/widget/TextView;",
            "Landroidx/recyclerview/widget/RecyclerView;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$entries:Ljava/util/List;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$adapter:Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$p:Landroidx/media3/session/MediaController;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$currentTitle:Landroid/widget/TextView;

    iput-object p6, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$currentArtist:Landroid/widget/TextView;

    iput-object p7, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$currentArt:Lbr/com/thomas/assistente/SafeImageView;

    iput-object p8, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p9, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$moreLabel:Landroid/widget/TextView;

    iput-object p10, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$recycler:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p11, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragSnapshot:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p12, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragCurrentId:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p13, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragSourceIndex:Lkotlin/jvm/internal/Ref$IntRef;

    .line 5811
    const/4 v0, 0x3

    const/16 v1, 0xc

    invoke-direct {p0, v0, v1}, Landroidx/recyclerview/widget/ItemTouchHelper$SimpleCallback;-><init>(II)V

    return-void
.end method


# virtual methods
.method public clearView(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 17
    .param p1, "rv"    # Landroidx/recyclerview/widget/RecyclerView;
    .param p2, "vh"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-string v2, "rv"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "vh"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5816
    invoke-super/range {p0 .. p2}, Landroidx/recyclerview/widget/ItemTouchHelper$SimpleCallback;->clearView(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    iget-object v2, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4}, Landroid/view/View;->setAlpha(F)V

    iget-object v2, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setElevation(F)V

    iget-object v2, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v2, v2, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result v2

    .local v2, "to":I
    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$p:Landroidx/media3/session/MediaController;

    invoke-virtual {v4}, Landroidx/media3/session/MediaController;->getMediaItemCount()I

    move-result v4

    const/4 v5, 0x0

    invoke-static {v5, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map\\1":Ljava/lang/Iterable;
    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$p:Landroidx/media3/session/MediaController;

    const/4 v7, 0x0

    .line 6843
    .local v7, "$i$f$map\\1\\5816":I
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v4, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination\\2":Ljava/util/Collection;
    move-object v9, v4

    .local v9, "$this$mapTo\\2":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 6844
    .local v10, "$i$f$mapTo\\2\\6843":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_0

    move-object v12, v11

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .line 6845
    .local v12, "item\\2":I
    move v13, v12

    .local v13, "it\\3":I
    const/4 v14, 0x0

    .line 5816
    .local v14, "$i$a$-map-MainActivity$showQueue$4$clearView$now$1\\3\\6845\\0":I
    invoke-virtual {v6, v13}, Landroidx/media3/session/MediaController;->getMediaItemAt(I)Landroidx/media3/common/MediaItem;

    move-result-object v15

    iget-object v13, v15, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    .line 6845
    .end local v13    # "it\\3":I
    .end local v14    # "$i$a$-map-MainActivity$showQueue$4$clearView$now$1\\3\\6845\\0":I
    invoke-interface {v8, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 6846
    .end local v12    # "item\\2":I
    :cond_0
    nop

    .end local v8    # "destination\\2":Ljava/util/Collection;
    .end local v9    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapTo\\2\\6843":I
    move-object v6, v8

    check-cast v6, Ljava/util/List;

    .line 6843
    nop

    .line 5816
    .end local v4    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v7    # "$i$f$map\\1\\5816":I
    nop

    .local v6, "now":Ljava/util/List;
    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragSnapshot:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v7, 0x0

    if-eqz v4, :cond_2

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$p:Landroidx/media3/session/MediaController;

    invoke-virtual {v4}, Landroidx/media3/session/MediaController;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v4

    if-eqz v4, :cond_1

    iget-object v4, v4, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v4, v7

    :goto_1
    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragCurrentId:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v8, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-static {v4, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragSourceIndex:Lkotlin/jvm/internal/Ref$IntRef;

    iget v4, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-ltz v4, :cond_2

    if-ltz v2, :cond_2

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$entries:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_2

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$p:Landroidx/media3/session/MediaController;

    invoke-virtual {v4}, Landroidx/media3/session/MediaController;->getCurrentMediaItemIndex()I

    move-result v4

    .local v4, "current":I
    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$p:Landroidx/media3/session/MediaController;

    iget-object v9, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragSourceIndex:Lkotlin/jvm/internal/Ref$IntRef;

    iget v9, v9, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/lit8 v10, v4, 0x1

    add-int/2addr v10, v2

    invoke-virtual {v8, v9, v10}, Landroidx/media3/session/MediaController;->moveMediaItem(II)V

    .end local v4    # "current":I
    :cond_2
    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-boolean v5, v4, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragSourceIndex:Lkotlin/jvm/internal/Ref$IntRef;

    const/4 v5, -0x1

    iput v5, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragCurrentId:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object v7, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$p:Landroidx/media3/session/MediaController;

    iget-object v9, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$currentTitle:Landroid/widget/TextView;

    iget-object v10, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$currentArtist:Landroid/widget/TextView;

    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$currentArt:Lbr/com/thomas/assistente/SafeImageView;

    iget-object v12, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v13, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v14, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$entries:Ljava/util/List;

    iget-object v15, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$moreLabel:Landroid/widget/TextView;

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$recycler:Landroidx/recyclerview/widget/RecyclerView;

    move-object/from16 v16, v4

    invoke-static/range {v8 .. v16}, Lbr/com/thomas/assistente/MainActivity;->access$showQueue$refresh(Landroidx/media3/session/MediaController;Landroid/widget/TextView;Landroid/widget/TextView;Lbr/com/thomas/assistente/SafeImageView;Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/List;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;)V

    .end local v2    # "to":I
    .end local v6    # "now":Ljava/util/List;
    :cond_3
    return-void
.end method

.method public isLongPressDragEnabled()Z
    .locals 1

    .line 5812
    const/4 v0, 0x0

    return v0
.end method

.method public onMove(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    .locals 4
    .param p1, "rv"    # Landroidx/recyclerview/widget/RecyclerView;
    .param p2, "vh"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p3, "target"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    const-string v0, "rv"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vh"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "target"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5813
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result v0

    .local v0, "a":I
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result v1

    .local v1, "b":I
    if-ltz v0, :cond_1

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$entries:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;

    .local v2, "e":Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;
    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$entries:Ljava/util/List;

    invoke-interface {v3, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$adapter:Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;

    invoke-virtual {v3, v0, v1}, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->notifyItemMoved(II)V

    const/4 v3, 0x1

    return v3

    .end local v2    # "e":Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;
    :cond_1
    :goto_0
    const/4 v2, 0x0

    return v2
.end method

.method public onSelectedChanged(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 4
    .param p1, "vh"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p2, "actionState"    # I

    .line 5815
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/ItemTouchHelper$SimpleCallback;->onSelectedChanged(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 6842
    .local v0, "$this$onSelectedChanged_u24lambda_u240\\1":Landroid/view/View;
    const/4 v2, 0x0

    .line 5815
    .local v2, "$i$a$-apply-MainActivity$showQueue$4$onSelectedChanged$1\\1\\5815\\0":I
    const/high16 v3, 0x3f400000    # 0.75f

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    const/16 v3, 0x8

    invoke-static {v1, v3}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setElevation(F)V

    .end local v0    # "$this$onSelectedChanged_u24lambda_u240\\1":Landroid/view/View;
    .end local v2    # "$i$a$-apply-MainActivity$showQueue$4$onSelectedChanged$1\\1\\5815\\0":I
    :cond_0
    return-void
.end method

.method public onSwiped(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 11
    .param p1, "vh"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p2, "direction"    # I

    const-string v0, "vh"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5814
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$entries:Ljava/util/List;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;->getOriginalIndex()I

    move-result v0

    .local v0, "ix":I
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$p:Landroidx/media3/session/MediaController;

    invoke-virtual {v1, v0}, Landroidx/media3/session/MediaController;->removeMediaItem(I)V

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v1, Landroid/content/Context;

    const-string v2, "Removida da fila"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$p:Landroidx/media3/session/MediaController;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$currentTitle:Landroid/widget/TextView;

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$currentArtist:Landroid/widget/TextView;

    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$currentArt:Lbr/com/thomas/assistente/SafeImageView;

    iget-object v6, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v8, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$entries:Ljava/util/List;

    iget-object v9, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$moreLabel:Landroid/widget/TextView;

    iget-object v10, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$4;->$recycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static/range {v2 .. v10}, Lbr/com/thomas/assistente/MainActivity;->access$showQueue$refresh(Landroidx/media3/session/MediaController;Landroid/widget/TextView;Landroid/widget/TextView;Lbr/com/thomas/assistente/SafeImageView;Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/util/List;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;)V

    .end local v0    # "ix":I
    :cond_0
    return-void
.end method
