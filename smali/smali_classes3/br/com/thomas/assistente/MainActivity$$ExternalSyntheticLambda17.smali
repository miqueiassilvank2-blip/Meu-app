.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda17;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda17;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda17;->f$2:Lbr/com/thomas/assistente/MainActivity;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda17;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda17;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda17;->f$2:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$U47ny6Z5ZuAtbUB4gPcVEVNmHuA(Ljava/lang/String;Ljava/lang/String;Lbr/com/thomas/assistente/MainActivity;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
