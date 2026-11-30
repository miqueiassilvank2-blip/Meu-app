.class public final Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$downloadReceiver$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6841:1\n295#2,2:6842\n295#2,2:6845\n295#2,2:6847\n1#3:6844\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$downloadReceiver$1\n*L\n343#1:6842,2\n364#1:6845,2\n365#1:6847,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$downloadReceiver$1",
        "Landroid/content/BroadcastReceiver;",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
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

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 332
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "intent"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 334
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "message"

    const-string v5, "item_id"

    const-string v6, ""

    const/4 v7, 0x0

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_b

    :sswitch_0
    const-string v1, "br.com.thomas.assistente.AUDIO_DOWNLOAD_ERROR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_b

    .line 386
    :cond_0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, v7}, Lbr/com/thomas/assistente/MainActivity;->access$setDownloadInProgress$p(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 387
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadProgressRow$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 388
    :cond_1
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadInfo$p(Lbr/com/thomas/assistente/MainActivity;)Lbr/com/thomas/assistente/DownloadInfo;

    move-result-object v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    move v2, v7

    :goto_0
    invoke-static {v0, v2}, Lbr/com/thomas/assistente/MainActivity;->access$updateDownloadButton(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 389
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$renderDownloadRecents(Lbr/com/thomas/assistente/MainActivity;)V

    .line 390
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadHistoryScreen$p(Lbr/com/thomas/assistente/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$showAllDownloadHistory(Lbr/com/thomas/assistente/MainActivity;)V

    .line 391
    :cond_3
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    move-object v1, v6

    :cond_4
    const-string v2, "detail"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_5

    goto :goto_1

    :cond_5
    move-object v6, v3

    :goto_1
    invoke-static {v0, v1, v6}, Lbr/com/thomas/assistente/MainActivity;->access$showDownloadError(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 392
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 393
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 394
    if-eqz v2, :cond_6

    .line 393
    nop

    .line 394
    nop

    .line 6844
    nop

    .local v2, "it\\8":Ljava/lang/String;
    const/4 v3, 0x0

    .line 394
    .local v3, "$i$a$-let-MainActivity$downloadReceiver$1$onReceive$1\\8\\394\\0":I
    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 393
    .end local v2    # "it\\8":Ljava/lang/String;
    .end local v3    # "$i$a$-let-MainActivity$downloadReceiver$1$onReceive$1\\8\\394\\0":I
    if-eqz v2, :cond_6

    goto :goto_2

    .line 395
    :cond_6
    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 392
    :goto_2
    invoke-static {v0, v1, v7, v2}, Lbr/com/thomas/assistente/MainActivity;->access$finishSearchQueueItem(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;ZLjava/lang/String;)V

    goto/16 :goto_b

    .line 334
    :sswitch_1
    const-string v1, "br.com.thomas.assistente.AUDIO_DOWNLOAD_QUEUE_ITEM"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto/16 :goto_b

    .line 341
    :cond_7
    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    move-object v0, v6

    .line 342
    .local v0, "id":Ljava/lang/String;
    :cond_8
    const-string v1, "state"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    goto :goto_3

    :cond_9
    move-object v6, v1

    .line 343
    .local v6, "state":Ljava/lang/String;
    :goto_3
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchBulkQueue$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$firstOrNull\\1":Ljava/lang/Iterable;
    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/4 v5, 0x0

    .line 6842
    .local v5, "$i$f$firstOrNull\\1\\343":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\1":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    .local v10, "it\\2":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    const/4 v11, 0x0

    .line 343
    .local v11, "$i$a$-firstOrNull-MainActivity$downloadReceiver$1$onReceive$item$1\\2\\6842\\0":I
    invoke-virtual {v10}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getUrl()Ljava/lang/String;

    move-result-object v12

    invoke-static {v4, v12}, Lbr/com/thomas/assistente/MainActivity;->access$searchVideoId(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 6842
    .end local v10    # "it\\2":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .end local v11    # "$i$a$-firstOrNull-MainActivity$downloadReceiver$1$onReceive$item$1\\2\\6842\\0":I
    if-eqz v10, :cond_a

    move-object v3, v9

    goto :goto_4

    .line 6843
    .end local v9    # "element\\1":Ljava/lang/Object;
    :cond_b
    nop

    .line 343
    .end local v1    # "$this$firstOrNull\\1":Ljava/lang/Iterable;
    .end local v5    # "$i$f$firstOrNull\\1\\343":I
    :goto_4
    move-object v1, v3

    check-cast v1, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    .line 344
    .local v1, "item":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    if-eqz v1, :cond_f

    .line 345
    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchItemStates$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/Map;

    move-result-object v3

    invoke-virtual {v1}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getUrl()Ljava/lang/String;

    move-result-object v4

    const-string v5, "baixando"

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    const-string v5, "downloading"

    goto :goto_5

    :cond_c
    const-string v5, "queued"

    :goto_5
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v3}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchBulkQueue$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    add-int/2addr v3, v2

    .line 347
    .local v3, "index":I
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchBulkRow$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v2

    if-eqz v2, :cond_d

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 348
    :cond_d
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchBulkProgress$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_e

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v4}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchBulkQueue$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v1}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getTitle()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Baixando "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " de "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " \u00b7 "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 349
    :cond_e
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchAdapter$p(Lbr/com/thomas/assistente/MainActivity;)Lbr/com/thomas/assistente/DownloadSearchAdapter;

    move-result-object v2

    if-eqz v2, :cond_f

    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->notifyDataSetChanged()V

    .line 351
    .end local v3    # "index":I
    :cond_f
    const-string v2, "erro"

    const-string v3, "cancelado"

    const-string v4, "conclu\u00eddo"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 352
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$renderDownloadRecents(Lbr/com/thomas/assistente/MainActivity;)V

    .line 353
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadHistoryScreen$p(Lbr/com/thomas/assistente/MainActivity;)Z

    move-result v2

    if-eqz v2, :cond_25

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v2}, Lbr/com/thomas/assistente/MainActivity;->access$showAllDownloadHistory(Lbr/com/thomas/assistente/MainActivity;)V

    .end local v0    # "id":Ljava/lang/String;
    .end local v1    # "item":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .end local v6    # "state":Ljava/lang/String;
    goto/16 :goto_b

    .line 334
    :sswitch_2
    const-string v1, "br.com.thomas.assistente.AUDIO_DOWNLOAD_COMPLETE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_b

    .line 375
    :cond_10
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, v7}, Lbr/com/thomas/assistente/MainActivity;->access$setDownloadInProgress$p(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 376
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadProgressRow$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 377
    :cond_11
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadProgress$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_12

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 378
    :cond_12
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadProgressText$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_13

    const-string v1, "100% \u00b7 Conclu\u00eddo"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 379
    :cond_13
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadInfo$p(Lbr/com/thomas/assistente/MainActivity;)Lbr/com/thomas/assistente/DownloadInfo;

    move-result-object v1

    if-eqz v1, :cond_14

    goto :goto_6

    :cond_14
    move v2, v7

    :goto_6
    invoke-static {v0, v2}, Lbr/com/thomas/assistente/MainActivity;->access$updateDownloadButton(Lbr/com/thomas/assistente/MainActivity;Z)V

    .line 380
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$reloadTracks(Lbr/com/thomas/assistente/MainActivity;)V

    .line 381
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$renderDownloadRecents(Lbr/com/thomas/assistente/MainActivity;)V

    .line 382
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadHistoryScreen$p(Lbr/com/thomas/assistente/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$showAllDownloadHistory(Lbr/com/thomas/assistente/MainActivity;)V

    .line 383
    :cond_15
    iget-object v6, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lbr/com/thomas/assistente/MainActivity;->finishSearchQueueItem$default(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;ZLjava/lang/String;ILjava/lang/Object;)V

    goto/16 :goto_b

    .line 334
    :sswitch_3
    const-string v1, "br.com.thomas.assistente.AUDIO_DOWNLOAD_QUEUE_REFRESH"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_b

    .line 357
    :cond_16
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$renderDownloadRecents(Lbr/com/thomas/assistente/MainActivity;)V

    .line 358
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadHistoryScreen$p(Lbr/com/thomas/assistente/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->access$showAllDownloadHistory(Lbr/com/thomas/assistente/MainActivity;)V

    goto/16 :goto_b

    .line 334
    :sswitch_4
    const-string v1, "br.com.thomas.assistente.AUDIO_DOWNLOAD_PROGRESS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_b

    .line 336
    :cond_17
    const-string v0, "progress"

    invoke-virtual {p2, v0, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 337
    .local v0, "percent":I
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadProgress$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object v1

    if-eqz v1, :cond_18

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 338
    :cond_18
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadProgressText$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_25

    const-string v2, "status"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_19

    goto :goto_7

    :cond_19
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_7
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_b

    .line 334
    .end local v0    # "percent":I
    :sswitch_5
    const-string v1, "br.com.thomas.assistente.AUDIO_DOWNLOAD_WARNING"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto/16 :goto_b

    .line 361
    :cond_1a
    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 363
    .local v0, "id":Ljava/lang/String;
    nop

    .line 362
    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1b

    goto :goto_8

    :cond_1b
    move-object v6, v1

    :goto_8
    check-cast v6, Ljava/lang/CharSequence;

    .line 363
    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 6844
    const/4 v1, 0x0

    .line 363
    .local v1, "$i$a$-ifBlank-MainActivity$downloadReceiver$1$onReceive$message$1\\3\\363\\0":I
    nop

    .end local v1    # "$i$a$-ifBlank-MainActivity$downloadReceiver$1$onReceive$message$1\\3\\363\\0":I
    const-string v6, "Download conclu\u00eddo sem capa embutida."

    :cond_1c
    check-cast v6, Ljava/lang/String;

    .line 362
    nop

    .line 364
    .local v6, "message":Ljava/lang/String;
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchResults$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$firstOrNull\\4":Ljava/lang/Iterable;
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/4 v4, 0x0

    .line 6845
    .local v4, "$i$f$firstOrNull\\4\\364":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element\\4":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    .local v9, "it\\5":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    const/4 v10, 0x0

    .line 364
    .local v10, "$i$a$-firstOrNull-MainActivity$downloadReceiver$1$onReceive$item$2\\5\\6845\\0":I
    invoke-virtual {v9}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getUrl()Ljava/lang/String;

    move-result-object v11

    invoke-static {v2, v11}, Lbr/com/thomas/assistente/MainActivity;->access$searchVideoId(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 6845
    .end local v9    # "it\\5":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .end local v10    # "$i$a$-firstOrNull-MainActivity$downloadReceiver$1$onReceive$item$2\\5\\6845\\0":I
    if-eqz v9, :cond_1d

    goto :goto_9

    .line 6846
    .end local v8    # "element\\4":Ljava/lang/Object;
    :cond_1e
    move-object v8, v3

    .line 364
    .end local v1    # "$this$firstOrNull\\4":Ljava/lang/Iterable;
    .end local v4    # "$i$f$firstOrNull\\4\\364":I
    :goto_9
    check-cast v8, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    if-nez v8, :cond_21

    .line 365
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchBulkQueue$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$firstOrNull\\6":Ljava/lang/Iterable;
    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/4 v4, 0x0

    .line 6847
    .local v4, "$i$f$firstOrNull\\6\\365":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_20

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element\\6":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    .local v9, "it\\7":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    const/4 v10, 0x0

    .line 365
    .local v10, "$i$a$-firstOrNull-MainActivity$downloadReceiver$1$onReceive$item$3\\7\\6847\\0":I
    invoke-virtual {v9}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getUrl()Ljava/lang/String;

    move-result-object v11

    invoke-static {v2, v11}, Lbr/com/thomas/assistente/MainActivity;->access$searchVideoId(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 6847
    .end local v9    # "it\\7":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .end local v10    # "$i$a$-firstOrNull-MainActivity$downloadReceiver$1$onReceive$item$3\\7\\6847\\0":I
    if-eqz v9, :cond_1f

    goto :goto_a

    .line 6848
    .end local v8    # "element\\6":Ljava/lang/Object;
    :cond_20
    move-object v8, v3

    .end local v1    # "$this$firstOrNull\\6":Ljava/lang/Iterable;
    .end local v4    # "$i$f$firstOrNull\\6\\365":I
    :goto_a
    check-cast v8, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    .line 364
    :cond_21
    nop

    .line 366
    .local v8, "item":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    if-eqz v8, :cond_22

    .line 367
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchItemWarnings$p(Lbr/com/thomas/assistente/MainActivity;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v8}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getSearchAdapter$p(Lbr/com/thomas/assistente/MainActivity;)Lbr/com/thomas/assistente/DownloadSearchAdapter;

    move-result-object v1

    if-eqz v1, :cond_25

    invoke-virtual {v1}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->notifyDataSetChanged()V

    goto :goto_b

    .line 369
    :cond_22
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadInfo$p(Lbr/com/thomas/assistente/MainActivity;)Lbr/com/thomas/assistente/DownloadInfo;

    move-result-object v1

    if-eqz v1, :cond_23

    invoke-virtual {v1}, Lbr/com/thomas/assistente/DownloadInfo;->getVideoId()Ljava/lang/String;

    move-result-object v3

    :cond_23
    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    .line 370
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadStatus$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_24

    move-object v2, v6

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 371
    :cond_24
    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$downloadReceiver$1;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$getDownloadStatus$p(Lbr/com/thomas/assistente/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_25

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 398
    .end local v0    # "id":Ljava/lang/String;
    .end local v6    # "message":Ljava/lang/String;
    .end local v8    # "item":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    :cond_25
    :goto_b
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x72591606 -> :sswitch_5
        -0x32252c91 -> :sswitch_4
        -0x1c5c4295 -> :sswitch_3
        -0x1a34bd85 -> :sswitch_2
        0x3490d263 -> :sswitch_1
        0x69be0fe6 -> :sswitch_0
    .end sparse-switch
.end method
