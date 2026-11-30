.class public final synthetic Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.field public final synthetic f$2:Landroidx/media3/session/MediaController;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda2;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda2;->f$2:Landroidx/media3/session/MediaController;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda2;->f$1:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1$$ExternalSyntheticLambda2;->f$2:Landroidx/media3/session/MediaController;

    invoke-static {v0, v1, v2, p1}, Lbr/com/thomas/assistente/MainActivity$showQueue$adapter$1;->$r8$lambda$nUyo7ztGzi9xa8hNsVZlmTsY5Gw(Ljava/util/List;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/media3/session/MediaController;Landroid/view/View;)V

    return-void
.end method
