.class public Lbr/com/thomas/assistente/ShareSheetInfoApply;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ShareSheetInfoApply.java"

.field private final activity:Lbr/com/thomas/assistente/ShareSheetActivity;
.field private final title:Ljava/lang/String;

.method public constructor <init>(Lbr/com/thomas/assistente/ShareSheetActivity;Ljava/lang/String;)V
    .locals 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/ShareSheetInfoApply;->activity:Lbr/com/thomas/assistente/ShareSheetActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/ShareSheetInfoApply;->title:Ljava/lang/String;
    return-void
.end method

.method public run()V
    .locals 12
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/ShareSheetInfoApply;->activity:Lbr/com/thomas/assistente/ShareSheetActivity;
    iget-object v1, v0, Lbr/com/thomas/assistente/ShareSheetActivity;->cardTitleView:Landroid/widget/TextView;
    if-eqz v1, :done_0
    iget-object v2, p0, Lbr/com/thomas/assistente/ShareSheetInfoApply;->title:Ljava/lang/String;
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :done_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
