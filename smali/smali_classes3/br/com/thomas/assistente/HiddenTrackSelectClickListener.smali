.class public final Lbr/com/thomas/assistente/HiddenTrackSelectClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private final button:Landroid/widget/TextView;
.field private final trackId:Ljava/lang/String;
.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HiddenTrackSelectClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/HiddenTrackSelectClickListener;->button:Landroid/widget/TextView;
    iput-object p3, p0, Lbr/com/thomas/assistente/HiddenTrackSelectClickListener;->trackId:Ljava/lang/String;
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .locals 3
    :try_start_listener
    iget-object v0, p0, Lbr/com/thomas/assistente/HiddenTrackSelectClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iget-object v1, p0, Lbr/com/thomas/assistente/HiddenTrackSelectClickListener;->button:Landroid/widget/TextView;
    iget-object v2, p0, Lbr/com/thomas/assistente/HiddenTrackSelectClickListener;->trackId:Ljava/lang/String;
    if-eqz v0, :listener_done
    if-eqz v1, :listener_done
    if-eqz v2, :listener_done
    invoke-virtual {v0, v1, v2}, Lbr/com/thomas/assistente/MainActivity;->toggleHiddenTrackSelection(Landroid/widget/TextView;Ljava/lang/String;)V
    :listener_done
    :try_end_listener
    .catch Ljava/lang/Throwable; {:try_start_listener .. :try_end_listener} :listener_catch
    return-void
    :listener_catch
    move-exception v0
    return-void
.end method
