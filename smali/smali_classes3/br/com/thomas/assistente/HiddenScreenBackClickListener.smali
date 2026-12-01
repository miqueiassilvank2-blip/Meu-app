.class public final Lbr/com/thomas/assistente/HiddenScreenBackClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private final activity:Lbr/com/thomas/assistente/MainActivity;

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 1
    :try_start_back_ctor
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HiddenScreenBackClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    :try_end_back_ctor
    .catch Ljava/lang/Throwable; {:try_start_back_ctor .. :try_end_back_ctor} :back_ctor_catch
    return-void
    :back_ctor_catch
    move-exception v0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    :try_start_back_click
    iget-object v0, p0, Lbr/com/thomas/assistente/HiddenScreenBackClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    if-eqz v0, :back_click_done
    invoke-virtual {v0}, Lbr/com/thomas/assistente/MainActivity;->closeHiddenTracksScreen()V
    :back_click_done
    :try_end_back_click
    .catch Ljava/lang/Throwable; {:try_start_back_click .. :try_end_back_click} :back_click_catch
    return-void
    :back_click_catch
    move-exception v0
    return-void
.end method
