.class public final Lbr/com/thomas/assistente/MainActivity$trackScrollPosition$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->trackScrollPosition(Landroidx/recyclerview/widget/RecyclerView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$trackScrollPosition$1",
        "Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;",
        "onScrollStateChanged",
        "",
        "recyclerView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "newState",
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
.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$trackScrollPosition$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 173
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 6
    .param p1, "recyclerView"    # Landroidx/recyclerview/widget/RecyclerView;
    .param p2, "newState"    # I

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 175
    if-nez p2, :cond_3

    .line 176
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v1, :cond_0

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 177
    .local v0, "lm":Landroidx/recyclerview/widget/LinearLayoutManager;
    :cond_1
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v1

    .line 178
    .local v1, "pos":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$trackScrollPosition$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getListPositions$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/Map;

    move-result-object v2

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$trackScrollPosition$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$listKey(Lbr/com/thomas/assistente/MainActivity;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lbr/com/thomas/assistente/MainActivity$ListPosition;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v5

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    invoke-direct {v4, v1, v5}, Lbr/com/thomas/assistente/MainActivity$ListPosition;-><init>(II)V

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    .end local v0    # "lm":Landroidx/recyclerview/widget/LinearLayoutManager;
    .end local v1    # "pos":I
    :cond_3
    return-void
.end method
