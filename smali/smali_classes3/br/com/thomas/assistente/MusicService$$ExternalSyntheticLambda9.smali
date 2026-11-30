.class public final synthetic Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/MusicService;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:J

.field public final synthetic f$3:Landroidx/media3/exoplayer/ExoPlayer;

.field public final synthetic f$4:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;JLandroidx/media3/exoplayer/ExoPlayer;Landroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$0:Lbr/com/thomas/assistente/MusicService;

    iput-object p2, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$1:Ljava/util/List;

    iput-wide p3, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$2:J

    iput-object p5, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$3:Landroidx/media3/exoplayer/ExoPlayer;

    iput-object p6, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$4:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$0:Lbr/com/thomas/assistente/MusicService;

    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$1:Ljava/util/List;

    iget-wide v2, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$2:J

    iget-object v4, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$3:Landroidx/media3/exoplayer/ExoPlayer;

    iget-object v5, p0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;->f$4:Landroid/content/SharedPreferences;

    invoke-static/range {v0 .. v5}, Lbr/com/thomas/assistente/MusicService;->$r8$lambda$I739sPGqP-SreLJwHokzufF7lZY(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;JLandroidx/media3/exoplayer/ExoPlayer;Landroid/content/SharedPreferences;)V

    return-void
.end method
