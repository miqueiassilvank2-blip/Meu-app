.class public final Lbr/com/thomas/assistente/HiddenSelectionActionClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.field private final activity:Lbr/com/thomas/assistente/MainActivity;
.field private final action:I
.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;I)V
    .locals 1
    :try_start_ctor
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HiddenSelectionActionClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    iput p2, p0, Lbr/com/thomas/assistente/HiddenSelectionActionClickListener;->action:I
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
    iget-object v0, p0, Lbr/com/thomas/assistente/HiddenSelectionActionClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    if-eqz v0, :click_done
    iget v1, p0, Lbr/com/thomas/assistente/HiddenSelectionActionClickListener;->action:I
    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->hiddenSelectionAction(I)V
    :click_done
    :try_end_click
    .catch Ljava/lang/Throwable; {:try_start_click .. :try_end_click} :click_catch
    return-void
    :click_catch
    move-exception v0
    return-void
.end method
