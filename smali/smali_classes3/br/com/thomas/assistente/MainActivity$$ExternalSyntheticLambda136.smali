.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda136;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda136;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda136;->f$0:Ljava/util/List;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    check-cast p3, Ljava/lang/String;

    invoke-static {v0, p1, v1, v2, p3}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$cLBbAlymfGpCIjQ71TT5cVPpH8o(Ljava/util/List;FJLjava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
