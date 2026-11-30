.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda308;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda308;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iput p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda308;->f$1:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda308;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iget v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda308;->f$1:I

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, v1, p1, p2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$WDiOTTDqZQ0kacddNRegQr7KOsE(Lbr/com/thomas/assistente/MainActivity;III)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
