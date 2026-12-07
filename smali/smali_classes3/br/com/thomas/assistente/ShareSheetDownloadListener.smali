.class public Lbr/com/thomas/assistente/ShareSheetDownloadListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "ShareSheetDownloadListener.java"

.field private final activity:Lbr/com/thomas/assistente/ShareSheetActivity;
.field private final url:Ljava/lang/String;
.field private final title:Ljava/lang/String;
.field private final videoId:Ljava/lang/String;

.method public constructor <init>(Lbr/com/thomas/assistente/ShareSheetActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    :try_start_0
    iput-object p1, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->activity:Lbr/com/thomas/assistente/ShareSheetActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->url:Ljava/lang/String;
    iput-object p3, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->title:Ljava/lang/String;
    move-object/from16 v0, p4
    iput-object v0, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->videoId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 12
    .param p1, "view"    # Landroid/view/View;
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->activity:Lbr/com/thomas/assistente/ShareSheetActivity;
    new-instance v1, Landroid/content/Intent;
    const-class v2, Lbr/com/thomas/assistente/AudioDownloadService;
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v2, "br.com.thomas.assistente.DOWNLOAD_AUDIO"
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "url"
    iget-object v3, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->url:Ljava/lang/String;
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "title"
    iget-object v3, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->activity:Lbr/com/thomas/assistente/ShareSheetActivity;
    iget-object v3, v3, Lbr/com/thomas/assistente/ShareSheetActivity;->videoTitle:Ljava/lang/String;
    if-eqz v3, :use_original_title_0
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    if-nez v4, :title_extra_ready_0
    :use_original_title_0
    iget-object v3, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->title:Ljava/lang/String;
    :title_extra_ready_0
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "channel"
    iget-object v3, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->activity:Lbr/com/thomas/assistente/ShareSheetActivity;
    iget-object v3, v3, Lbr/com/thomas/assistente/ShareSheetActivity;->videoChannel:Ljava/lang/String;
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "artist"
    iget-object v3, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->activity:Lbr/com/thomas/assistente/ShareSheetActivity;
    iget-object v3, v3, Lbr/com/thomas/assistente/ShareSheetActivity;->videoChannel:Ljava/lang/String;
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "platform"
    const-string v3, "youtube"
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "origin"
    const-string v3, "share"
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "video_id"
    iget-object v3, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->videoId:Ljava/lang/String;
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    const-string v2, "thumbnail"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "https://i.ytimg.com/vi/"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v4, p0, Lbr/com/thomas/assistente/ShareSheetDownloadListener;->videoId:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "/hqdefault.jpg"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 0x1a
    if-lt v2, v3, :legacy_start_0
    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V
    goto :started_0
    :legacy_start_0
    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :started_0
    const-string v1, "Download iniciado"
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    invoke-virtual {v0}, Lbr/com/thomas/assistente/ShareSheetActivity;->finish()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
