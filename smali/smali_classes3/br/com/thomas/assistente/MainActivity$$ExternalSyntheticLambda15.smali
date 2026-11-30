.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/util/concurrent/atomic/AtomicBoolean;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda15;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda15;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda15;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda15;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda15;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda15;->f$2:I

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$NyUfj5NBmlbK0HAcl-KNyBubhpo(Lbr/com/thomas/assistente/MainActivity;Ljava/util/concurrent/atomic/AtomicBoolean;I)V

    return-void
.end method
