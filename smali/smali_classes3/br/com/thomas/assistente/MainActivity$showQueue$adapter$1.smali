.class public final Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showQueue()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$showQueue$adapter$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,6841:1\n1#2:6842\n1869#3,2:6843\n295#3,2:6845\n1563#3:6847\n1634#3,3:6848\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$showQueue$adapter$1\n*L\n5787#1:6843,2\n5794#1:6845,2\n5805#1:6847\n5805#1:6848,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0008\u0010\u0003\u001a\u00020\u0004H\u0016J\u0018\u0010\u0005\u001a\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0004H\u0016J\u0018\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00022\u0006\u0010\u000c\u001a\u00020\u0004H\u0016\u00a8\u0006\r"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$showQueue$adapter$1",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "getItemCount",
        "",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onBindViewHolder",
        "",
        "h",
        "position",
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

.field final synthetic $onStartDrag:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $p:Landroidx/media3/session/MediaController;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$18MUHAGqS57UmB_IqPu1nbPsW-Q(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;Lbr/com/thomas/assistente/MainActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->onBindViewHolder$lambda$12(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;Lbr/com/thomas/assistente/MainActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QvZ9sOJMxaOzX92Dp1TS_OESquk(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lkotlin/jvm/internal/Ref$IntRef;Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/session/MediaController;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function1;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p9}, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->onBindViewHolder$lambda$11(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lkotlin/jvm/internal/Ref$IntRef;Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/session/MediaController;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function1;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$nUyo7ztGzi9xa8hNsVZlmTsY5Gw(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->onBindViewHolder$lambda$13(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;Landroid/view/View;)V

    return-void
.end method

.method constructor <init>(Ljava/util/List;Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/internal/Ref$BooleanRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/session/MediaController;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .param p1, "$entries"    # Ljava/util/List;
    .param p2, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;
    .param p3, "$dragging"    # Lkotlin/jvm/internal/Ref$BooleanRef;
    .param p4, "$dragSourceIndex"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p5, "$dragSnapshot"    # Lkotlin/jvm/internal/Ref$ObjectRef;
    .param p6, "$p"    # Landroidx/media3/session/MediaController;
    .param p7, "$dragCurrentId"    # Lkotlin/jvm/internal/Ref$ObjectRef;
    .param p8, "$onStartDrag"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;",
            ">;",
            "Lbr/com/thomas/assistente/MainActivity;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Landroidx/media3/session/MediaController;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$entries:Ljava/util/List;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$dragSourceIndex:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$dragSnapshot:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p6, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$p:Landroidx/media3/session/MediaController;

    iput-object p7, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$dragCurrentId:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p8, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$onStartDrag:Lkotlin/jvm/functions/Function1;

    .line 5775
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    return-void
.end method

.method private static final onBindViewHolder$lambda$11(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lkotlin/jvm/internal/Ref$IntRef;Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/session/MediaController;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function1;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 14
    .param p0, "$dragging"    # Lkotlin/jvm/internal/Ref$BooleanRef;
    .param p1, "$vh"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p2, "$dragSourceIndex"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p3, "$entry"    # Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;
    .param p4, "$dragSnapshot"    # Lkotlin/jvm/internal/Ref$ObjectRef;
    .param p5, "$p"    # Landroidx/media3/session/MediaController;
    .param p6, "$dragCurrentId"    # Lkotlin/jvm/internal/Ref$ObjectRef;
    .param p7, "$onStartDrag"    # Lkotlin/jvm/functions/Function1;
    .param p9, "event"    # Landroid/view/MotionEvent;

    .line 5805
    invoke-virtual/range {p9 .. p9}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result v0

    .local v0, "adapterPosition":I
    if-gez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    iput-boolean v2, p0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    invoke-virtual/range {p3 .. p3}, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;->getOriginalIndex()I

    move-result v3

    move-object/from16 v4, p2

    iput v3, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual/range {p5 .. p5}, Landroidx/media3/session/MediaController;->getMediaItemCount()I

    move-result v3

    invoke-static {v1, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map\\1":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 6847
    .local v3, "$i$f$map\\1\\5805":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v1, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination\\2":Ljava/util/Collection;
    move-object v6, v1

    .local v6, "$this$mapTo\\2":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 6848
    .local v7, "$i$f$mapTo\\2\\6847":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    move-object v9, v8

    check-cast v9, Lkotlin/collections/IntIterator;

    invoke-virtual {v9}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v9

    .line 6849
    .local v9, "item\\2":I
    move v10, v9

    .local v10, "it\\3":I
    const/4 v11, 0x0

    .line 5805
    .local v11, "$i$a$-map-MainActivity$showQueue$adapter$1$onBindViewHolder$2$1\\3\\6849\\0":I
    move-object/from16 v12, p5

    invoke-virtual {v12, v10}, Landroidx/media3/session/MediaController;->getMediaItemAt(I)Landroidx/media3/common/MediaItem;

    move-result-object v13

    iget-object v10, v13, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    .line 6849
    .end local v10    # "it\\3":I
    .end local v11    # "$i$a$-map-MainActivity$showQueue$adapter$1$onBindViewHolder$2$1\\3\\6849\\0":I
    invoke-interface {v5, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 6850
    .end local v9    # "item\\2":I
    :cond_1
    move-object/from16 v12, p5

    .end local v5    # "destination\\2":Ljava/util/Collection;
    .end local v6    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo\\2\\6847":I
    check-cast v5, Ljava/util/List;

    .line 6847
    nop

    .line 5805
    .end local v1    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v3    # "$i$f$map\\1\\5805":I
    move-object/from16 v3, p4

    iput-object v5, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    invoke-virtual {v12}, Landroidx/media3/session/MediaController;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, v1, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    move-object/from16 v5, p6

    iput-object v1, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object/from16 v6, p7

    invoke-interface {v6, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move v1, v2

    .end local v0    # "adapterPosition":I
    goto :goto_2

    :cond_3
    move-object/from16 v4, p2

    move-object/from16 v3, p4

    move-object/from16 v12, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    :goto_2
    return v1
.end method

.method private static final onBindViewHolder$lambda$12(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;Lbr/com/thomas/assistente/MainActivity;Landroid/view/View;)V
    .locals 4
    .param p0, "$entries"    # Ljava/util/List;
    .param p1, "$vh"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p2, "$p"    # Landroidx/media3/session/MediaController;
    .param p3, "this$0"    # Lbr/com/thomas/assistente/MainActivity;
    .param p4, "it"    # Landroid/view/View;

    .line 5806
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result v0

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;->getOriginalIndex()I

    move-result v0

    .local v0, "ix":I
    invoke-virtual {p2, v0}, Landroidx/media3/session/MediaController;->removeMediaItem(I)V

    move-object v1, p3

    check-cast v1, Landroid/content/Context;

    const-string v2, "Removida da fila"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .end local v0    # "ix":I
    :cond_0
    return-void
.end method

.method private static final onBindViewHolder$lambda$13(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;Landroid/view/View;)V
    .locals 3
    .param p0, "$entries"    # Ljava/util/List;
    .param p1, "$vh"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p2, "$p"    # Landroidx/media3/session/MediaController;
    .param p3, "it"    # Landroid/view/View;

    .line 5807
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result v0

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;->getOriginalIndex()I

    move-result v0

    .local v0, "ix":I
    const-wide/16 v1, 0x0

    invoke-virtual {p2, v0, v1, v2}, Landroidx/media3/session/MediaController;->seekTo(IJ)V

    invoke-virtual {p2}, Landroidx/media3/session/MediaController;->play()V

    .end local v0    # "ix":I
    :cond_0
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 5776
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 24
    .param p1, "h"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p2, "position"    # I

    move-object/from16 v0, p0

    const-string v1, "h"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5791
    move-object/from16 v5, p1

    .local v5, "vh":Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    iget-object v1, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$entries:Ljava/util/List;

    move/from16 v12, p2

    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;

    .line 5792
    .local v7, "entry":Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;
    iget-object v1, v5, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const-string v3, "null cannot be cast to non-null type android.widget.LinearLayout"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/LinearLayout;

    .local v1, "row":Landroid/widget/LinearLayout;
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    const-string v8, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v13, v6

    check-cast v13, Landroid/widget/TextView;

    .local v13, "handle":Landroid/widget/TextView;
    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    const-string v10, "null cannot be cast to non-null type android.widget.ImageView"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v14, v9

    check-cast v14, Landroid/widget/ImageView;

    .local v14, "cover":Landroid/widget/ImageView;
    const/4 v9, 0x2

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-static {v9, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v15, v9

    check-cast v15, Landroid/widget/LinearLayout;

    .local v15, "info":Landroid/widget/LinearLayout;
    invoke-virtual {v15, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/widget/TextView;

    .local v3, "title":Landroid/widget/TextView;
    invoke-virtual {v15, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-static {v9, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Landroid/widget/TextView;

    .local v9, "artist":Landroid/widget/TextView;
    const/4 v10, 0x3

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    invoke-static {v10, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v10

    check-cast v8, Landroid/widget/TextView;

    .line 5793
    .local v8, "remove":Landroid/widget/TextView;
    iget-object v10, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v11, v15

    check-cast v11, Landroid/view/View;

    invoke-static {v10, v11}, Lbr/com/thomas/assistente/MainActivity;->access$applyWallpaperTextShadow(Lbr/com/thomas/assistente/MainActivity;Landroid/view/View;)V

    .line 5794
    iget-object v10, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v10}, Lbr/com/thomas/assistente/MainActivity;->access$getTracks$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$firstOrNull\\1":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 6845
    .local v11, "$i$f$firstOrNull\\1\\5794":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    const/16 v18, 0x0

    if-eqz v17, :cond_1

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "element\\1":Ljava/lang/Object;
    move-object/from16 v19, v17

    check-cast v19, Lbr/com/thomas/assistente/Track;

    .local v19, "it\\2":Lbr/com/thomas/assistente/Track;
    const/16 v20, 0x0

    .line 5794
    .local v20, "$i$a$-firstOrNull-MainActivity$showQueue$adapter$1$onBindViewHolder$track$1\\2\\6845\\0":I
    invoke-virtual/range {v19 .. v19}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7}, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;->getItem()Landroidx/media3/common/MediaItem;

    move-result-object v6

    iget-object v6, v6, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    .line 6845
    .end local v19    # "it\\2":Lbr/com/thomas/assistente/Track;
    .end local v20    # "$i$a$-firstOrNull-MainActivity$showQueue$adapter$1$onBindViewHolder$track$1\\2\\6845\\0":I
    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    const/4 v6, 0x1

    goto :goto_0

    .line 6846
    .end local v17    # "element\\1":Ljava/lang/Object;
    :cond_1
    move-object/from16 v17, v18

    .line 5794
    .end local v10    # "$this$firstOrNull\\1":Ljava/lang/Iterable;
    .end local v11    # "$i$f$firstOrNull\\1\\5794":I
    :goto_1
    move-object/from16 v4, v17

    check-cast v4, Lbr/com/thomas/assistente/Track;

    .line 5795
    .local v4, "track":Lbr/com/thomas/assistente/Track;
    invoke-virtual {v7}, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;->getItem()Landroidx/media3/common/MediaItem;

    move-result-object v6

    iget-object v6, v6, Landroidx/media3/common/MediaItem;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    iget-object v6, v6, Landroidx/media3/common/MediaMetadata;->title:Ljava/lang/CharSequence;

    if-nez v6, :cond_4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lbr/com/thomas/assistente/Track;->getTitle()Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    :cond_2
    move-object/from16 v6, v18

    :goto_2
    if-eqz v6, :cond_3

    goto :goto_3

    :cond_3
    const-string v6, "M\u00fasica"

    :goto_3
    check-cast v6, Ljava/lang/CharSequence;

    :cond_4
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5796
    invoke-virtual {v7}, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;->getItem()Landroidx/media3/common/MediaItem;

    move-result-object v6

    iget-object v6, v6, Landroidx/media3/common/MediaItem;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    iget-object v6, v6, Landroidx/media3/common/MediaMetadata;->artist:Ljava/lang/CharSequence;

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_5

    goto :goto_4

    :cond_5
    move-object/from16 v18, v6

    goto :goto_5

    :cond_6
    :goto_4
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Lbr/com/thomas/assistente/Track;->getArtist()Ljava/lang/String;

    move-result-object v18

    :cond_7
    :goto_5
    if-nez v18, :cond_8

    const-string v18, ""

    :cond_8
    move-object/from16 v6, v18

    .line 5797
    .local v6, "artistName":Ljava/lang/String;
    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5798
    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_a

    const-string v10, "unknown"

    const/4 v11, 0x1

    invoke-static {v6, v10, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_a

    .line 5799
    const-string v10, "<unknown>"

    invoke-static {v6, v10, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_a

    const-string v10, "desconhecido"

    invoke-static {v6, v10, v11}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_9

    goto :goto_6

    :cond_9
    const/4 v10, 0x0

    goto :goto_7

    :cond_a
    :goto_6
    const/16 v10, 0x8

    .line 5798
    :goto_7
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5800
    sget v10, Lbr/com/thomas/assistente/R$drawable;->ic_player_note:I

    invoke-virtual {v14, v10}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5801
    if-eqz v4, :cond_b

    iget-object v10, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v10, v4, v14}, Lbr/com/thomas/assistente/MainActivity;->access$loadCover(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/Track;Landroid/widget/ImageView;)V

    move-object/from16 v16, v3

    goto :goto_9

    .line 5802
    :cond_b
    iget-object v10, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v7}, Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;->getItem()Landroidx/media3/common/MediaItem;

    move-result-object v11

    iget-object v11, v11, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    const-string v2, "mediaId"

    invoke-static {v11, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v10, v11}, Lbr/com/thomas/assistente/MainActivity;->access$previewForMediaId(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)Lbr/com/thomas/assistente/YouTubeSearch$Item;

    move-result-object v2

    if-eqz v2, :cond_c

    iget-object v10, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .local v2, "it\\3":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    const/4 v11, 0x0

    .line 5803
    .local v11, "$i$a$-let-MainActivity$showQueue$adapter$1$onBindViewHolder$1\\3\\5802\\0":I
    move-object/from16 v16, v3

    .end local v3    # "title":Landroid/widget/TextView;
    .local v16, "title":Landroid/widget/TextView;
    move-object v3, v14

    check-cast v3, Lbr/com/thomas/assistente/SafeImageView;

    invoke-static {v10, v2, v3}, Lbr/com/thomas/assistente/MainActivity;->access$loadSearchThumbnail(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/YouTubeSearch$Item;Lbr/com/thomas/assistente/SafeImageView;)V

    .line 5804
    nop

    .end local v2    # "it\\3":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .end local v11    # "$i$a$-let-MainActivity$showQueue$adapter$1$onBindViewHolder$1\\3\\5802\\0":I
    goto :goto_8

    .line 5802
    .end local v16    # "title":Landroid/widget/TextView;
    .restart local v3    # "title":Landroid/widget/TextView;
    :cond_c
    move-object/from16 v16, v3

    .end local v3    # "title":Landroid/widget/TextView;
    .restart local v16    # "title":Landroid/widget/TextView;
    :goto_8
    nop

    .line 5805
    :goto_9
    move-object v2, v4

    .end local v4    # "track":Lbr/com/thomas/assistente/Track;
    .local v2, "track":Lbr/com/thomas/assistente/Track;
    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$dragging:Lkotlin/jvm/internal/Ref$BooleanRef;

    move-object/from16 v18, v6

    .end local v6    # "artistName":Ljava/lang/String;
    .local v18, "artistName":Ljava/lang/String;
    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$dragSourceIndex:Lkotlin/jvm/internal/Ref$IntRef;

    move-object v3, v8

    .end local v8    # "remove":Landroid/widget/TextView;
    .local v3, "remove":Landroid/widget/TextView;
    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$dragSnapshot:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v10, v9

    .end local v9    # "artist":Landroid/widget/TextView;
    .local v10, "artist":Landroid/widget/TextView;
    iget-object v9, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$p:Landroidx/media3/session/MediaController;

    move-object v11, v10

    .end local v10    # "artist":Landroid/widget/TextView;
    .local v11, "artist":Landroid/widget/TextView;
    iget-object v10, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$dragCurrentId:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object/from16 v17, v11

    .end local v11    # "artist":Landroid/widget/TextView;
    .local v17, "artist":Landroid/widget/TextView;
    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$onStartDrag:Lkotlin/jvm/functions/Function1;

    move-object/from16 v19, v3

    .end local v3    # "remove":Landroid/widget/TextView;
    .local v19, "remove":Landroid/widget/TextView;
    new-instance v3, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda0;

    move-object/from16 v23, v18

    move-object/from16 v18, v2

    move-object/from16 v2, v19

    move-object/from16 v19, v23

    .local v2, "remove":Landroid/widget/TextView;
    .local v18, "track":Lbr/com/thomas/assistente/Track;
    .local v19, "artistName":Ljava/lang/String;
    invoke-direct/range {v3 .. v11}, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lkotlin/jvm/internal/Ref$IntRef;Lbr/com/thomas/assistente/MainActivity$showQueue$QueueEntry;Lkotlin/jvm/internal/Ref$ObjectRef;Landroidx/media3/session/MediaController;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 5806
    iget-object v3, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$entries:Ljava/util/List;

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$p:Landroidx/media3/session/MediaController;

    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    new-instance v8, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda1;

    invoke-direct {v8, v3, v5, v4, v6}, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;Lbr/com/thomas/assistente/MainActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5807
    iget-object v3, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$entries:Ljava/util/List;

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$p:Landroidx/media3/session/MediaController;

    new-instance v6, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda2;

    invoke-direct {v6, v3, v5, v4}, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda2;-><init>(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5808
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 20
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "viewType"    # I

    move-object/from16 v0, p0

    const-string v1, "parent"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5778
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v3, Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v3, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v4, v1

    .line 6842
    .local v4, "$this$onCreateViewHolder_u24lambda_u240\\1":Landroid/widget/LinearLayout;
    const/4 v5, 0x0

    .line 5778
    .local v5, "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$row$1\\1\\5778\\0":I
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v6, 0x4

    invoke-static {v3, v6}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v7

    const/4 v8, 0x6

    invoke-static {v3, v8}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v9

    invoke-static {v3, v6}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v10

    invoke-static {v3, v8}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v8

    invoke-virtual {v4, v7, v9, v10, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v7, 0x40

    invoke-static {v3, v7}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    new-instance v8, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;-><init>(II)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$rowTouchBackground(Lbr/com/thomas/assistente/MainActivity;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x1

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 5779
    .end local v4    # "$this$onCreateViewHolder_u24lambda_u240\\1":Landroid/widget/LinearLayout;
    .end local v5    # "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$row$1\\1\\5778\\0":I
    .local v1, "row":Landroid/widget/LinearLayout;
    new-instance v12, Landroid/widget/TextView;

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v4, Landroid/content/Context;

    invoke-direct {v12, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v5, v12

    .line 6842
    .local v5, "$this$onCreateViewHolder_u24lambda_u241\\2":Landroid/widget/TextView;
    const/4 v8, 0x0

    .line 5779
    .local v8, "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$handle$1\\2\\5779\\0":I
    const-string v11, "\u2630"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41a00000    # 20.0f

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v11, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v13, v4

    check-cast v13, Landroid/content/Context;

    invoke-virtual {v11, v13}, Lbr/com/thomas/assistente/AppTheme;->textSecondary(Landroid/content/Context;)I

    move-result v11

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v4, v6}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v11

    const/16 v13, 0xa

    invoke-static {v4, v13}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v14

    const/16 v15, 0xc

    invoke-static {v4, v15}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v6

    invoke-static {v4, v13}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v4

    invoke-virtual {v5, v11, v14, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 5780
    .end local v5    # "$this$onCreateViewHolder_u24lambda_u241\\2":Landroid/widget/TextView;
    .end local v8    # "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$handle$1\\2\\5779\\0":I
    .local v12, "handle":Landroid/widget/TextView;
    new-instance v4, Lbr/com/thomas/assistente/SafeImageView;

    iget-object v5, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v5, Landroid/content/Context;

    invoke-direct {v4, v5}, Lbr/com/thomas/assistente/SafeImageView;-><init>(Landroid/content/Context;)V

    iget-object v5, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v6, v4

    .line 6842
    .local v6, "$this$onCreateViewHolder_u24lambda_u242\\3":Lbr/com/thomas/assistente/SafeImageView;
    const/4 v8, 0x0

    .line 5780
    .local v8, "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$art$1\\3\\5780\\0":I
    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v11}, Lbr/com/thomas/assistente/SafeImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v11, -0xd3d5be

    invoke-static {v5, v11, v15}, Lbr/com/thomas/assistente/MainActivity;->access$roundBg(Lbr/com/thomas/assistente/MainActivity;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6, v5}, Lbr/com/thomas/assistente/SafeImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v3}, Lbr/com/thomas/assistente/SafeImageView;->setClipToOutline(Z)V

    .line 5781
    .end local v6    # "$this$onCreateViewHolder_u24lambda_u242\\3":Lbr/com/thomas/assistente/SafeImageView;
    .end local v8    # "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$art$1\\3\\5780\\0":I
    .local v4, "art":Lbr/com/thomas/assistente/SafeImageView;
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v6, Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v8, v5

    .line 6842
    .local v8, "$this$onCreateViewHolder_u24lambda_u243\\4":Landroid/widget/LinearLayout;
    const/4 v11, 0x0

    .line 5781
    .local v11, "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$info$1\\4\\5781\\0":I
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v6, v13}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v6

    const/4 v13, 0x0

    invoke-virtual {v8, v6, v13, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 5782
    .end local v8    # "$this$onCreateViewHolder_u24lambda_u243\\4":Landroid/widget/LinearLayout;
    .end local v11    # "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$info$1\\4\\5781\\0":I
    .local v5, "info":Landroid/widget/LinearLayout;
    new-instance v14, Landroid/widget/TextView;

    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v6, Landroid/content/Context;

    invoke-direct {v14, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v8, v14

    .line 6842
    .local v8, "$this$onCreateViewHolder_u24lambda_u244\\5":Landroid/widget/TextView;
    const/4 v11, 0x0

    .line 5782
    .local v11, "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$title$1\\5\\5782\\0":I
    const/high16 v9, 0x41800000    # 16.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    sget-object v9, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v9, v6}, Lbr/com/thomas/assistente/AppTheme;->textPrimary(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 5783
    .end local v8    # "$this$onCreateViewHolder_u24lambda_u244\\5":Landroid/widget/TextView;
    .end local v11    # "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$title$1\\5\\5782\\0":I
    .local v14, "title":Landroid/widget/TextView;
    new-instance v6, Landroid/widget/TextView;

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v8, Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v9, v6

    .line 6842
    .local v9, "$this$onCreateViewHolder_u24lambda_u245\\6":Landroid/widget/TextView;
    const/4 v11, 0x0

    .line 5783
    .local v11, "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$artist$1\\6\\5783\\0":I
    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v7, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    check-cast v8, Landroid/content/Context;

    invoke-virtual {v7, v8}, Lbr/com/thomas/assistente/AppTheme;->textSecondary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 5784
    .end local v9    # "$this$onCreateViewHolder_u24lambda_u245\\6":Landroid/widget/TextView;
    .end local v11    # "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$artist$1\\6\\5783\\0":I
    .local v6, "artist":Landroid/widget/TextView;
    move-object v7, v14

    check-cast v7, Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v7, v6

    check-cast v7, Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v8, Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v9, v7

    .line 6842
    .local v9, "$this$onCreateViewHolder_u24lambda_u246\\7":Landroid/widget/TextView;
    const/4 v11, 0x0

    .line 5784
    .local v11, "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$remove$1\\7\\5784\\0":I
    const-string v18, "\u00d7"

    move/from16 v19, v3

    move-object/from16 v3, v18

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v3, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v10, v8

    check-cast v10, Landroid/content/Context;

    invoke-virtual {v3, v10}, Lbr/com/thomas/assistente/AppTheme;->textSecondary(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v8, v15}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v3

    const/4 v10, 0x5

    invoke-static {v8, v10}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v15

    invoke-static {v8, v10}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v8

    invoke-virtual {v9, v3, v15, v13, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 5785
    .end local v9    # "$this$onCreateViewHolder_u24lambda_u246\\7":Landroid/widget/TextView;
    .end local v11    # "$i$a$-apply-MainActivity$showQueue$adapter$1$onCreateViewHolder$remove$1\\7\\5784\\0":I
    .local v7, "remove":Landroid/widget/TextView;
    move-object v3, v12

    check-cast v3, Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v3, v4

    check-cast v3, Landroid/view/View;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v10, 0x34

    invoke-static {v9, v10}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v9

    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v11, v10}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v3, v5

    check-cast v3, Landroid/view/View;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v8, v13, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v3, v7

    check-cast v3, Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5786
    new-instance v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v9, 0x40

    invoke-static {v8, v9}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v8

    const/4 v9, -0x1

    invoke-direct {v3, v9, v8}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;-><init>(II)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5787
    const/4 v3, 0x4

    new-array v3, v3, [Landroid/view/View;

    aput-object v4, v3, v13

    aput-object v5, v3, v19

    const/4 v8, 0x2

    aput-object v14, v3, v8

    const/4 v8, 0x3

    aput-object v6, v3, v8

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach\\8":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 6843
    .local v8, "$i$f$forEach\\8\\5787":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element\\8":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Landroid/view/View;

    .local v11, "it\\9":Landroid/view/View;
    const/4 v15, 0x0

    .line 5787
    .local v15, "$i$a$-forEach-MainActivity$showQueue$adapter$1$onCreateViewHolder$1\\9\\6843\\0":I
    invoke-virtual {v11, v13}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v11, v13}, Landroid/view/View;->setFocusable(Z)V

    .line 6843
    .end local v11    # "it\\9":Landroid/view/View;
    .end local v15    # "$i$a$-forEach-MainActivity$showQueue$adapter$1$onCreateViewHolder$1\\9\\6843\\0":I
    nop

    .end local v10    # "element\\8":Ljava/lang/Object;
    goto :goto_0

    .line 6844
    :cond_0
    nop

    .line 5788
    .end local v3    # "$this$forEach\\8":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach\\8\\5787":I
    new-instance v11, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;

    move-object/from16 v17, v1

    move-object v13, v4

    move-object v15, v6

    move-object/from16 v16, v7

    .end local v1    # "row":Landroid/widget/LinearLayout;
    .end local v4    # "art":Lbr/com/thomas/assistente/SafeImageView;
    .end local v6    # "artist":Landroid/widget/TextView;
    .end local v7    # "remove":Landroid/widget/TextView;
    .local v13, "art":Lbr/com/thomas/assistente/SafeImageView;
    .local v15, "artist":Landroid/widget/TextView;
    .local v16, "remove":Landroid/widget/TextView;
    .local v17, "row":Landroid/widget/LinearLayout;
    invoke-direct/range {v11 .. v17}, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$onCreateViewHolder$2;-><init>(Landroid/widget/TextView;Lbr/com/thomas/assistente/SafeImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    check-cast v11, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object v11
.end method
