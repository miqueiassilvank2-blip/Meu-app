.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda244;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MainActivity;

.field public final synthetic f$1:Lbr/com/thomas/assistente/SafeImageView;

.field public final synthetic f$2:Lbr/com/thomas/assistente/SafeImageView;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/SafeImageView;Lbr/com/thomas/assistente/SafeImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda244;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda244;->f$1:Lbr/com/thomas/assistente/SafeImageView;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda244;->f$2:Lbr/com/thomas/assistente/SafeImageView;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda244;->f$0:Lbr/com/thomas/assistente/MainActivity;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda244;->f$1:Lbr/com/thomas/assistente/SafeImageView;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda244;->f$2:Lbr/com/thomas/assistente/SafeImageView;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-static {v0, v1, v2, p1}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$v-k_Va1TZiYmqgqfpPGoLK4rf1U(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/SafeImageView;Lbr/com/thomas/assistente/SafeImageView;Landroid/graphics/Bitmap;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
