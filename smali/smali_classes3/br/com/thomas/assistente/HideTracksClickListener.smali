.class public final Lbr/com/thomas/assistente/HideTracksClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private final action:I

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 1
    const/4 v0, 0x0
    invoke-direct {p0, p1, v0}, Lbr/com/thomas/assistente/HideTracksClickListener;-><init>(Lbr/com/thomas/assistente/MainActivity;I)V
    return-void
.end method

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iput p2, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->action:I
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    iget-object v0, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iget v1, p0, Lbr/com/thomas/assistente/HideTracksClickListener;->action:I
    packed-switch v1, :pswitch_data
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->hideSelectedTracks()V
    return-void
    :pswitch_0
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->restoreHiddenTracks()V
    return-void
    :pswitch_1
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->closeHiddenTracksScreen()V
    return-void
    :pswitch_data
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
