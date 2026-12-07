.class public final Lbr/com/thomas/assistente/ShareDownloadListener;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private final activity:Lbr/com/thomas/assistente/MainActivity;

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    :try_start_listener_ctor
    iput-object p1, p0, Lbr/com/thomas/assistente/ShareDownloadListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    :try_end_listener_ctor
    .catch Ljava/lang/Throwable; {:try_start_listener_ctor .. :try_end_listener_ctor} :catch_listener_ctor
    return-void
    :catch_listener_ctor
    move-exception v0
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 12
    :try_start_listener_click
    iget-object v0, p0, Lbr/com/thomas/assistente/ShareDownloadListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    const/4 v1, -0x1
    if-ne p2, v1, :listener_cancel
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->runShareDownload()V
    goto :listener_done
    :listener_cancel
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->clearShareField()V
    :listener_done
    :try_end_listener_click
    .catch Ljava/lang/Throwable; {:try_start_listener_click .. :try_end_listener_click} :catch_listener_click
    return-void
    :catch_listener_click
    move-exception v0
    return-void
.end method
