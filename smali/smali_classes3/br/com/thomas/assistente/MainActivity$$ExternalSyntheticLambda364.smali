.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lbr/com/thomas/assistente/Track;

.field public final synthetic f$4:Lcom/google/common/util/concurrent/ListenableFuture;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/util/List;ILbr/com/thomas/assistente/Track;Lcom/google/common/util/concurrent/ListenableFuture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$1:Ljava/util/List;

    iput p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$2:I

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$3:Lbr/com/thomas/assistente/Track;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$4:Lcom/google/common/util/concurrent/ListenableFuture;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$1:Ljava/util/List;

    iget v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$2:I

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$3:Lbr/com/thomas/assistente/Track;

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda364;->f$4:Lcom/google/common/util/concurrent/ListenableFuture;

    invoke-static {v0, v1, v2, v3, v4}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$ybWaB6Qd8vVPJ68V_dYIGF2ZOTM(Lbr/com/thomas/assistente/MainActivity;Ljava/util/List;ILbr/com/thomas/assistente/Track;Lcom/google/common/util/concurrent/ListenableFuture;)V

    return-void
.end method
