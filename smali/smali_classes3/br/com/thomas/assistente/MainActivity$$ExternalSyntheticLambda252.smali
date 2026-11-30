.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;

.field public final synthetic f$4:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Ljava/util/List;Landroid/widget/TextView;Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;Lbr/com/thomas/assistente/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$1:Ljava/util/List;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$3:Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;

    iput-object p5, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$4:Lbr/com/thomas/assistente/MainActivity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$1:Ljava/util/List;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$3:Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;

    iget-object v4, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda252;->f$4:Lbr/com/thomas/assistente/MainActivity;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$KIui02As2KP0dw4lVM8eZndoV0A(Landroid/content/SharedPreferences;Ljava/util/List;Landroid/widget/TextView;Lbr/com/thomas/assistente/MainActivity$showEqualizerScreen$curve$1;Lbr/com/thomas/assistente/MainActivity;II)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
