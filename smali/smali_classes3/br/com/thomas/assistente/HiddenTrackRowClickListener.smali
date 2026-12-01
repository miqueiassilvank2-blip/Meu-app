.class public final Lbr/com/thomas/assistente/HiddenTrackRowClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private final trackId:Ljava/lang/String;
.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;)V
    .locals 1
    :try_start_ctor
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HiddenTrackRowClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/HiddenTrackRowClickListener;->trackId:Ljava/lang/String;
    :try_end_ctor
    .catch Ljava/lang/Throwable; {:try_start_ctor .. :try_end_ctor} :ctor_catch
    return-void
    :ctor_catch
    move-exception v0
    return-void
.end method
.method public onClick(Landroid/view/View;)V
    .locals 2
    :try_start_click
    iget-object v0, p0, Lbr/com/thomas/assistente/HiddenTrackRowClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    if-eqz v0, :click_done
    iget-object v1, p0, Lbr/com/thomas/assistente/HiddenTrackRowClickListener;->trackId:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->hiddenTrackRowClick(Ljava/lang/String;)V
    :click_done
    :try_end_click
    .catch Ljava/lang/Throwable; {:try_start_click .. :try_end_click} :click_catch
    return-void
    :click_catch
    move-exception v0
    return-void
.end method
