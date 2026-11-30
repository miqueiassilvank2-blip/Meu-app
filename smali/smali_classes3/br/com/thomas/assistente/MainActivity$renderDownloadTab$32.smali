.class public final Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$32;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->renderDownloadTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$renderDownloadTab$32",
        "Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;",
        "onScrolled",
        "",
        "rv",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "dx",
        "",
        "dy",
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

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$32;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 3729
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 3
    .param p1, "rv"    # Landroidx/recyclerview/widget/RecyclerView;
    .param p2, "dx"    # I
    .param p3, "dy"    # I

    const-string v0, "rv"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3731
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

    .line 3732
    .local v0, "lm":Landroidx/recyclerview/widget/LinearLayoutManager;
    :cond_1
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v1

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$32;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchResults$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    if-lt v1, v2, :cond_2

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$32;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$loadNextSearchPage(Lbr/com/thomas/assistente/MainActivity;)V

    .line 3733
    :cond_2
    return-void
.end method
