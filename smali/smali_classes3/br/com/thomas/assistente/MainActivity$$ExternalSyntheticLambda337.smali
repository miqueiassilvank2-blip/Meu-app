.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda337;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/Track;

.field public final synthetic f$1:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/Track;Lbr/com/thomas/assistente/MainActivity;ZLandroid/widget/Button;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda337;->f$0:Lbr/com/thomas/assistente/Track;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda337;->f$1:Lbr/com/thomas/assistente/MainActivity;

    iput-boolean p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda337;->f$2:Z

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda337;->f$3:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda337;->f$0:Lbr/com/thomas/assistente/Track;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda337;->f$1:Lbr/com/thomas/assistente/MainActivity;

    iget-boolean v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda337;->f$2:Z

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda337;->f$3:Landroid/widget/Button;

    invoke-static {v0, v1, v2, v3}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$HoyMwMf6fTAqHVtpE1dWoXf_5N0(Lbr/com/thomas/assistente/Track;Lbr/com/thomas/assistente/MainActivity;ZLandroid/widget/Button;)V

    return-void
.end method
