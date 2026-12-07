.class public final Lbr/com/thomas/assistente/ShareDownloadListener;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private final url:Ljava/lang/String;

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/ShareDownloadListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/ShareDownloadListener;->url:Ljava/lang/String;
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    :try_start_listener
    iget-object v0, p0, Lbr/com/thomas/assistente/ShareDownloadListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iget-object v1, p0, Lbr/com/thomas/assistente/ShareDownloadListener;->url:Ljava/lang/String;
    if-eqz v1, :listener_cancel
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->submitDownloadQuery()V
    const-string v1, "Download iniciado"
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    goto :listener_end
    :listener_cancel
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->clearSharedDownloadField()V
    :try_end_listener
    .catch Ljava/lang/Throwable; {:try_start_listener .. :try_end_listener} :catch_listener
    :catch_listener
    move-exception v0
    :listener_end
    return-void
.end method
