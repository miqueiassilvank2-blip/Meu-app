.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda141;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$2:Lbr/com/thomas/assistente/Track;

.field public final synthetic f$3:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(ZLbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/Track;Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda141;->f$0:Z

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda141;->f$1:Lbr/com/thomas/assistente/MainActivity;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda141;->f$2:Lbr/com/thomas/assistente/Track;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda141;->f$3:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-boolean v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda141;->f$0:Z

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda141;->f$1:Lbr/com/thomas/assistente/MainActivity;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda141;->f$2:Lbr/com/thomas/assistente/Track;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda141;->f$3:Landroid/net/Uri;

    invoke-static {v0, v1, v2, v3}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$YWwHCrV2k7PTXStmkcLVROscbqk(ZLbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/Track;Landroid/net/Uri;)V

    return-void
.end method
