.class public final Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$renderDownloadTab$51\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6841:1\n1#2:6842\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J*\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0007H\u0016J*\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016J\u0012\u0010\u000c\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$renderDownloadTab$51",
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
.field final synthetic $platformPill:Landroid/widget/TextView;

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$XzzyVFYQi6VL1vuAMmZtpfRUuug(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->onTextChanged$lambda$1(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method constructor <init>(Lbr/com/thomas/assistente/MainActivity;Landroid/widget/TextView;)V
    .locals 0
    .param p1, "$receiver"    # Lbr/com/thomas/assistente/MainActivity;
    .param p2, "$platformPill"    # Landroid/widget/TextView;

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->$platformPill:Landroid/widget/TextView;

    .line 3815
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onTextChanged$lambda$1(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MainActivity;
    .param p1, "$link"    # Ljava/lang/String;
    .param p2, "$platform"    # Ljava/lang/String;
    .param p3, "$requestId"    # I

    .line 3866
    invoke-static {p0, p1, p2, p3}, Lbr/com/thomas/assistente/MainActivity;->access$fetchDownloadInfo(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .line 3869
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .line 3816
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 11
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .line 3818
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const-string v2, ""

    if-nez v1, :cond_1

    move-object v1, v2

    .line 3819
    .local v1, "link":Ljava/lang/String;
    :cond_1
    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    move-object v4, v0

    :goto_1
    if-nez v4, :cond_3

    move-object v4, v2

    :cond_3
    invoke-static {v3, v4}, Lbr/com/thomas/assistente/MainActivity;->access$setDownloadInputValue$p(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V

    .line 3820
    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$getSyncingDownloadFields$p(Lbr/com/thomas/assistente/MainActivity;)Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x8

    if-nez v3, :cond_e

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadSearchField$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/EditText;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    goto :goto_2

    :cond_4
    move-object v3, v0

    :goto_2
    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_6

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_5

    goto :goto_3

    :cond_5
    move v3, v5

    goto :goto_4

    :cond_6
    :goto_3
    move v3, v4

    :goto_4
    if-nez v3, :cond_e

    .line 3821
    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3, v4}, Lbr/com/thomas/assistente/MainActivity;->access$setSyncingDownloadFields$p(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 3822
    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadSearchField$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/EditText;

    move-result-object v3

    if-eqz v3, :cond_7

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3823
    :cond_7
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2, v5}, Lbr/com/thomas/assistente/MainActivity;->access$setSyncingDownloadFields$p(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 3824
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchLookupRunnable$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/lang/Runnable;

    move-result-object v2

    if-eqz v2, :cond_8

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadHandler$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/os/Handler;

    move-result-object v3

    .line 6842
    .local v2, "p0\\1":Ljava/lang/Runnable;
    const/4 v7, 0x0

    .line 3824
    .local v7, "$i$a$-let-MainActivity$renderDownloadTab$51$onTextChanged$1\\1\\3824\\0":I
    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3825
    .end local v2    # "p0\\1":Ljava/lang/Runnable;
    .end local v7    # "$i$a$-let-MainActivity$renderDownloadTab$51$onTextChanged$1\\1\\3824\\0":I
    :cond_8
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchFuture$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/concurrent/Future;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-interface {v2, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 3826
    :cond_9
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchResults$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 3827
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchAdapter$p(Lbr/com/thomas/assistente/MainActivity;)Lbr/com/thomas/assistente/DownloadSearchAdapter;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v2, v3}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->setItems(Ljava/util/List;)V

    .line 3828
    :cond_a
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchRecycler$p(Lbr/com/thomas/assistente/MainActivity;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-virtual {v2, v6}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 3829
    :cond_b
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchResultsHeader$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_c

    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    .line 3830
    :cond_c
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchLoading$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_d

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3831
    :cond_d
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchError$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3833
    :cond_e
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2, v0}, Lbr/com/thomas/assistente/MainActivity;->access$setDownloadLookupUrl$p(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V

    .line 3834
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getInfoRequest$p(Lbr/com/thomas/assistente/MainActivity;)I

    move-result v2

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    add-int/2addr v2, v4

    invoke-static {v3, v2}, Lbr/com/thomas/assistente/MainActivity;->access$setInfoRequest$p(Lbr/com/thomas/assistente/MainActivity;I)V

    .line 3835
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadLookup$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/lang/Runnable;

    move-result-object v2

    if-eqz v2, :cond_f

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadHandler$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/os/Handler;

    move-result-object v3

    .line 6842
    .local v2, "p0\\2":Ljava/lang/Runnable;
    const/4 v7, 0x0

    .line 3835
    .local v7, "$i$a$-let-MainActivity$renderDownloadTab$51$onTextChanged$2\\2\\3835\\0":I
    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3836
    .end local v2    # "p0\\2":Ljava/lang/Runnable;
    .end local v7    # "$i$a$-let-MainActivity$renderDownloadTab$51$onTextChanged$2\\2\\3835\\0":I
    :cond_f
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2, v0}, Lbr/com/thomas/assistente/MainActivity;->access$setDownloadInfo$p(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/DownloadInfo;)V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadCard$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_10
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, v5}, Lbr/com/thomas/assistente/MainActivity;->access$updateDownloadButton(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 3837
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadErrorArea$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3838
    :cond_11
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getLinkError$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3839
    :cond_12
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 3840
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getPopularHeader$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3841
    :cond_13
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchChipRow$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3842
    :cond_14
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadStatus$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_15

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_15
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->$platformPill:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3843
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchRecycler$p(Lbr/com/thomas/assistente/MainActivity;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 3844
    :cond_16
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchSelectionBar$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3845
    :cond_17
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchResultsHeader$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 3846
    :cond_18
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$renderSearchHistory(Lbr/com/thomas/assistente/MainActivity;)V

    .line 3847
    return-void

    .line 3849
    :cond_19
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getPopularHeader$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3850
    :cond_1a
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchRecycler$p(Lbr/com/thomas/assistente/MainActivity;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0, v6}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 3851
    :cond_1b
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchResultsHeader$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1c

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 3852
    :cond_1c
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchSelectionBar$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3853
    :cond_1d
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchError$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3854
    :cond_1e
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchChipRow$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3855
    :cond_1f
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getPopularHeader$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3856
    :cond_20
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->access$detectPlatform(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3857
    .local v0, "platform":Ljava/lang/String;
    if-nez v0, :cond_24

    .line 3858
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->$platformPill:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadStatus$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_21

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3859
    :cond_21
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadStatus$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_22

    const-string v3, "Link n\u00e3o reconhecido"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_22
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadStatus$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_23

    const v3, -0x8889

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_23
    return-void

    .line 3861
    :cond_24
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->$platformPill:Landroid/widget/TextView;

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3862
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const-string v3, "SoundCloud"

    const-string v6, "YouTube"

    sparse-switch v2, :sswitch_data_0

    :cond_25
    :goto_5
    goto :goto_6

    :sswitch_0
    const-string v2, "Instagram"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    goto :goto_5

    :cond_26
    const v2, -0x3ba555

    goto :goto_7

    :sswitch_1
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_27

    goto :goto_5

    :cond_27
    const v2, -0x8900

    goto :goto_7

    :sswitch_2
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const v2, -0xbabb

    goto :goto_7

    :sswitch_3
    const-string v2, "TikTok"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    goto :goto_5

    :cond_28
    const v2, -0xb62830

    goto :goto_7

    :goto_6
    const v2, -0xb56101

    .line 3863
    .local v2, "color":I
    :goto_7
    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->$platformPill:Landroid/widget/TextView;

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->$platformPill:Landroid/widget/TextView;

    iget-object v8, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const v9, 0x331c1c1e

    const/16 v10, 0x18

    invoke-static {v8, v9, v10}, Lbr/com/thomas/assistente/MainActivity;->access$roundBg(Lbr/com/thomas/assistente/MainActivity;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    check-cast v8, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->$platformPill:Landroid/widget/TextView;

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3864
    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v7}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadStatus$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v7

    if-eqz v7, :cond_29

    const-string v8, "Buscando informa\u00e7\u00f5es\u2026"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_29
    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v7}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadStatus$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v7

    if-eqz v7, :cond_2a

    sget-object v8, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v9, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v9, Landroid/content/Context;

    invoke-virtual {v8, v9}, Lbr/com/thomas/assistente/AppTheme;->textSecondary(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2a
    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v7}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadStatus$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v7

    if-eqz v7, :cond_2b

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3865
    :cond_2b
    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v7}, Lbr/com/thomas/assistente/MainActivity;->access$getInfoRequest$p(Lbr/com/thomas/assistente/MainActivity;)I

    move-result v7

    add-int/2addr v7, v4

    invoke-static {v5, v7}, Lbr/com/thomas/assistente/MainActivity;->access$setInfoRequest$p(Lbr/com/thomas/assistente/MainActivity;I)V

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v4}, Lbr/com/thomas/assistente/MainActivity;->access$getInfoRequest$p(Lbr/com/thomas/assistente/MainActivity;)I

    move-result v4

    .line 3866
    .local v4, "requestId":I
    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    new-instance v8, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51$$ExternalSyntheticLambda0;

    invoke-direct {v8, v7, v1, v0, v4}, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v5, v8}, Lbr/com/thomas/assistente/MainActivity;->access$setDownloadLookup$p(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/Runnable;)V

    .line 3867
    iget-object v5, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v5}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadHandler$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/os/Handler;

    move-result-object v5

    iget-object v7, p0, Lbr/com/thomas/assistente/MainActivity$renderDownloadTab$51;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v7}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadLookup$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/lang/Runnable;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2d

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_8

    :cond_2c
    const-wide/16 v8, 0x1c2

    goto :goto_9

    :cond_2d
    :goto_8
    const-wide/16 v8, 0x78

    :goto_9
    invoke-virtual {v5, v7, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3868
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6aaf5b06 -> :sswitch_3
        0x280d3723 -> :sswitch_2
        0x60da5286 -> :sswitch_1
        0x792b2792 -> :sswitch_0
    .end sparse-switch
.end method
