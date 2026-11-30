.class public final Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->renderDownloadTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$renderDownloadTab$52\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6841:1\n1#2:6842\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J*\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0007H\u0016J*\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016J\u0012\u0010\u000c\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$renderDownloadTab$52",
        "Landroid/text/TextWatcher;",
        "beforeTextChanged",
        "",
        "s",
        "",
        "start",
        "",
        "count",
        "after",
        "onTextChanged",
        "before",
        "afterTextChanged",
        "Landroid/text/Editable;",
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

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 3871
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .line 3888
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .line 3872
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 4
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .line 3874
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSyncingDownloadFields$p(Lbr/com/thomas/assistente/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    const-string v1, ""

    :cond_1
    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->access$setDownloadSearchValue$p(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V

    .line 3875
    :cond_2
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSyncingDownloadFields$p(Lbr/com/thomas/assistente/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 3876
    :cond_3
    if-eqz p1, :cond_5

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v0, 0x1

    :goto_2
    const/16 v1, 0x8

    if-eqz v0, :cond_a

    .line 3877
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchLookupRunnable$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadHandler$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/os/Handler;

    move-result-object v2

    .line 6842
    .local v0, "p0\\1":Ljava/lang/Runnable;
    const/4 v3, 0x0

    .line 3877
    .local v3, "$i$a$-let-MainActivity$renderDownloadTab$52$onTextChanged$1\\1\\3877\\0":I
    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3878
    .end local v0    # "p0\\1":Ljava/lang/Runnable;
    .end local v3    # "$i$a$-let-MainActivity$renderDownloadTab$52$onTextChanged$1\\1\\3877\\0":I
    :cond_6
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchRecycler$p(Lbr/com/thomas/assistente/MainActivity;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 3879
    :cond_7
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchResultsHeader$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3880
    :cond_8
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchError$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3881
    :cond_9
    return-void

    .line 3883
    :cond_a
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchRecycler$p(Lbr/com/thomas/assistente/MainActivity;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 3884
    :cond_b
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchResultsHeader$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3885
    :cond_c
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getPopularHeader$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3886
    :cond_d
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$52;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x1f4

    invoke-static {v0, v1, v2, v3}, Lbr/com/thomas/assistente/MainActivity;->access$searchLookup(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;J)V

    .line 3887
    return-void
.end method
