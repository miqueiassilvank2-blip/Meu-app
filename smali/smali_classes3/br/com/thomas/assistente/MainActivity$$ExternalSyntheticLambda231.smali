.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda231;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Landroidx/media3/session/MediaController;

.field public final synthetic f$1:Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/session/MediaController;Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda231;->f$0:Landroidx/media3/session/MediaController;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda231;->f$1:Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda231;->f$0:Landroidx/media3/session/MediaController;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda231;->f$1:Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;

    invoke-static {v0, v1, p1}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$s2LBq1AGFdMgLWhbTXedDOC9cCM(Landroidx/media3/session/MediaController;Lbr/com/thomas/assistente/MainActivity$showQueue$listener$1;Landroid/content/DialogInterface;)V

    return-void
.end method
