.class public final Lbr/com/thomas/assistente/RestoreHiddenTracksClickListener;
.super Ljava/lang/Object;
.source "RestoreHiddenTracksClickListener.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;

.field private final activity:Lbr/com/thomas/assistente/MainActivity;

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/RestoreHiddenTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    :try_start_listener
    iget-object v0, p0, Lbr/com/thomas/assistente/RestoreHiddenTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    if-eqz v0, :listener_done
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->restoreHiddenTracks()V
    :listener_done
    :try_end_listener
    .catch Ljava/lang/Throwable; {:try_start_listener .. :try_end_listener} :listener_catch
    return-void
    :listener_catch
    move-exception v1
    return-void
.end method
