.class public final Lbr/com/thomas/assistente/HideTracksClickListener;
.super Ljava/lang/Object;
.source "HideTracksClickListener.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private final trackId:Ljava/lang/String;

# direct methods
.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    const/4 p1, 0x0
    iput-object p1, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->trackId:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->trackId:Ljava/lang/String;
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    :try_start_click
    iget-object v0, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    if-eqz v0, :done
    iget-object v1, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->trackId:Ljava/lang/String;
    if-eqz v1, :hide_selected
    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->playHiddenTrack(Ljava/lang/String;)V
    goto :done
    :hide_selected
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->hideSelectedTracks()V
    :done
    :try_end_click
    .catch Ljava/lang/Throwable; {:try_start_click .. :try_end_click} :click_catch
    return-void
    :click_catch
    move-exception v0
    return-void
.end method
