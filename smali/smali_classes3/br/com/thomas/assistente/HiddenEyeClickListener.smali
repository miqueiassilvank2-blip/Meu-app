.class public final Lbr/com/thomas/assistente/HiddenEyeClickListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private final activity:Lbr/com/thomas/assistente/MainActivity;

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/HiddenEyeClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 12
    :try_start_eye_click
    iget-object v0, p0, Lbr/com/thomas/assistente/HiddenEyeClickListener;->activity:Lbr/com/thomas/assistente/MainActivity;
    invoke-static {v0}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$X4WDm7V-KZ4fQVuWE3PuEK3kgRo(Lbr/com/thomas/assistente/MainActivity;)Lkotlin/Unit;
    :try_end_eye_click
    .catch Ljava/lang/Throwable; {:try_start_eye_click .. :try_end_eye_click} :eye_click_catch
    return-void
    :eye_click_catch
    move-exception v0
    return-void
.end method
