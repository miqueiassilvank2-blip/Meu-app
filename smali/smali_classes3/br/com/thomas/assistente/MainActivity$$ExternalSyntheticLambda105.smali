.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda105;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$1:Lbr/com/thomas/assistente/PlaylistEntity;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/PlaylistEntity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda105;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda105;->f$1:Lbr/com/thomas/assistente/PlaylistEntity;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda105;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda105;->f$1:Lbr/com/thomas/assistente/PlaylistEntity;

    invoke-static {v0, v1, p1}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$S0kVTbidbk24JYm0ReueWbG4ue8(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/PlaylistEntity;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
