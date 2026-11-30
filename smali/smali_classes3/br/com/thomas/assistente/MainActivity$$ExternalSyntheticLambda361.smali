.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda361;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/session/MediaController;

.field public final synthetic f$1:Landroid/graphics/Bitmap;

.field public final synthetic f$2:Lbr/com/thomas/assistente/Track;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/session/MediaController;Landroid/graphics/Bitmap;Lbr/com/thomas/assistente/Track;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda361;->f$0:Landroidx/media3/session/MediaController;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda361;->f$1:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda361;->f$2:Lbr/com/thomas/assistente/Track;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda361;->f$0:Landroidx/media3/session/MediaController;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda361;->f$1:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda361;->f$2:Lbr/com/thomas/assistente/Track;

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$ZUR9Vc0Q682L_fNDPDusRL7wsPg(Landroidx/media3/session/MediaController;Landroid/graphics/Bitmap;Lbr/com/thomas/assistente/Track;)V

    return-void
.end method
