.class public final Lbr/com/thomas/assistente/HideTracksClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private final activity:Lbr/com/thomas/assistente/MainActivity;

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1
    iget-object v0, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->hideSelectedTracks()V
    return-void
.end method
