.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda998;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.field private final synthetic f$0:Lbr/com/thomas/assistente/MainActivity;
.field private final synthetic f$1:Ljava/util/LinkedHashSet;
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;Ljava/util/LinkedHashSet;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda998;->f$0:Lbr/com/thomas/assistente/MainActivity;
    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda998;->f$1:Ljava/util/LinkedHashSet;
    return-void
.end method
.method public final onClick(Landroid/view/View;)V
    .locals 1
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda998;->f$0:Lbr/com/thomas/assistente/MainActivity;
    iget-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda998;->f$1:Ljava/util/LinkedHashSet;
    invoke-virtual {v0, p1}, Lbr/com/thomas/assistente/MainActivity;->showSelectedHiddenTracks(Ljava/util/LinkedHashSet;)V
    return-void
.end method
