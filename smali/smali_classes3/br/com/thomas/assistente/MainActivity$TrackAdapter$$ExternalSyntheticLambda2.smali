.class public final synthetic Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$1:Lbr/com/thomas/assistente/Track;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/Track;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda2;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda2;->f$1:Lbr/com/thomas/assistente/Track;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda2;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$TrackAdapter$$ExternalSyntheticLambda2;->f$1:Lbr/com/thomas/assistente/Track;

    invoke-static {v0, v1, p1}, Lbr/com/thomas/assistente/MainActivity$TrackAdapter;->$r8$lambda$MGEObMHjIVshF1mk6j6GZlRP1vw(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/Track;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
