.class public final Lbr/com/thomas/assistente/MusicService;
.super Landroidx/media3/session/MediaSessionService;
.source "MusicService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbr/com/thomas/assistente/MusicService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMusicService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicService.kt\nbr/com/thomas/assistente/MusicService\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,267:1\n1563#2:268\n1634#2,3:269\n1617#2,9:274\n1869#2:283\n1870#2:285\n1626#2:286\n1740#2,3:288\n1208#2,2:291\n1236#2,4:293\n1208#2,2:297\n1236#2,4:299\n1563#2:303\n1634#2,3:304\n1208#2,2:307\n1236#2,4:309\n1563#2:313\n1634#2,3:314\n1208#2,2:317\n1236#2,4:319\n1617#2,9:323\n1869#2:332\n1870#2:334\n1626#2:335\n360#2,7:336\n1999#2,14:343\n295#2,2:357\n37#3,2:272\n1#4:284\n1#4:287\n1#4:333\n1#4:359\n*S KotlinDebug\n*F\n+ 1 MusicService.kt\nbr/com/thomas/assistente/MusicService\n*L\n116#1:268\n116#1:269,3\n123#1:274,9\n123#1:283\n123#1:285\n123#1:286\n206#1:288,3\n213#1:291,2\n213#1:293,4\n214#1:297,2\n214#1:299,4\n215#1:303\n215#1:304,3\n132#1:307,2\n132#1:309,4\n134#1:313\n134#1:314,3\n126#1:317,2\n126#1:319,4\n127#1:323,9\n127#1:332\n127#1:334\n127#1:335\n128#1:336,7\n181#1:343,14\n193#1:357,2\n116#1:272,2\n123#1:284\n127#1:333\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u009b\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0004*\u0003\u0013 #\u0008\u0007\u0018\u0000 R2\u00020\u0001:\u0001RB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010%\u001a\u00020&H\u0016J\u0008\u0010\'\u001a\u00020&H\u0002J\u0008\u0010(\u001a\u00020&H\u0002J\u0010\u0010)\u001a\u00020&2\u0006\u0010*\u001a\u00020+H\u0002J\u0010\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020\u0017H\u0002J\u0010\u0010/\u001a\u00020\u000b2\u0006\u00100\u001a\u00020\u000bH\u0002J\u0008\u00101\u001a\u00020&H\u0002J\u001f\u00102\u001a\u00020&2\u0008\u00103\u001a\u0004\u0018\u00010\t2\u0008\u0008\u0002\u00104\u001a\u00020\u000f\u00a2\u0006\u0002\u00105J\u0006\u00106\u001a\u00020\rJ\u0012\u00107\u001a\u00020&2\u0008\u00108\u001a\u0004\u0018\u000109H\u0016J\u0008\u0010:\u001a\u00020&H\u0016J\u0012\u0010;\u001a\u0004\u0018\u00010\u00072\u0006\u0010<\u001a\u00020=H\u0016J\"\u0010>\u001a\u00020\t2\u0008\u0010?\u001a\u0004\u0018\u0001092\u0006\u0010@\u001a\u00020\t2\u0006\u0010A\u001a\u00020\tH\u0016J\u0016\u0010B\u001a\u00020\u000f2\u000c\u0010C\u001a\u0008\u0012\u0004\u0012\u00020&0DH\u0002J\u001e\u0010E\u001a\u00020&2\u000c\u0010F\u001a\u0008\u0012\u0004\u0012\u00020\u00170G2\u0006\u0010H\u001a\u00020\u0017H\u0002J\u0008\u0010I\u001a\u00020&H\u0002J$\u0010J\u001a\u00020&2\u0008\u0010.\u001a\u0004\u0018\u00010\u00172\u0006\u0010K\u001a\u00020\u000f2\u0008\u0010L\u001a\u0004\u0018\u00010MH\u0002J\u000c\u0010N\u001a\u00020O*\u00020MH\u0002J\u0018\u0010P\u001a\u00020\t2\u0006\u0010.\u001a\u00020\u00172\u0006\u0010Q\u001a\u00020\u000bH\u0002R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0014R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u00170\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010!R\u0010\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010$\u00a8\u0006S"
    }
    d2 = {
        "Lbr/com/thomas/assistente/MusicService;",
        "Landroidx/media3/session/MediaSessionService;",
        "<init>",
        "()V",
        "equalizerManager",
        "Lbr/com/thomas/assistente/EqualizerManager;",
        "session",
        "Landroidx/media3/session/MediaSession;",
        "artworkRequest",
        "",
        "countedTrackId",
        "",
        "countedPlayedMs",
        "",
        "countRecorded",
        "",
        "lastSamplePosition",
        "lastSampleAt",
        "countPlayback",
        "br/com/thomas/assistente/MusicService$countPlayback$1",
        "Lbr/com/thomas/assistente/MusicService$countPlayback$1;",
        "activeTracks",
        "",
        "Lbr/com/thomas/assistente/Track;",
        "userQueueSet",
        "restoringTimeline",
        "handler",
        "Landroid/os/Handler;",
        "sleepAt",
        "sleepEndOfTrack",
        "fading",
        "saveState",
        "br/com/thomas/assistente/MusicService$saveState$1",
        "Lbr/com/thomas/assistente/MusicService$saveState$1;",
        "sleepTick",
        "br/com/thomas/assistente/MusicService$sleepTick$1",
        "Lbr/com/thomas/assistente/MusicService$sleepTick$1;",
        "onCreate",
        "",
        "samplePlayback",
        "savePlaybackState",
        "restorePlaybackState",
        "player",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "item",
        "Landroidx/media3/common/MediaItem;",
        "track",
        "cleanMediaTitle",
        "value",
        "fadeAndPause",
        "setSleepTimer",
        "minutes",
        "untilTrackEnd",
        "(Ljava/lang/Integer;Z)V",
        "sleepRemainingMs",
        "onTaskRemoved",
        "rootIntent",
        "Landroid/content/Intent;",
        "onDestroy",
        "onGetSession",
        "controllerInfo",
        "Landroidx/media3/session/MediaSession$ControllerInfo;",
        "onStartCommand",
        "intent",
        "flags",
        "startId",
        "runOnMain",
        "block",
        "Lkotlin/Function0;",
        "playTracks",
        "tracks",
        "",
        "selected",
        "refreshArtwork",
        "updateWidget",
        "playing",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "toJpeg",
        "",
        "score",
        "query",
        "Companion",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final ACTION_EQUALIZER_UPDATE:Ljava/lang/String; = "br.com.thomas.assistente.EQUALIZER_UPDATE"

.field public static final ACTION_REFRESH_ARTWORK:Ljava/lang/String; = "br.com.thomas.assistente.REFRESH_ARTWORK"

.field public static final Companion:Lbr/com/thomas/assistente/MusicService$Companion;

.field public static final EXTRA_QUERY:Ljava/lang/String; = "query"

.field public static final EXTRA_SLEEP_END:Ljava/lang/String; = "sleep_end"

.field public static final EXTRA_SLEEP_MINUTES:Ljava/lang/String; = "sleep_minutes"

.field public static final EXTRA_URI:Ljava/lang/String; = "uri"


# instance fields
.field private activeTracks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lbr/com/thomas/assistente/Track;",
            ">;"
        }
    .end annotation
.end field

.field private artworkRequest:I

.field private final countPlayback:Lbr/com/thomas/assistente/MusicService$countPlayback$1;

.field private countRecorded:Z

.field private countedPlayedMs:J

.field private countedTrackId:Ljava/lang/String;

.field private equalizerManager:Lbr/com/thomas/assistente/EqualizerManager;

.field private fading:Z

.field private final handler:Landroid/os/Handler;

.field private lastSampleAt:J

.field private lastSamplePosition:J

.field private restoringTimeline:Z

.field private final saveState:Lbr/com/thomas/assistente/MusicService$saveState$1;

.field private session:Landroidx/media3/session/MediaSession;

.field private sleepAt:J

.field private sleepEndOfTrack:Z

.field private final sleepTick:Lbr/com/thomas/assistente/MusicService$sleepTick$1;

.field private volatile userQueueSet:Z


