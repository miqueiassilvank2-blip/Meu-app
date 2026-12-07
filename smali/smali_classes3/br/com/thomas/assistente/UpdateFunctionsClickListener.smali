.class public final Lbr/com/thomas/assistente/UpdateFunctionsClickListener;
.super Ljava/lang/Object;
.source "UpdateFunctionsClickListener.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;

# instance fields
.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private completed:Z
.field private status:I

# direct methods
.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    const-string v1, "Atualizando funções..."
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;
    invoke-virtual {v0, p0}, Lbr/com/thomas/assistente/DownloadEngine;->executeUpdateTask(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method public run()V
    .locals 5

    :try_start_0
    iget-boolean v0, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->completed:Z
    if-eqz v0, :cond_work
    invoke-direct {p0}, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->showResult()V
    return-void

    :cond_work
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;
    move-result-object v0
    iget-object v1, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    invoke-virtual {v1}, Lbr/com/thomas/assistente/MainActivity;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    sget-object v2, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$NIGHTLY;->INSTANCE:Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$NIGHTLY;
    check-cast v2, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;
    invoke-virtual {v0, v1, v2}, Lcom/yausername/youtubedl_android/YoutubeDL;->updateYoutubeDL(Landroid/content/Context;Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;)Lcom/yausername/youtubedl_android/YoutubeDL$UpdateStatus;
    move-result-object v0
    sget-object v1, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateStatus;->ALREADY_UP_TO_DATE:Lcom/yausername/youtubedl_android/YoutubeDL$UpdateStatus;
    if-ne v0, v1, :cond_done
    const/4 v0, 0x2
    iput v0, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->status:I
    goto :cond_post

    :cond_done
    const/4 v0, 0x1
    iput v0, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->status:I
    :cond_post
    const/4 v0, 0x1
    iput-boolean v0, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->completed:Z
    iget-object v0, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    invoke-virtual {v0, p0}, Lbr/com/thomas/assistente/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void

    :catch_0
    move-exception v0
    const/4 v1, 0x3
    iput v1, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->status:I
    const/4 v1, 0x1
    iput-boolean v1, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->completed:Z
    :try_start_1
    iget-object v0, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    invoke-virtual {v0, p0}, Lbr/com/thomas/assistente/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1
    return-void
    :catch_1
    move-exception v0
    return-void
.end method

.method private showResult()V
    .locals 4

    :try_start_0
    iget v0, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->status:I
    const/4 v1, 0x2
    if-ne v0, v1, :cond_success
    const-string v1, "Já está atualizado"
    goto :cond_toast
    :cond_success
    const/4 v1, 0x3
    if-ne v0, v1, :cond_done
    const-string v1, "Falha ao atualizar. Verifique a internet"
    goto :cond_toast
    :cond_done
    const-string v1, "Funções atualizadas"
    :cond_toast
    iget-object v0, p0, Lbr/com/thomas/assistente/UpdateFunctionsClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
