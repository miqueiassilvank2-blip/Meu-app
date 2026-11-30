.class public final synthetic Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MusicService;

.field public final synthetic f$1:Landroidx/media3/common/Player;

.field public final synthetic f$2:I

.field public final synthetic f$3:J

.field public final synthetic f$4:Lbr/com/thomas/assistente/Track;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MusicService;Landroidx/media3/common/Player;IJLbr/com/thomas/assistente/Track;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$0:Lbr/com/thomas/assistente/MusicService;

    iput-object p2, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$1:Landroidx/media3/common/Player;

    iput p3, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$2:I

    iput-wide p4, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$3:J

    iput-object p6, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$4:Lbr/com/thomas/assistente/Track;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$0:Lbr/com/thomas/assistente/MusicService;

    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$1:Landroidx/media3/common/Player;

    iget v2, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$2:I

    iget-wide v3, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$3:J

    iget-object v5, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;->f$4:Lbr/com/thomas/assistente/Track;

    move-object v6, p1

    check-cast v6, Landroid/graphics/Bitmap;

    invoke-static/range {v0 .. v6}, Lbr/com/thomas/assistente/MusicService;->$r8$lambda$Ur9fuPKuXi5wFG2davTeVtvBMKM(Lbr/com/thomas/assistente/MusicService;Landroidx/media3/common/Player;IJLbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
