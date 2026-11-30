.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$1:Lbr/com/thomas/assistente/Track;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/Track;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda1;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda1;->f$1:Lbr/com/thomas/assistente/Track;

    iput-boolean p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda1;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda1;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda1;->f$1:Lbr/com/thomas/assistente/Track;

    iget-boolean v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda1;->f$2:Z

    invoke-static {v0, v1, v2, p1, p2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$oMl-FlEhK_LbcuqhWuVnB_OfKtg(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/Track;ZLandroid/content/DialogInterface;I)V

    return-void
.end method
