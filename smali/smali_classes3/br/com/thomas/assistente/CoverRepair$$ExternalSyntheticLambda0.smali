.class public final synthetic Lbr/com/thomas/assistente/CoverRepair$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/CoverRepair$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepair$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    invoke-static {v0}, Lbr/com/thomas/assistente/CoverRepair;->$r8$lambda$ykZwZuQi3NvqAXehb0JE96lMGBQ(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
