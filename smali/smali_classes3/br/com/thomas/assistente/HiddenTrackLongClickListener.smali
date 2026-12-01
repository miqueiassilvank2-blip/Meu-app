.class public final Lbr/com/thomas/assistente/HiddenTrackLongClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private final trackId:Ljava/lang/String;
.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V
    .locals 1
    :try_start_ctor
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HiddenTrackLongClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/HiddenTrackLongClickListener;->trackId:Ljava/lang/String;
    :try_end_ctor
    .catch Ljava/lang/Throwable; {:try_start_ctor .. :try_end_ctor} :ctor_catch
    return-void
    :ctor_catch
    move-exception v0
    return-void
.end method
.method public onLongClick(Landroid/view/View;)Z
    .locals 3
    :try_start_long
    if-eqz p1, :long_false
    iget-object v0, p0, Lbr/com/thomas/assistente/HiddenTrackLongClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    if-eqz v0, :long_false
    iget-object v1, p0, Lbr/com/thomas/assistente/HiddenTrackLongClickListener;->trackId:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->hiddenTrackLongClick(Ljava/lang/String;)V
    const/4 v0, 0x1
    goto :long_return
    :long_false
    const/4 v0, 0x0
    :long_return
    :try_end_long
    .catch Ljava/lang/Throwable; {:try_start_long .. :try_end_long} :long_catch
    return v0
    :long_catch
    move-exception v1
    const/4 v0, 0x1
    return v0
.end method