# direct methods
.method public static synthetic $r8$lambda$-Lxclx4a80g_-zBxjSBVf-Th3uY(Lkotlin/jvm/functions/Function0;)V
    .locals 0

    invoke-static {p0}, Lbr/com/thomas/assistente/MusicService;->runOnMain$lambda$23(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method public static synthetic $r8$lambda$0DgwVbQsZ294piIQ7jQ2nnV2oos(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Landroidx/media3/exoplayer/ExoPlayer;ILandroid/content/SharedPreferences;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lbr/com/thomas/assistente/MusicService;->restorePlaybackState$lambda$11$lambda$10(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Landroidx/media3/exoplayer/ExoPlayer;ILandroid/content/SharedPreferences;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$0aWfCy0laUJIvfCtKmW0dIqDubs(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Lbr/com/thomas/assistente/Track;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lbr/com/thomas/assistente/MusicService;->onStartCommand$lambda$22$lambda$21$lambda$20(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Lbr/com/thomas/assistente/Track;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5-IcJDam1TXyS2wxgsQNPszbd8A(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Lbr/com/thomas/assistente/Track;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lbr/com/thomas/assistente/MusicService;->onStartCommand$lambda$18$lambda$17(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Lbr/com/thomas/assistente/Track;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7FEpK-jZw4-_mcCN8gtZGS2bc8c(Landroidx/media3/common/Player;ILbr/com/thomas/assistente/MusicService;JLbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;[B)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p7}, Lbr/com/thomas/assistente/MusicService;->refreshArtwork$lambda$30$lambda$29(Landroidx/media3/common/Player;ILbr/com/thomas/assistente/MusicService;JLbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;[B)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9NYBL6_E2Qk6_I5YmXzIeDJMCO8(Lbr/com/thomas/assistente/MusicService;J)V
    .locals 0

    invoke-static {p0, p1, p2}, Lbr/com/thomas/assistente/MusicService;->samplePlayback$lambda$2(Lbr/com/thomas/assistente/MusicService;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$I739sPGqP-SreLJwHokzufF7lZY(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;JLandroidx/media3/exoplayer/ExoPlayer;Landroid/content/SharedPreferences;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lbr/com/thomas/assistente/MusicService;->restorePlaybackState$lambda$11(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;JLandroidx/media3/exoplayer/ExoPlayer;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ur9fuPKuXi5wFG2davTeVtvBMKM(Lbr/com/thomas/assistente/MusicService;Landroidx/media3/common/Player;IJLbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p6}, Lbr/com/thomas/assistente/MusicService;->refreshArtwork$lambda$30(Lbr/com/thomas/assistente/MusicService;Landroidx/media3/common/Player;IJLbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jIfkbtijjhytbDeBiPPLY-nQvYE(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/MusicService;->onStartCommand$lambda$22(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xkUZYN8VhLCACQg0iS0lSWolr7o(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/MusicService;->onStartCommand$lambda$18(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lbr/com/thomas/assistente/MusicService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lbr/com/thomas/assistente/MusicService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lbr/com/thomas/assistente/MusicService;->Companion:Lbr/com/thomas/assistente/MusicService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 17
    invoke-direct {p0}, Landroidx/media3/session/MediaSessionService;-><init>()V

    .line 26
    new-instance v0, Lbr/com/thomas/assistente/MusicService$countPlayback$1;

    invoke-direct {v0, p0}, Lbr/com/thomas/assistente/MusicService$countPlayback$1;-><init>(Lbr/com/thomas/assistente/MusicService;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/MusicService;->countPlayback:Lbr/com/thomas/assistente/MusicService$countPlayback$1;

    .line 27
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lbr/com/thomas/assistente/MusicService;->activeTracks:Ljava/util/Map;

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/MusicService;->handler:Landroid/os/Handler;

    .line 34
    new-instance v0, Lbr/com/thomas/assistente/MusicService$saveState$1;

    invoke-direct {v0, p0}, Lbr/com/thomas/assistente/MusicService$saveState$1;-><init>(Lbr/com/thomas/assistente/MusicService;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/MusicService;->saveState:Lbr/com/thomas/assistente/MusicService$saveState$1;

    .line 35
    new-instance v0, Lbr/com/thomas/assistente/MusicService$sleepTick$1;

    invoke-direct {v0, p0}, Lbr/com/thomas/assistente/MusicService$sleepTick$1;-><init>(Lbr/com/thomas/assistente/MusicService;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/MusicService;->sleepTick:Lbr/com/thomas/assistente/MusicService$sleepTick$1;

    .line 16
    return-void
.end method

.method public static final synthetic access$fadeAndPause(Lbr/com/thomas/assistente/MusicService;)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    invoke-direct {p0}, Lbr/com/thomas/assistente/MusicService;->fadeAndPause()V

    return-void
.end method

.method public static final synthetic access$getActiveTracks$p(Lbr/com/thomas/assistente/MusicService;)Ljava/util/Map;
    .locals 1
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->activeTracks:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$getEqualizerManager$p(Lbr/com/thomas/assistente/MusicService;)Lbr/com/thomas/assistente/EqualizerManager;
    .locals 1
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->equalizerManager:Lbr/com/thomas/assistente/EqualizerManager;

    return-object v0
.end method

.method public static final synthetic access$getHandler$p(Lbr/com/thomas/assistente/MusicService;)Landroid/os/Handler;
    .locals 1
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method public static final synthetic access$getRestoringTimeline$p(Lbr/com/thomas/assistente/MusicService;)Z
    .locals 1
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    iget-boolean v0, p0, Lbr/com/thomas/assistente/MusicService;->restoringTimeline:Z

    return v0
.end method

.method public static final synthetic access$getSession$p(Lbr/com/thomas/assistente/MusicService;)Landroidx/media3/session/MediaSession;
    .locals 1
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    return-object v0
.end method

.method public static final synthetic access$getSleepAt$p(Lbr/com/thomas/assistente/MusicService;)J
    .locals 2
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    iget-wide v0, p0, Lbr/com/thomas/assistente/MusicService;->sleepAt:J

    return-wide v0
.end method

.method public static final synthetic access$getSleepEndOfTrack$p(Lbr/com/thomas/assistente/MusicService;)Z
    .locals 1
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    iget-boolean v0, p0, Lbr/com/thomas/assistente/MusicService;->sleepEndOfTrack:Z

    return v0
.end method

.method public static final synthetic access$refreshArtwork(Lbr/com/thomas/assistente/MusicService;)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    invoke-direct {p0}, Lbr/com/thomas/assistente/MusicService;->refreshArtwork()V

    return-void
.end method

.method public static final synthetic access$samplePlayback(Lbr/com/thomas/assistente/MusicService;)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    invoke-direct {p0}, Lbr/com/thomas/assistente/MusicService;->samplePlayback()V

    return-void
.end method

.method public static final synthetic access$savePlaybackState(Lbr/com/thomas/assistente/MusicService;)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;

    .line 16
    invoke-direct {p0}, Lbr/com/thomas/assistente/MusicService;->savePlaybackState()V

    return-void
.end method

.method public static final synthetic access$setCountRecorded$p(Lbr/com/thomas/assistente/MusicService;Z)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "<set-?>"    # Z

    .line 16
    iput-boolean p1, p0, Lbr/com/thomas/assistente/MusicService;->countRecorded:Z

    return-void
.end method

.method public static final synthetic access$setCountedPlayedMs$p(Lbr/com/thomas/assistente/MusicService;J)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "<set-?>"    # J

    .line 16
    iput-wide p1, p0, Lbr/com/thomas/assistente/MusicService;->countedPlayedMs:J

    return-void
.end method

.method public static final synthetic access$setCountedTrackId$p(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "<set-?>"    # Ljava/lang/String;

    .line 16
    iput-object p1, p0, Lbr/com/thomas/assistente/MusicService;->countedTrackId:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setFading$p(Lbr/com/thomas/assistente/MusicService;Z)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "<set-?>"    # Z

    .line 16
    iput-boolean p1, p0, Lbr/com/thomas/assistente/MusicService;->fading:Z

    return-void
.end method

.method public static final synthetic access$setLastSampleAt$p(Lbr/com/thomas/assistente/MusicService;J)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "<set-?>"    # J

    .line 16
    iput-wide p1, p0, Lbr/com/thomas/assistente/MusicService;->lastSampleAt:J

    return-void
.end method

.method public static final synthetic access$setLastSamplePosition$p(Lbr/com/thomas/assistente/MusicService;J)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "<set-?>"    # J

    .line 16
    iput-wide p1, p0, Lbr/com/thomas/assistente/MusicService;->lastSamplePosition:J

    return-void
.end method

.method public static final synthetic access$setRestoringTimeline$p(Lbr/com/thomas/assistente/MusicService;Z)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "<set-?>"    # Z

    .line 16
    iput-boolean p1, p0, Lbr/com/thomas/assistente/MusicService;->restoringTimeline:Z

    return-void
.end method

.method public static final synthetic access$setUserQueueSet$p(Lbr/com/thomas/assistente/MusicService;Z)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "<set-?>"    # Z

    .line 16
    iput-boolean p1, p0, Lbr/com/thomas/assistente/MusicService;->userQueueSet:Z

    return-void
.end method

.method public static final synthetic access$updateWidget(Lbr/com/thomas/assistente/MusicService;Lbr/com/thomas/assistente/Track;ZLandroid/graphics/Bitmap;)V
    .locals 0
    .param p0, "$this"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "track"    # Lbr/com/thomas/assistente/Track;
    .param p2, "playing"    # Z
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;

    .line 16
    invoke-direct {p0, p1, p2, p3}, Lbr/com/thomas/assistente/MusicService;->updateWidget(Lbr/com/thomas/assistente/Track;ZLandroid/graphics/Bitmap;)V

    return-void
.end method

.method private final cleanMediaTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "value"    # Ljava/lang/String;

    .line 144
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    .line 145
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "(?i)\\.(mp4|m4a|mp3|aac|ogg|opus|webm|wav|flac)$"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 146
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final fadeAndPause()V
    .locals 8

    .line 148
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v0

    if-nez v0, :cond_0

    move-object v6, p0

    goto :goto_0

    :cond_0
    move-object v4, v0

    .line 149
    .local v4, "p":Landroidx/media3/common/Player;
    iget-boolean v0, p0, Lbr/com/thomas/assistente/MusicService;->fading:Z

    if-eqz v0, :cond_1

    return-void

    .line 150
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lbr/com/thomas/assistente/MusicService;->fading:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lbr/com/thomas/assistente/MusicService;->sleepAt:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lbr/com/thomas/assistente/MusicService;->sleepEndOfTrack:Z

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService;->sleepTick:Lbr/com/thomas/assistente/MusicService$sleepTick$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 151
    invoke-interface {v4}, Landroidx/media3/common/Player;->getVolume()F

    move-result v5

    .local v5, "original":F
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 152
    .local v2, "started":J
    new-instance v1, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;-><init>(JLandroidx/media3/common/Player;FLbr/com/thomas/assistente/MusicService;)V

    .line 157
    .local v1, "fade":Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;
    iget-object v0, v6, Lbr/com/thomas/assistente/MusicService;->handler:Landroid/os/Handler;

    move-object v7, v1

    check-cast v7, Ljava/lang/Runnable;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 158
    return-void

    .line 148
    .end local v1    # "fade":Lbr/com/thomas/assistente/MusicService$fadeAndPause$fade$1;
    .end local v2    # "started":J
    .end local v4    # "p":Landroidx/media3/common/Player;
    .end local v5    # "original":F
    :cond_2
    move-object v6, p0

    :goto_0
    return-void
.end method

.method private final item(Lbr/com/thomas/assistente/Track;)Landroidx/media3/common/MediaItem;
    .locals 3
    .param p1, "track"    # Lbr/com/thomas/assistente/Track;

    .line 141
    new-instance v0, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {v0}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setMediaId(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setUri(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    .line 142
    new-instance v1, Landroidx/media3/common/MediaMetadata$Builder;

    invoke-direct {v1}, Landroidx/media3/common/MediaMetadata$Builder;-><init>()V

    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lbr/com/thomas/assistente/MusicService;->cleanMediaTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/media3/common/MediaMetadata$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v1

    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getArtist()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/media3/common/MediaMetadata$Builder;->setArtist(Ljava/lang/CharSequence;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/media3/common/MediaMetadata$Builder;->build()Landroidx/media3/common/MediaMetadata;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setMediaMetadata(Landroidx/media3/common/MediaMetadata;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private static final onStartCommand$lambda$18(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V
    .locals 9
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "$query"    # Ljava/lang/String;

    .line 181
    sget-object v0, Lbr/com/thomas/assistente/MusicLibrary;->INSTANCE:Lbr/com/thomas/assistente/MusicLibrary;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/MusicLibrary;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .local v0, "tracks":Ljava/util/List;
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$maxByOrNull\\1":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 343
    .local v2, "$i$f$maxByOrNull\\1\\181":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 344
    .local v3, "iterator\\1":Ljava/util/Iterator;
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    .line 345
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 346
    .local v4, "maxElem\\1":Ljava/lang/Object;
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 347
    :cond_1
    move-object v5, v4

    check-cast v5, Lbr/com/thomas/assistente/Track;

    .local v5, "it\\2":Lbr/com/thomas/assistente/Track;
    const/4 v6, 0x0

    .line 181
    .local v6, "$i$a$-maxByOrNull-MusicService$onStartCommand$4$match$1\\2\\347\\0":I
    invoke-direct {p0, v5, p1}, Lbr/com/thomas/assistente/MusicService;->score(Lbr/com/thomas/assistente/Track;Ljava/lang/String;)I

    move-result v5

    .line 347
    .end local v5    # "it\\2":Lbr/com/thomas/assistente/Track;
    .end local v6    # "$i$a$-maxByOrNull-MusicService$onStartCommand$4$match$1\\2\\347\\0":I
    nop

    .line 349
    .local v5, "maxValue\\1":I
    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 350
    .local v6, "e\\1":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lbr/com/thomas/assistente/Track;

    .local v7, "it\\3":Lbr/com/thomas/assistente/Track;
    const/4 v8, 0x0

    .line 181
    .local v8, "$i$a$-maxByOrNull-MusicService$onStartCommand$4$match$1\\3\\350\\0":I
    invoke-direct {p0, v7, p1}, Lbr/com/thomas/assistente/MusicService;->score(Lbr/com/thomas/assistente/Track;Ljava/lang/String;)I

    move-result v7

    .line 350
    .end local v7    # "it\\3":Lbr/com/thomas/assistente/Track;
    .end local v8    # "$i$a$-maxByOrNull-MusicService$onStartCommand$4$match$1\\3\\350\\0":I
    nop

    .line 351
    .local v7, "v\\1":I
    if-ge v5, v7, :cond_3

    .line 352
    move-object v4, v6

    .line 353
    move v5, v7

    .line 355
    .end local v6    # "e\\1":Ljava/lang/Object;
    .end local v7    # "v\\1":I
    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    .line 356
    nop

    .line 181
    .end local v1    # "$this$maxByOrNull\\1":Ljava/lang/Iterable;
    .end local v2    # "$i$f$maxByOrNull\\1\\181":I
    .end local v3    # "iterator\\1":Ljava/util/Iterator;
    .end local v4    # "maxElem\\1":Ljava/lang/Object;
    .end local v5    # "maxValue\\1":I
    :goto_0
    move-object v1, v4

    check-cast v1, Lbr/com/thomas/assistente/Track;

    .local v1, "match":Lbr/com/thomas/assistente/Track;
    if-eqz v1, :cond_4

    new-instance v2, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0, v1}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda6;-><init>(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Lbr/com/thomas/assistente/Track;)V

    invoke-direct {p0, v2}, Lbr/com/thomas/assistente/MusicService;->runOnMain(Lkotlin/jvm/functions/Function0;)Z

    :cond_4
    return-void
.end method

.method private static final onStartCommand$lambda$18$lambda$17(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Lbr/com/thomas/assistente/Track;)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "$tracks"    # Ljava/util/List;
    .param p2, "$match"    # Lbr/com/thomas/assistente/Track;

    .line 181
    invoke-direct {p0, p1, p2}, Lbr/com/thomas/assistente/MusicService;->playTracks(Ljava/util/List;Lbr/com/thomas/assistente/Track;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final onStartCommand$lambda$22(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V
    .locals 9
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "$uri"    # Ljava/lang/String;

    .line 191
    sget-object v0, Lbr/com/thomas/assistente/MusicLibrary;->INSTANCE:Lbr/com/thomas/assistente/MusicLibrary;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/MusicLibrary;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 192
    .local v0, "tracks":Ljava/util/List;
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    .line 193
    .local v1, "uriId":Ljava/lang/String;
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$firstOrNull\\1":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 357
    .local v3, "$i$f$firstOrNull\\1\\193":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element\\1":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lbr/com/thomas/assistente/Track;

    .local v6, "it\\2":Lbr/com/thomas/assistente/Track;
    const/4 v7, 0x0

    .line 193
    .local v7, "$i$a$-firstOrNull-MusicService$onStartCommand$5$1\\2\\357\\0":I
    invoke-virtual {v6}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    invoke-virtual {v6}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v8, 0x1

    .line 357
    .end local v6    # "it\\2":Lbr/com/thomas/assistente/Track;
    .end local v7    # "$i$a$-firstOrNull-MusicService$onStartCommand$5$1\\2\\357\\0":I
    :goto_1
    if-eqz v8, :cond_0

    goto :goto_2

    .line 358
    .end local v5    # "element\\1":Ljava/lang/Object;
    :cond_3
    const/4 v5, 0x0

    .line 193
    .end local v2    # "$this$firstOrNull\\1":Ljava/lang/Iterable;
    .end local v3    # "$i$f$firstOrNull\\1\\193":I
    :goto_2
    check-cast v5, Lbr/com/thomas/assistente/Track;

    if-eqz v5, :cond_4

    .line 359
    .local v5, "it\\3":Lbr/com/thomas/assistente/Track;
    const/4 v2, 0x0

    .line 193
    .local v2, "$i$a$-let-MusicService$onStartCommand$5$2\\3\\193\\0":I
    new-instance v3, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, v0, v5}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda8;-><init>(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Lbr/com/thomas/assistente/Track;)V

    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/MusicService;->runOnMain(Lkotlin/jvm/functions/Function0;)Z

    .line 194
    .end local v2    # "$i$a$-let-MusicService$onStartCommand$5$2\\3\\193\\0":I
    .end local v5    # "it\\3":Lbr/com/thomas/assistente/Track;
    :cond_4
    return-void
.end method

.method private static final onStartCommand$lambda$22$lambda$21$lambda$20(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Lbr/com/thomas/assistente/Track;)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "$tracks"    # Ljava/util/List;
    .param p2, "$it"    # Lbr/com/thomas/assistente/Track;

    .line 193
    invoke-direct {p0, p1, p2}, Lbr/com/thomas/assistente/MusicService;->playTracks(Ljava/util/List;Lbr/com/thomas/assistente/Track;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final playTracks(Ljava/util/List;Lbr/com/thomas/assistente/Track;)V
    .locals 18
    .param p1, "tracks"    # Ljava/util/List;
    .param p2, "selected"    # Lbr/com/thomas/assistente/Track;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/Track;",
            ">;",
            "Lbr/com/thomas/assistente/Track;",
            ")V"
        }
    .end annotation

    .line 200
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 201
    .local v2, "player":Landroidx/media3/common/Player;
    :cond_0
    invoke-interface {v2}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v3

    .line 202
    .local v3, "current":Landroidx/media3/common/MediaItem;
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_3

    .line 203
    iget-object v6, v3, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    invoke-virtual/range {p2 .. p2}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 204
    iget-object v6, v3, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    if-eqz v6, :cond_1

    iget-object v6, v6, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_0
    invoke-virtual/range {p2 .. p2}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    :cond_2
    move v6, v5

    goto :goto_1

    :cond_3
    move v6, v4

    .line 202
    :goto_1
    nop

    .line 206
    .local v6, "sameTrack":Z
    invoke-interface {v2}, Landroidx/media3/common/Player;->getMediaItemCount()I

    move-result v7

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ne v7, v8, :cond_7

    move-object v7, v1

    check-cast v7, Ljava/util/Collection;

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->getIndices(Ljava/util/Collection;)Lkotlin/ranges/IntRange;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$all\\1":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 288
    .local v8, "$i$f$all\\1\\206":I
    instance-of v9, v7, Ljava/util/Collection;

    if-eqz v9, :cond_4

    move-object v9, v7

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    move v7, v5

    goto :goto_2

    .line 289
    :cond_4
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    move-object v10, v9

    check-cast v10, Lkotlin/collections/IntIterator;

    invoke-virtual {v10}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v10

    .local v10, "element\\1":I
    move v11, v10

    .local v11, "index\\2":I
    const/4 v12, 0x0

    .line 207
    .local v12, "$i$a$-all-MusicService$playTracks$queueMatches$1\\2\\289\\0":I
    invoke-interface {v2, v11}, Landroidx/media3/common/Player;->getMediaItemAt(I)Landroidx/media3/common/MediaItem;

    move-result-object v13

    iget-object v13, v13, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lbr/com/thomas/assistente/Track;

    invoke-virtual {v14}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    .line 289
    .end local v11    # "index\\2":I
    .end local v12    # "$i$a$-all-MusicService$playTracks$queueMatches$1\\2\\289\\0":I
    if-nez v11, :cond_5

    move v7, v4

    goto :goto_2

    .line 290
    .end local v10    # "element\\1":I
    :cond_6
    move v7, v5

    .line 206
    .end local v7    # "$this$all\\1":Ljava/lang/Iterable;
    .end local v8    # "$i$f$all\\1\\206":I
    :goto_2
    if-eqz v7, :cond_7

    move v4, v5

    .line 209
    .local v4, "queueMatches":Z
    :cond_7
    if-eqz v6, :cond_9

    if-eqz v4, :cond_9

    .line 210
    invoke-interface {v2}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v5

    if-nez v5, :cond_8

    invoke-interface {v2}, Landroidx/media3/common/Player;->play()V

    .line 211
    :cond_8
    return-void

    .line 213
    :cond_9
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$associateBy\\3":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 291
    .local v7, "$i$f$associateBy\\3\\213":I
    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-static {v9}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v9

    const/16 v10, 0x10

    invoke-static {v9, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v9

    .line 292
    .local v9, "capacity\\3":I
    new-instance v11, Ljava/util/LinkedHashMap;

    invoke-direct {v11, v9}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v11, Ljava/util/Map;

    .local v11, "destination\\4":Ljava/util/Map;
    move-object v12, v5

    .local v12, "$this$associateByTo\\4":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 293
    .local v13, "$i$f$associateByTo\\4\\292":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_a

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 294
    .local v15, "element\\4":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Lbr/com/thomas/assistente/Track;

    .local v16, "it\\5":Lbr/com/thomas/assistente/Track;
    const/16 v17, 0x0

    .line 213
    .local v17, "$i$a$-associateBy-MusicService$playTracks$1\\5\\294\\0":I
    invoke-virtual/range {v16 .. v16}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v16

    .end local v16    # "it\\5":Lbr/com/thomas/assistente/Track;
    .end local v17    # "$i$a$-associateBy-MusicService$playTracks$1\\5\\294\\0":I
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 294
    invoke-interface {v11, v10, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v10, 0x10

    goto :goto_3

    .line 296
    .end local v15    # "element\\4":Ljava/lang/Object;
    :cond_a
    nop

    .line 292
    .end local v11    # "destination\\4":Ljava/util/Map;
    .end local v12    # "$this$associateByTo\\4":Ljava/lang/Iterable;
    .end local v13    # "$i$f$associateByTo\\4\\292":I
    nop

    .line 213
    .end local v5    # "$this$associateBy\\3":Ljava/lang/Iterable;
    .end local v7    # "$i$f$associateBy\\3\\213":I
    .end local v9    # "capacity\\3":I
    iput-object v11, v0, Lbr/com/thomas/assistente/MusicService;->activeTracks:Ljava/util/Map;

    .line 214
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$associateBy\\6":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 297
    .local v7, "$i$f$associateBy\\6\\214":I
    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-static {v9}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v9

    const/16 v10, 0x10

    invoke-static {v9, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v9

    .line 298
    .local v9, "capacity\\6":I
    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10, v9}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v10, Ljava/util/Map;

    .local v10, "destination\\7":Ljava/util/Map;
    move-object v11, v5

    .local v11, "$this$associateByTo\\7":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 299
    .local v12, "$i$f$associateByTo\\7\\298":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 300
    .local v14, "element\\7":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lbr/com/thomas/assistente/Track;

    .local v15, "it\\8":Lbr/com/thomas/assistente/Track;
    const/16 v16, 0x0

    .line 214
    .local v16, "$i$a$-associateBy-MusicService$playTracks$2\\8\\300\\0":I
    invoke-virtual {v15}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v15

    .end local v15    # "it\\8":Lbr/com/thomas/assistente/Track;
    .end local v16    # "$i$a$-associateBy-MusicService$playTracks$2\\8\\300\\0":I
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    .line 300
    invoke-interface {v10, v15, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 302
    .end local v14    # "element\\7":Ljava/lang/Object;
    :cond_b
    nop

    .line 298
    .end local v10    # "destination\\7":Ljava/util/Map;
    .end local v11    # "$this$associateByTo\\7":Ljava/lang/Iterable;
    .end local v12    # "$i$f$associateByTo\\7\\298":I
    nop

    .line 214
    .end local v5    # "$this$associateBy\\6":Ljava/lang/Iterable;
    .end local v7    # "$i$f$associateBy\\6\\214":I
    .end local v9    # "capacity\\6":I
    iput-object v10, v0, Lbr/com/thomas/assistente/MusicService;->activeTracks:Ljava/util/Map;

    .line 215
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map\\9":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 303
    .local v7, "$i$f$map\\9\\215":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v9, v8}, Ljava/util/ArrayList;-><init>(I)V

    move-object v8, v9

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination\\10":Ljava/util/Collection;
    move-object v9, v5

    .local v9, "$this$mapTo\\10":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 304
    .local v10, "$i$f$mapTo\\10\\303":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 305
    .local v12, "item\\10":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lbr/com/thomas/assistente/Track;

    .local v13, "it\\11":Lbr/com/thomas/assistente/Track;
    const/4 v14, 0x0

    .line 215
    .local v14, "$i$a$-map-MusicService$playTracks$3\\11\\305\\0":I
    invoke-direct {v0, v13}, Lbr/com/thomas/assistente/MusicService;->item(Lbr/com/thomas/assistente/Track;)Landroidx/media3/common/MediaItem;

    move-result-object v13

    .line 305
    .end local v13    # "it\\11":Lbr/com/thomas/assistente/Track;
    .end local v14    # "$i$a$-map-MusicService$playTracks$3\\11\\305\\0":I
    invoke-interface {v8, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 306
    .end local v12    # "item\\10":Ljava/lang/Object;
    :cond_c
    nop

    .end local v8    # "destination\\10":Ljava/util/Collection;
    .end local v9    # "$this$mapTo\\10":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapTo\\10\\303":I
    check-cast v8, Ljava/util/List;

    .line 303
    nop

    .line 215
    .end local v5    # "$this$map\\9":Ljava/lang/Iterable;
    .end local v7    # "$i$f$map\\9\\215":I
    invoke-interface/range {p1 .. p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    const-wide/16 v9, 0x0

    invoke-interface {v2, v8, v5, v9, v10}, Landroidx/media3/common/Player;->setMediaItems(Ljava/util/List;IJ)V

    .line 216
    invoke-interface {v2}, Landroidx/media3/common/Player;->prepare()V

    invoke-interface {v2}, Landroidx/media3/common/Player;->play()V

    .line 217
    return-void

    .line 200
    .end local v2    # "player":Landroidx/media3/common/Player;
    .end local v3    # "current":Landroidx/media3/common/MediaItem;
    .end local v4    # "queueMatches":Z
    .end local v6    # "sameTrack":Z
    :cond_d
    :goto_6
    return-void
.end method

.method private final refreshArtwork()V
    .locals 24

    .line 219
    move-object/from16 v1, p0

    iget-object v0, v1, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_6

    .line 220
    .local v2, "player":Landroidx/media3/common/Player;
    :cond_0
    invoke-interface {v2}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    move-object v7, v0

    .line 221
    .local v7, "item":Landroidx/media3/common/MediaItem;
    iget-object v0, v7, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    const-string v3, "mediaId"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 222
    .local v4, "trackId":J
    iget-object v0, v1, Lbr/com/thomas/assistente/MusicService;->activeTracks:Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbr/com/thomas/assistente/Track;

    const/4 v3, 0x0

    if-nez v0, :cond_8

    new-instance v8, Lbr/com/thomas/assistente/Track;

    .line 223
    nop

    .line 224
    iget-object v0, v7, Landroidx/media3/common/MediaItem;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    iget-object v0, v0, Landroidx/media3/common/MediaMetadata;->title:Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v3

    :goto_0
    const-string v6, ""

    if-nez v0, :cond_3

    move-object v11, v6

    goto :goto_1

    :cond_3
    move-object v11, v0

    .line 225
    :goto_1
    iget-object v0, v7, Landroidx/media3/common/MediaItem;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    iget-object v0, v0, Landroidx/media3/common/MediaMetadata;->artist:Ljava/lang/CharSequence;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    move-object v0, v3

    :goto_2
    if-nez v0, :cond_5

    move-object v12, v6

    goto :goto_3

    :cond_5
    move-object v12, v0

    .line 226
    :goto_3
    iget-object v0, v7, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    if-eqz v0, :cond_7

    iget-object v0, v0, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_6

    goto :goto_4

    .line 227
    :cond_6
    nop

    .line 228
    nop

    .line 222
    const/16 v22, 0x3c0

    const/16 v23, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-wide v9, v4

    .end local v4    # "trackId":J
    .local v9, "trackId":J
    invoke-direct/range {v8 .. v23}, Lbr/com/thomas/assistente/Track;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v6, v8

    .end local v9    # "trackId":J
    .restart local v4    # "trackId":J
    goto :goto_5

    .line 226
    :cond_7
    :goto_4
    return-void

    .line 222
    :cond_8
    move-object v6, v0

    .line 230
    .local v6, "track":Lbr/com/thomas/assistente/Track;
    :goto_5
    iget v0, v1, Lbr/com/thomas/assistente/MusicService;->artworkRequest:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lbr/com/thomas/assistente/MusicService;->artworkRequest:I

    iget v0, v1, Lbr/com/thomas/assistente/MusicService;->artworkRequest:I

    .line 231
    .local v0, "request":I
    invoke-interface {v2}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v8

    invoke-direct {v1, v6, v8, v3}, Lbr/com/thomas/assistente/MusicService;->updateWidget(Lbr/com/thomas/assistente/Track;ZLandroid/graphics/Bitmap;)V

    .line 232
    sget-object v8, Lbr/com/thomas/assistente/CoverArt;->INSTANCE:Lbr/com/thomas/assistente/CoverArt;

    move-object v9, v1

    check-cast v9, Landroid/content/Context;

    move v3, v0

    .end local v0    # "request":I
    .local v3, "request":I
    new-instance v0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;

    invoke-direct/range {v0 .. v6}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda5;-><init>(Lbr/com/thomas/assistente/MusicService;Landroidx/media3/common/Player;IJLbr/com/thomas/assistente/Track;)V

    invoke-virtual {v8, v9, v6, v0}, Lbr/com/thomas/assistente/CoverArt;->load(Landroid/content/Context;Lbr/com/thomas/assistente/Track;Lkotlin/jvm/functions/Function1;)V

    .line 244
    return-void

    .line 221
    .end local v3    # "request":I
    .end local v4    # "trackId":J
    .end local v6    # "track":Lbr/com/thomas/assistente/Track;
    :cond_9
    return-void

    .line 219
    .end local v2    # "player":Landroidx/media3/common/Player;
    .end local v7    # "item":Landroidx/media3/common/MediaItem;
    :cond_a
    :goto_6
    return-void
.end method

.method private static final refreshArtwork$lambda$30(Lbr/com/thomas/assistente/MusicService;Landroidx/media3/common/Player;IJLbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;)Lkotlin/Unit;
    .locals 9
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "$player"    # Landroidx/media3/common/Player;
    .param p2, "$request"    # I
    .param p3, "$trackId"    # J
    .param p5, "$track"    # Lbr/com/thomas/assistente/Track;
    .param p6, "bitmap"    # Landroid/graphics/Bitmap;

    .line 233
    const/4 v0, 0x0

    if-eqz p6, :cond_1

    move-object v1, p6

    .line 359
    .local v1, "it\\1":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .line 233
    .local v2, "$i$a$-takeIf-MusicService$refreshArtwork$1$bytes$1\\1\\233\\0":I
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    .end local v1    # "it\\1":Landroid/graphics/Bitmap;
    .end local v2    # "$i$a$-takeIf-MusicService$refreshArtwork$1$bytes$1\\1\\233\\0":I
    if-nez v4, :cond_0

    move-object v1, p6

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/MusicService;->toJpeg(Landroid/graphics/Bitmap;)[B

    move-result-object v0

    :cond_1
    move-object v8, v0

    .line 234
    .local v8, "bytes":[B
    new-instance v0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda0;

    move-object v3, p0

    move-object v1, p1

    move v2, p2

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v8}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/common/Player;ILbr/com/thomas/assistente/MusicService;JLbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;[B)V

    invoke-direct {p0, v0}, Lbr/com/thomas/assistente/MusicService;->runOnMain(Lkotlin/jvm/functions/Function0;)Z

    .line 243
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final refreshArtwork$lambda$30$lambda$29(Landroidx/media3/common/Player;ILbr/com/thomas/assistente/MusicService;JLbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;[B)Lkotlin/Unit;
    .locals 4
    .param p0, "$player"    # Landroidx/media3/common/Player;
    .param p1, "$request"    # I
    .param p2, "this$0"    # Lbr/com/thomas/assistente/MusicService;
    .param p3, "$trackId"    # J
    .param p5, "$track"    # Lbr/com/thomas/assistente/Track;
    .param p6, "$bitmap"    # Landroid/graphics/Bitmap;
    .param p7, "$bytes"    # [B

    .line 235
    invoke-interface {p0}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 236
    .local v0, "current":Landroidx/media3/common/MediaItem;
    :cond_0
    iget v1, p2, Lbr/com/thomas/assistente/MusicService;->artworkRequest:I

    if-ne p1, v1, :cond_2

    iget-object v1, v0, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 237
    :cond_1
    invoke-interface {p0}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v1

    invoke-direct {p2, p5, v1, p6}, Lbr/com/thomas/assistente/MusicService;->updateWidget(Lbr/com/thomas/assistente/Track;ZLandroid/graphics/Bitmap;)V

    .line 238
    iget-object v1, v0, Landroidx/media3/common/MediaItem;->mediaMetadata:Landroidx/media3/common/MediaMetadata;

    invoke-virtual {v1}, Landroidx/media3/common/MediaMetadata;->buildUpon()Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v1

    .line 239
    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p7, v2}, Landroidx/media3/common/MediaMetadata$Builder;->setArtworkData([BLjava/lang/Integer;)Landroidx/media3/common/MediaMetadata$Builder;

    move-result-object v1

    .line 240
    invoke-virtual {v1}, Landroidx/media3/common/MediaMetadata$Builder;->build()Landroidx/media3/common/MediaMetadata;

    move-result-object v1

    const-string v2, "build(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 238
    nop

    .line 241
    .local v1, "metadata":Landroidx/media3/common/MediaMetadata;
    invoke-interface {p0}, Landroidx/media3/common/Player;->getCurrentMediaItemIndex()I

    move-result v2

    invoke-virtual {v0}, Landroidx/media3/common/MediaItem;->buildUpon()Landroidx/media3/common/MediaItem$Builder;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroidx/media3/common/MediaItem$Builder;->setMediaMetadata(Landroidx/media3/common/MediaMetadata;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Landroidx/media3/common/Player;->replaceMediaItem(ILandroidx/media3/common/MediaItem;)V

    .line 242
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    .line 236
    .end local v1    # "metadata":Landroidx/media3/common/MediaMetadata;
    :cond_2
    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method

.method private final restorePlaybackState(Landroidx/media3/exoplayer/ExoPlayer;)V
    .locals 16
    .param p1, "player"    # Landroidx/media3/exoplayer/ExoPlayer;

    .line 122
    const-string v0, "playback_state"

    const/4 v1, 0x0

    move-object/from16 v3, p0

    invoke-virtual {v3, v0, v1}, Lbr/com/thomas/assistente/MusicService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 123
    .local v8, "prefs":Landroid/content/SharedPreferences;
    const-string v0, "ids"

    const/4 v1, 0x0

    invoke-interface {v8, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    move-object v9, v0

    check-cast v9, Ljava/lang/CharSequence;

    const-string v0, ","

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v10

    const/4 v13, 0x6

    const/4 v14, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull\\1":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 274
    .local v2, "$i$f$mapNotNull\\1\\123":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination\\2":Ljava/util/Collection;
    move-object v5, v0

    .local v5, "$this$mapNotNullTo\\2":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 282
    .local v6, "$i$f$mapNotNullTo\\2\\274":I
    move-object v7, v5

    .local v7, "$this$forEach\\3":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 283
    .local v9, "$i$f$forEach\\3\\282":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element\\3":Ljava/lang/Object;
    move-object v12, v11

    .local v12, "element\\4":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 282
    .local v13, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\4\\283\\2":I
    move-object v14, v12

    check-cast v14, Ljava/lang/String;

    .local v14, "it\\6":Ljava/lang/String;
    const/4 v15, 0x0

    .line 123
    .local v15, "$i$a$-mapNotNull-MusicService$restorePlaybackState$ids$1\\6\\282\\0":I
    invoke-static {v14}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v14

    .line 282
    .end local v14    # "it\\6":Ljava/lang/String;
    .end local v15    # "$i$a$-mapNotNull-MusicService$restorePlaybackState$ids$1\\6\\282\\0":I
    if-eqz v14, :cond_0

    .line 284
    .local v14, "it\\4":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 282
    .local v15, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\5\\284\\4":I
    invoke-interface {v4, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 283
    .end local v12    # "element\\4":Ljava/lang/Object;
    .end local v13    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\4\\283\\2":I
    .end local v14    # "it\\4":Ljava/lang/Object;
    .end local v15    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\5\\284\\4":I
    :cond_0
    nop

    .end local v11    # "element\\3":Ljava/lang/Object;
    goto :goto_0

    .line 285
    :cond_1
    nop

    .line 286
    .end local v7    # "$this$forEach\\3":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach\\3\\282":I
    nop

    .end local v4    # "destination\\2":Ljava/util/Collection;
    .end local v5    # "$this$mapNotNullTo\\2":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNullTo\\2\\274":I
    check-cast v4, Ljava/util/List;

    .line 274
    nop

    .line 123
    .end local v0    # "$this$mapNotNull\\1":Ljava/lang/Iterable;
    .end local v2    # "$i$f$mapNotNull\\1\\123":I
    nop

    .line 124
    .local v4, "ids":Ljava/util/List;
    const-string v0, "id"

    invoke-interface {v8, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 125
    .local v5, "currentId":J
    new-instance v0, Ljava/lang/Thread;

    .line 139
    new-instance v2, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;

    move-object/from16 v7, p1

    invoke-direct/range {v2 .. v8}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda9;-><init>(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;JLandroidx/media3/exoplayer/ExoPlayer;Landroid/content/SharedPreferences;)V

    .line 125
    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 139
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 140
    return-void

    .line 124
    .end local v5    # "currentId":J
    :cond_2
    return-void

    .line 123
    .end local v4    # "ids":Ljava/util/List;
    :cond_3
    return-void
.end method

.method private static final restorePlaybackState$lambda$11(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;JLandroidx/media3/exoplayer/ExoPlayer;Landroid/content/SharedPreferences;)V
    .locals 16
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "$ids"    # Ljava/util/List;
    .param p2, "$currentId"    # J
    .param p4, "$player"    # Landroidx/media3/exoplayer/ExoPlayer;
    .param p5, "$prefs"    # Landroid/content/SharedPreferences;

    .line 126
    sget-object v0, Lbr/com/thomas/assistente/MusicLibrary;->INSTANCE:Lbr/com/thomas/assistente/MusicLibrary;

    move-object/from16 v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/MusicLibrary;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$associateBy\\1":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 317
    .local v1, "$i$f$associateBy\\1\\126":I
    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    .line 318
    .local v2, "capacity\\1":I
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v3, Ljava/util/Map;

    .local v3, "destination\\2":Ljava/util/Map;
    move-object v4, v0

    .local v4, "$this$associateByTo\\2":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 319
    .local v5, "$i$f$associateByTo\\2\\318":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 320
    .local v7, "element\\2":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lbr/com/thomas/assistente/Track;

    .local v8, "it\\3":Lbr/com/thomas/assistente/Track;
    const/4 v9, 0x0

    .line 126
    .local v9, "$i$a$-associateBy-MusicService$restorePlaybackState$1$available$1\\3\\320\\0":I
    invoke-virtual {v8}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v8

    .end local v8    # "it\\3":Lbr/com/thomas/assistente/Track;
    .end local v9    # "$i$a$-associateBy-MusicService$restorePlaybackState$1$available$1\\3\\320\\0":I
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 320
    invoke-interface {v3, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 322
    .end local v7    # "element\\2":Ljava/lang/Object;
    :cond_0
    nop

    .line 318
    .end local v3    # "destination\\2":Ljava/util/Map;
    .end local v4    # "$this$associateByTo\\2":Ljava/lang/Iterable;
    .end local v5    # "$i$f$associateByTo\\2\\318":I
    nop

    .line 126
    .end local v0    # "$this$associateBy\\1":Ljava/lang/Iterable;
    .end local v1    # "$i$f$associateBy\\1\\126":I
    .end local v2    # "capacity\\1":I
    move-object v6, v3

    .line 127
    .local v6, "available":Ljava/util/Map;
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull\\4":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 323
    .local v1, "$i$f$mapNotNull\\4\\127":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination\\5":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo\\5":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 331
    .local v4, "$i$f$mapNotNullTo\\5\\323":I
    move-object v5, v3

    .local v5, "$this$forEach\\6":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 332
    .local v7, "$i$f$forEach\\6\\331":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\6":Ljava/lang/Object;
    move-object v10, v9

    .local v10, "element\\7":Ljava/lang/Object;
    const/4 v11, 0x0

    .line 331
    .local v11, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\7\\332\\5":I
    move-object v12, v10

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    .local v12, "it\\9":J
    const/4 v14, 0x0

    .line 127
    .local v14, "$i$a$-mapNotNull-MusicService$restorePlaybackState$1$list$1\\9\\331\\0":I
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v6, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lbr/com/thomas/assistente/Track;

    .line 331
    .end local v12    # "it\\9":J
    .end local v14    # "$i$a$-mapNotNull-MusicService$restorePlaybackState$1$list$1\\9\\331\\0":I
    if-eqz v15, :cond_1

    .line 333
    .local v15, "it\\7":Ljava/lang/Object;
    const/4 v12, 0x0

    .line 331
    .local v12, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\8\\333\\7":I
    invoke-interface {v2, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 332
    .end local v10    # "element\\7":Ljava/lang/Object;
    .end local v11    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\7\\332\\5":I
    .end local v12    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\8\\333\\7":I
    .end local v15    # "it\\7":Ljava/lang/Object;
    :cond_1
    nop

    .end local v9    # "element\\6":Ljava/lang/Object;
    goto :goto_1

    .line 334
    :cond_2
    nop

    .line 335
    .end local v5    # "$this$forEach\\6":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach\\6\\331":I
    nop

    .end local v2    # "destination\\5":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo\\5":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo\\5\\323":I
    check-cast v2, Ljava/util/List;

    .line 323
    nop

    .line 127
    .end local v0    # "$this$mapNotNull\\4":Ljava/lang/Iterable;
    .end local v1    # "$i$f$mapNotNull\\4\\127":I
    nop

    .line 128
    .local v2, "list":Ljava/util/List;
    move-object v0, v2

    .local v0, "$this$indexOfFirst\\10":Ljava/util/List;
    const/4 v1, 0x0

    .line 336
    .local v1, "$i$f$indexOfFirst\\10\\128":I
    const/4 v3, 0x0

    .line 337
    .local v3, "index\\10":I
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 338
    .local v5, "item\\10":Ljava/lang/Object;
    move-object v7, v5

    check-cast v7, Lbr/com/thomas/assistente/Track;

    .local v7, "it\\11":Lbr/com/thomas/assistente/Track;
    const/4 v8, 0x0

    .line 128
    .local v8, "$i$a$-indexOfFirst-MusicService$restorePlaybackState$1$index$1\\11\\338\\0":I
    invoke-virtual {v7}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v9

    cmp-long v9, v9, p2

    if-nez v9, :cond_3

    const/4 v9, 0x1

    goto :goto_3

    :cond_3
    const/4 v9, 0x0

    .line 338
    .end local v7    # "it\\11":Lbr/com/thomas/assistente/Track;
    .end local v8    # "$i$a$-indexOfFirst-MusicService$restorePlaybackState$1$index$1\\11\\338\\0":I
    :goto_3
    if-eqz v9, :cond_4

    .line 339
    move v4, v3

    goto :goto_4

    .line 340
    :cond_4
    nop

    .end local v5    # "item\\10":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 342
    :cond_5
    const/4 v4, -0x1

    .line 128
    .end local v0    # "$this$indexOfFirst\\10":Ljava/util/List;
    .end local v1    # "$i$f$indexOfFirst\\10\\128":I
    .end local v3    # "index\\10":I
    :goto_4
    nop

    .line 129
    .local v4, "index":I
    if-gez v4, :cond_6

    return-void

    .line 130
    :cond_6
    new-instance v0, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda4;

    move-object/from16 v1, p0

    move-object/from16 v3, p4

    move-object/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda4;-><init>(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Landroidx/media3/exoplayer/ExoPlayer;ILandroid/content/SharedPreferences;)V

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/MusicService;->runOnMain(Lkotlin/jvm/functions/Function0;)Z

    .line 139
    return-void
.end method

.method private static final restorePlaybackState$lambda$11$lambda$10(Lbr/com/thomas/assistente/MusicService;Ljava/util/List;Landroidx/media3/exoplayer/ExoPlayer;ILandroid/content/SharedPreferences;)Lkotlin/Unit;
    .locals 11
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "$list"    # Ljava/util/List;
    .param p2, "$player"    # Landroidx/media3/exoplayer/ExoPlayer;
    .param p3, "$index"    # I
    .param p4, "$prefs"    # Landroid/content/SharedPreferences;

    .line 131
    iget-boolean v0, p0, Lbr/com/thomas/assistente/MusicService;->userQueueSet:Z

    if-eqz v0, :cond_0

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 132
    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$associateBy\\1":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 307
    .local v1, "$i$f$associateBy\\1\\132":I
    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    .line 308
    .local v3, "capacity\\1":I
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v4, Ljava/util/Map;

    .local v4, "destination\\2":Ljava/util/Map;
    move-object v5, v0

    .local v5, "$this$associateByTo\\2":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 309
    .local v6, "$i$f$associateByTo\\2\\308":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 310
    .local v8, "element\\2":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lbr/com/thomas/assistente/Track;

    .local v9, "it\\3":Lbr/com/thomas/assistente/Track;
    const/4 v10, 0x0

    .line 132
    .local v10, "$i$a$-associateBy-MusicService$restorePlaybackState$1$1$1\\3\\310\\0":I
    invoke-virtual {v9}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v9

    .end local v9    # "it\\3":Lbr/com/thomas/assistente/Track;
    .end local v10    # "$i$a$-associateBy-MusicService$restorePlaybackState$1$1$1\\3\\310\\0":I
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 310
    invoke-interface {v4, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 312
    .end local v8    # "element\\2":Ljava/lang/Object;
    :cond_1
    nop

    .line 308
    .end local v4    # "destination\\2":Ljava/util/Map;
    .end local v5    # "$this$associateByTo\\2":Ljava/lang/Iterable;
    .end local v6    # "$i$f$associateByTo\\2\\308":I
    nop

    .line 132
    .end local v0    # "$this$associateBy\\1":Ljava/lang/Iterable;
    .end local v1    # "$i$f$associateBy\\1\\132":I
    .end local v3    # "capacity\\1":I
    iput-object v4, p0, Lbr/com/thomas/assistente/MusicService;->activeTracks:Ljava/util/Map;

    .line 133
    const/4 v0, 0x1

    iput-boolean v0, p0, Lbr/com/thomas/assistente/MusicService;->restoringTimeline:Z

    .line 134
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map\\4":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 313
    .local v1, "$i$f$map\\4\\134":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v2, v3

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination\\5":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo\\5":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 314
    .local v4, "$i$f$mapTo\\5\\313":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 315
    .local v6, "item\\5":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lbr/com/thomas/assistente/Track;

    .local v7, "it\\6":Lbr/com/thomas/assistente/Track;
    const/4 v8, 0x0

    .line 134
    .local v8, "$i$a$-map-MusicService$restorePlaybackState$1$1$2\\6\\315\\0":I
    invoke-direct {p0, v7}, Lbr/com/thomas/assistente/MusicService;->item(Lbr/com/thomas/assistente/Track;)Landroidx/media3/common/MediaItem;

    move-result-object v7

    .line 315
    .end local v7    # "it\\6":Lbr/com/thomas/assistente/Track;
    .end local v8    # "$i$a$-map-MusicService$restorePlaybackState$1$1$2\\6\\315\\0":I
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 316
    .end local v6    # "item\\5":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination\\5":Ljava/util/Collection;
    .end local v3    # "$this$mapTo\\5":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo\\5\\313":I
    check-cast v2, Ljava/util/List;

    .line 313
    nop

    .line 134
    .end local v0    # "$this$map\\4":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map\\4\\134":I
    const-string v0, "position"

    const-wide/16 v3, 0x0

    invoke-interface {p4, v0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-interface {p2, v2, p3, v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setMediaItems(Ljava/util/List;IJ)V

    .line 135
    const-string v0, "repeat"

    const/4 v1, 0x2

    invoke-interface {p4, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-interface {p2, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setRepeatMode(I)V

    .line 136
    const-string v0, "shuffle"

    const/4 v1, 0x0

    invoke-interface {p4, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-interface {p2, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setShuffleModeEnabled(Z)V

    .line 137
    invoke-interface {p2}, Landroidx/media3/exoplayer/ExoPlayer;->prepare()V

    .line 138
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final runOnMain(Lkotlin/jvm/functions/Function0;)Z
    .locals 2
    .param p1, "block"    # Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)Z"
        }
    .end annotation

    .line 198
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Lbr/com/thomas/assistente/MusicService;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda7;-><init>(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method private static final runOnMain$lambda$23(Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .param p0, "$tmp0"    # Lkotlin/jvm/functions/Function0;

    .line 198
    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method private final samplePlayback()V
    .locals 14

    .line 99
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 100
    .local v0, "p":Landroidx/media3/common/Player;
    :cond_0
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v1, v1, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-nez v1, :cond_1

    goto/16 :goto_0

    .line 101
    .local v1, "id":Ljava/lang/String;
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .local v2, "now":J
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentPosition()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    invoke-static {v4, v5, v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v4

    .line 102
    .local v4, "pos":J
    iget-object v8, p0, Lbr/com/thomas/assistente/MusicService;->countedTrackId:Ljava/lang/String;

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    iput-object v1, p0, Lbr/com/thomas/assistente/MusicService;->countedTrackId:Ljava/lang/String;

    iput-wide v6, p0, Lbr/com/thomas/assistente/MusicService;->countedPlayedMs:J

    const/4 v6, 0x0

    iput-boolean v6, p0, Lbr/com/thomas/assistente/MusicService;->countRecorded:Z

    iput-wide v4, p0, Lbr/com/thomas/assistente/MusicService;->lastSamplePosition:J

    iput-wide v2, p0, Lbr/com/thomas/assistente/MusicService;->lastSampleAt:J

    return-void

    .line 103
    :cond_2
    invoke-interface {v0}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v8

    if-eqz v8, :cond_3

    iget-wide v8, p0, Lbr/com/thomas/assistente/MusicService;->lastSampleAt:J

    cmp-long v8, v8, v6

    if-lez v8, :cond_3

    iget-wide v8, p0, Lbr/com/thomas/assistente/MusicService;->lastSamplePosition:J

    cmp-long v8, v4, v8

    if-ltz v8, :cond_3

    iget-wide v8, p0, Lbr/com/thomas/assistente/MusicService;->countedPlayedMs:J

    iget-wide v10, p0, Lbr/com/thomas/assistente/MusicService;->lastSampleAt:J

    sub-long v10, v2, v10

    const-wide/16 v12, 0x5dc

    invoke-static {v10, v11, v12, v13}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v10

    add-long/2addr v8, v10

    iput-wide v8, p0, Lbr/com/thomas/assistente/MusicService;->countedPlayedMs:J

    .line 104
    :cond_3
    iput-wide v2, p0, Lbr/com/thomas/assistente/MusicService;->lastSampleAt:J

    iput-wide v4, p0, Lbr/com/thomas/assistente/MusicService;->lastSamplePosition:J

    .line 105
    invoke-interface {v0}, Landroidx/media3/common/Player;->getDuration()J

    move-result-wide v8

    .line 106
    .local v8, "duration":J
    cmp-long v6, v8, v6

    const-wide/16 v10, 0x7530

    if-lez v6, :cond_4

    const-wide/16 v6, 0x2

    div-long v6, v8, v6

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    .line 107
    .local v10, "threshold":J
    :cond_4
    iget-boolean v6, p0, Lbr/com/thomas/assistente/MusicService;->countRecorded:Z

    if-nez v6, :cond_5

    iget-wide v6, p0, Lbr/com/thomas/assistente/MusicService;->countedPlayedMs:J

    cmp-long v6, v6, v10

    if-ltz v6, :cond_5

    invoke-static {v1}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 108
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    .local v6, "trackId":J
    const/4 v12, 0x1

    iput-boolean v12, p0, Lbr/com/thomas/assistente/MusicService;->countRecorded:Z

    .line 109
    new-instance v12, Ljava/lang/Thread;

    new-instance v13, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda3;

    invoke-direct {v13, p0, v6, v7}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda3;-><init>(Lbr/com/thomas/assistente/MusicService;J)V

    invoke-direct {v12, v13}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    .line 111
    .end local v6    # "trackId":J
    :cond_5
    return-void

    .line 100
    .end local v1    # "id":Ljava/lang/String;
    .end local v2    # "now":J
    .end local v4    # "pos":J
    .end local v8    # "duration":J
    .end local v10    # "threshold":J
    :cond_6
    :goto_0
    return-void

    .line 99
    .end local v0    # "p":Landroidx/media3/common/Player;
    :cond_7
    :goto_1
    return-void
.end method

.method private static final samplePlayback$lambda$2(Lbr/com/thomas/assistente/MusicService;J)V
    .locals 5
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MusicService;
    .param p1, "$trackId"    # J

    .line 109
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    .line 287
    .local v0, "$this$samplePlayback_u24lambda_u242_u24lambda_u241\\1":Lbr/com/thomas/assistente/MusicService;
    const/4 v1, 0x0

    .line 109
    .local v1, "$i$a$-runCatching-MusicService$samplePlayback$1$1\\1\\109\\0":I
    sget-object v2, Lbr/com/thomas/assistente/MusicDatabase;->Companion:Lbr/com/thomas/assistente/MusicDatabase$Companion;

    move-object v3, v0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lbr/com/thomas/assistente/MusicDatabase$Companion;->get(Landroid/content/Context;)Lbr/com/thomas/assistente/MusicDatabase;

    move-result-object v2

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MusicDatabase;->library()Lbr/com/thomas/assistente/LibraryDao;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v2, p1, p2, v3, v4}, Lbr/com/thomas/assistente/LibraryDao;->recordPlay(JJ)V

    .end local v0    # "$this$samplePlayback_u24lambda_u242_u24lambda_u241\\1":Lbr/com/thomas/assistente/MusicService;
    .end local v1    # "$i$a$-runCatching-MusicService$samplePlayback$1$1\\1\\109\\0":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method private final savePlaybackState()V
    .locals 14

    .line 113
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 114
    .local v0, "p":Landroidx/media3/common/Player;
    :cond_0
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v1, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz v1, :cond_1

    const-string v4, "preview:"

    const/4 v5, 0x2

    invoke-static {v1, v4, v3, v5, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x1

    if-ne v1, v4, :cond_1

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    if-eqz v4, :cond_2

    return-void

    .line 115
    :cond_2
    const-string v1, "playback_state"

    invoke-virtual {p0, v1, v3}, Lbr/com/thomas/assistente/MusicService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 116
    .local v1, "prefs":Landroid/content/SharedPreferences;
    invoke-interface {v0}, Landroidx/media3/common/Player;->getMediaItemCount()I

    move-result v4

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map\\1":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 268
    .local v5, "$i$f$map\\1\\116":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination\\2":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapTo\\2":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 269
    .local v8, "$i$f$mapTo\\2\\268":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    move-object v10, v9

    check-cast v10, Lkotlin/collections/IntIterator;

    invoke-virtual {v10}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v10

    .line 270
    .local v10, "item\\2":I
    move v11, v10

    .local v11, "it\\3":I
    const/4 v12, 0x0

    .line 116
    .local v12, "$i$a$-map-MusicService$savePlaybackState$ids$1\\3\\270\\0":I
    invoke-interface {v0, v11}, Landroidx/media3/common/Player;->getMediaItemAt(I)Landroidx/media3/common/MediaItem;

    move-result-object v13

    iget-object v11, v13, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    .line 270
    .end local v11    # "it\\3":I
    .end local v12    # "$i$a$-map-MusicService$savePlaybackState$ids$1\\3\\270\\0":I
    invoke-interface {v6, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 271
    .end local v10    # "item\\2":I
    :cond_3
    nop

    .end local v6    # "destination\\2":Ljava/util/Collection;
    .end local v7    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo\\2\\268":I
    check-cast v6, Ljava/util/List;

    .line 268
    nop

    .end local v4    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map\\1\\116":I
    check-cast v6, Ljava/util/Collection;

    .line 116
    nop

    .local v6, "$this$toTypedArray\\4":Ljava/util/Collection;
    const/4 v4, 0x0

    .line 272
    .local v4, "$i$f$toTypedArray\\4\\116":I
    move-object v5, v6

    .line 273
    .local v5, "this_\\4":Ljava/util/Collection;
    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v5, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    .line 116
    .end local v4    # "$i$f$toTypedArray\\4\\116":I
    .end local v5    # "this_\\4":Ljava/util/Collection;
    .end local v6    # "$this$toTypedArray\\4":Ljava/util/Collection;
    move-object v4, v3

    check-cast v4, [Ljava/lang/String;

    .line 117
    .local v4, "ids":[Ljava/lang/String;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v5, ","

    check-cast v5, Ljava/lang/CharSequence;

    const/16 v11, 0x3e

    const/4 v12, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v4 .. v12}, Lkotlin/collections/ArraysKt;->joinToString$default([Ljava/lang/Object;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "ids"

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v5

    if-eqz v5, :cond_4

    iget-object v2, v5, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    :cond_4
    const-string v5, "id"

    invoke-interface {v3, v5, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 118
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentPosition()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    invoke-static {v5, v6, v7, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v5

    const-string v3, "position"

    invoke-interface {v2, v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "repeat"

    invoke-interface {v0}, Landroidx/media3/common/Player;->getRepeatMode()I

    move-result v5

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 119
    const-string v3, "shuffle"

    invoke-interface {v0}, Landroidx/media3/common/Player;->getShuffleModeEnabled()Z

    move-result v5

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 120
    return-void

    .line 113
    .end local v0    # "p":Landroidx/media3/common/Player;
    .end local v1    # "prefs":Landroid/content/SharedPreferences;
    .end local v4    # "ids":[Ljava/lang/String;
    :cond_5
    :goto_2
    return-void
.end method

.method private final score(Lbr/com/thomas/assistente/Track;Ljava/lang/String;)I
    .locals 8
    .param p1, "track"    # Lbr/com/thomas/assistente/Track;
    .param p2, "query"    # Ljava/lang/String;

    .line 264
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .local v0, "q":Ljava/lang/String;
    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getTitle()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v2, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getArtist()Ljava/lang/String;

    move-result-object v3

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v4, v5

    :cond_1
    add-int/2addr v2, v4

    return v2
.end method

.method public static synthetic setSleepTimer$default(Lbr/com/thomas/assistente/MusicService;Ljava/lang/Integer;ZILjava/lang/Object;)V
    .locals 0

    .line 159
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lbr/com/thomas/assistente/MusicService;->setSleepTimer(Ljava/lang/Integer;Z)V

    return-void
.end method

.method private final toJpeg(Landroid/graphics/Bitmap;)[B
    .locals 6
    .param p1, "$this$toJpeg"    # Landroid/graphics/Bitmap;

    .line 263
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    check-cast v0, Ljava/io/Closeable;

    :try_start_0
    move-object v1, v0

    check-cast v1, Ljava/io/ByteArrayOutputStream;

    .line 287
    .local v1, "stream\\1":Ljava/io/ByteArrayOutputStream;
    const/4 v2, 0x0

    .line 263
    .local v2, "$i$a$-use-MusicService$toJpeg$1\\1\\263\\0":I
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    move-object v4, v1

    check-cast v4, Ljava/io/OutputStream;

    const/16 v5, 0x58

    invoke-virtual {p1, v3, v5, v4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v1    # "stream\\1":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "$i$a$-use-MusicService$toJpeg$1\\1\\263\\0":I
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const-string v0, "use(...)"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v3

    :catchall_0
    move-exception v1

    .end local p1    # "$this$toJpeg":Landroid/graphics/Bitmap;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p1    # "$this$toJpeg":Landroid/graphics/Bitmap;
    :catchall_1
    move-exception v2

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private final updateWidget(Lbr/com/thomas/assistente/Track;ZLandroid/graphics/Bitmap;)V
    .locals 14
    .param p1, "track"    # Lbr/com/thomas/assistente/Track;
    .param p2, "playing"    # Z
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;

    .line 246
    const-string v0, "widget_state"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lbr/com/thomas/assistente/MusicService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 247
    .local v2, "prefs":Landroid/content/SharedPreferences;
    const/4 v3, 0x0

    if-eqz p1, :cond_0

    move-object v0, p1

    .line 287
    .local v0, "it\\1":Lbr/com/thomas/assistente/Track;
    const/4 v4, 0x0

    .line 247
    .local v4, "$i$a$-let-MusicService$updateWidget$coverFile$1\\1\\247\\0":I
    sget-object v5, Lbr/com/thomas/assistente/CoverArt;->INSTANCE:Lbr/com/thomas/assistente/CoverArt;

    move-object v6, p0

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v5, v6, v0}, Lbr/com/thomas/assistente/CoverArt;->file(Landroid/content/Context;Lbr/com/thomas/assistente/Track;)Ljava/io/File;

    move-result-object v0

    .end local v0    # "it\\1":Lbr/com/thomas/assistente/Track;
    .end local v4    # "$i$a$-let-MusicService$updateWidget$coverFile$1\\1\\247\\0":I
    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    move-object v4, v0

    .line 248
    .local v4, "coverFile":Ljava/io/File;
    if-eqz p3, :cond_6

    if-eqz v4, :cond_6

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lbr/com/thomas/assistente/MusicService;

    move-object v5, v0

    .local v5, "$this$updateWidget_u24lambda_u2434\\2":Lbr/com/thomas/assistente/MusicService;
    const/4 v6, 0x0

    .line 249
    .local v6, "$i$a$-runCatching-MusicService$updateWidget$1\\2\\248\\0":I
    move-object/from16 v0, p3

    .line 287
    .local v0, "it\\3":Landroid/graphics/Bitmap;
    const/4 v7, 0x0

    .line 249
    .local v7, "$i$a$-takeIf-MusicService$updateWidget$1$sourceCopy$1\\3\\249\\2":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v8

    .end local v0    # "it\\3":Landroid/graphics/Bitmap;
    .end local v7    # "$i$a$-takeIf-MusicService$updateWidget$1$sourceCopy$1\\3\\249\\2":I
    if-nez v8, :cond_1

    move-object/from16 v0, p3

    goto :goto_1

    :cond_1
    move-object v0, v3

    :goto_1
    if-eqz v0, :cond_5

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0, v7, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_3

    :cond_2
    move-object v7, v0

    .line 250
    .local v7, "sourceCopy\\2":Landroid/graphics/Bitmap;
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/16 v8, 0x100

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v9, 0x1

    invoke-static {v7, v0, v8, v9}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v8, "createScaledBitmap(...)"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v0

    .line 251
    .local v8, "scaled\\2":Landroid/graphics/Bitmap;
    if-ne v8, v7, :cond_3

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2

    :cond_3
    move-object v0, v8

    :goto_2
    move-object v1, v0

    .line 252
    .local v1, "small\\2":Landroid/graphics/Bitmap;
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_4
    new-instance v0, Ljava/io/FileOutputStream;

    .line 253
    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v9, v0

    check-cast v9, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v9

    check-cast v0, Ljava/io/FileOutputStream;

    .line 287
    .local v0, "it\\4":Ljava/io/FileOutputStream;
    const/4 v10, 0x0

    .line 253
    .local v10, "$i$a$-use-MusicService$updateWidget$1$1\\4\\253\\2":I
    sget-object v11, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    move-object v12, v0

    check-cast v12, Ljava/io/OutputStream;

    const/16 v13, 0x55

    invoke-virtual {v1, v11, v13, v12}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it\\4":Ljava/io/FileOutputStream;
    .end local v10    # "$i$a$-use-MusicService$updateWidget$1$1\\4\\253\\2":I
    :try_start_2
    invoke-static {v9, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 254
    goto :goto_3

    .line 253
    :catchall_0
    move-exception v0

    move-object v10, v0

    .end local v1    # "small\\2":Landroid/graphics/Bitmap;
    .end local v2    # "prefs":Landroid/content/SharedPreferences;
    .end local v4    # "coverFile":Ljava/io/File;
    .end local v5    # "$this$updateWidget_u24lambda_u2434\\2":Lbr/com/thomas/assistente/MusicService;
    .end local v6    # "$i$a$-runCatching-MusicService$updateWidget$1\\2\\248\\0":I
    .end local v7    # "sourceCopy\\2":Landroid/graphics/Bitmap;
    .end local v8    # "scaled\\2":Landroid/graphics/Bitmap;
    .end local p1    # "track":Lbr/com/thomas/assistente/Track;
    .end local p2    # "playing":Z
    .end local p3    # "bitmap":Landroid/graphics/Bitmap;
    :try_start_3
    throw v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "small\\2":Landroid/graphics/Bitmap;
    .restart local v2    # "prefs":Landroid/content/SharedPreferences;
    .restart local v4    # "coverFile":Ljava/io/File;
    .restart local v5    # "$this$updateWidget_u24lambda_u2434\\2":Lbr/com/thomas/assistente/MusicService;
    .restart local v6    # "$i$a$-runCatching-MusicService$updateWidget$1\\2\\248\\0":I
    .restart local v7    # "sourceCopy\\2":Landroid/graphics/Bitmap;
    .restart local v8    # "scaled\\2":Landroid/graphics/Bitmap;
    .restart local p1    # "track":Lbr/com/thomas/assistente/Track;
    .restart local p2    # "playing":Z
    .restart local p3    # "bitmap":Landroid/graphics/Bitmap;
    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v9, v10}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "prefs":Landroid/content/SharedPreferences;
    .end local v4    # "coverFile":Ljava/io/File;
    .end local p1    # "track":Lbr/com/thomas/assistente/Track;
    .end local p2    # "playing":Z
    .end local p3    # "bitmap":Landroid/graphics/Bitmap;
    throw v0

    .line 254
    .end local v1    # "small\\2":Landroid/graphics/Bitmap;
    .end local v5    # "$this$updateWidget_u24lambda_u2434\\2":Lbr/com/thomas/assistente/MusicService;
    .end local v6    # "$i$a$-runCatching-MusicService$updateWidget$1\\2\\248\\0":I
    .end local v7    # "sourceCopy\\2":Landroid/graphics/Bitmap;
    .end local v8    # "scaled\\2":Landroid/graphics/Bitmap;
    .restart local v2    # "prefs":Landroid/content/SharedPreferences;
    .restart local v4    # "coverFile":Ljava/io/File;
    .restart local p1    # "track":Lbr/com/thomas/assistente/Track;
    .restart local p2    # "playing":Z
    .restart local p3    # "bitmap":Landroid/graphics/Bitmap;
    :cond_5
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 248
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    :cond_6
    :goto_4
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 256
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 287
    move-object v5, v1

    .local v5, "it\\5":Ljava/lang/String;
    const/4 v6, 0x0

    .line 256
    .local v6, "$i$a$-takeIf-MusicService$updateWidget$2\\5\\256\\0":I
    move-object v7, v5

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    .end local v5    # "it\\5":Ljava/lang/String;
    .end local v6    # "$i$a$-takeIf-MusicService$updateWidget$2\\5\\256\\0":I
    if-nez v7, :cond_7

    goto :goto_5

    :cond_7
    move-object v1, v3

    :goto_5
    if-eqz v1, :cond_8

    .line 287
    nop

    .local v1, "p0\\6":Ljava/lang/String;
    const/4 v5, 0x0

    .line 256
    .local v5, "$i$a$-let-MusicService$updateWidget$3\\6\\256\\0":I
    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/MusicService;->cleanMediaTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .end local v1    # "p0\\6":Ljava/lang/String;
    .end local v5    # "$i$a$-let-MusicService$updateWidget$3\\6\\256\\0":I
    if-nez v1, :cond_9

    :cond_8
    const-string v1, "Toque numa m\u00fasica"

    :cond_9
    const-string v5, "title"

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 257
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getArtist()Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_a
    move-object v1, v3

    :goto_6
    if-nez v1, :cond_b

    const-string v1, ""

    :cond_b
    const-string v5, "artist"

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 258
    if-eqz v4, :cond_c

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    :cond_c
    const-string v1, "cover"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 259
    const-string v1, "playing"

    move/from16 v3, p2

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 260
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 261
    sget-object v0, Lbr/com/thomas/assistente/SomWidgetProvider;->Companion:Lbr/com/thomas/assistente/SomWidgetProvider$Companion;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;->refresh(Landroid/content/Context;)V

    .line 262
    return-void
.end method


# virtual methods
.method private static configureMusicAudioFocus(Landroidx/media3/exoplayer/ExoPlayer;)V
    .locals 3

    :try_start_0
    new-instance v0, Landroidx/media3/common/AudioAttributes$Builder;
    invoke-direct {v0}, Landroidx/media3/common/AudioAttributes$Builder;-><init>()V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroidx/media3/common/AudioAttributes$Builder;->setUsage(I)Landroidx/media3/common/AudioAttributes$Builder;
    move-result-object v1
    const/4 v2, 0x2
    invoke-virtual {v1, v2}, Landroidx/media3/common/AudioAttributes$Builder;->setContentType(I)Landroidx/media3/common/AudioAttributes$Builder;
    move-result-object v0
    invoke-virtual {v0}, Landroidx/media3/common/AudioAttributes$Builder;->build()Landroidx/media3/common/AudioAttributes;
    move-result-object v0
    const/4 v1, 0x1
    invoke-interface {p0, v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setAudioAttributes(Landroidx/media3/common/AudioAttributes;Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method public onCreate()V
    .locals 6

    .line 42
    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onCreate()V

    .line 43
    nop

    .line 44
    new-instance v0, Landroidx/media3/session/DefaultMediaNotificationProvider;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/media3/session/DefaultMediaNotificationProvider;-><init>(Landroid/content/Context;)V

    move-object v1, v0

    .local v1, "$this$onCreate_u24lambda_u240\\1":Landroidx/media3/session/DefaultMediaNotificationProvider;
    const/4 v2, 0x0

    .line 45
    .local v2, "$i$a$-apply-MusicService$onCreate$1\\1\\44\\0":I
    sget v3, Lbr/com/thomas/assistente/R$drawable;->ic_notification_note:I

    invoke-virtual {v1, v3}, Landroidx/media3/session/DefaultMediaNotificationProvider;->setSmallIcon(I)V

    .line 46
    nop

    .line 44
    .end local v1    # "$this$onCreate_u24lambda_u240\\1":Landroidx/media3/session/DefaultMediaNotificationProvider;
    .end local v2    # "$i$a$-apply-MusicService$onCreate$1\\1\\44\\0":I
    check-cast v0, Landroidx/media3/session/MediaNotification$Provider;

    .line 43
    invoke-virtual {p0, v0}, Lbr/com/thomas/assistente/MusicService;->setMediaNotificationProvider(Landroidx/media3/session/MediaNotification$Provider;)V

    .line 48
    new-instance v0, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    .local v0, "player":Landroidx/media3/exoplayer/ExoPlayer;
    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setHandleAudioBecomingNoisy(Z)V

    invoke-static {v0}, Lbr/com/thomas/assistente/MusicService;->configureMusicAudioFocus(Landroidx/media3/exoplayer/ExoPlayer;)V

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setRepeatMode(I)V

    .line 50
    new-instance v2, Lbr/com/thomas/assistente/EqualizerManager;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-direct {v2, v3}, Lbr/com/thomas/assistente/EqualizerManager;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lbr/com/thomas/assistente/MusicService;->equalizerManager:Lbr/com/thomas/assistente/EqualizerManager;

    .line 51
    iget-object v2, p0, Lbr/com/thomas/assistente/MusicService;->equalizerManager:Lbr/com/thomas/assistente/EqualizerManager;

    if-eqz v2, :cond_0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getAudioSessionId()I

    move-result v3

    invoke-virtual {v2, v3}, Lbr/com/thomas/assistente/EqualizerManager;->attach(I)V

    .line 52
    :cond_0
    iget-object v2, p0, Lbr/com/thomas/assistente/MusicService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lbr/com/thomas/assistente/MusicService;->saveState:Lbr/com/thomas/assistente/MusicService$saveState$1;

    check-cast v3, Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 53
    iget-object v2, p0, Lbr/com/thomas/assistente/MusicService;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lbr/com/thomas/assistente/MusicService;->countPlayback:Lbr/com/thomas/assistente/MusicService$countPlayback$1;

    check-cast v3, Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 54
    new-instance v2, Landroidx/media3/session/MediaSession$Builder;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    move-object v4, v0

    check-cast v4, Landroidx/media3/common/Player;

    invoke-direct {v2, v3, v4}, Landroidx/media3/session/MediaSession$Builder;-><init>(Landroid/content/Context;Landroidx/media3/common/Player;)V

    .line 56
    new-array v1, v1, [Landroidx/media3/session/CommandButton;

    new-instance v3, Landroidx/media3/session/CommandButton$Builder;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Landroidx/media3/session/CommandButton$Builder;-><init>(I)V

    .line 57
    const-string v5, "Anterior"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroidx/media3/session/CommandButton$Builder;->setDisplayName(Ljava/lang/CharSequence;)Landroidx/media3/session/CommandButton$Builder;

    move-result-object v3

    .line 58
    sget v5, Lbr/com/thomas/assistente/R$drawable;->ic_player_previous:I

    invoke-virtual {v3, v5}, Landroidx/media3/session/CommandButton$Builder;->setCustomIconResId(I)Landroidx/media3/session/CommandButton$Builder;

    move-result-object v3

    .line 59
    const/4 v5, 0x7

    invoke-virtual {v3, v5}, Landroidx/media3/session/CommandButton$Builder;->setPlayerCommand(I)Landroidx/media3/session/CommandButton$Builder;

    move-result-object v3

    .line 60
    invoke-virtual {v3}, Landroidx/media3/session/CommandButton$Builder;->build()Landroidx/media3/session/CommandButton;

    move-result-object v3

    aput-object v3, v1, v4

    .line 56
    nop

    .line 61
    new-instance v3, Landroidx/media3/session/CommandButton$Builder;

    invoke-direct {v3, v4}, Landroidx/media3/session/CommandButton$Builder;-><init>(I)V

    .line 62
    const-string v4, "Pr\u00f3xima"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroidx/media3/session/CommandButton$Builder;->setDisplayName(Ljava/lang/CharSequence;)Landroidx/media3/session/CommandButton$Builder;

    move-result-object v3

    .line 63
    sget v4, Lbr/com/thomas/assistente/R$drawable;->ic_player_next:I

    invoke-virtual {v3, v4}, Landroidx/media3/session/CommandButton$Builder;->setCustomIconResId(I)Landroidx/media3/session/CommandButton$Builder;

    move-result-object v3

    .line 64
    const/16 v4, 0x9

    invoke-virtual {v3, v4}, Landroidx/media3/session/CommandButton$Builder;->setPlayerCommand(I)Landroidx/media3/session/CommandButton$Builder;

    move-result-object v3

    .line 65
    invoke-virtual {v3}, Landroidx/media3/session/CommandButton$Builder;->build()Landroidx/media3/session/CommandButton;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v1, v4

    .line 56
    nop

    .line 55
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/media3/session/MediaSession$Builder;->setMediaButtonPreferences(Ljava/util/List;)Landroidx/media3/session/MediaSession$Builder;

    move-result-object v1

    .line 67
    invoke-virtual {v1}, Landroidx/media3/session/MediaSession$Builder;->build()Landroidx/media3/session/MediaSession;

    move-result-object v1

    .line 54
    iput-object v1, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    .line 68
    new-instance v1, Lbr/com/thomas/assistente/MusicService$onCreate$2;

    invoke-direct {v1, p0, v0}, Lbr/com/thomas/assistente/MusicService$onCreate$2;-><init>(Lbr/com/thomas/assistente/MusicService;Landroidx/media3/exoplayer/ExoPlayer;)V

    check-cast v1, Landroidx/media3/common/Player$Listener;

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 96
    invoke-direct {p0, v0}, Lbr/com/thomas/assistente/MusicService;->restorePlaybackState(Landroidx/media3/exoplayer/ExoPlayer;)V

    .line 97
    return-void
.end method

.method public onDestroy()V
    .locals 4

    .line 166
    invoke-direct {p0}, Lbr/com/thomas/assistente/MusicService;->savePlaybackState()V

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lbr/com/thomas/assistente/MusicService;->sleepAt:J

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->equalizerManager:Lbr/com/thomas/assistente/EqualizerManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lbr/com/thomas/assistente/EqualizerManager;->release()V

    :cond_0
    iput-object v1, p0, Lbr/com/thomas/assistente/MusicService;->equalizerManager:Lbr/com/thomas/assistente/EqualizerManager;

    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->release()V

    :cond_1
    iput-object v1, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onDestroy()V

    return-void
.end method

.method public onGetSession(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/session/MediaSession;
    .locals 1
    .param p1, "controllerInfo"    # Landroidx/media3/session/MediaSession$ControllerInfo;

    const-string v0, "controllerInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    return-object v0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 7
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 169
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v2, "br.com.thomas.assistente.widget.PROXIMA"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 172
    :cond_1
    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-interface {v1}, Landroidx/media3/common/Player;->seekToNextMediaItem()V

    goto/16 :goto_1

    .line 169
    :sswitch_1
    const-string v2, "br.com.thomas.assistente.REFRESH_ARTWORK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 173
    :cond_2
    invoke-direct {p0}, Lbr/com/thomas/assistente/MusicService;->refreshArtwork()V

    goto :goto_1

    .line 169
    :sswitch_2
    const-string v2, "br.com.thomas.assistente.EQUALIZER_UPDATE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    .line 174
    :cond_3
    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService;->equalizerManager:Lbr/com/thomas/assistente/EqualizerManager;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lbr/com/thomas/assistente/EqualizerManager;->saveAndApply()V

    goto :goto_1

    .line 169
    :sswitch_3
    const-string v2, "br.com.thomas.assistente.widget.ANTERIOR"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    .line 170
    :cond_4
    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 287
    .local v1, "it\\1":Landroidx/media3/common/Player;
    const/4 v2, 0x0

    .line 170
    .local v2, "$i$a$-let-MusicService$onStartCommand$1\\1\\170\\0":I
    invoke-interface {v1}, Landroidx/media3/common/Player;->getCurrentPosition()J

    move-result-wide v3

    const-wide/16 v5, 0xbb8

    cmp-long v3, v3, v5

    if-lez v3, :cond_5

    const-wide/16 v3, 0x0

    invoke-interface {v1, v3, v4}, Landroidx/media3/common/Player;->seekTo(J)V

    goto :goto_1

    :cond_5
    invoke-interface {v1}, Landroidx/media3/common/Player;->seekToPreviousMediaItem()V

    goto :goto_1

    .line 169
    .end local v1    # "it\\1":Landroidx/media3/common/Player;
    .end local v2    # "$i$a$-let-MusicService$onStartCommand$1\\1\\170\\0":I
    :sswitch_4
    const-string v2, "br.com.thomas.assistente.widget.PLAY_PAUSE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_1

    .line 171
    :cond_6
    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 287
    .local v1, "it\\2":Landroidx/media3/common/Player;
    const/4 v2, 0x0

    .line 171
    .local v2, "$i$a$-let-MusicService$onStartCommand$2\\2\\171\\0":I
    invoke-interface {v1}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v1}, Landroidx/media3/common/Player;->pause()V

    goto :goto_1

    :cond_7
    invoke-interface {v1}, Landroidx/media3/common/Player;->play()V

    .line 176
    .end local v1    # "it\\2":Landroidx/media3/common/Player;
    .end local v2    # "$i$a$-let-MusicService$onStartCommand$2\\2\\171\\0":I
    :cond_8
    :goto_1
    const-string v1, "sleep_minutes"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_9

    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-ne v4, v2, :cond_9

    move v4, v2

    goto :goto_2

    :cond_9
    move v4, v3

    :goto_2
    if-eqz v4, :cond_c

    .line 177
    const/4 v4, -0x1

    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 178
    .local v1, "minutes":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 287
    nop

    .local v5, "it\\3":I
    const/4 v6, 0x0

    .line 178
    .local v6, "$i$a$-takeIf-MusicService$onStartCommand$3\\3\\178\\0":I
    if-lez v5, :cond_a

    goto :goto_3

    :cond_a
    move v2, v3

    .end local v5    # "it\\3":I
    .end local v6    # "$i$a$-takeIf-MusicService$onStartCommand$3\\3\\178\\0":I
    :goto_3
    if-eqz v2, :cond_b

    goto :goto_4

    :cond_b
    move-object v4, v0

    :goto_4
    const-string v2, "sleep_end"

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {p0, v4, v2}, Lbr/com/thomas/assistente/MusicService;->setSleepTimer(Ljava/lang/Integer;Z)V

    .line 180
    .end local v1    # "minutes":I
    :cond_c
    if-eqz p1, :cond_d

    const-string v1, "query"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_d
    move-object v1, v0

    .line 181
    .local v1, "query":Ljava/lang/String;
    :goto_5
    if-eqz v1, :cond_e

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v1}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda1;-><init>(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 182
    :cond_e
    if-eqz p1, :cond_f

    const-string v2, "uri"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_6

    :cond_f
    move-object v2, v0

    .line 183
    .local v2, "uri":Ljava/lang/String;
    :goto_6
    if-eqz v2, :cond_15

    .line 184
    iget-object v3, p0, Lbr/com/thomas/assistente/MusicService;->session:Landroidx/media3/session/MediaSession;

    if-eqz v3, :cond_10

    invoke-virtual {v3}, Landroidx/media3/session/MediaSession;->getPlayer()Landroidx/media3/common/Player;

    move-result-object v3

    goto :goto_7

    :cond_10
    move-object v3, v0

    .line 185
    .local v3, "player":Landroidx/media3/common/Player;
    :goto_7
    if-eqz v3, :cond_11

    invoke-interface {v3}, Landroidx/media3/common/Player;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v4

    goto :goto_8

    :cond_11
    move-object v4, v0

    .line 186
    .local v4, "current":Landroidx/media3/common/MediaItem;
    :goto_8
    if-eqz v3, :cond_14

    if-eqz v4, :cond_12

    iget-object v5, v4, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    if-eqz v5, :cond_12

    iget-object v5, v5, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    if-eqz v5, :cond_12

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_12
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 187
    invoke-interface {v3}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-interface {v3}, Landroidx/media3/common/Player;->play()V

    .line 188
    :cond_13
    invoke-super {p0, p1, p2, p3}, Landroidx/media3/session/MediaSessionService;->onStartCommand(Landroid/content/Intent;II)I

    move-result v0

    return v0

    .line 190
    :cond_14
    new-instance v0, Ljava/lang/Thread;

    .line 194
    new-instance v5, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v2}, Lbr/com/thomas/assistente/MusicService$$ExternalSyntheticLambda2;-><init>(Lbr/com/thomas/assistente/MusicService;Ljava/lang/String;)V

    .line 190
    invoke-direct {v0, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 194
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 196
    .end local v3    # "player":Landroidx/media3/common/Player;
    .end local v4    # "current":Landroidx/media3/common/MediaItem;
    :cond_15
    invoke-super {p0, p1, p2, p3}, Landroidx/media3/session/MediaSessionService;->onStartCommand(Landroid/content/Intent;II)I

    move-result v0

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x30989657 -> :sswitch_4
        -0x2d83a52a -> :sswitch_3
        -0x15ebf23e -> :sswitch_2
        -0x135409fc -> :sswitch_1
        0x2f1f2c74 -> :sswitch_0
    .end sparse-switch
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 0
    .param p1, "rootIntent"    # Landroid/content/Intent;

    .line 165
    invoke-direct {p0}, Lbr/com/thomas/assistente/MusicService;->savePlaybackState()V

    invoke-super {p0, p1}, Landroidx/media3/session/MediaSessionService;->onTaskRemoved(Landroid/content/Intent;)V

    return-void
.end method

.method public final setSleepTimer(Ljava/lang/Integer;Z)V
    .locals 10
    .param p1, "minutes"    # Ljava/lang/Integer;
    .param p2, "untilTrackEnd"    # Z

    .line 160
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService;->sleepTick:Lbr/com/thomas/assistente/MusicService$sleepTick$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_0

    move-object v2, p1

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 287
    nop

    .local v2, "it\\1":I
    const/4 v3, 0x0

    .line 160
    .local v3, "$i$a$-let-MusicService$setSleepTimer$1\\1\\160\\0":I
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    int-to-long v6, v2

    const-wide/32 v8, 0xea60

    mul-long/2addr v6, v8

    add-long/2addr v4, v6

    .end local v2    # "it\\1":I
    .end local v3    # "$i$a$-let-MusicService$setSleepTimer$1\\1\\160\\0":I
    goto :goto_0

    :cond_0
    move-wide v4, v0

    :goto_0
    iput-wide v4, p0, Lbr/com/thomas/assistente/MusicService;->sleepAt:J

    .line 161
    iput-boolean p2, p0, Lbr/com/thomas/assistente/MusicService;->sleepEndOfTrack:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lbr/com/thomas/assistente/MusicService;->fading:Z

    .line 162
    iget-wide v2, p0, Lbr/com/thomas/assistente/MusicService;->sleepAt:J

    cmp-long v0, v2, v0

    if-gtz v0, :cond_1

    iget-boolean v0, p0, Lbr/com/thomas/assistente/MusicService;->sleepEndOfTrack:Z

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lbr/com/thomas/assistente/MusicService;->sleepTick:Lbr/com/thomas/assistente/MusicService$sleepTick$1;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 163
    :cond_2
    return-void
.end method

.method public final sleepRemainingMs()J
    .locals 4

    .line 164
    iget-wide v0, p0, Lbr/com/thomas/assistente/MusicService;->sleepAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    return-wide v0
.end method
