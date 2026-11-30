.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda334;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Ljava/text/Collator;

.field public final synthetic f$2:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public synthetic constructor <init>(ILjava/text/Collator;Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda334;->f$0:I

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda334;->f$1:Ljava/text/Collator;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda334;->f$2:Lbr/com/thomas/assistente/MainActivity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda334;->f$0:I

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda334;->f$1:Ljava/text/Collator;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda334;->f$2:Lbr/com/thomas/assistente/MainActivity;

    check-cast p1, Lbr/com/thomas/assistente/Track;

    check-cast p2, Lbr/com/thomas/assistente/Track;

    invoke-static {v0, v1, v2, p1, p2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$u2FZCh8avYsD0IJGGsIysTo7tQ0(ILjava/text/Collator;Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/Track;Lbr/com/thomas/assistente/Track;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
