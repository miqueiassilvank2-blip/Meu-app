.class public final Lbr/com/thomas/assistente/HiddenTrackLongClickListener;
.super Ljava/lang/Object;
.source "HiddenTrackLongClickListener.kt"

# interfaces
.implements Landroid/view/View$OnLongClickListener;

.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private final trackId:Ljava/lang/String;

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V
    .locals 1
    :try_start_long_ctor
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HiddenTrackLongClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/HiddenTrackLongClickListener;->trackId:Ljava/lang/String;
    :try_end_long_ctor
    .catch Ljava/lang/Throwable; {:try_start_long_ctor .. :try_end_long_ctor} :long_ctor_catch
    return-void
    :long_ctor_catch
    move-exception v0
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 4
    :try_start_long_click
    if-eqz p1, :long_click_false
    new-instance v0, Lbr/com/thomas/assistente/HiddenTrackMenuClickListener;
    iget-object v1, p0, Lbr/com/thomas/assistente/HiddenTrackLongClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iget-object v2, p0, Lbr/com/thomas/assistente/HiddenTrackLongClickListener;->trackId:Ljava/lang/String;
    invoke-direct {v0, v1, v2}, Lbr/com/thomas/assistente/HiddenTrackMenuClickListener;-><init>(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V
    invoke-virtual {v0, p1}, Lbr/com/thomas/assistente/HiddenTrackMenuClickListener;->onClick(Landroid/view/View;)V
    const/4 v0, 0x1
    goto :long_click_return
    :long_click_false
    const/4 v0, 0x0
    :long_click_return
    :try_end_long_click
    .catch Ljava/lang/Throwable; {:try_start_long_click .. :try_end_long_click} :long_click_catch
    return v0
    :long_click_catch
    move-exception v1
    const/4 v0, 0x1
    return v0
.end method
