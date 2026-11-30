.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$2:Lbr/com/thomas/assistente/PlaylistEntity;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/PlaylistEntity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda9;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda9;->f$1:Lbr/com/thomas/assistente/MainActivity;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda9;->f$2:Lbr/com/thomas/assistente/PlaylistEntity;

    iput p4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda9;->f$3:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda9;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda9;->f$1:Lbr/com/thomas/assistente/MainActivity;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda9;->f$2:Lbr/com/thomas/assistente/PlaylistEntity;

    iget v3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda9;->f$3:I

    invoke-static {v0, v1, v2, v3, p1}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$GbYwtvr4wMHVoShj2EnCn_CQO3s(Landroid/widget/TextView;Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/PlaylistEntity;ILandroid/view/View;)V

    return-void
.end method
