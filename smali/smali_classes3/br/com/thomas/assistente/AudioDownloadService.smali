.class public final Lbr/com/thomas/assistente/AudioDownloadService;
.super Landroid/app/Service;
.source "AudioDownloadService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbr/com/thomas/assistente/AudioDownloadService$Companion;,
        Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;,
        Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAudioDownloadService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AudioDownloadService.kt\nbr/com/thomas/assistente/AudioDownloadService\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 6 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 7 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,1178:1\n1869#2:1179\n1870#2:1181\n774#2:1182\n865#2,2:1183\n1869#2,2:1185\n1869#2,2:1187\n774#2:1189\n865#2,2:1190\n1869#2,2:1192\n1869#2,2:1196\n774#2:1224\n865#2,2:1225\n774#2:1227\n865#2,2:1228\n1999#2,14:1230\n774#2:1244\n865#2,2:1245\n1999#2,14:1247\n1563#2:1261\n1634#2,3:1262\n1869#2,2:1265\n1999#2,14:1267\n1878#2,3:1281\n295#2,2:1286\n774#2:1294\n865#2,2:1295\n1#3:1180\n13805#4,2:1194\n13805#4,2:1198\n1400#4,2:1200\n13805#4,2:1202\n13805#4,2:1204\n13805#4,2:1206\n13805#4,2:1210\n13805#4,2:1214\n13805#4,2:1216\n12970#4,2:1218\n13805#4,2:1220\n183#5,2:1208\n183#5,2:1212\n183#5,2:1222\n183#5,2:1292\n37#6,2:1284\n37#6,2:1288\n37#6,2:1290\n1088#7,2:1297\n*S KotlinDebug\n*F\n+ 1 AudioDownloadService.kt\nbr/com/thomas/assistente/AudioDownloadService\n*L\n56#1:1179\n56#1:1181\n60#1:1182\n60#1:1183,2\n62#1:1185,2\n70#1:1187,2\n74#1:1189\n74#1:1190,2\n76#1:1192,2\n369#1:1196,2\n513#1:1224\n513#1:1225,2\n514#1:1227\n514#1:1228,2\n514#1:1230,14\n515#1:1244\n515#1:1245,2\n516#1:1247,14\n565#1:1261\n565#1:1262,3\n594#1:1265,2\n686#1:1267,14\n692#1:1281,3\n856#1:1286,2\n1045#1:1294\n1045#1:1295,2\n164#1:1194,2\n370#1:1198,2\n187#1:1200,2\n370#1:1202,2\n222#1:1204,2\n370#1:1206,2\n310#1:1210,2\n331#1:1214,2\n370#1:1216,2\n359#1:1218,2\n370#1:1220,2\n275#1:1208,2\n314#1:1212,2\n492#1:1222,2\n952#1:1292,2\n793#1:1284,2\n895#1:1288,2\n919#1:1290,2\n791#1:1297,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00b4\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0007\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0003\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u0011\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\u0018\u0000 \u0087\u00012\u00020\u0001:\u0006\u0086\u0001\u0087\u0001\u0088\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\"\u001a\u0004\u0018\u00010#2\u0008\u0010$\u001a\u0004\u0018\u00010%H\u0016J\"\u0010&\u001a\u00020\u00112\u0008\u0010$\u001a\u0004\u0018\u00010%2\u0006\u0010\'\u001a\u00020\u00112\u0006\u0010(\u001a\u00020\u0011H\u0016J\u0008\u0010)\u001a\u00020*H\u0002JT\u0010+\u001a\u00020*2\u0006\u0010,\u001a\u00020\u000e2\u0006\u0010-\u001a\u00020\u000e2\u0008\u0010.\u001a\u0004\u0018\u00010\u000e2\u0006\u0010/\u001a\u00020\u000e2\u0006\u00100\u001a\u00020\u000e2\u0006\u00101\u001a\u0002022\u0006\u00103\u001a\u00020\u000e2\u0008\u00104\u001a\u0004\u0018\u00010\u000e2\u0006\u00105\u001a\u00020\u000eH\u0002J\\\u00106\u001a\u00020*2\u0006\u00107\u001a\u0002082\u0006\u00109\u001a\u00020\u000e2\u0006\u0010:\u001a\u00020\u000e2\u0006\u0010;\u001a\u00020\u000e2\u0008\u0010<\u001a\u0004\u0018\u00010\u000e2\u0008\u00104\u001a\u0004\u0018\u00010\u000e2\u0006\u00100\u001a\u00020\u000e2\u0006\u00101\u001a\u0002022\u0006\u0010=\u001a\u0002082\u0006\u00105\u001a\u00020\u000eH\u0002J\u0010\u0010>\u001a\u00020*2\u0006\u0010?\u001a\u00020@H\u0002J\u0010\u0010A\u001a\u00020B2\u0006\u0010C\u001a\u00020DH\u0002J0\u0010E\u001a\u0002082\u0006\u0010,\u001a\u00020\u000e2\u0006\u00103\u001a\u00020\u000e2\u0006\u0010:\u001a\u00020\u000e2\u0006\u0010;\u001a\u00020\u000e2\u0006\u0010F\u001a\u000208H\u0002J\u0018\u0010G\u001a\u00020*2\u0006\u0010,\u001a\u00020\u000e2\u0006\u0010H\u001a\u000208H\u0002J\u001c\u0010I\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u0002020J2\u0006\u0010,\u001a\u00020\u000eH\u0002J\u0018\u0010K\u001a\u00020*2\u0006\u0010,\u001a\u00020\u000e2\u0006\u0010H\u001a\u000208H\u0002J$\u0010L\u001a\u00020 2\u0006\u0010,\u001a\u00020\u000e2\u0008\u0010M\u001a\u0004\u0018\u00010\u000e2\u0008\u0008\u0002\u0010N\u001a\u00020\u000eH\u0002J \u0010O\u001a\u00020*2\u0006\u0010P\u001a\u0002022\u0006\u0010Q\u001a\u0002022\u0006\u0010R\u001a\u000202H\u0002J.\u0010S\u001a\u0004\u0018\u0001082\u0008\u0010<\u001a\u0004\u0018\u00010\u000e2\u0006\u00109\u001a\u00020\u000e2\u0008\u00104\u001a\u0004\u0018\u00010\u000e2\u0006\u0010=\u001a\u000208H\u0002J3\u0010T\u001a\u00020*2\u0006\u0010U\u001a\u00020V2\u0008\u0010W\u001a\u0004\u0018\u0001022\u0008\u0010X\u001a\u0004\u0018\u0001082\u0008\u0010<\u001a\u0004\u0018\u00010\u000eH\u0002\u00a2\u0006\u0002\u0010YJ\u001a\u0010Z\u001a\u0004\u0018\u0001082\u0006\u0010[\u001a\u0002082\u0006\u0010F\u001a\u000208H\u0002J2\u0010\\\u001a\u0004\u0018\u0001082\u0006\u00107\u001a\u0002082\u0006\u0010]\u001a\u0002082\u0006\u0010:\u001a\u00020\u000e2\u0006\u0010;\u001a\u00020\u000e2\u0006\u0010F\u001a\u000208H\u0002J\u0010\u0010^\u001a\u00020*2\u0006\u0010_\u001a\u00020\u000eH\u0002J\u0010\u0010`\u001a\u00020*2\u0006\u0010_\u001a\u00020\u000eH\u0002J\u0012\u0010a\u001a\u0004\u0018\u00010b2\u0006\u0010c\u001a\u00020VH\u0002J\u0012\u0010d\u001a\u0004\u0018\u00010\u000e2\u0006\u0010,\u001a\u00020\u000eH\u0002J\u0010\u0010e\u001a\u00020\u000c2\u0006\u0010f\u001a\u000208H\u0002J\u001a\u0010g\u001a\u0004\u0018\u0001082\u0006\u0010[\u001a\u0002082\u0006\u0010F\u001a\u000208H\u0002J(\u0010h\u001a\u0002082\u0006\u0010[\u001a\u0002082\u0006\u0010F\u001a\u0002082\u0006\u0010:\u001a\u00020\u000e2\u0006\u0010;\u001a\u00020\u000eH\u0002J\u0018\u0010i\u001a\u0002082\u0006\u0010[\u001a\u0002082\u0006\u0010F\u001a\u000208H\u0002J(\u0010j\u001a\u0002082\u0006\u0010[\u001a\u0002082\u0006\u0010:\u001a\u00020\u000e2\u0006\u0010;\u001a\u00020\u000e2\u0006\u0010F\u001a\u000208H\u0002J\u0010\u0010k\u001a\u00020\u000e2\u0006\u0010l\u001a\u00020\u000eH\u0002J\u0018\u0010m\u001a\u00020\u000e2\u0006\u0010l\u001a\u00020\u000e2\u0006\u0010/\u001a\u00020\u000eH\u0002J\u0018\u0010n\u001a\u00020*2\u0006\u0010o\u001a\u00020\t2\u0006\u0010p\u001a\u00020\u000eH\u0002J-\u0010q\u001a\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000e0J2\u0012\u0010r\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u000e0s\"\u00020\u000eH\u0002\u00a2\u0006\u0002\u0010tJ \u0010u\u001a\u00020*2\u0006\u0010o\u001a\u00020\t2\u0006\u0010p\u001a\u00020\u000e2\u0006\u0010v\u001a\u00020\u0011H\u0002J\u0008\u0010w\u001a\u00020*H\u0002J4\u0010x\u001a\u00020V2\u0006\u0010[\u001a\u0002082\u0006\u0010:\u001a\u00020\u000e2\u0006\u0010;\u001a\u00020\u000e2\u0012\u0010y\u001a\u000e\u0012\u0004\u0012\u00020V\u0012\u0004\u0012\u00020*0zH\u0002J!\u0010{\u001a\u00020|2\u0008\u0010o\u001a\u0004\u0018\u00010\t2\u0008\u0010}\u001a\u0004\u0018\u00010\u0011H\u0002\u00a2\u0006\u0002\u0010~J\u0011\u0010\u007f\u001a\u00020|2\u0007\u0010\u0080\u0001\u001a\u00020\u0011H\u0002J\u001c\u0010\u0081\u0001\u001a\u00020|2\u0008\u0010o\u001a\u0004\u0018\u00010\t2\u0007\u0010\u0082\u0001\u001a\u00020\u000eH\u0002J\u0011\u0010\u0083\u0001\u001a\u00020\u000e2\u0006\u0010?\u001a\u00020@H\u0002J\t\u0010\u0084\u0001\u001a\u00020*H\u0016J\t\u0010\u0085\u0001\u001a\u00020*H\u0016R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R2\u0010\u0007\u001a&\u0012\u000c\u0012\n \u0006*\u0004\u0018\u00010\t0\t \u0006*\u0012\u0012\u000c\u0012\n \u0006*\u0004\u0018\u00010\t0\t\u0018\u00010\n0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000RN\u0010\u001e\u001aB\u0012\u000c\u0012\n \u0006*\u0004\u0018\u00010 0 \u0012\u000c\u0012\n \u0006*\u0004\u0018\u00010\u000c0\u000c \u0006* \u0012\u000c\u0012\n \u0006*\u0004\u0018\u00010 0 \u0012\u000c\u0012\n \u0006*\u0004\u0018\u00010\u000c0\u000c\u0018\u00010\u001f0\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u000eX\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0089\u0001"
    }
    d2 = {
        "Lbr/com/thomas/assistente/AudioDownloadService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "worker",
        "Ljava/util/concurrent/ExecutorService;",
        "kotlin.jvm.PlatformType",
        "queued",
        "",
        "Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;",
        "",
        "workerRunning",
        "",
        "activeItemId",
        "",
        "activeAudio",
        "batchTotal",
        "",
        "batchDone",
        "batchProcessed",
        "lastCompletedTitle",
        "lastCompletedArtist",
        "lastCompletedCover",
        "Landroid/graphics/Bitmap;",
        "lastDownloadSucceeded",
        "cancelled",
        "segmentExecutor",
        "lastCoverFfmpegCommand",
        "lastCoverFfmpegExit",
        "lastCoverFfmpegOutput",
        "activeConnections",
        "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;",
        "Ljava/net/HttpURLConnection;",
        "processId",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onStartCommand",
        "flags",
        "startId",
        "processQueue",
        "",
        "download",
        "url",
        "suggestedTitle",
        "thumbnail",
        "channel",
        "platform",
        "duration",
        "",
        "outputFormat",
        "videoId",
        "origin",
        "finalizeDownload",
        "audio",
        "Ljava/io/File;",
        "sourceUrl",
        "title",
        "artist",
        "thumbnailUrl",
        "tempDir",
        "reportDownloadError",
        "error",
        "",
        "chooseAudioStream",
        "Lorg/schabi/newpipe/extractor/stream/AudioStream;",
        "info",
        "Lorg/schabi/newpipe/extractor/stream/StreamInfo;",
        "downloadSearchFallback",
        "dir",
        "downloadYoutubeInParts",
        "target",
        "probeLength",
        "Lkotlin/Pair;",
        "downloadSingle",
        "openConnection",
        "range",
        "method",
        "publishDirectProgress",
        "done",
        "total",
        "started",
        "obtainBestThumbnail",
        "saveDownloadCover",
        "publishedUri",
        "Landroid/net/Uri;",
        "mediaId",
        "coverFile",
        "(Landroid/net/Uri;Ljava/lang/Long;Ljava/io/File;Ljava/lang/String;)V",
        "jpegThumbnail",
        "source",
        "embedCover",
        "cover",
        "recordCoverWarning",
        "message",
        "recordRealError",
        "publishedTrack",
        "Lbr/com/thomas/assistente/Track;",
        "audioUri",
        "videoIdFrom",
        "hasVideoStream",
        "file",
        "copyAudioStream",
        "convertToMp3",
        "convertToM4a",
        "writeAudioTags",
        "cleanChannel",
        "value",
        "cleanMetadataTitle",
        "addHistoryEvent",
        "item",
        "state",
        "runFfmpeg",
        "args",
        "",
        "([Ljava/lang/String;)Lkotlin/Pair;",
        "publishQueueState",
        "progress",
        "broadcastQueue",
        "publishAudio",
        "beforePublish",
        "Lkotlin/Function1;",
        "progressNotification",
        "Landroid/app/Notification;",
        "percent",
        "(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/Integer;)Landroid/app/Notification;",
        "completedNotification",
        "count",
        "errorNotification",
        "reason",
        "friendlyError",
        "onDestroy",
        "onCreate",
        "HttpStatusException",
        "Companion",
        "QueuedAudio",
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
.field public static final ACTION_CANCEL:Ljava/lang/String; = "br.com.thomas.assistente.CANCEL_AUDIO_DOWNLOAD"

.field public static final ACTION_CANCEL_ITEMS:Ljava/lang/String; = "br.com.thomas.assistente.CANCEL_AUDIO_DOWNLOAD_ITEMS"

.field public static final ACTION_COMPLETE:Ljava/lang/String; = "br.com.thomas.assistente.AUDIO_DOWNLOAD_COMPLETE"

.field public static final ACTION_DOWNLOAD:Ljava/lang/String; = "br.com.thomas.assistente.DOWNLOAD_AUDIO"

.field public static final ACTION_ERROR:Ljava/lang/String; = "br.com.thomas.assistente.AUDIO_DOWNLOAD_ERROR"

.field public static final ACTION_PROGRESS:Ljava/lang/String; = "br.com.thomas.assistente.AUDIO_DOWNLOAD_PROGRESS"

.field public static final ACTION_QUEUE:Ljava/lang/String; = "br.com.thomas.assistente.AUDIO_DOWNLOAD_QUEUE_ITEM"

.field public static final ACTION_QUEUE_REFRESH:Ljava/lang/String; = "br.com.thomas.assistente.AUDIO_DOWNLOAD_QUEUE_REFRESH"

.field public static final ACTION_WARNING:Ljava/lang/String; = "br.com.thomas.assistente.AUDIO_DOWNLOAD_WARNING"

.field private static final BROWSER_USER_AGENT:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36"

.field private static final COMPLETE_CHANNEL_ID:Ljava/lang/String; = "audio_downloads_complete"

.field private static final COMPLETE_NOTIFICATION_ID:I = 0x324

.field public static final Companion:Lbr/com/thomas/assistente/AudioDownloadService$Companion;

.field private static final ERROR_NOTIFICATION_ID:I = 0x323

.field public static final EXTRA_CANCEL_IDS:Ljava/lang/String; = "cancel_item_ids"

.field public static final EXTRA_CHANNEL:Ljava/lang/String; = "channel"

.field public static final EXTRA_DETAIL:Ljava/lang/String; = "detail"

.field public static final EXTRA_DURATION:Ljava/lang/String; = "duration"

.field public static final EXTRA_ITEM_ID:Ljava/lang/String; = "item_id"

.field public static final EXTRA_MESSAGE:Ljava/lang/String; = "message"

.field public static final EXTRA_ORIGIN:Ljava/lang/String; = "origin"

.field public static final EXTRA_OUTPUT_FORMAT:Ljava/lang/String; = "output_format"

.field public static final EXTRA_PLATFORM:Ljava/lang/String; = "platform"

.field public static final EXTRA_PROGRESS:Ljava/lang/String; = "progress"

.field public static final EXTRA_STATE:Ljava/lang/String; = "state"

.field public static final EXTRA_STATUS:Ljava/lang/String; = "status"

.field public static final EXTRA_THUMBNAIL:Ljava/lang/String; = "thumbnail"

.field public static final EXTRA_TITLE:Ljava/lang/String; = "title"

.field public static final EXTRA_URI:Ljava/lang/String; = "uri"

.field public static final EXTRA_URL:Ljava/lang/String; = "url"

.field public static final EXTRA_VIDEO_ID:Ljava/lang/String; = "video_id"

.field private static final NOTIFICATION_ID:I = 0x322

.field private static final PART_SIZE:J = 0x100000L

.field private static final PROGRESS_CHANNEL_ID:Ljava/lang/String; = "audio_downloads_progress"


# instance fields
.field private volatile activeAudio:Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

.field private final activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap$KeySetView<",
            "Ljava/net/HttpURLConnection;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private volatile activeItemId:Ljava/lang/String;

.field private volatile batchDone:I

.field private volatile batchProcessed:I

.field private volatile batchTotal:I

.field private volatile cancelled:Z

.field private volatile lastCompletedArtist:Ljava/lang/String;

.field private volatile lastCompletedCover:Landroid/graphics/Bitmap;

.field private volatile lastCompletedTitle:Ljava/lang/String;

.field private volatile lastCoverFfmpegCommand:Ljava/lang/String;

.field private volatile lastCoverFfmpegExit:Ljava/lang/String;

.field private volatile lastCoverFfmpegOutput:Ljava/lang/String;

.field private volatile lastDownloadSucceeded:Z

.field private final processId:Ljava/lang/String;

.field private final queued:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;",
            ">;"
        }
    .end annotation
.end field

.field private volatile segmentExecutor:Ljava/util/concurrent/ExecutorService;

.field private final worker:Ljava/util/concurrent/ExecutorService;

.field private volatile workerRunning:Z


# direct methods
.method public static synthetic $r8$lambda$6jzSwPtLDj0vTISKcbrbXckoWig(Ljava/util/ArrayDeque;Lbr/com/thomas/assistente/AudioDownloadService;FJLjava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p5}, Lbr/com/thomas/assistente/AudioDownloadService;->download$lambda$28(Ljava/util/ArrayDeque;Lbr/com/thomas/assistente/AudioDownloadService;FJLjava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8GK3m6rpN2cHsUd-KXKAYyWS-lo(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/io/File;Ljava/lang/String;Landroid/net/Uri;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lbr/com/thomas/assistente/AudioDownloadService;->finalizeDownload$lambda$45(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/io/File;Ljava/lang/String;Landroid/net/Uri;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8tme_xOB2zzKcOA8vjjzlOelIIk(Lbr/com/thomas/assistente/AudioDownloadService;)V
    .locals 0

    invoke-static {p0}, Lbr/com/thomas/assistente/AudioDownloadService;->onStartCommand$lambda$15(Lbr/com/thomas/assistente/AudioDownloadService;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BPnvZDdJSfj0xdakaniZkV_qxdU(Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lbr/com/thomas/assistente/AudioDownloadService;->embedCover$lambda$87(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BcU0YPympTVf6qLtleOdFlcMPIE(Ljava/lang/String;Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;)Z
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/AudioDownloadService;->onStartCommand$lambda$4(Ljava/lang/String;Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ctJxlxAbozA9m9g60rQOIj0v80M(FJLjava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lbr/com/thomas/assistente/AudioDownloadService;->download$lambda$31(FJLjava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ingVwWWEAegEptFN2AqpPrvEfFQ(IJLbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;J)V
    .locals 0

    invoke-static/range {p0 .. p8}, Lbr/com/thomas/assistente/AudioDownloadService;->downloadYoutubeInParts$lambda$64$lambda$63(IJLbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$oa-b6-9XGvb9xphUJMTECUXivdk(Ljava/util/Set;Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;)Z
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/AudioDownloadService;->onStartCommand$lambda$10(Ljava/util/Set;Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lbr/com/thomas/assistente/AudioDownloadService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lbr/com/thomas/assistente/AudioDownloadService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lbr/com/thomas/assistente/AudioDownloadService;->Companion:Lbr/com/thomas/assistente/AudioDownloadService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 28
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->worker:Ljava/util/concurrent/ExecutorService;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->queued:Ljava/util/List;

    .line 36
    const-string v0, ""

    iput-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedTitle:Ljava/lang/String;

    .line 37
    iput-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedArtist:Ljava/lang/String;

    .line 42
    const-string v0, "ffmpeg n\u00e3o executado"

    iput-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegCommand:Ljava/lang/String;

    .line 43
    const-string v0, "n\u00e3o executado"

    iput-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    .line 44
    const-string v0, "nenhuma sa\u00edda"

    iput-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegOutput:Ljava/lang/String;

    .line 45
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    .line 46
    const-string v0, "som-audio-download"

    iput-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->processId:Ljava/lang/String;

    .line 27
    return-void
.end method

.method private final addHistoryEvent(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;)V
    .locals 17
    .param p1, "item"    # Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .param p2, "state"    # Ljava/lang/String;

    .line 940
    move-object/from16 v0, p0

    sget-object v1, Lbr/com/thomas/assistente/RecentDownloadStore;->INSTANCE:Lbr/com/thomas/assistente/RecentDownloadStore;

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    new-instance v3, Lbr/com/thomas/assistente/RecentDownload;

    .line 941
    invoke-virtual/range {p1 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getTitle()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getThumbnail()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getDuration()J

    move-result-wide v7

    invoke-virtual/range {p1 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getChannel()Ljava/lang/String;

    move-result-object v9

    .line 942
    invoke-virtual/range {p1 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getPlatform()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getUrl()Ljava/lang/String;

    move-result-object v11

    invoke-virtual/range {p1 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getUrl()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lbr/com/thomas/assistente/AudioDownloadService;->videoIdFrom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 943
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-virtual/range {p1 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getOrigin()Ljava/lang/String;

    move-result-object v16

    .line 940
    const-string v4, ""

    move-object/from16 v15, p2

    invoke-direct/range {v3 .. v16}, Lbr/com/thomas/assistente/RecentDownload;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lbr/com/thomas/assistente/RecentDownloadStore;->add(Landroid/content/Context;Lbr/com/thomas/assistente/RecentDownload;)V

    .line 945
    return-void
.end method

.method private final broadcastQueue()V
    .locals 2

    .line 965
    new-instance v0, Landroid/content/Intent;

    const-string v1, "br.com.thomas.assistente.AUDIO_DOWNLOAD_QUEUE_REFRESH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private final chooseAudioStream(Lorg/schabi/newpipe/extractor/stream/StreamInfo;)Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .locals 15
    .param p1, "info"    # Lorg/schabi/newpipe/extractor/stream/StreamInfo;

    .line 513
    invoke-virtual/range {p1 .. p1}, Lorg/schabi/newpipe/extractor/stream/StreamInfo;->getAudioStreams()Ljava/util/List;

    move-result-object v0

    const-string v1, "getAudioStreams(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter\\1":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1224
    .local v1, "$i$f$filter\\1\\513":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination\\2":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo\\2":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1225
    .local v4, "$i$f$filterTo\\2\\1224":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element\\2":Ljava/lang/Object;
    move-object v9, v6

    check-cast v9, Lorg/schabi/newpipe/extractor/stream/AudioStream;

    .local v9, "it\\3":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    const/4 v10, 0x0

    .line 513
    .local v10, "$i$a$-filter-AudioDownloadService$chooseAudioStream$audio$1\\3\\1225\\0":I
    invoke-virtual {v9}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->isUrl()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {v9}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getContent()Ljava/lang/String;

    move-result-object v11

    const-string v12, "getContent(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v12, "http"

    invoke-static {v11, v12, v8}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_1

    move v7, v8

    .line 1225
    .end local v9    # "it\\3":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v10    # "$i$a$-filter-AudioDownloadService$chooseAudioStream$audio$1\\3\\1225\\0":I
    :cond_1
    if-eqz v7, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1226
    .end local v6    # "element\\2":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination\\2":Ljava/util/Collection;
    .end local v3    # "$this$filterTo\\2":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo\\2\\1224":I
    check-cast v2, Ljava/util/List;

    .line 1224
    nop

    .line 513
    .end local v0    # "$this$filter\\1":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter\\1\\513":I
    nop

    .line 514
    .local v2, "audio":Ljava/util/List;
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter\\4":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1227
    .local v1, "$i$f$filter\\4\\514":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination\\5":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo\\5":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1228
    .local v5, "$i$f$filterTo\\5\\1227":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\5":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lorg/schabi/newpipe/extractor/stream/AudioStream;

    .local v10, "it\\6":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    const/4 v11, 0x0

    .line 514
    .local v11, "$i$a$-filter-AudioDownloadService$chooseAudioStream$1\\6\\1228\\0":I
    invoke-virtual {v10}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getFormat()Lorg/schabi/newpipe/extractor/MediaFormat;

    move-result-object v12

    sget-object v13, Lorg/schabi/newpipe/extractor/MediaFormat;->M4A:Lorg/schabi/newpipe/extractor/MediaFormat;

    if-ne v12, v13, :cond_4

    move v10, v8

    goto :goto_2

    :cond_4
    move v10, v7

    .line 1228
    .end local v10    # "it\\6":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v11    # "$i$a$-filter-AudioDownloadService$chooseAudioStream$1\\6\\1228\\0":I
    :goto_2
    if-eqz v10, :cond_3

    invoke-interface {v3, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1229
    .end local v9    # "element\\5":Ljava/lang/Object;
    :cond_5
    nop

    .end local v3    # "destination\\5":Ljava/util/Collection;
    .end local v4    # "$this$filterTo\\5":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo\\5\\1227":I
    check-cast v3, Ljava/util/List;

    .line 1227
    nop

    .line 514
    .end local v0    # "$this$filter\\4":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter\\4\\514":I
    move-object v0, v3

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$maxByOrNull\\7":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1230
    .local v1, "$i$f$maxByOrNull\\7\\514":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 1231
    .local v3, "iterator\\7":Ljava/util/Iterator;
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_6

    move-object v4, v5

    goto :goto_3

    .line 1232
    :cond_6
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1233
    .local v4, "maxElem\\7":Ljava/lang/Object;
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_7

    goto :goto_3

    .line 1234
    :cond_7
    move-object v6, v4

    check-cast v6, Lorg/schabi/newpipe/extractor/stream/AudioStream;

    .local v6, "it\\8":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    const/4 v9, 0x0

    .line 514
    .local v9, "$i$a$-maxByOrNull-AudioDownloadService$chooseAudioStream$2\\8\\1234\\0":I
    invoke-virtual {v6}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getAverageBitrate()I

    move-result v6

    .line 1234
    .end local v6    # "it\\8":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v9    # "$i$a$-maxByOrNull-AudioDownloadService$chooseAudioStream$2\\8\\1234\\0":I
    nop

    .line 1236
    .local v6, "maxValue\\7":I
    :cond_8
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 1237
    .local v9, "e\\7":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lorg/schabi/newpipe/extractor/stream/AudioStream;

    .local v10, "it\\9":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    const/4 v11, 0x0

    .line 514
    .local v11, "$i$a$-maxByOrNull-AudioDownloadService$chooseAudioStream$2\\9\\1237\\0":I
    invoke-virtual {v10}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getAverageBitrate()I

    move-result v10

    .line 1237
    .end local v10    # "it\\9":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v11    # "$i$a$-maxByOrNull-AudioDownloadService$chooseAudioStream$2\\9\\1237\\0":I
    nop

    .line 1238
    .local v10, "v\\7":I
    if-ge v6, v10, :cond_9

    .line 1239
    move-object v4, v9

    .line 1240
    move v6, v10

    .line 1242
    .end local v9    # "e\\7":Ljava/lang/Object;
    .end local v10    # "v\\7":I
    :cond_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_8

    .line 1243
    nop

    .line 514
    .end local v0    # "$this$maxByOrNull\\7":Ljava/lang/Iterable;
    .end local v1    # "$i$f$maxByOrNull\\7\\514":I
    .end local v3    # "iterator\\7":Ljava/util/Iterator;
    .end local v4    # "maxElem\\7":Ljava/lang/Object;
    .end local v6    # "maxValue\\7":I
    :goto_3
    check-cast v4, Lorg/schabi/newpipe/extractor/stream/AudioStream;

    if-nez v4, :cond_13

    .line 515
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter\\10":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1244
    .local v1, "$i$f$filter\\10\\515":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination\\11":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo\\11":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1245
    .local v6, "$i$f$filterTo\\11\\1244":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_a
    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element\\11":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lorg/schabi/newpipe/extractor/stream/AudioStream;

    .local v11, "it\\12":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    const/4 v12, 0x0

    .line 515
    .local v12, "$i$a$-filter-AudioDownloadService$chooseAudioStream$3\\12\\1245\\0":I
    invoke-virtual {v11}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getFormat()Lorg/schabi/newpipe/extractor/MediaFormat;

    move-result-object v13

    sget-object v14, Lorg/schabi/newpipe/extractor/MediaFormat;->WEBMA:Lorg/schabi/newpipe/extractor/MediaFormat;

    if-eq v13, v14, :cond_c

    invoke-virtual {v11}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getFormat()Lorg/schabi/newpipe/extractor/MediaFormat;

    move-result-object v13

    sget-object v14, Lorg/schabi/newpipe/extractor/MediaFormat;->WEBMA_OPUS:Lorg/schabi/newpipe/extractor/MediaFormat;

    if-eq v13, v14, :cond_c

    invoke-virtual {v11}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getFormat()Lorg/schabi/newpipe/extractor/MediaFormat;

    move-result-object v13

    sget-object v14, Lorg/schabi/newpipe/extractor/MediaFormat;->OPUS:Lorg/schabi/newpipe/extractor/MediaFormat;

    if-ne v13, v14, :cond_b

    goto :goto_5

    :cond_b
    move v11, v7

    goto :goto_6

    :cond_c
    :goto_5
    move v11, v8

    .line 1245
    .end local v11    # "it\\12":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v12    # "$i$a$-filter-AudioDownloadService$chooseAudioStream$3\\12\\1245\\0":I
    :goto_6
    if-eqz v11, :cond_a

    invoke-interface {v3, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1246
    .end local v10    # "element\\11":Ljava/lang/Object;
    :cond_d
    nop

    .end local v3    # "destination\\11":Ljava/util/Collection;
    .end local v4    # "$this$filterTo\\11":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo\\11\\1244":I
    check-cast v3, Ljava/util/List;

    .line 1244
    nop

    .line 515
    .end local v0    # "$this$filter\\10":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter\\10\\515":I
    check-cast v3, Ljava/lang/Iterable;

    .line 516
    nop

    .local v3, "$this$maxByOrNull\\13":Ljava/lang/Iterable;
    const/4 v0, 0x0

    .line 1247
    .local v0, "$i$f$maxByOrNull\\13\\516":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1248
    .local v1, "iterator\\13":Ljava/util/Iterator;
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_e

    goto :goto_7

    .line 1249
    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1250
    .local v5, "maxElem\\13":Ljava/lang/Object;
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_f

    goto :goto_7

    .line 1251
    :cond_f
    move-object v4, v5

    check-cast v4, Lorg/schabi/newpipe/extractor/stream/AudioStream;

    .local v4, "it\\14":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    const/4 v6, 0x0

    .line 516
    .local v6, "$i$a$-maxByOrNull-AudioDownloadService$chooseAudioStream$4\\14\\1251\\0":I
    invoke-virtual {v4}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getAverageBitrate()I

    move-result v4

    .line 1251
    .end local v4    # "it\\14":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v6    # "$i$a$-maxByOrNull-AudioDownloadService$chooseAudioStream$4\\14\\1251\\0":I
    nop

    .line 1253
    .local v4, "maxValue\\13":I
    :cond_10
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1254
    .local v6, "e\\13":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lorg/schabi/newpipe/extractor/stream/AudioStream;

    .local v7, "it\\15":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    const/4 v8, 0x0

    .line 516
    .local v8, "$i$a$-maxByOrNull-AudioDownloadService$chooseAudioStream$4\\15\\1254\\0":I
    invoke-virtual {v7}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getAverageBitrate()I

    move-result v7

    .line 1254
    .end local v7    # "it\\15":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v8    # "$i$a$-maxByOrNull-AudioDownloadService$chooseAudioStream$4\\15\\1254\\0":I
    nop

    .line 1255
    .local v7, "v\\13":I
    if-ge v4, v7, :cond_11

    .line 1256
    move-object v5, v6

    .line 1257
    move v4, v7

    .line 1259
    .end local v6    # "e\\13":Ljava/lang/Object;
    .end local v7    # "v\\13":I
    :cond_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_10

    .line 1260
    nop

    .line 516
    .end local v0    # "$i$f$maxByOrNull\\13\\516":I
    .end local v1    # "iterator\\13":Ljava/util/Iterator;
    .end local v3    # "$this$maxByOrNull\\13":Ljava/lang/Iterable;
    .end local v4    # "maxValue\\13":I
    .end local v5    # "maxElem\\13":Ljava/lang/Object;
    :goto_7
    move-object v4, v5

    check-cast v4, Lorg/schabi/newpipe/extractor/stream/AudioStream;

    .line 514
    if-eqz v4, :cond_12

    goto :goto_8

    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 517
    const-string v1, "O NewPipe n\u00e3o encontrou um stream de \u00e1udio direto."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 514
    :cond_13
    :goto_8
    return-object v4
.end method

.method private final cleanChannel(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "value"    # Ljava/lang/String;

    .line 925
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    .line 926
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "(?i)\\s*-\\s*Topic\\s*$"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 927
    new-instance v1, Lkotlin/text/Regex;

    const-string v3, "(?i)\\s*VEVO\\s*$"

    invoke-direct {v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 928
    new-instance v1, Lkotlin/text/Regex;

    const-string v3, "(?i)\\s*Oficial\\s*$"

    invoke-direct {v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 929
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final cleanMetadataTitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "value"    # Ljava/lang/String;
    .param p2, "channel"    # Ljava/lang/String;

    .line 932
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "(?i)\\.(mp4|m4a|mp3|aac|ogg|opus|webm|wav|flac)$"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 933
    .local v0, "raw":Ljava/lang/String;
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "^(.+?)\\s+-\\s+(.+)$"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object v1

    .line 934
    .local v1, "split":Lkotlin/text/MatchResult;
    invoke-direct {p0, p2}, Lbr/com/thomas/assistente/AudioDownloadService;->cleanChannel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 935
    .local v2, "cleanedChannel":Ljava/lang/String;
    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {p0, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->cleanChannel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 936
    invoke-interface {v1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x2

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v0

    .line 935
    :goto_0
    return-object v3
.end method

.method private final completedNotification(I)Landroid/app/Notification;
    .locals 18
    .param p1, "count"    # I

    .line 1036
    move-object/from16 v0, p0

    move/from16 v1, p1

    new-instance v2, Landroid/content/Intent;

    move-object v3, v0

    check-cast v3, Landroid/content/Context;

    const-class v4, Lbr/com/thomas/assistente/MainActivity;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1037
    const-string v3, "open_music_tab"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v2

    .line 1038
    const/high16 v3, 0x24000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "addFlags(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1036
    nop

    .line 1040
    .local v2, "openIntent":Landroid/content/Intent;
    move-object v3, v0

    check-cast v3, Landroid/content/Context;

    .line 1041
    nop

    .line 1039
    const/16 v5, 0x324

    const/high16 v6, 0xc000000

    invoke-static {v3, v5, v2, v6}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 1042
    .local v3, "pendingOpen":Landroid/app/PendingIntent;
    if-ne v1, v4, :cond_0

    const-string v5, "Download conclu\u00eddo"

    goto :goto_0

    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " downloads conclu\u00eddos"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1043
    .local v5, "title":Ljava/lang/String;
    :goto_0
    if-ne v1, v4, :cond_3

    .line 1044
    iget-object v6, v0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedTitle:Ljava/lang/String;

    iget-object v7, v0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedArtist:Ljava/lang/String;

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .line 1045
    nop

    .local v6, "$this$filter\\1":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1294
    .local v7, "$i$f$filter\\1\\1045":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination\\2":Ljava/util/Collection;
    move-object v9, v6

    .local v9, "$this$filterTo\\2":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1295
    .local v10, "$i$f$filterTo\\2\\1294":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_1
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element\\2":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Ljava/lang/String;

    .local v13, "it\\3":Ljava/lang/String;
    const/4 v14, 0x0

    .line 1045
    .local v14, "$i$a$-filter-AudioDownloadService$completedNotification$text$1\\3\\1295\\0":I
    move-object v15, v13

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    .line 1295
    .end local v13    # "it\\3":Ljava/lang/String;
    .end local v14    # "$i$a$-filter-AudioDownloadService$completedNotification$text$1\\3\\1295\\0":I
    if-nez v15, :cond_1

    invoke-interface {v8, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1296
    .end local v12    # "element\\2":Ljava/lang/Object;
    :cond_2
    nop

    .end local v8    # "destination\\2":Ljava/util/Collection;
    .end local v9    # "$this$filterTo\\2":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filterTo\\2\\1294":I
    check-cast v8, Ljava/util/List;

    .line 1294
    nop

    .end local v6    # "$this$filter\\1":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filter\\1\\1045":I
    move-object v9, v8

    check-cast v9, Ljava/lang/Iterable;

    .line 1045
    const-string v6, " - "

    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    const/16 v16, 0x3e

    const/16 v17, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    .line 1046
    :cond_3
    iget-object v6, v0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedTitle:Ljava/lang/String;

    .line 1043
    :goto_2
    nop

    .line 1047
    .local v6, "text":Ljava/lang/String;
    new-instance v7, Landroidx/core/app/NotificationCompat$Builder;

    move-object v8, v0

    check-cast v8, Landroid/content/Context;

    const-string v9, "audio_downloads_complete"

    invoke-direct {v7, v8, v9}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1048
    sget v8, Lbr/com/thomas/assistente/R$drawable;->ic_notification_note:I

    invoke-virtual {v7, v8}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 1049
    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 1050
    move-object v8, v5

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 1051
    const/4 v8, 0x0

    invoke-virtual {v7, v8, v8, v8}, Landroidx/core/app/NotificationCompat$Builder;->setProgress(IIZ)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 1052
    invoke-virtual {v7, v8}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 1053
    invoke-virtual {v7, v4}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 1054
    invoke-virtual {v7, v4}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v4

    .line 1055
    const-wide/16 v7, 0x4e20

    invoke-virtual {v4, v7, v8}, Landroidx/core/app/NotificationCompat$Builder;->setTimeoutAfter(J)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v4

    .line 1056
    invoke-virtual {v4, v3}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v4

    .line 1057
    iget-object v7, v0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedCover:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v7}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v4

    .line 1058
    invoke-virtual {v4}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v4

    const-string v7, "build(...)"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1047
    return-object v4
.end method

.method private final convertToM4a(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 16
    .param p1, "source"    # Ljava/io/File;
    .param p2, "dir"    # Ljava/io/File;

    .line 903
    new-instance v0, Ljava/io/File;

    const-string v1, "som-convertido.m4a"

    move-object/from16 v2, p2

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 904
    .local v0, "target":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    .line 905
    nop

    .line 904
    nop

    .line 905
    nop

    .line 904
    nop

    .line 905
    nop

    .line 904
    nop

    .line 905
    nop

    .line 904
    nop

    .line 905
    nop

    .line 904
    nop

    .line 905
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    const-string v3, "-y"

    const-string v4, "-i"

    const-string v6, "-vn"

    const-string v7, "-c:a"

    const-string v8, "aac"

    const-string v9, "-b:a"

    const-string v10, "192k"

    filled-new-array/range {v3 .. v11}, [Ljava/lang/String;

    move-result-object v1

    .line 904
    move-object/from16 v3, p0

    invoke-direct {v3, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->runFfmpeg([Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v1

    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .local v4, "status":I
    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 906
    .local v1, "output":Ljava/lang/String;
    if-nez v4, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_0

    .line 910
    return-object v0

    .line 907
    :cond_0
    new-instance v5, Ljava/lang/IllegalStateException;

    .line 908
    move-object v6, v1

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v6

    const/16 v7, 0x8

    invoke-static {v6, v7}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/Iterable;

    const-string v6, " "

    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    const/16 v14, 0x3e

    const/4 v15, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v7 .. v15}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "N\u00e3o foi poss\u00edvel converter o \u00e1udio para M4A: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method private final convertToMp3(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 19
    .param p1, "source"    # Ljava/io/File;
    .param p2, "dir"    # Ljava/io/File;
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "artist"    # Ljava/lang/String;

    .line 886
    move-object/from16 v0, p0

    sget-object v1, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lbr/com/thomas/assistente/DownloadEngine;->initialize(Landroid/content/Context;)V

    .line 887
    new-instance v1, Ljava/io/File;

    const-string v2, "som-convertido.mp3"

    move-object/from16 v3, p2

    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 888
    .local v1, "target":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    .line 889
    nop

    .line 888
    nop

    .line 889
    nop

    .line 888
    nop

    .line 889
    nop

    .line 888
    nop

    .line 889
    nop

    .line 888
    nop

    .line 890
    nop

    .line 888
    nop

    .line 890
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "title="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v4, p3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 888
    nop

    .line 891
    nop

    .line 888
    nop

    .line 891
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "artist="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v5, p4

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 888
    nop

    .line 892
    nop

    .line 888
    nop

    .line 892
    nop

    .line 888
    nop

    .line 893
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v18

    const-string v4, "-y"

    const-string v5, "-i"

    const-string v7, "-vn"

    const-string v8, "-c:a"

    const-string v9, "libmp3lame"

    const-string v10, "-b:a"

    const-string v11, "320k"

    const-string v12, "-metadata"

    const-string v14, "-metadata"

    const-string v16, "-id3v2_version"

    const-string v17, "3"

    filled-new-array/range {v4 .. v18}, [Ljava/lang/String;

    move-result-object v2

    .line 888
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 895
    .local v2, "args":Ljava/util/List;
    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    .local v4, "$this$toTypedArray\\1":Ljava/util/Collection;
    const/4 v5, 0x0

    .line 1288
    .local v5, "$i$f$toTypedArray\\1\\895":I
    move-object v6, v4

    .line 1289
    .local v6, "this_\\1":Ljava/util/Collection;
    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    .line 895
    .end local v4    # "$this$toTypedArray\\1":Ljava/util/Collection;
    .end local v5    # "$i$f$toTypedArray\\1\\895":I
    .end local v6    # "this_\\1":Ljava/util/Collection;
    check-cast v4, [Ljava/lang/String;

    array-length v5, v4

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    invoke-direct {v0, v4}, Lbr/com/thomas/assistente/AudioDownloadService;->runFfmpeg([Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v4

    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 896
    .local v4, "status":I
    if-nez v4, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-eqz v5, :cond_0

    .line 899
    return-object v1

    .line 896
    :cond_0
    new-instance v5, Ljava/lang/IllegalStateException;

    .line 897
    const-string v6, "N\u00e3o foi poss\u00edvel converter o \u00e1udio para MP3."

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method private final copyAudioStream(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 17
    .param p1, "source"    # Ljava/io/File;
    .param p2, "dir"    # Ljava/io/File;

    .line 867
    move-object/from16 v0, p0

    const-string v1, "-i"

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-hide_banner"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->runFfmpeg([Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v1

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 868
    .local v1, "probe":Ljava/lang/String;
    new-instance v2, Lkotlin/text/Regex;

    const-string v3, "Audio:\\s*([a-zA-Z0-9_]+)"

    invoke-direct {v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v2, v3, v4, v5, v6}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-interface {v2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_6

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_6

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "toLowerCase(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 869
    .local v2, "codec":Ljava/lang/String;
    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    const-string v7, "ipod"

    const-string v8, "m4a"

    sparse-switch v5, :sswitch_data_0

    :goto_0
    goto/16 :goto_2

    :sswitch_0
    const-string v5, "opus"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 871
    :cond_1
    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    goto :goto_1

    .line 869
    :sswitch_1
    const-string v5, "aac"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_0

    .line 870
    :cond_2
    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    goto :goto_1

    .line 869
    :sswitch_2
    const-string v5, "vorbis"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_0

    .line 872
    :cond_3
    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    .line 869
    :goto_1
    invoke-virtual {v5}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .local v7, "ext":Ljava/lang/String;
    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    move-object v15, v5

    check-cast v15, Ljava/lang/String;

    .line 875
    .local v15, "muxer":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "som-audio-copy."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v9, p2

    invoke-direct {v5, v9, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 876
    .local v5, "target":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    const-string v14, "-f"

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v16

    const-string v8, "-y"

    const-string v9, "-i"

    const-string v11, "-vn"

    const-string v12, "-c:a"

    const-string v13, "copy"

    filled-new-array/range {v8 .. v16}, [Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lbr/com/thomas/assistente/AudioDownloadService;->runFfmpeg([Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v8

    invoke-virtual {v8}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    .line 877
    .local v8, "status":I
    move-object v9, v5

    .line 1180
    .local v9, "it\\1":Ljava/io/File;
    const/4 v10, 0x0

    .line 877
    .local v10, "$i$a$-takeIf-AudioDownloadService$copyAudioStream$1\\1\\877\\0":I
    if-nez v8, :cond_4

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v11

    const-wide/16 v13, 0x0

    cmp-long v11, v11, v13

    if-lez v11, :cond_4

    move v4, v3

    .end local v9    # "it\\1":Ljava/io/File;
    .end local v10    # "$i$a$-takeIf-AudioDownloadService$copyAudioStream$1\\1\\877\\0":I
    :cond_4
    if-eqz v4, :cond_5

    move-object v6, v5

    :cond_5
    return-object v6

    .line 873
    .end local v5    # "target":Ljava/io/File;
    .end local v7    # "ext":Ljava/lang/String;
    .end local v8    # "status":I
    .end local v15    # "muxer":Ljava/lang/String;
    :goto_2
    return-object v6

    .line 868
    .end local v2    # "codec":Ljava/lang/String;
    :cond_6
    :goto_3
    return-object v6

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3052a66d -> :sswitch_2
        0x17843 -> :sswitch_1
        0x34283f -> :sswitch_0
    .end sparse-switch
.end method


.method private final runYtDlpWithClients(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/util/ArrayDeque;)V
    .locals 12
    .param p1, "request"    # Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .param p2, "output"    # Ljava/util/ArrayDeque;
    const/4 v6, 0x0
    :client_loop
    if-eqz v6, :execute
    const-string v0, "--extractor-args"
    const/4 v1, 0x1
    if-ne v6, v1, :client_mweb
    const-string v2, "youtube:player_client=tv"
    goto :set_client
    :client_mweb
    const-string v2, "youtube:player_client=web_safari,mweb"
    :set_client
    invoke-virtual {p1, v0, v2}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    :execute
    :try_start_clients
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;
    iget-object v1, p0, Lbr/com/thomas/assistente/AudioDownloadService;->processId:Ljava/lang/String;
    new-instance v2, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda5;
    invoke-direct {v2, p2, p0}, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda5;-><init>(Ljava/util/ArrayDeque;Lbr/com/thomas/assistente/AudioDownloadService;)V
    invoke-virtual {v0, p1, v1, v2}, Lbr/com/thomas/assistente/DownloadEngine;->execute(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)Lcom/yausername/youtubedl_android/YoutubeDLResponse;
    :try_end_clients
    return-void
    .catch Ljava/lang/Throwable; {:try_start_clients .. :try_end_clients} :catch_client
    :catch_client
    move-exception v5
    const/4 v0, 0x2
    if-ge v6, v0, :throw_client
    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v7
    if-eqz v7, :throw_client
    const-string v8, "page needs to be reloaded"
    const/4 v9, 0x0
    const/4 v10, 0x2
    const/4 v11, 0x0
    invoke-static {v7, v8, v9, v10, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :throw_client
    add-int/lit8 v6, v6, 0x1
    goto :client_loop
    :throw_client
    throw v5
.end method

.method private final download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 38
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "suggestedTitle"    # Ljava/lang/String;
    .param p3, "thumbnail"    # Ljava/lang/String;
    .param p4, "channel"    # Ljava/lang/String;
    .param p5, "platform"    # Ljava/lang/String;
    .param p6, "duration"    # J
    .param p8, "outputFormat"    # Ljava/lang/String;
    .param p9, "videoId"    # Ljava/lang/String;
    .param p10, "origin"    # Ljava/lang/String;

    .line 163
    move-object/from16 v1, p0

    move-object/from16 v7, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p4

    move-object/from16 v8, p5

    move-object/from16 v13, p8

    move-object/from16 v12, p10

    new-instance v11, Ljava/io/File;

    invoke-virtual {v1}, Lbr/com/thomas/assistente/AudioDownloadService;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "audio-download"

    invoke-direct {v11, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v11

    .line 1180
    .local v0, "$this$download_u24lambda_u2418\\1":Ljava/io/File;
    const/4 v2, 0x0

    .line 163
    .local v2, "$i$a$-apply-AudioDownloadService$download$tempDir$1\\1\\163\\0":I
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 164
    .end local v0    # "$this$download_u24lambda_u2418\\1":Ljava/io/File;
    .end local v2    # "$i$a$-apply-AudioDownloadService$download$tempDir$1\\1\\163\\0":I
    .local v11, "tempDir":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v14, 0x0

    if-eqz v0, :cond_1

    .local v0, "$this$forEach\\2":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 1194
    .local v2, "$i$f$forEach\\2\\164":I
    array-length v3, v0

    move v6, v14

    :goto_0
    if-ge v6, v3, :cond_0

    aget-object v9, v0, v6

    .local v9, "element\\2":Ljava/lang/Object;
    move-object v10, v9

    .local v10, "it\\3":Ljava/io/File;
    const/4 v15, 0x0

    .line 164
    .local v15, "$i$a$-forEach-AudioDownloadService$download$1\\3\\1194\\0":I
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    .line 1194
    .end local v10    # "it\\3":Ljava/io/File;
    .end local v15    # "$i$a$-forEach-AudioDownloadService$download$1\\3\\1194\\0":I
    nop

    .end local v9    # "element\\2":Ljava/lang/Object;
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1195
    :cond_0
    nop

    .end local v0    # "$this$forEach\\2":[Ljava/lang/Object;
    .end local v2    # "$i$f$forEach\\2\\164":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 165
    :cond_1
    const/4 v15, 0x0

    .line 166
    .local v15, "extractorFailure":Ljava/lang/Throwable;
    nop

    .line 167
    const/4 v9, 0x0

    :try_start_0
    const-string v0, "audio_downloads"

    invoke-virtual {v1, v0, v14}, Lbr/com/thomas/assistente/AudioDownloadService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    move-object v10, v0

    .line 168
    .local v10, "prefs":Landroid/content/SharedPreferences;
    const-string v0, "newpipe_cover_failures"

    invoke-interface {v10, v0, v14}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    move v2, v0

    .line 169
    .local v2, "npFailures":I
    const-string v0, "busca"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_18
    .catchall {:try_start_0 .. :try_end_0} :catchall_11

    const/4 v3, 0x1

    if-nez v0, :cond_2

    .line 170
    :try_start_1
    const-string v0, "prefer_fast_download"

    invoke-interface {v10, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_18
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    if-ge v2, v0, :cond_2

    move v0, v3

    goto :goto_1

    .line 368
    .end local v2    # "npFailures":I
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    :catchall_0
    move-exception v0

    move-object v2, v0

    move v9, v14

    goto/16 :goto_4d

    .line 170
    .restart local v2    # "npFailures":I
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    :cond_2
    move v0, v14

    .line 169
    :goto_1
    move/from16 v16, v0

    .line 171
    .local v16, "preferFast":Z
    :try_start_2
    const-string v0, "YouTube"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_18
    .catchall {:try_start_2 .. :try_end_2} :catchall_11

    const/4 v6, 0x2

    if-nez v0, :cond_4

    :try_start_3
    const-string v0, "SoundCloud"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_18
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    move/from16 v21, v2

    move v14, v3

    move-object v3, v7

    move-object/from16 v20, v10

    goto/16 :goto_1a

    :cond_4
    :goto_2
    if-eqz v16, :cond_27

    .line 172
    nop

    .line 173
    :try_start_4
    sget-object v0, Lbr/com/thomas/assistente/NewPipeClient;->INSTANCE:Lbr/com/thomas/assistente/NewPipeClient;

    invoke-static {v0, v7, v14, v6, v9}, Lbr/com/thomas/assistente/NewPipeClient;->getInfo$default(Lbr/com/thomas/assistente/NewPipeClient;Ljava/lang/String;ZILjava/lang/Object;)Lorg/schabi/newpipe/extractor/stream/StreamInfo;

    move-result-object v0

    move-object/from16 v17, v0

    .line 174
    .local v17, "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    move-object/from16 v6, v17

    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .local v6, "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    invoke-direct {v1, v6}, Lbr/com/thomas/assistente/AudioDownloadService;->chooseAudioStream(Lorg/schabi/newpipe/extractor/stream/StreamInfo;)Lorg/schabi/newpipe/extractor/stream/AudioStream;

    move-result-object v0

    move-object/from16 v17, v0

    .line 175
    .local v17, "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {v17 .. v17}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getFormat()Lorg/schabi/newpipe/extractor/MediaFormat;

    move-result-object v14

    if-eqz v14, :cond_1f

    iget-object v14, v14, Lorg/schabi/newpipe/extractor/MediaFormat;->suffix:Ljava/lang/String;

    if-eqz v14, :cond_1f

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_c
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    :try_start_5
    const-string v3, "audio-direct."

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_a
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    move-object v14, v0

    .line 176
    .local v14, "directAudio":Ljava/io/File;
    nop

    .line 177
    :try_start_6
    const-string v0, "YouTube"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual/range {v17 .. v17}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getContent()Ljava/lang/String;

    move-result-object v0

    const-string v3, "getContent(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v0, v14}, Lbr/com/thomas/assistente/AudioDownloadService;->downloadYoutubeInParts(Ljava/lang/String;Ljava/io/File;)V

    goto :goto_3

    .line 178
    :cond_5
    invoke-virtual/range {v17 .. v17}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getContent()Ljava/lang/String;

    move-result-object v0

    const-string v3, "getContent(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v0, v14}, Lbr/com/thomas/assistente/AudioDownloadService;->downloadSingle(Ljava/lang/String;Ljava/io/File;)V
    :try_end_6
    .catch Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_11

    .line 186
    :goto_3
    move/from16 v21, v2

    move-object/from16 v22, v17

    move-object/from16 v17, v6

    goto :goto_4

    .line 219
    .end local v6    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v14    # "directAudio":Ljava/io/File;
    .end local v17    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :catch_0
    move-exception v0

    move/from16 v21, v2

    move-object v3, v7

    move-object/from16 v20, v10

    const/4 v14, 0x1

    goto/16 :goto_15

    .line 179
    .restart local v6    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v14    # "directAudio":Ljava/io/File;
    .restart local v17    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :catch_1
    move-exception v0

    .line 180
    .local v0, "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    :try_start_7
    const-string v3, "YouTube"

    invoke-static {v8, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-virtual {v0}, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;->getStatus()I

    move-result v3

    const/16 v9, 0x193

    if-ne v3, v9, :cond_1e

    .line 181
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    .line 182
    sget-object v3, Lbr/com/thomas/assistente/NewPipeClient;->INSTANCE:Lbr/com/thomas/assistente/NewPipeClient;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_a
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    const/4 v9, 0x1

    :try_start_8
    invoke-virtual {v3, v7, v9}, Lbr/com/thomas/assistente/NewPipeClient;->getInfo(Ljava/lang/String;Z)Lorg/schabi/newpipe/extractor/stream/StreamInfo;

    move-result-object v3

    .line 183
    .end local v6    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .local v3, "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    invoke-direct {v1, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->chooseAudioStream(Lorg/schabi/newpipe/extractor/stream/StreamInfo;)Lorg/schabi/newpipe/extractor/stream/AudioStream;

    move-result-object v6

    move-object/from16 v17, v6

    .line 184
    invoke-virtual/range {v17 .. v17}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getContent()Ljava/lang/String;

    move-result-object v6
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_9
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :try_start_9
    const-string v9, "getContent(...)"

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Ljava/io/File;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_a
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    move/from16 v21, v2

    .end local v2    # "npFailures":I
    .local v21, "npFailures":I
    :try_start_a
    invoke-virtual/range {v17 .. v17}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getFormat()Lorg/schabi/newpipe/extractor/MediaFormat;

    move-result-object v2

    if-eqz v2, :cond_1d

    iget-object v2, v2, Lorg/schabi/newpipe/extractor/MediaFormat;->suffix:Ljava/lang/String;

    if-eqz v2, :cond_1d

    move-object/from16 v22, v3

    .end local v3    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .local v22, "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "audio-direct-retry."

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v11, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v6, v9}, Lbr/com/thomas/assistente/AudioDownloadService;->downloadYoutubeInParts(Ljava/lang/String;Ljava/io/File;)V

    move-object/from16 v37, v22

    move-object/from16 v22, v17

    move-object/from16 v17, v37

    .line 186
    .end local v0    # "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    .local v17, "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .local v22, "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :goto_4
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    if-eqz v0, :cond_a

    .line 368
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .end local v14    # "directAudio":Ljava/io/File;
    .end local v16    # "preferFast":Z
    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v21    # "npFailures":I
    .end local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_6
    const/4 v2, 0x0

    iput-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v2, "activeConnections"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach\\4":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1196
    .local v3, "$i$f$forEach\\4\\369":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element\\4":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/net/HttpURLConnection;

    .local v9, "it\\5":Ljava/net/HttpURLConnection;
    const/16 v18, 0x0

    .line 369
    .local v18, "$i$a$-forEach-AudioDownloadService$download$4\\5\\1196\\0":I
    :try_start_b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\6":Lbr/com/thomas/assistente/AudioDownloadService;
    const/16 v19, 0x0

    .line 369
    .local v19, "$i$a$-runCatching-AudioDownloadService$download$4$1\\6\\369\\5":I
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\6":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v19    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\6\\369\\5":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    sget-object v19, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v9    # "it\\5":Ljava/net/HttpURLConnection;
    .end local v18    # "$i$a$-forEach-AudioDownloadService$download$4\\5\\1196\\0":I
    :goto_6
    nop

    .end local v8    # "element\\4":Ljava/lang/Object;
    goto :goto_5

    .line 1197
    :cond_7
    nop

    .line 369
    .end local v2    # "$this$forEach\\4":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach\\4\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_9

    .local v0, "$this$forEach\\7":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 1198
    .local v2, "$i$f$forEach\\7\\370":I
    array-length v3, v0

    const/4 v6, 0x0

    :goto_7
    if-ge v6, v3, :cond_8

    aget-object v8, v0, v6

    .local v8, "element\\7":Ljava/lang/Object;
    move-object v9, v8

    .local v9, "it\\8":Ljava/io/File;
    const/16 v18, 0x0

    .line 370
    .local v18, "$i$a$-forEach-AudioDownloadService$download$5\\8\\1198\\0":I
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1198
    .end local v9    # "it\\8":Ljava/io/File;
    .end local v18    # "$i$a$-forEach-AudioDownloadService$download$5\\8\\1198\\0":I
    nop

    .end local v8    # "element\\7":Ljava/lang/Object;
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 1199
    :cond_8
    nop

    .end local v0    # "$this$forEach\\7":[Ljava/lang/Object;
    .end local v2    # "$i$f$forEach\\7\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_9
    nop

    .line 186
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v14    # "directAudio":Ljava/io/File;
    .restart local v16    # "preferFast":Z
    .restart local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v21    # "npFailures":I
    .restart local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    return-void

    .line 187
    :cond_a
    :try_start_c
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1c

    .local v0, "$this$firstOrNull\\9":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 1200
    .local v2, "$i$f$firstOrNull\\9\\187":I
    array-length v3, v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_8
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    const/4 v6, 0x0

    :goto_8
    if-ge v6, v3, :cond_d

    :try_start_d
    aget-object v8, v0, v6

    .local v8, "element\\9":Ljava/lang/Object;
    move-object v9, v8

    .local v9, "it\\10":Ljava/io/File;
    const/16 v23, 0x0

    .line 187
    .local v23, "$i$a$-firstOrNull-AudioDownloadService$download$completedAudio$1\\10\\1200\\0":I
    move/from16 v24, v2

    .end local v2    # "$i$f$firstOrNull\\9\\187":I
    .local v24, "$i$f$firstOrNull\\9\\187":I
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    move/from16 v25, v3

    const-string v3, "getName(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "audio-direct"
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_2
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    move/from16 v18, v6

    move-object/from16 v26, v8

    move-object/from16 v19, v9

    const/4 v6, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    .end local v8    # "element\\9":Ljava/lang/Object;
    .end local v9    # "it\\10":Ljava/io/File;
    .local v19, "it\\10":Ljava/io/File;
    .local v26, "element\\9":Ljava/lang/Object;
    :try_start_e
    invoke-static {v2, v3, v9, v6, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->length()J

    move-result-wide v2
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_11

    const-wide/16 v27, 0x0

    cmp-long v2, v2, v27

    if-lez v2, :cond_b

    const/4 v2, 0x1

    goto :goto_9

    :cond_b
    const/4 v2, 0x0

    .line 1200
    .end local v19    # "it\\10":Ljava/io/File;
    .end local v23    # "$i$a$-firstOrNull-AudioDownloadService$download$completedAudio$1\\10\\1200\\0":I
    :goto_9
    if-eqz v2, :cond_c

    move-object/from16 v2, v26

    goto :goto_a

    .end local v26    # "element\\9":Ljava/lang/Object;
    :cond_c
    add-int/lit8 v2, v18, 0x1

    move v6, v2

    move/from16 v2, v24

    move/from16 v3, v25

    goto :goto_8

    .line 368
    .end local v0    # "$this$firstOrNull\\9":[Ljava/lang/Object;
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .end local v14    # "directAudio":Ljava/io/File;
    .end local v16    # "preferFast":Z
    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v21    # "npFailures":I
    .end local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v24    # "$i$f$firstOrNull\\9\\187":I
    :catchall_2
    move-exception v0

    const/4 v8, 0x0

    goto/16 :goto_46

    .line 219
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v16    # "preferFast":Z
    .restart local v21    # "npFailures":I
    :catch_2
    move-exception v0

    const/4 v6, 0x2

    const/4 v8, 0x0

    move-object v3, v7

    move-object/from16 v20, v10

    const/4 v14, 0x1

    goto/16 :goto_15

    .line 1201
    .restart local v0    # "$this$firstOrNull\\9":[Ljava/lang/Object;
    .restart local v2    # "$i$f$firstOrNull\\9\\187":I
    .restart local v14    # "directAudio":Ljava/io/File;
    .restart local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :cond_d
    move/from16 v24, v2

    const/4 v6, 0x2

    const/4 v8, 0x0

    .end local v2    # "$i$f$firstOrNull\\9\\187":I
    .restart local v24    # "$i$f$firstOrNull\\9\\187":I
    move-object v2, v8

    .line 187
    .end local v0    # "$this$firstOrNull\\9":[Ljava/lang/Object;
    .end local v24    # "$i$f$firstOrNull\\9\\187":I
    :goto_a
    if-eqz v2, :cond_1c

    move-object v9, v2

    .line 189
    .local v9, "completedAudio":Ljava/io/File;
    :try_start_f
    const-string v0, "mp3"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_8
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    if-eqz v0, :cond_e

    .line 190
    :try_start_10
    invoke-direct {v1, v9, v11, v4, v5}, Lbr/com/thomas/assistente/AudioDownloadService;->convertToMp3(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_3
    .catchall {:try_start_10 .. :try_end_10} :catchall_11

    move-object v2, v0

    goto :goto_b

    .line 219
    .end local v9    # "completedAudio":Ljava/io/File;
    .end local v14    # "directAudio":Ljava/io/File;
    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :catch_3
    move-exception v0

    move-object v3, v7

    move-object/from16 v20, v10

    const/4 v14, 0x1

    goto/16 :goto_15

    .line 191
    .restart local v9    # "completedAudio":Ljava/io/File;
    .restart local v14    # "directAudio":Ljava/io/File;
    .restart local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :cond_e
    nop

    .line 192
    :try_start_11
    const-string v0, "m4a"

    const-string v2, "aac"

    const-string v3, "mp4"

    filled-new-array {v0, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 191
    invoke-static {v9}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_8
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    if-nez v0, :cond_f

    .line 192
    :try_start_12
    invoke-direct {v1, v9, v11}, Lbr/com/thomas/assistente/AudioDownloadService;->convertToM4a(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_3
    .catchall {:try_start_12 .. :try_end_12} :catchall_11

    move-object v2, v0

    goto :goto_b

    .line 193
    :cond_f
    move-object v2, v9

    .line 189
    :goto_b
    nop

    .line 194
    .local v2, "finalAudio":Ljava/io/File;
    :try_start_13
    const-string v0, "busca"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_8
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    if-eqz v0, :cond_17

    .line 195
    nop

    .line 196
    if-nez p9, :cond_10

    :try_start_14
    invoke-direct/range {p0 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService;->videoIdFrom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_3
    .catchall {:try_start_14 .. :try_end_14} :catchall_11

    goto :goto_c

    :cond_10
    move-object/from16 v0, p9

    .line 195
    :goto_c
    move-object/from16 v3, p3

    :try_start_15
    invoke-direct {v1, v3, v7, v0, v11}, Lbr/com/thomas/assistente/AudioDownloadService;->obtainBestThumbnail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_7
    .catchall {:try_start_15 .. :try_end_15} :catchall_11

    move-object/from16 v18, v0

    .line 197
    .local v18, "coverFile":Ljava/io/File;
    if-eqz v18, :cond_11

    move-object/from16 v3, v18

    .local v3, "it\\11":Ljava/io/File;
    const/4 v0, 0x0

    .line 198
    .local v0, "$i$a$-let-AudioDownloadService$download$embedded$1\\11\\197\\0":I
    nop

    .line 199
    nop

    .line 198
    move-object/from16 v20, v11

    move v11, v6

    move-object/from16 v6, v20

    const/16 v20, 0x1

    .end local v11    # "tempDir":Ljava/io/File;
    .local v6, "tempDir":Ljava/io/File;
    :try_start_16
    invoke-direct/range {v1 .. v6}, Lbr/com/thomas/assistente/AudioDownloadService;->embedCover(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v19
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_4
    .catchall {:try_start_16 .. :try_end_16} :catchall_3

    move-object/from16 v23, v2

    .line 199
    .end local v2    # "finalAudio":Ljava/io/File;
    .local v23, "finalAudio":Ljava/io/File;
    nop

    .line 197
    .end local v0    # "$i$a$-let-AudioDownloadService$download$embedded$1\\11\\197\\0":I
    .end local v3    # "it\\11":Ljava/io/File;
    move-object/from16 v2, v19

    goto :goto_d

    .line 368
    .end local v9    # "completedAudio":Ljava/io/File;
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .end local v14    # "directAudio":Ljava/io/File;
    .end local v16    # "preferFast":Z
    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v18    # "coverFile":Ljava/io/File;
    .end local v21    # "npFailures":I
    .end local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v23    # "finalAudio":Ljava/io/File;
    :catchall_3
    move-exception v0

    const/4 v9, 0x0

    move-object/from16 v1, p0

    move-object v2, v0

    move-object v11, v6

    goto/16 :goto_4d

    .line 219
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v16    # "preferFast":Z
    .restart local v21    # "npFailures":I
    :catch_4
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v4, p2

    move-object/from16 v5, p4

    move-object v11, v6

    move-object v3, v7

    move/from16 v14, v20

    move-object/from16 v20, v10

    goto/16 :goto_15

    .line 197
    .end local v6    # "tempDir":Ljava/io/File;
    .restart local v2    # "finalAudio":Ljava/io/File;
    .restart local v9    # "completedAudio":Ljava/io/File;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v14    # "directAudio":Ljava/io/File;
    .restart local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v18    # "coverFile":Ljava/io/File;
    .restart local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :cond_11
    move-object/from16 v20, v11

    move v11, v6

    move-object/from16 v6, v20

    move-object/from16 v23, v2

    const/16 v20, 0x1

    .end local v2    # "finalAudio":Ljava/io/File;
    .end local v11    # "tempDir":Ljava/io/File;
    .restart local v6    # "tempDir":Ljava/io/File;
    .restart local v23    # "finalAudio":Ljava/io/File;
    move-object v2, v8

    .line 201
    .local v2, "embedded":Ljava/io/File;
    :goto_d
    if-eqz v2, :cond_16

    .line 206
    nop

    .line 207
    nop

    .line 208
    nop

    .line 206
    move-object/from16 v1, p0

    move-object/from16 v4, p2

    move-object/from16 v5, p4

    move-object/from16 v8, p5

    move-object v11, v6

    move-object v3, v7

    move-object/from16 v24, v9

    move-object/from16 v19, v14

    move/from16 v14, v20

    move-object/from16 v6, p3

    move-object/from16 v7, p9

    move-object/from16 v20, v10

    move-wide/from16 v9, p6

    .end local v6    # "tempDir":Ljava/io/File;
    .end local v9    # "completedAudio":Ljava/io/File;
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .end local v14    # "directAudio":Ljava/io/File;
    .restart local v11    # "tempDir":Ljava/io/File;
    .local v19, "directAudio":Ljava/io/File;
    .local v20, "prefs":Landroid/content/SharedPreferences;
    .local v24, "completedAudio":Ljava/io/File;
    :try_start_17
    invoke-direct/range {v1 .. v12}, Lbr/com/thomas/assistente/AudioDownloadService;->finalizeDownload(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/io/File;Ljava/lang/String;)V

    .line 209
    invoke-interface/range {v20 .. v20}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "newpipe_cover_failures"

    const/4 v9, 0x0

    invoke-interface {v0, v3, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 210
    const-string v3, "newpipe_successes"

    const-string v4, "newpipe_successes"
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_5
    .catchall {:try_start_17 .. :try_end_17} :catchall_11

    move-object/from16 v5, v20

    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .local v5, "prefs":Landroid/content/SharedPreferences;
    :try_start_18
    invoke-interface {v5, v4, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v4, v14

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 211
    const-string v3, "last_download_method"

    const-string v4, "newpipe"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_6
    .catchall {:try_start_18 .. :try_end_18} :catchall_11

    .line 212
    nop

    .line 368
    .end local v2    # "embedded":Ljava/io/File;
    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .end local v16    # "preferFast":Z
    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v18    # "coverFile":Ljava/io/File;
    .end local v19    # "directAudio":Ljava/io/File;
    .end local v21    # "npFailures":I
    .end local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v23    # "finalAudio":Ljava/io/File;
    .end local v24    # "completedAudio":Ljava/io/File;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_12

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_12
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v3, "activeConnections"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach\\12":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1196
    .local v4, "$i$f$forEach\\12\\369":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element\\12":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Ljava/net/HttpURLConnection;

    .local v8, "it\\13":Ljava/net/HttpURLConnection;
    const/4 v9, 0x0

    .line 369
    .local v9, "$i$a$-forEach-AudioDownloadService$download$4\\13\\1196\\0":I
    :try_start_19
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\14":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v10, 0x0

    .line 369
    .local v10, "$i$a$-runCatching-AudioDownloadService$download$4$1\\14\\369\\13":I
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\14":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v10    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\14\\369\\13":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_4

    goto :goto_f

    :catchall_4
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v8    # "it\\13":Ljava/net/HttpURLConnection;
    .end local v9    # "$i$a$-forEach-AudioDownloadService$download$4\\13\\1196\\0":I
    :goto_f
    nop

    .end local v7    # "element\\12":Ljava/lang/Object;
    goto :goto_e

    .line 1197
    :cond_13
    nop

    .line 369
    .end local v3    # "$this$forEach\\12":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach\\12\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_15

    .local v0, "$this$forEach\\15":[Ljava/lang/Object;
    const/4 v3, 0x0

    .line 1202
    .local v3, "$i$f$forEach\\15\\370":I
    array-length v4, v0

    const/4 v14, 0x0

    :goto_10
    if-ge v14, v4, :cond_14

    aget-object v6, v0, v14

    .local v6, "element\\15":Ljava/lang/Object;
    move-object v7, v6

    .local v7, "it\\16":Ljava/io/File;
    const/4 v8, 0x0

    .line 370
    .local v8, "$i$a$-forEach-AudioDownloadService$download$5\\16\\1202\\0":I
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 1202
    .end local v7    # "it\\16":Ljava/io/File;
    .end local v8    # "$i$a$-forEach-AudioDownloadService$download$5\\16\\1202\\0":I
    nop

    .end local v6    # "element\\15":Ljava/lang/Object;
    add-int/lit8 v14, v14, 0x1

    goto :goto_10

    .line 1203
    :cond_14
    nop

    .end local v0    # "$this$forEach\\15":[Ljava/lang/Object;
    .end local v3    # "$i$f$forEach\\15\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_15
    nop

    .line 212
    .restart local v2    # "embedded":Ljava/io/File;
    .restart local v5    # "prefs":Landroid/content/SharedPreferences;
    .restart local v16    # "preferFast":Z
    .restart local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v18    # "coverFile":Ljava/io/File;
    .restart local v19    # "directAudio":Ljava/io/File;
    .restart local v21    # "npFailures":I
    .restart local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .restart local v23    # "finalAudio":Ljava/io/File;
    .restart local v24    # "completedAudio":Ljava/io/File;
    return-void

    .line 219
    .end local v2    # "embedded":Ljava/io/File;
    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v18    # "coverFile":Ljava/io/File;
    .end local v19    # "directAudio":Ljava/io/File;
    .end local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v23    # "finalAudio":Ljava/io/File;
    .end local v24    # "completedAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    :catch_5
    move-exception v0

    move-object/from16 v5, v20

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p4

    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v5    # "prefs":Landroid/content/SharedPreferences;
    goto/16 :goto_15

    .line 202
    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .end local v11    # "tempDir":Ljava/io/File;
    .restart local v2    # "embedded":Ljava/io/File;
    .local v6, "tempDir":Ljava/io/File;
    .local v9, "completedAudio":Ljava/io/File;
    .local v10, "prefs":Landroid/content/SharedPreferences;
    .restart local v14    # "directAudio":Ljava/io/File;
    .restart local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v18    # "coverFile":Ljava/io/File;
    .restart local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .restart local v23    # "finalAudio":Ljava/io/File;
    :cond_16
    move-object/from16 v1, p0

    move-object v11, v6

    move-object/from16 v24, v9

    move-object v5, v10

    move-object/from16 v19, v14

    move/from16 v14, v20

    .end local v6    # "tempDir":Ljava/io/File;
    .end local v9    # "completedAudio":Ljava/io/File;
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .end local v14    # "directAudio":Ljava/io/File;
    .restart local v5    # "prefs":Landroid/content/SharedPreferences;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v19    # "directAudio":Ljava/io/File;
    .restart local v24    # "completedAudio":Ljava/io/File;
    :try_start_1a
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "newpipe_cover_failures"

    .line 203
    add-int/lit8 v4, v21, 0x1

    .line 202
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 203
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v0, Ljava/lang/IllegalStateException;

    .line 204
    const-string v3, "NewPipe n\u00e3o embutiu a capa; usando yt-dlp."

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .end local v11    # "tempDir":Ljava/io/File;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local v16    # "preferFast":Z
    .end local v21    # "npFailures":I
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    throw v0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_6
    .catchall {:try_start_1a .. :try_end_1a} :catchall_11

    .line 219
    .end local v2    # "embedded":Ljava/io/File;
    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v18    # "coverFile":Ljava/io/File;
    .end local v19    # "directAudio":Ljava/io/File;
    .end local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v23    # "finalAudio":Ljava/io/File;
    .end local v24    # "completedAudio":Ljava/io/File;
    .restart local v5    # "prefs":Landroid/content/SharedPreferences;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local v16    # "preferFast":Z
    .restart local v21    # "npFailures":I
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v20, v5

    move-object/from16 v5, p4

    goto/16 :goto_15

    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    :catch_7
    move-exception v0

    move-object v5, v10

    const/4 v14, 0x1

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v20, v5

    move-object/from16 v5, p4

    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v5    # "prefs":Landroid/content/SharedPreferences;
    goto/16 :goto_15

    .line 214
    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .local v2, "finalAudio":Ljava/io/File;
    .restart local v9    # "completedAudio":Ljava/io/File;
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v14    # "directAudio":Ljava/io/File;
    .restart local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :cond_17
    move-object/from16 v23, v2

    move-object/from16 v24, v9

    move-object v5, v10

    move-object/from16 v19, v14

    const/4 v14, 0x1

    .line 215
    .end local v2    # "finalAudio":Ljava/io/File;
    .end local v9    # "completedAudio":Ljava/io/File;
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .end local v14    # "directAudio":Ljava/io/File;
    .restart local v5    # "prefs":Landroid/content/SharedPreferences;
    .restart local v19    # "directAudio":Ljava/io/File;
    .restart local v23    # "finalAudio":Ljava/io/File;
    .restart local v24    # "completedAudio":Ljava/io/File;
    nop

    .line 214
    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p3

    move-object/from16 v8, p5

    move-wide/from16 v9, p6

    move-object/from16 v7, p9

    move-object/from16 v12, p10

    move-object/from16 v20, v5

    move-object/from16 v5, p4

    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .end local v23    # "finalAudio":Ljava/io/File;
    .restart local v2    # "finalAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    :try_start_1b
    invoke-direct/range {v1 .. v12}, Lbr/com/thomas/assistente/AudioDownloadService;->finalizeDownload(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/io/File;Ljava/lang/String;)V

    .line 216
    invoke-interface/range {v20 .. v20}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v6, "last_download_method"

    const-string v7, "newpipe"

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 217
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_11

    .line 218
    nop

    .line 368
    .end local v2    # "finalAudio":Ljava/io/File;
    .end local v16    # "preferFast":Z
    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v19    # "directAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v24    # "completedAudio":Ljava/io/File;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_18

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_18
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v6, "activeConnections"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v0

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEach\\17":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1196
    .local v7, "$i$f$forEach\\17\\369":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_11
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\17":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/net/HttpURLConnection;

    .local v10, "it\\18":Ljava/net/HttpURLConnection;
    const/4 v12, 0x0

    .line 369
    .local v12, "$i$a$-forEach-AudioDownloadService$download$4\\18\\1196\\0":I
    :try_start_1c
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\19":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v14, 0x0

    .line 369
    .local v14, "$i$a$-runCatching-AudioDownloadService$download$4$1\\19\\369\\18":I
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\19":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v14    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\19\\369\\18":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_5

    goto :goto_12

    :catchall_5
    move-exception v0

    sget-object v14, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v10    # "it\\18":Ljava/net/HttpURLConnection;
    .end local v12    # "$i$a$-forEach-AudioDownloadService$download$4\\18\\1196\\0":I
    :goto_12
    nop

    .end local v9    # "element\\17":Ljava/lang/Object;
    goto :goto_11

    .line 1197
    :cond_19
    nop

    .line 369
    .end local v6    # "$this$forEach\\17":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach\\17\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1b

    .local v0, "$this$forEach\\20":[Ljava/lang/Object;
    const/4 v6, 0x0

    .line 1202
    .local v6, "$i$f$forEach\\20\\370":I
    array-length v7, v0

    const/4 v14, 0x0

    :goto_13
    if-ge v14, v7, :cond_1a

    aget-object v8, v0, v14

    .local v8, "element\\20":Ljava/lang/Object;
    move-object v9, v8

    .local v9, "it\\21":Ljava/io/File;
    const/4 v10, 0x0

    .line 370
    .local v10, "$i$a$-forEach-AudioDownloadService$download$5\\21\\1202\\0":I
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1202
    .end local v9    # "it\\21":Ljava/io/File;
    .end local v10    # "$i$a$-forEach-AudioDownloadService$download$5\\21\\1202\\0":I
    nop

    .end local v8    # "element\\20":Ljava/lang/Object;
    add-int/lit8 v14, v14, 0x1

    goto :goto_13

    .line 1203
    :cond_1a
    nop

    .end local v0    # "$this$forEach\\20":[Ljava/lang/Object;
    .end local v6    # "$i$f$forEach\\20\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_1b
    nop

    .line 218
    .restart local v2    # "finalAudio":Ljava/io/File;
    .restart local v16    # "preferFast":Z
    .restart local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v19    # "directAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    .restart local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .restart local v24    # "completedAudio":Ljava/io/File;
    return-void

    .line 187
    .end local v2    # "finalAudio":Ljava/io/File;
    .end local v19    # "directAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v24    # "completedAudio":Ljava/io/File;
    .local v10, "prefs":Landroid/content/SharedPreferences;
    .local v14, "directAudio":Ljava/io/File;
    :cond_1c
    move-object v3, v7

    move-object/from16 v20, v10

    move-object/from16 v19, v14

    const/4 v14, 0x1

    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .end local v14    # "directAudio":Ljava/io/File;
    .restart local v19    # "directAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    :try_start_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 188
    const-string v2, "O NewPipe n\u00e3o gerou um arquivo de \u00e1udio."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v11    # "tempDir":Ljava/io/File;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local v16    # "preferFast":Z
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    throw v0

    .line 219
    .end local v17    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v19    # "directAudio":Ljava/io/File;
    .end local v22    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local v16    # "preferFast":Z
    .restart local v21    # "npFailures":I
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :catch_8
    move-exception v0

    move-object v3, v7

    move-object/from16 v20, v10

    const/4 v14, 0x1

    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    goto :goto_15

    .line 184
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .local v0, "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    .local v3, "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v14    # "directAudio":Ljava/io/File;
    .local v17, "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :cond_1d
    move-object/from16 v22, v3

    move-object v3, v7

    move-object/from16 v20, v10

    move-object/from16 v19, v14

    const/4 v14, 0x1

    .end local v3    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .end local v14    # "directAudio":Ljava/io/File;
    .restart local v19    # "directAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .local v22, "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v6, "Formato de \u00e1udio desconhecido."

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v11    # "tempDir":Ljava/io/File;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local v16    # "preferFast":Z
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    throw v2

    .line 219
    .end local v0    # "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    .end local v17    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v19    # "directAudio":Ljava/io/File;
    .end local v22    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .local v2, "npFailures":I
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local v16    # "preferFast":Z
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :catch_9
    move-exception v0

    move/from16 v21, v2

    move-object v3, v7

    move v14, v9

    goto :goto_14

    .line 180
    .restart local v0    # "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    .local v6, "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v14    # "directAudio":Ljava/io/File;
    .restart local v17    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :cond_1e
    move/from16 v21, v2

    move-object v3, v7

    move-object/from16 v20, v10

    move-object/from16 v19, v14

    const/4 v14, 0x1

    .end local v2    # "npFailures":I
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .end local v11    # "tempDir":Ljava/io/File;
    .end local v14    # "directAudio":Ljava/io/File;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local v16    # "preferFast":Z
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    .restart local v19    # "directAudio":Ljava/io/File;
    throw v0

    .line 219
    .end local v0    # "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    .end local v6    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v17    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .end local v19    # "directAudio":Ljava/io/File;
    .restart local v2    # "npFailures":I
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local v16    # "preferFast":Z
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :catch_a
    move-exception v0

    move/from16 v21, v2

    move-object v3, v7

    move-object/from16 v20, v10

    const/4 v14, 0x1

    goto :goto_15

    .line 175
    .restart local v6    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .restart local v17    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    :cond_1f
    move/from16 v21, v2

    move v14, v3

    move-object v3, v7

    move-object/from16 v20, v10

    .end local v2    # "npFailures":I
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Formato de \u00e1udio desconhecido."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v11    # "tempDir":Ljava/io/File;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local v16    # "preferFast":Z
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    throw v0
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_b
    .catchall {:try_start_1d .. :try_end_1d} :catchall_11

    .line 219
    .end local v6    # "streamInfo":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v17    # "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local v16    # "preferFast":Z
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :catch_b
    move-exception v0

    goto :goto_15

    .line 368
    .end local v16    # "preferFast":Z
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    :catchall_6
    move-exception v0

    move-object v3, v7

    goto/16 :goto_46

    .line 219
    .restart local v2    # "npFailures":I
    .restart local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v16    # "preferFast":Z
    :catch_c
    move-exception v0

    move/from16 v21, v2

    move v14, v3

    move-object v3, v7

    :goto_14
    move-object/from16 v20, v10

    .end local v2    # "npFailures":I
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    :goto_15
    move-object v2, v0

    .line 220
    .local v2, "error":Ljava/lang/Exception;
    :try_start_1e
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_18
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    if-eqz v0, :cond_24

    .line 368
    .end local v2    # "error":Ljava/lang/Exception;
    .end local v16    # "preferFast":Z
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_20

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_20
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v6, "activeConnections"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v0

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEach\\22":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1196
    .local v7, "$i$f$forEach\\22\\369":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_16
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\22":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/net/HttpURLConnection;

    .local v10, "it\\23":Ljava/net/HttpURLConnection;
    const/4 v12, 0x0

    .line 369
    .local v12, "$i$a$-forEach-AudioDownloadService$download$4\\23\\1196\\0":I
    :try_start_1f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\24":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v14, 0x0

    .line 369
    .local v14, "$i$a$-runCatching-AudioDownloadService$download$4$1\\24\\369\\23":I
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\24":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v14    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\24\\369\\23":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_7

    goto :goto_17

    :catchall_7
    move-exception v0

    sget-object v14, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v10    # "it\\23":Ljava/net/HttpURLConnection;
    .end local v12    # "$i$a$-forEach-AudioDownloadService$download$4\\23\\1196\\0":I
    :goto_17
    nop

    .end local v9    # "element\\22":Ljava/lang/Object;
    goto :goto_16

    .line 1197
    :cond_21
    nop

    .line 369
    .end local v6    # "$this$forEach\\22":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach\\22\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_23

    .local v0, "$this$forEach\\25":[Ljava/lang/Object;
    const/4 v6, 0x0

    .line 1202
    .local v6, "$i$f$forEach\\25\\370":I
    array-length v7, v0

    const/4 v14, 0x0

    :goto_18
    if-ge v14, v7, :cond_22

    aget-object v8, v0, v14

    .local v8, "element\\25":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/io/File;

    .local v9, "it\\26":Ljava/io/File;
    const/4 v10, 0x0

    .line 370
    .local v10, "$i$a$-forEach-AudioDownloadService$download$5\\26\\1202\\0":I
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1202
    .end local v9    # "it\\26":Ljava/io/File;
    .end local v10    # "$i$a$-forEach-AudioDownloadService$download$5\\26\\1202\\0":I
    nop

    .end local v8    # "element\\25":Ljava/lang/Object;
    add-int/lit8 v14, v14, 0x1

    goto :goto_18

    .line 1203
    :cond_22
    nop

    .end local v0    # "$this$forEach\\25":[Ljava/lang/Object;
    .end local v6    # "$i$f$forEach\\25\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_23
    nop

    .line 220
    .restart local v2    # "error":Ljava/lang/Exception;
    .restart local v16    # "preferFast":Z
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    return-void

    .line 221
    :cond_24
    :try_start_20
    move-object v0, v2

    check-cast v0, Ljava/lang/Throwable;

    move-object v15, v0

    .line 222
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_26

    .local v0, "$this$forEach\\27":[Ljava/lang/Object;
    const/4 v6, 0x0

    .line 1204
    .local v6, "$i$f$forEach\\27\\222":I
    array-length v7, v0

    const/4 v8, 0x0

    :goto_19
    if-ge v8, v7, :cond_25

    aget-object v9, v0, v8

    .local v9, "element\\27":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/io/File;

    .local v10, "it\\28":Ljava/io/File;
    const/4 v12, 0x0

    .line 222
    .local v12, "$i$a$-forEach-AudioDownloadService$download$2\\28\\1204\\0":I
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    .line 1204
    nop

    .end local v9    # "element\\27":Ljava/lang/Object;
    .end local v10    # "it\\28":Ljava/io/File;
    .end local v12    # "$i$a$-forEach-AudioDownloadService$download$2\\28\\1204\\0":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_19

    .line 1205
    :cond_25
    nop

    .end local v0    # "$this$forEach\\27":[Ljava/lang/Object;
    .end local v6    # "$i$f$forEach\\27\\222":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 222
    :cond_26
    goto :goto_1a

    .line 171
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .local v2, "npFailures":I
    .local v10, "prefs":Landroid/content/SharedPreferences;
    :cond_27
    move/from16 v21, v2

    move v14, v3

    move-object v3, v7

    move-object/from16 v20, v10

    .line 226
    .end local v2    # "npFailures":I
    .end local v10    # "prefs":Landroid/content/SharedPreferences;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    :goto_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "yt-dlp "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 227
    .local v2, "ytCommand":Ljava/lang/String;
    const/4 v6, 0x0

    .line 228
    .local v6, "refreshedAudio":Ljava/io/File;
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    move-object v7, v0

    .line 230
    .local v7, "ytdlpOutput":Ljava/util/ArrayDeque;
    new-instance v0, Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    invoke-direct {v0, v3}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;-><init>(Ljava/lang/String;)V

    move-object v8, v0

    .local v8, "$this$download_u24lambda_u2423\\29":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    const/4 v9, 0x0

    .line 231
    .local v9, "$i$a$-apply-AudioDownloadService$download$request$1\\29\\230\\0":I
    const-string v10, "mp3"

    invoke-static {v13, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_28

    .line 232
    const-string v10, "-f"

    const-string v12, "bestaudio[ext=m4a]/bestaudio/best"

    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 233
    const-string v10, "--extract-audio"

    invoke-virtual {v8, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 234
    const-string v10, "--audio-format"

    const-string v12, "mp3"

    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 235
    const-string v10, "--audio-quality"

    const-string v12, "320K"

    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    goto :goto_1b

    .line 236
    :cond_28
    const-string v10, "-f"

    const-string v12, "bestaudio[ext=m4a]/bestaudio/best"

    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 237
    :goto_1b
    const-string v10, "--add-metadata"

    invoke-virtual {v8, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 238
    const-string v10, "--embed-metadata"

    invoke-virtual {v8, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 239
    const-string v10, "--concurrent-fragments"

    const-string v12, "4"

    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 240
    const-string v10, "--no-playlist"

    invoke-virtual {v8, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 241
    const-string v10, "--no-mtime"

    invoke-virtual {v8, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 242
    const-string v10, "--retries"

    const-string v12, "5"

    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    const-string v10, "--socket-timeout"
    const-string v12, "30"
    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    const-string v10, "--fragment-retries"
    const-string v12, "5"
    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 243
    .line 244
    const-string v10, "--write-thumbnail"

    invoke-virtual {v8, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 245
    const-string v10, "--convert-thumbnails"

    const-string v12, "jpg"

    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 246
    const-string v10, "--embed-thumbnail"

    invoke-virtual {v8, v10}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;

    .line 247
    const-string v10, "-o"

    new-instance v12, Ljava/io/File;

    move/from16 v17, v14

    const-string v14, "%(title)s.%(ext)s"

    invoke-direct {v12, v11, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    const-string v14, "getAbsolutePath(...)"

    invoke-static {v12, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v10, v12}, Lcom/yausername/youtubedl_android/YoutubeDLRequest;->addOption(Ljava/lang/String;Ljava/lang/String;)Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_18
    .catchall {:try_start_20 .. :try_end_20} :catchall_11

    .line 248
    nop

    .line 230
    .end local v8    # "$this$download_u24lambda_u2423\\29":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v9    # "$i$a$-apply-AudioDownloadService$download$request$1\\29\\230\\0":I
    move-object v14, v0

    .line 249
    .local v14, "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    nop

    .line 250
    :try_start_21
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    move-object v8, v1

    check-cast v8, Landroid/content/Context;

    invoke-virtual {v0, v8}, Lbr/com/thomas/assistente/DownloadEngine;->initialize(Landroid/content/Context;)V

    .line 251
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    move-object v8, v1

    check-cast v8, Landroid/content/Context;

    invoke-virtual {v0, v8}, Lbr/com/thomas/assistente/DownloadEngine;->updateIfOnline(Landroid/content/Context;)V

    .line 252
    const-string v0, "mp3"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_11
    .catchall {:try_start_21 .. :try_end_21} :catchall_11

    if-eqz v0, :cond_29

    :try_start_22
    const-string v0, "bestaudio[ext=m4a]/bestaudio/best"
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_d
    .catchall {:try_start_22 .. :try_end_22} :catchall_11

    goto :goto_1c

    .line 296
    :catch_d
    move-exception v0

    move-object/from16 v22, v2

    move-object/from16 v19, v6

    goto/16 :goto_25

    .line 252
    :cond_29
    :try_start_23
    const-string v0, "bestaudio[ext=m4a]/bestaudio/best"

    :goto_1c
    new-instance v8, Ljava/io/File;

    const-string v9, "%(title)s.%(ext)s"

    invoke-direct {v8, v11, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "yt-dlp "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " -f "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, " --embed-metadata --embed-thumbnail -o "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_11
    .catchall {:try_start_23 .. :try_end_23} :catchall_11

    move-object v2, v0

    .line 253
    :try_start_24
    invoke-direct {v1, v14, v7}, Lbr/com/thomas/assistente/AudioDownloadService;->runYtDlpWithClients(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/util/ArrayDeque;)V

    .line 274
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_10
    .catchall {:try_start_24 .. :try_end_24} :catchall_11

    if-eqz v0, :cond_2e

    .line 368
    .end local v2    # "ytCommand":Ljava/lang/String;
    .end local v6    # "refreshedAudio":Ljava/io/File;
    .end local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v16    # "preferFast":Z
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_2a

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_2a
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v8, "activeConnections"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v0

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$forEach\\30":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1196
    .local v9, "$i$f$forEach\\30\\369":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1d
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element\\30":Ljava/lang/Object;
    move-object/from16 v17, v12

    check-cast v17, Ljava/net/HttpURLConnection;

    .local v17, "it\\31":Ljava/net/HttpURLConnection;
    const/16 v18, 0x0

    .line 369
    .local v18, "$i$a$-forEach-AudioDownloadService$download$4\\31\\1196\\0":I
    :try_start_25
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\32":Lbr/com/thomas/assistente/AudioDownloadService;
    const/16 v19, 0x0

    .line 369
    .local v19, "$i$a$-runCatching-AudioDownloadService$download$4$1\\32\\369\\31":I
    invoke-virtual/range {v17 .. v17}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\32":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v19    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\32\\369\\31":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_8

    goto :goto_1e

    :catchall_8
    move-exception v0

    sget-object v19, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v17    # "it\\31":Ljava/net/HttpURLConnection;
    .end local v18    # "$i$a$-forEach-AudioDownloadService$download$4\\31\\1196\\0":I
    :goto_1e
    nop

    .end local v12    # "element\\30":Ljava/lang/Object;
    goto :goto_1d

    .line 1197
    :cond_2b
    nop

    .line 369
    .end local v8    # "$this$forEach\\30":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach\\30\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2d

    .local v0, "$this$forEach\\33":[Ljava/lang/Object;
    const/4 v8, 0x0

    .line 1206
    .local v8, "$i$f$forEach\\33\\370":I
    array-length v9, v0

    const/4 v10, 0x0

    :goto_1f
    if-ge v10, v9, :cond_2c

    aget-object v12, v0, v10

    .local v12, "element\\33":Ljava/lang/Object;
    move-object/from16 v17, v12

    .local v17, "it\\34":Ljava/io/File;
    const/16 v18, 0x0

    .line 370
    .local v18, "$i$a$-forEach-AudioDownloadService$download$5\\34\\1206\\0":I
    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->delete()Z

    .line 1206
    .end local v17    # "it\\34":Ljava/io/File;
    .end local v18    # "$i$a$-forEach-AudioDownloadService$download$5\\34\\1206\\0":I
    nop

    .end local v12    # "element\\33":Ljava/lang/Object;
    add-int/lit8 v10, v10, 0x1

    goto :goto_1f

    .line 1207
    :cond_2c
    nop

    .end local v0    # "$this$forEach\\33":[Ljava/lang/Object;
    .end local v8    # "$i$f$forEach\\33\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_2d
    nop

    .line 274
    .restart local v2    # "ytCommand":Ljava/lang/String;
    .restart local v6    # "refreshedAudio":Ljava/io/File;
    .restart local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .restart local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .restart local v16    # "preferFast":Z
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    return-void

    .line 275
    :cond_2e
    :try_start_26
    invoke-static {v11}, Lkotlin/io/FilesKt;->walkTopDown(Ljava/io/File;)Lkotlin/io/FileTreeWalk;

    move-result-object v0

    check-cast v0, Lkotlin/sequences/Sequence;

    .local v0, "$this$firstOrNull\\35":Lkotlin/sequences/Sequence;
    const/4 v8, 0x0

    .line 1208
    .local v8, "$i$f$firstOrNull\\35\\275":I
    invoke-interface {v0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_20
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_32

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element\\35":Ljava/lang/Object;
    move-object v12, v10

    check-cast v12, Ljava/io/File;

    .local v12, "it\\36":Ljava/io/File;
    const/16 v18, 0x0

    .line 276
    .local v18, "$i$a$-firstOrNull-AudioDownloadService$download$finalAudio$audio$1\\36\\1208\\0":I
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v19

    if-eqz v19, :cond_2f

    .line 277
    const-string v30, "m4a"

    const-string v31, "aac"

    const-string v32, "webm"

    const-string v33, "opus"

    const-string v34, "ogg"

    const-string v35, "mp4"

    const-string v36, "mp3"

    filled-new-array/range {v30 .. v36}, [Ljava/lang/String;

    move-result-object v19
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_10
    .catchall {:try_start_26 .. :try_end_26} :catchall_11

    move-object/from16 v22, v2

    .end local v2    # "ytCommand":Ljava/lang/String;
    .local v22, "ytCommand":Ljava/lang/String;
    :try_start_27
    invoke-static/range {v19 .. v19}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    .line 276
    invoke-static {v12}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_e
    .catchall {:try_start_27 .. :try_end_27} :catchall_11

    move-object/from16 v19, v6

    .end local v6    # "refreshedAudio":Ljava/io/File;
    .local v19, "refreshedAudio":Ljava/io/File;
    :try_start_28
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "toLowerCase(...)"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    move/from16 v3, v17

    goto :goto_21

    .line 296
    .end local v0    # "$this$firstOrNull\\35":Lkotlin/sequences/Sequence;
    .end local v8    # "$i$f$firstOrNull\\35\\275":I
    .end local v10    # "element\\35":Ljava/lang/Object;
    .end local v12    # "it\\36":Ljava/io/File;
    .end local v18    # "$i$a$-firstOrNull-AudioDownloadService$download$finalAudio$audio$1\\36\\1208\\0":I
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v6    # "refreshedAudio":Ljava/io/File;
    :catch_e
    move-exception v0

    move-object/from16 v19, v6

    .end local v6    # "refreshedAudio":Ljava/io/File;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    goto/16 :goto_25

    .line 276
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v22    # "ytCommand":Ljava/lang/String;
    .restart local v0    # "$this$firstOrNull\\35":Lkotlin/sequences/Sequence;
    .restart local v2    # "ytCommand":Ljava/lang/String;
    .restart local v6    # "refreshedAudio":Ljava/io/File;
    .restart local v8    # "$i$f$firstOrNull\\35\\275":I
    .restart local v10    # "element\\35":Ljava/lang/Object;
    .restart local v12    # "it\\36":Ljava/io/File;
    .restart local v18    # "$i$a$-firstOrNull-AudioDownloadService$download$finalAudio$audio$1\\36\\1208\\0":I
    :cond_2f
    move-object/from16 v22, v2

    move-object/from16 v19, v6

    .end local v2    # "ytCommand":Ljava/lang/String;
    .end local v6    # "refreshedAudio":Ljava/io/File;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v22    # "ytCommand":Ljava/lang/String;
    :cond_30
    const/4 v3, 0x0

    .line 277
    :goto_21
    nop

    .line 1208
    .end local v12    # "it\\36":Ljava/io/File;
    .end local v18    # "$i$a$-firstOrNull-AudioDownloadService$download$finalAudio$audio$1\\36\\1208\\0":I
    if-eqz v3, :cond_31

    move-object v9, v10

    goto :goto_22

    :cond_31
    move-object/from16 v3, p1

    move-object/from16 v6, v19

    move-object/from16 v2, v22

    goto :goto_20

    .line 1209
    .end local v10    # "element\\35":Ljava/lang/Object;
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v22    # "ytCommand":Ljava/lang/String;
    .restart local v2    # "ytCommand":Ljava/lang/String;
    .restart local v6    # "refreshedAudio":Ljava/io/File;
    :cond_32
    move-object/from16 v22, v2

    move-object/from16 v19, v6

    .end local v2    # "ytCommand":Ljava/lang/String;
    .end local v6    # "refreshedAudio":Ljava/io/File;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v22    # "ytCommand":Ljava/lang/String;
    const/4 v9, 0x0

    .line 275
    .end local v0    # "$this$firstOrNull\\35":Lkotlin/sequences/Sequence;
    .end local v8    # "$i$f$firstOrNull\\35\\275":I
    :goto_22
    check-cast v9, Ljava/io/File;

    if-eqz v9, :cond_37

    .line 279
    .local v9, "audio":Ljava/io/File;
    move-object v0, v9

    .line 280
    .local v0, "processedAudio":Ljava/io/File;
    invoke-direct {v1, v9}, Lbr/com/thomas/assistente/AudioDownloadService;->hasVideoStream(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 281
    invoke-direct {v1, v9, v11}, Lbr/com/thomas/assistente/AudioDownloadService;->copyAudioStream(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 282
    .local v2, "copied":Ljava/io/File;
    if-eqz v2, :cond_33

    .line 283
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 284
    move-object v0, v2

    goto :goto_23

    .line 285
    :cond_33
    new-instance v3, Landroid/content/Intent;

    const-string v6, "br.com.thomas.assistente.AUDIO_DOWNLOAD_WARNING"

    invoke-direct {v3, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 286
    const-string v6, "message"

    .line 287
    const-string v8, "N\u00e3o foi poss\u00edvel extrair o \u00e1udio sem convers\u00e3o; o arquivo original foi mantido."

    .line 286
    invoke-virtual {v3, v6, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 285
    invoke-virtual {v1, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    .line 289
    .end local v2    # "copied":Ljava/io/File;
    :cond_34
    :goto_23
    const-string v2, "mp3"

    invoke-static {v13, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 290
    nop

    .line 291
    nop

    .line 290
    invoke-direct {v1, v0, v11, v4, v5}, Lbr/com/thomas/assistente/AudioDownloadService;->convertToMp3(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    move-object v0, v2

    goto :goto_24

    .line 292
    :cond_35
    const-string v2, "m4a"

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    invoke-static {v0}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "toLowerCase(...)"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    .line 293
    invoke-direct {v1, v0, v11}, Lbr/com/thomas/assistente/AudioDownloadService;->convertToM4a(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    move-object v0, v2

    .line 295
    :cond_36
    :goto_24
    nop

    .end local v0    # "processedAudio":Ljava/io/File;
    .end local v9    # "audio":Ljava/io/File;
    move-object v2, v0

    goto/16 :goto_30

    .line 275
    :cond_37
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 278
    const-string v2, "O download n\u00e3o gerou um arquivo de \u00e1udio compat\u00edvel."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .end local v11    # "tempDir":Ljava/io/File;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local v16    # "preferFast":Z
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local v22    # "ytCommand":Ljava/lang/String;
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    throw v0
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_f
    .catchall {:try_start_28 .. :try_end_28} :catchall_11

    .line 296
    .restart local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local v16    # "preferFast":Z
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    .restart local v22    # "ytCommand":Ljava/lang/String;
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :catch_f
    move-exception v0

    goto :goto_25

    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v22    # "ytCommand":Ljava/lang/String;
    .local v2, "ytCommand":Ljava/lang/String;
    .restart local v6    # "refreshedAudio":Ljava/io/File;
    :catch_10
    move-exception v0

    move-object/from16 v22, v2

    move-object/from16 v19, v6

    .end local v2    # "ytCommand":Ljava/lang/String;
    .end local v6    # "refreshedAudio":Ljava/io/File;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v22    # "ytCommand":Ljava/lang/String;
    goto :goto_25

    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v22    # "ytCommand":Ljava/lang/String;
    .restart local v2    # "ytCommand":Ljava/lang/String;
    .restart local v6    # "refreshedAudio":Ljava/io/File;
    :catch_11
    move-exception v0

    move-object/from16 v19, v6

    move-object/from16 v22, v2

    .end local v2    # "ytCommand":Ljava/lang/String;
    .end local v6    # "refreshedAudio":Ljava/io/File;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v22    # "ytCommand":Ljava/lang/String;
    :goto_25
    move-object/from16 v18, v0

    .line 297
    .local v18, "ytError":Ljava/lang/Exception;
    :try_start_29
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_18
    .catchall {:try_start_29 .. :try_end_29} :catchall_11

    if-eqz v0, :cond_3c

    .line 368
    .end local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v16    # "preferFast":Z
    .end local v18    # "ytError":Ljava/lang/Exception;
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local v22    # "ytCommand":Ljava/lang/String;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_38

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_38
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v2, "activeConnections"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach\\37":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1196
    .local v3, "$i$f$forEach\\37\\369":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_26
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_39

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element\\37":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/net/HttpURLConnection;

    .local v9, "it\\38":Ljava/net/HttpURLConnection;
    const/4 v10, 0x0

    .line 369
    .local v10, "$i$a$-forEach-AudioDownloadService$download$4\\38\\1196\\0":I
    :try_start_2a
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\39":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v12, 0x0

    .line 369
    .local v12, "$i$a$-runCatching-AudioDownloadService$download$4$1\\39\\369\\38":I
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\39":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v12    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\39\\369\\38":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_9

    goto :goto_27

    :catchall_9
    move-exception v0

    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v9    # "it\\38":Ljava/net/HttpURLConnection;
    .end local v10    # "$i$a$-forEach-AudioDownloadService$download$4\\38\\1196\\0":I
    :goto_27
    nop

    .end local v8    # "element\\37":Ljava/lang/Object;
    goto :goto_26

    .line 1197
    :cond_39
    nop

    .line 369
    .end local v2    # "$this$forEach\\37":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach\\37\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3b

    .local v0, "$this$forEach\\40":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 1206
    .local v2, "$i$f$forEach\\40\\370":I
    array-length v3, v0

    const/4 v6, 0x0

    :goto_28
    if-ge v6, v3, :cond_3a

    aget-object v8, v0, v6

    .local v8, "element\\40":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/io/File;

    .local v9, "it\\41":Ljava/io/File;
    const/4 v10, 0x0

    .line 370
    .local v10, "$i$a$-forEach-AudioDownloadService$download$5\\41\\1206\\0":I
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 1206
    .end local v9    # "it\\41":Ljava/io/File;
    .end local v10    # "$i$a$-forEach-AudioDownloadService$download$5\\41\\1206\\0":I
    nop

    .end local v8    # "element\\40":Ljava/lang/Object;
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    .line 1207
    :cond_3a
    nop

    .end local v0    # "$this$forEach\\40":[Ljava/lang/Object;
    .end local v2    # "$i$f$forEach\\40\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_3b
    nop

    .line 297
    .restart local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .restart local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .restart local v16    # "preferFast":Z
    .restart local v18    # "ytError":Ljava/lang/Exception;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    .restart local v22    # "ytCommand":Ljava/lang/String;
    return-void

    .line 298
    :cond_3c
    :try_start_2b
    move-object/from16 v0, v18

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v0}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "ROOT"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "toLowerCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v23, v0

    .line 299
    .local v23, "ytText":Ljava/lang/String;
    move-object/from16 v0, v23

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "extractor"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static {v0, v2, v9, v3, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    .line 300
    move-object/from16 v0, v23

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "unsupported url"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static {v0, v2, v9, v3, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    .line 301
    move-object/from16 v0, v23

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "no suitable extractor"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static {v0, v2, v9, v3, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_18
    .catchall {:try_start_2b .. :try_end_2b} :catchall_11

    if-eqz v0, :cond_3d

    goto :goto_29

    :cond_3d
    const/4 v0, 0x0

    goto :goto_2a

    :cond_3e
    :goto_29
    move/from16 v0, v17

    .line 299
    :goto_2a
    move/from16 v24, v0

    .line 302
    .local v24, "looksOutdated":Z
    if-eqz v24, :cond_46

    .line 303
    nop

    .line 304
    :try_start_2c
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v0

    .line 305
    invoke-virtual {v1}, Lbr/com/thomas/assistente/AudioDownloadService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v6, "getApplicationContext(...)"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 306
    sget-object v6, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$NIGHTLY;->INSTANCE:Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$NIGHTLY;

    check-cast v6, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;

    .line 304
    invoke-virtual {v0, v2, v6}, Lcom/yausername/youtubedl_android/YoutubeDL;->updateYoutubeDL(Landroid/content/Context;Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;)Lcom/yausername/youtubedl_android/YoutubeDL$UpdateStatus;

    .line 307
    invoke-interface/range {v20 .. v20}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 308
    const-string v2, "last_ytdlp_update"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-interface {v0, v2, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 309
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 310
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_40

    .local v0, "$this$forEach\\42":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 1210
    .local v2, "$i$f$forEach\\42\\310":I
    array-length v6, v0

    const/4 v8, 0x0

    :goto_2b
    if-ge v8, v6, :cond_3f

    aget-object v9, v0, v8

    .local v9, "element\\42":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/io/File;

    .local v10, "it\\43":Ljava/io/File;
    const/4 v12, 0x0

    .line 310
    .local v12, "$i$a$-forEach-AudioDownloadService$download$finalAudio$2\\43\\1210\\0":I
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    .line 1210
    nop

    .end local v9    # "element\\42":Ljava/lang/Object;
    .end local v10    # "it\\43":Ljava/io/File;
    .end local v12    # "$i$a$-forEach-AudioDownloadService$download$finalAudio$2\\43\\1210\\0":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_2b

    .line 1211
    :cond_3f
    nop

    .end local v0    # "$this$forEach\\42":[Ljava/lang/Object;
    .end local v2    # "$i$f$forEach\\42\\310":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 311
    :cond_40
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    iget-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->processId:Ljava/lang/String;

    new-instance v6, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda6;

    invoke-direct {v6}, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v0, v14, v2, v6}, Lbr/com/thomas/assistente/DownloadEngine;->execute(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)Lcom/yausername/youtubedl_android/YoutubeDLResponse;

    .line 314
    invoke-static {v11}, Lkotlin/io/FilesKt;->walkTopDown(Ljava/io/File;)Lkotlin/io/FileTreeWalk;

    move-result-object v0

    check-cast v0, Lkotlin/sequences/Sequence;

    .local v0, "$this$firstOrNull\\44":Lkotlin/sequences/Sequence;
    const/4 v2, 0x0

    .line 1212
    .local v2, "$i$f$firstOrNull\\44\\314":I
    invoke-interface {v0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_44

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    .local v9, "element\\44":Ljava/lang/Object;
    move-object v8, v9

    check-cast v8, Ljava/io/File;

    .local v8, "it\\45":Ljava/io/File;
    const/4 v10, 0x0

    .line 315
    .local v10, "$i$a$-firstOrNull-AudioDownloadService$download$finalAudio$retriedAudio$1\\45\\1212\\0":I
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v12

    if-eqz v12, :cond_41

    .line 316
    const-string v26, "m4a"

    const-string v27, "aac"

    const-string v28, "webm"

    const-string v29, "opus"

    const-string v30, "ogg"

    const-string v31, "mp4"

    const-string v32, "mp3"

    filled-new-array/range {v26 .. v32}, [Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v12

    .line 315
    invoke-static {v8}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    move/from16 v26, v2

    .end local v2    # "$i$f$firstOrNull\\44\\314":I
    .local v26, "$i$f$firstOrNull\\44\\314":I
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v12, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    move/from16 v3, v17

    goto :goto_2d

    .end local v26    # "$i$f$firstOrNull\\44\\314":I
    .restart local v2    # "$i$f$firstOrNull\\44\\314":I
    :cond_41
    move/from16 v26, v2

    .end local v2    # "$i$f$firstOrNull\\44\\314":I
    .restart local v26    # "$i$f$firstOrNull\\44\\314":I
    :cond_42
    const/4 v3, 0x0

    .line 316
    :goto_2d
    nop

    .line 1212
    .end local v8    # "it\\45":Ljava/io/File;
    .end local v10    # "$i$a$-firstOrNull-AudioDownloadService$download$finalAudio$retriedAudio$1\\45\\1212\\0":I
    if-eqz v3, :cond_43

    goto :goto_2e

    :cond_43
    move/from16 v2, v26

    const/4 v3, 0x2

    goto :goto_2c

    .line 1213
    .end local v9    # "element\\44":Ljava/lang/Object;
    .end local v26    # "$i$f$firstOrNull\\44\\314":I
    .restart local v2    # "$i$f$firstOrNull\\44\\314":I
    :cond_44
    move/from16 v26, v2

    .end local v2    # "$i$f$firstOrNull\\44\\314":I
    .restart local v26    # "$i$f$firstOrNull\\44\\314":I
    const/4 v9, 0x0

    .line 314
    .end local v0    # "$this$firstOrNull\\44":Lkotlin/sequences/Sequence;
    .end local v26    # "$i$f$firstOrNull\\44\\314":I
    :goto_2e
    check-cast v9, Ljava/io/File;

    if-eqz v9, :cond_45

    .line 318
    .local v9, "retriedAudio":Ljava/io/File;
    move-object v0, v9

    .end local v9    # "retriedAudio":Ljava/io/File;
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .local v0, "refreshedAudio":Ljava/io/File;
    move-object/from16 v19, v0

    goto :goto_2f

    .line 314
    .end local v0    # "refreshedAudio":Ljava/io/File;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    :cond_45
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 317
    const-string v2, "A nova tentativa n\u00e3o gerou \u00e1udio."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .end local v11    # "tempDir":Ljava/io/File;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local v16    # "preferFast":Z
    .end local v18    # "ytError":Ljava/lang/Exception;
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local v22    # "ytCommand":Ljava/lang/String;
    .end local v23    # "ytText":Ljava/lang/String;
    .end local v24    # "looksOutdated":Z
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    throw v0
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_12
    .catchall {:try_start_2c .. :try_end_2c} :catchall_11

    .line 319
    .restart local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local v16    # "preferFast":Z
    .restart local v18    # "ytError":Ljava/lang/Exception;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    .restart local v22    # "ytCommand":Ljava/lang/String;
    .restart local v23    # "ytText":Ljava/lang/String;
    .restart local v24    # "looksOutdated":Z
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :catch_12
    move-exception v0

    .line 320
    .local v0, "retryError":Ljava/lang/Exception;
    :try_start_2d
    move-object v2, v0

    check-cast v2, Ljava/lang/Throwable;

    move-object/from16 v3, v18

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v2, v3}, Lkotlin/ExceptionsKt;->addSuppressed(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_18
    .catchall {:try_start_2d .. :try_end_2d} :catchall_11

    .line 323
    .end local v0    # "retryError":Ljava/lang/Exception;
    :cond_46
    :goto_2f
    if-eqz v19, :cond_55

    .line 324
    nop

    .line 348
    .end local v23    # "ytText":Ljava/lang/String;
    .end local v24    # "looksOutdated":Z
    move-object/from16 v2, v19

    .line 249
    .end local v18    # "ytError":Ljava/lang/Exception;
    :goto_30
    nop

    .line 352
    .local v2, "finalAudio":Ljava/io/File;
    :try_start_2e
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_13
    .catchall {:try_start_2e .. :try_end_2e} :catchall_c

    if-eqz v0, :cond_4b

    .line 368
    .end local v2    # "finalAudio":Ljava/io/File;
    .end local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v16    # "preferFast":Z
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local v22    # "ytCommand":Ljava/lang/String;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_47

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_47
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v3, "activeConnections"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach\\59":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1196
    .local v6, "$i$f$forEach\\59\\369":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_31
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\59":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/net/HttpURLConnection;

    .local v10, "it\\60":Ljava/net/HttpURLConnection;
    const/4 v12, 0x0

    .line 369
    .local v12, "$i$a$-forEach-AudioDownloadService$download$4\\60\\1196\\0":I
    :try_start_2f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\61":Lbr/com/thomas/assistente/AudioDownloadService;
    const/16 v17, 0x0

    .line 369
    .local v17, "$i$a$-runCatching-AudioDownloadService$download$4$1\\61\\369\\60":I
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\61":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v17    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\61\\369\\60":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_a

    goto :goto_32

    :catchall_a
    move-exception v0

    sget-object v17, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v10    # "it\\60":Ljava/net/HttpURLConnection;
    .end local v12    # "$i$a$-forEach-AudioDownloadService$download$4\\60\\1196\\0":I
    :goto_32
    nop

    .end local v9    # "element\\59":Ljava/lang/Object;
    goto :goto_31

    .line 1197
    :cond_48
    nop

    .line 369
    .end local v3    # "$this$forEach\\59":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach\\59\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4a

    .local v0, "$this$forEach\\62":[Ljava/lang/Object;
    const/4 v3, 0x0

    .line 1216
    .local v3, "$i$f$forEach\\62\\370":I
    array-length v6, v0

    const/4 v8, 0x0

    :goto_33
    if-ge v8, v6, :cond_49

    aget-object v9, v0, v8

    .local v9, "element\\62":Ljava/lang/Object;
    move-object v10, v9

    .local v10, "it\\63":Ljava/io/File;
    const/4 v12, 0x0

    .line 370
    .local v12, "$i$a$-forEach-AudioDownloadService$download$5\\63\\1216\\0":I
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    .line 1216
    .end local v10    # "it\\63":Ljava/io/File;
    .end local v12    # "$i$a$-forEach-AudioDownloadService$download$5\\63\\1216\\0":I
    nop

    .end local v9    # "element\\62":Ljava/lang/Object;
    add-int/lit8 v8, v8, 0x1

    goto :goto_33

    .line 1217
    :cond_49
    nop

    .end local v0    # "$this$forEach\\62":[Ljava/lang/Object;
    .end local v3    # "$i$f$forEach\\62\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_4a
    nop

    .line 352
    .restart local v2    # "finalAudio":Ljava/io/File;
    .restart local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .restart local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .restart local v16    # "preferFast":Z
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    .restart local v22    # "ytCommand":Ljava/lang/String;
    return-void

    .line 353
    :cond_4b
    nop

    .line 354
    nop

    .line 353
    move-object/from16 v3, p1

    move-object/from16 v6, p3

    move-object/from16 v8, p5

    move-wide/from16 v9, p6

    move-object/from16 v12, p10

    move-object/from16 v26, v7

    const/4 v13, 0x2

    move-object/from16 v7, p9

    .end local v7    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .local v26, "ytdlpOutput":Ljava/util/ArrayDeque;
    :try_start_30
    invoke-direct/range {v1 .. v12}, Lbr/com/thomas/assistente/AudioDownloadService;->finalizeDownload(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/io/File;Ljava/lang/String;)V

    .line 355
    invoke-interface/range {v20 .. v20}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "ytdlp_successes"

    .line 356
    const-string v4, "ytdlp_successes"

    move-object/from16 v7, v20

    const/4 v9, 0x0

    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .local v7, "prefs":Landroid/content/SharedPreferences;
    invoke-interface {v7, v4, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    .line 355
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 356
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 357
    const-string v0, "audio_downloads"

    const/4 v9, 0x0

    invoke-virtual {v1, v0, v9}, Lbr/com/thomas/assistente/AudioDownloadService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 358
    const-string v3, "last_download_method"

    const-string v4, "busca"

    invoke-static {v12, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    .line 359
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_4e

    .local v4, "$this$any\\64":[Ljava/lang/Object;
    const/4 v5, 0x0

    .line 1218
    .local v5, "$i$f$any\\64\\359":I
    array-length v6, v4

    const/4 v9, 0x0

    :goto_34
    if-ge v9, v6, :cond_4d

    aget-object v10, v4, v9

    .local v10, "element\\64":Ljava/lang/Object;
    move-object/from16 v18, v10

    .local v18, "it\\65":Ljava/io/File;
    const/16 v20, 0x0

    .line 359
    .local v20, "$i$a$-any-AudioDownloadService$download$3\\65\\1218\\0":I
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v23, v2

    .end local v2    # "finalAudio":Ljava/io/File;
    .local v23, "finalAudio":Ljava/io/File;
    const-string v2, "getName(...)"

    invoke-static {v13, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "audio-direct"

    move-object/from16 v24, v4

    move/from16 v27, v5

    move/from16 v28, v6

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    .end local v4    # "$this$any\\64":[Ljava/lang/Object;
    .end local v5    # "$i$f$any\\64\\359":I
    .local v24, "$this$any\\64":[Ljava/lang/Object;
    .local v27, "$i$f$any\\64\\359":I
    invoke-static {v13, v2, v6, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    .line 1218
    .end local v18    # "it\\65":Ljava/io/File;
    .end local v20    # "$i$a$-any-AudioDownloadService$download$3\\65\\1218\\0":I
    if-eqz v2, :cond_4c

    move/from16 v2, v17

    goto :goto_35

    .end local v10    # "element\\64":Ljava/lang/Object;
    :cond_4c
    add-int/lit8 v9, v9, 0x1

    move v13, v4

    move-object/from16 v2, v23

    move-object/from16 v4, v24

    move/from16 v5, v27

    move/from16 v6, v28

    goto :goto_34

    .line 1219
    .end local v23    # "finalAudio":Ljava/io/File;
    .end local v24    # "$this$any\\64":[Ljava/lang/Object;
    .end local v27    # "$i$f$any\\64\\359":I
    .restart local v2    # "finalAudio":Ljava/io/File;
    .restart local v4    # "$this$any\\64":[Ljava/lang/Object;
    .restart local v5    # "$i$f$any\\64\\359":I
    :cond_4d
    move-object/from16 v23, v2

    move-object/from16 v24, v4

    move/from16 v27, v5

    .end local v2    # "finalAudio":Ljava/io/File;
    .end local v4    # "$this$any\\64":[Ljava/lang/Object;
    .end local v5    # "$i$f$any\\64\\359":I
    .restart local v23    # "finalAudio":Ljava/io/File;
    .restart local v24    # "$this$any\\64":[Ljava/lang/Object;
    .restart local v27    # "$i$f$any\\64\\359":I
    const/4 v2, 0x0

    .line 359
    .end local v24    # "$this$any\\64":[Ljava/lang/Object;
    .end local v27    # "$i$f$any\\64\\359":I
    :goto_35
    move/from16 v9, v17

    if-ne v2, v9, :cond_4f

    goto :goto_36

    .end local v23    # "finalAudio":Ljava/io/File;
    .restart local v2    # "finalAudio":Ljava/io/File;
    :cond_4e
    move-object/from16 v23, v2

    .end local v2    # "finalAudio":Ljava/io/File;
    .restart local v23    # "finalAudio":Ljava/io/File;
    :cond_4f
    const/4 v9, 0x0

    :goto_36
    if-eqz v9, :cond_51

    .line 360
    const-string v2, "newpipe-fallback"

    goto :goto_37

    .line 358
    .end local v23    # "finalAudio":Ljava/io/File;
    .restart local v2    # "finalAudio":Ljava/io/File;
    :cond_50
    move-object/from16 v23, v2

    .line 360
    .end local v2    # "finalAudio":Ljava/io/File;
    .restart local v23    # "finalAudio":Ljava/io/File;
    :cond_51
    const-string v2, "yt-dlp"

    .line 358
    :goto_37
    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 360
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_18
    .catchall {:try_start_30 .. :try_end_30} :catchall_11

    .line 368
    .end local v7    # "prefs":Landroid/content/SharedPreferences;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v16    # "preferFast":Z
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v21    # "npFailures":I
    .end local v22    # "ytCommand":Ljava/lang/String;
    .end local v23    # "finalAudio":Ljava/io/File;
    .end local v26    # "ytdlpOutput":Ljava/util/ArrayDeque;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_52

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_52
    const/4 v5, 0x0

    iput-object v5, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v2, "activeConnections"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach\\66":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1196
    .local v3, "$i$f$forEach\\66\\369":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_38
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element\\66":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Ljava/net/HttpURLConnection;

    .local v6, "it\\67":Ljava/net/HttpURLConnection;
    const/4 v7, 0x0

    .line 369
    .local v7, "$i$a$-forEach-AudioDownloadService$download$4\\67\\1196\\0":I
    :try_start_31
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\68":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v9, 0x0

    .line 369
    .local v9, "$i$a$-runCatching-AudioDownloadService$download$4$1\\68\\369\\67":I
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\68":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v9    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\68\\369\\67":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_b

    goto :goto_39

    :catchall_b
    move-exception v0

    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v6    # "it\\67":Ljava/net/HttpURLConnection;
    .end local v7    # "$i$a$-forEach-AudioDownloadService$download$4\\67\\1196\\0":I
    :goto_39
    nop

    .end local v5    # "element\\66":Ljava/lang/Object;
    goto :goto_38

    .line 1197
    :cond_53
    nop

    .line 369
    .end local v2    # "$this$forEach\\66":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach\\66\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_6a

    .local v0, "$this$forEach\\69":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 1220
    .local v2, "$i$f$forEach\\69\\370":I
    array-length v3, v0

    const/4 v14, 0x0

    :goto_3a
    if-ge v14, v3, :cond_54

    aget-object v4, v0, v14

    .local v4, "element\\69":Ljava/lang/Object;
    move-object v5, v4

    .local v5, "it\\70":Ljava/io/File;
    const/4 v6, 0x0

    .line 370
    .local v6, "$i$a$-forEach-AudioDownloadService$download$5\\70\\1220\\0":I
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 1220
    .end local v5    # "it\\70":Ljava/io/File;
    .end local v6    # "$i$a$-forEach-AudioDownloadService$download$5\\70\\1220\\0":I
    nop

    .end local v4    # "element\\69":Ljava/lang/Object;
    add-int/lit8 v14, v14, 0x1

    goto :goto_3a

    .line 1221
    :cond_54
    nop

    .end local v0    # "$this$forEach\\69":[Ljava/lang/Object;
    .end local v2    # "$i$f$forEach\\69\\370":I
    goto/16 :goto_4c

    .line 368
    :catchall_c
    move-exception v0

    move-object/from16 v8, p5

    move-object/from16 v12, p10

    goto/16 :goto_46

    .line 361
    :catch_13
    move-exception v0

    move-object/from16 v8, p5

    move-object/from16 v12, p10

    goto/16 :goto_47

    .line 326
    .local v7, "ytdlpOutput":Ljava/util/ArrayDeque;
    .restart local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .restart local v16    # "preferFast":Z
    .local v18, "ytError":Ljava/lang/Exception;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .local v20, "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    .restart local v22    # "ytCommand":Ljava/lang/String;
    .local v23, "ytText":Ljava/lang/String;
    .local v24, "looksOutdated":Z
    :cond_55
    move-object/from16 v8, p5

    move-object/from16 v12, p10

    move-object/from16 v26, v7

    move-object/from16 v7, v20

    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .local v7, "prefs":Landroid/content/SharedPreferences;
    .restart local v26    # "ytdlpOutput":Ljava/util/ArrayDeque;
    :try_start_32
    const-string v0, "busca"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 327
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    if-nez p9, :cond_56

    invoke-direct/range {p0 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService;->videoIdFrom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_57

    const-string v2, "desconhecido"

    goto :goto_3b

    :cond_56
    move-object/from16 v2, p9

    :cond_57
    :goto_3b
    move-object/from16 v3, v18

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v3}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    monitor-enter v26
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_18
    .catchall {:try_start_32 .. :try_end_32} :catchall_11

    .line 1180
    const/4 v4, 0x0

    .line 327
    .local v4, "$i$a$-synchronized-AudioDownloadService$download$finalAudio$4\\46\\327\\0":I
    :try_start_33
    move-object/from16 v27, v26

    check-cast v27, Ljava/lang/Iterable;

    const-string v5, "\n"

    move-object/from16 v28, v5

    check-cast v28, Ljava/lang/CharSequence;

    const/16 v34, 0x3e

    const/16 v35, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    invoke-static/range {v27 .. v35}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_d

    .end local v4    # "$i$a$-synchronized-AudioDownloadService$download$finalAudio$4\\46\\327\\0":I
    :try_start_34
    monitor-exit v26

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Falha yt-dlp na busca\nData: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\nvideoId: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\nExce\u00e7\u00e3o completa:\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n\u00daltimas 20 linhas yt-dlp:\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordRealError(Ljava/lang/String;)V

    goto :goto_3c

    :catchall_d
    move-exception v0

    monitor-exit v26

    .end local v11    # "tempDir":Ljava/io/File;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    throw v0

    .line 329
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :cond_58
    :goto_3c
    const-string v0, "busca"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    const-string v0, "YouTube"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_34} :catch_18
    .catchall {:try_start_34 .. :try_end_34} :catchall_11

    if-eqz v0, :cond_64

    .line 330
    nop

    .line 331
    :try_start_35
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_35} :catch_17
    .catchall {:try_start_35 .. :try_end_35} :catchall_11

    if-eqz v0, :cond_5a

    .local v0, "$this$forEach\\47":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 1214
    .local v2, "$i$f$forEach\\47\\331":I
    :try_start_36
    array-length v3, v0

    const/4 v9, 0x0

    :goto_3d
    if-ge v9, v3, :cond_59

    aget-object v4, v0, v9

    .local v4, "element\\47":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Ljava/io/File;

    .local v5, "it\\48":Ljava/io/File;
    const/4 v6, 0x0

    .line 331
    .local v6, "$i$a$-forEach-AudioDownloadService$download$finalAudio$5\\48\\1214\\0":I
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 1214
    nop

    .end local v4    # "element\\47":Ljava/lang/Object;
    .end local v5    # "it\\48":Ljava/io/File;
    .end local v6    # "$i$a$-forEach-AudioDownloadService$download$finalAudio$5\\48\\1214\\0":I
    add-int/lit8 v9, v9, 0x1

    goto :goto_3d

    .line 1215
    :cond_59
    nop

    .end local v0    # "$this$forEach\\47":[Ljava/lang/Object;
    .end local v2    # "$i$f$forEach\\47\\331":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_36} :catch_14
    .catchall {:try_start_36 .. :try_end_36} :catchall_11

    goto :goto_3e

    .line 339
    :catch_14
    move-exception v0

    move-object/from16 v20, v7

    move-object/from16 v13, v22

    goto/16 :goto_42

    .line 332
    :cond_5a
    :goto_3e
    nop

    .line 333
    nop

    .line 332
    move-object/from16 v2, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p4

    move-object/from16 v3, p8

    move-object v6, v11

    .end local v11    # "tempDir":Ljava/io/File;
    .local v6, "tempDir":Ljava/io/File;
    :try_start_37
    invoke-direct/range {v1 .. v6}, Lbr/com/thomas/assistente/AudioDownloadService;->downloadSearchFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_37} :catch_16
    .catchall {:try_start_37 .. :try_end_37} :catchall_f

    .end local v6    # "tempDir":Ljava/io/File;
    .restart local v11    # "tempDir":Ljava/io/File;
    move-object v2, v0

    .line 334
    .local v2, "fallback":Ljava/io/File;
    nop

    .line 335
    nop

    .line 334
    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v6, p3

    move-object/from16 v5, p4

    move-wide/from16 v9, p6

    move-object/from16 v20, v7

    move-object/from16 v13, v22

    move-object/from16 v7, p9

    .end local v7    # "prefs":Landroid/content/SharedPreferences;
    .end local v22    # "ytCommand":Ljava/lang/String;
    .local v13, "ytCommand":Ljava/lang/String;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    :try_start_38
    invoke-direct/range {v1 .. v12}, Lbr/com/thomas/assistente/AudioDownloadService;->finalizeDownload(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/io/File;Ljava/lang/String;)V

    .line 336
    invoke-interface/range {v20 .. v20}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "last_download_method"

    .line 337
    const-string v4, "newpipe-fallback"

    .line 336
    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 337
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_38} :catch_15
    .catchall {:try_start_38 .. :try_end_38} :catchall_11

    .line 338
    nop

    .line 368
    .end local v2    # "fallback":Ljava/io/File;
    .end local v13    # "ytCommand":Ljava/lang/String;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v16    # "preferFast":Z
    .end local v18    # "ytError":Ljava/lang/Exception;
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local v23    # "ytText":Ljava/lang/String;
    .end local v24    # "looksOutdated":Z
    .end local v26    # "ytdlpOutput":Ljava/util/ArrayDeque;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_5b

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_5b
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v3, "activeConnections"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach\\49":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1196
    .local v4, "$i$f$forEach\\49\\369":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element\\49":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/net/HttpURLConnection;

    .local v7, "it\\50":Ljava/net/HttpURLConnection;
    const/4 v8, 0x0

    .line 369
    .local v8, "$i$a$-forEach-AudioDownloadService$download$4\\50\\1196\\0":I
    :try_start_39
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\51":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v9, 0x0

    .line 369
    .local v9, "$i$a$-runCatching-AudioDownloadService$download$4$1\\51\\369\\50":I
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\51":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v9    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\51\\369\\50":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_39
    .catchall {:try_start_39 .. :try_end_39} :catchall_e

    goto :goto_40

    :catchall_e
    move-exception v0

    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v7    # "it\\50":Ljava/net/HttpURLConnection;
    .end local v8    # "$i$a$-forEach-AudioDownloadService$download$4\\50\\1196\\0":I
    :goto_40
    nop

    .end local v6    # "element\\49":Ljava/lang/Object;
    goto :goto_3f

    .line 1197
    :cond_5c
    nop

    .line 369
    .end local v3    # "$this$forEach\\49":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach\\49\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_5e

    .local v0, "$this$forEach\\52":[Ljava/lang/Object;
    const/4 v3, 0x0

    .line 1216
    .local v3, "$i$f$forEach\\52\\370":I
    array-length v4, v0

    const/4 v5, 0x0

    :goto_41
    if-ge v5, v4, :cond_5d

    aget-object v6, v0, v5

    .local v6, "element\\52":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/io/File;

    .local v7, "it\\53":Ljava/io/File;
    const/4 v8, 0x0

    .line 370
    .local v8, "$i$a$-forEach-AudioDownloadService$download$5\\53\\1216\\0":I
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 1216
    .end local v7    # "it\\53":Ljava/io/File;
    .end local v8    # "$i$a$-forEach-AudioDownloadService$download$5\\53\\1216\\0":I
    nop

    .end local v6    # "element\\52":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_41

    .line 1217
    :cond_5d
    nop

    .end local v0    # "$this$forEach\\52":[Ljava/lang/Object;
    .end local v3    # "$i$f$forEach\\52\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_5e
    nop

    .line 338
    .restart local v2    # "fallback":Ljava/io/File;
    .restart local v13    # "ytCommand":Ljava/lang/String;
    .restart local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .restart local v16    # "preferFast":Z
    .restart local v18    # "ytError":Ljava/lang/Exception;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    .restart local v23    # "ytText":Ljava/lang/String;
    .restart local v24    # "looksOutdated":Z
    .restart local v26    # "ytdlpOutput":Ljava/util/ArrayDeque;
    return-void

    .line 339
    .end local v2    # "fallback":Ljava/io/File;
    :catch_15
    move-exception v0

    goto :goto_42

    .line 368
    .end local v11    # "tempDir":Ljava/io/File;
    .end local v13    # "ytCommand":Ljava/lang/String;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v16    # "preferFast":Z
    .end local v18    # "ytError":Ljava/lang/Exception;
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local v23    # "ytText":Ljava/lang/String;
    .end local v24    # "looksOutdated":Z
    .end local v26    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .local v6, "tempDir":Ljava/io/File;
    :catchall_f
    move-exception v0

    move-object v11, v6

    move-object v2, v0

    const/4 v9, 0x0

    .end local v6    # "tempDir":Ljava/io/File;
    .restart local v11    # "tempDir":Ljava/io/File;
    goto/16 :goto_4d

    .line 339
    .end local v11    # "tempDir":Ljava/io/File;
    .restart local v6    # "tempDir":Ljava/io/File;
    .local v7, "prefs":Landroid/content/SharedPreferences;
    .restart local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .restart local v16    # "preferFast":Z
    .restart local v18    # "ytError":Ljava/lang/Exception;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v21    # "npFailures":I
    .restart local v22    # "ytCommand":Ljava/lang/String;
    .restart local v23    # "ytText":Ljava/lang/String;
    .restart local v24    # "looksOutdated":Z
    .restart local v26    # "ytdlpOutput":Ljava/util/ArrayDeque;
    :catch_16
    move-exception v0

    move-object v11, v6

    move-object/from16 v20, v7

    move-object/from16 v13, v22

    .end local v6    # "tempDir":Ljava/io/File;
    .end local v7    # "prefs":Landroid/content/SharedPreferences;
    .end local v22    # "ytCommand":Ljava/lang/String;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v13    # "ytCommand":Ljava/lang/String;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    goto :goto_42

    .end local v13    # "ytCommand":Ljava/lang/String;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v7    # "prefs":Landroid/content/SharedPreferences;
    .restart local v22    # "ytCommand":Ljava/lang/String;
    :catch_17
    move-exception v0

    move-object/from16 v20, v7

    move-object/from16 v13, v22

    .end local v7    # "prefs":Landroid/content/SharedPreferences;
    .end local v22    # "ytCommand":Ljava/lang/String;
    .restart local v13    # "ytCommand":Ljava/lang/String;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    :goto_42
    move-object v2, v0

    .line 340
    .local v2, "fallbackError":Ljava/lang/Exception;
    :try_start_3a
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3a} :catch_18
    .catchall {:try_start_3a .. :try_end_3a} :catchall_11

    if-eqz v0, :cond_63

    .line 368
    .end local v2    # "fallbackError":Ljava/lang/Exception;
    .end local v13    # "ytCommand":Ljava/lang/String;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v16    # "preferFast":Z
    .end local v18    # "ytError":Ljava/lang/Exception;
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local v23    # "ytText":Ljava/lang/String;
    .end local v24    # "looksOutdated":Z
    .end local v26    # "ytdlpOutput":Ljava/util/ArrayDeque;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_5f

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_5f
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v3, "activeConnections"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach\\54":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1196
    .local v4, "$i$f$forEach\\54\\369":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_43
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element\\54":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/net/HttpURLConnection;

    .local v7, "it\\55":Ljava/net/HttpURLConnection;
    const/4 v8, 0x0

    .line 369
    .local v8, "$i$a$-forEach-AudioDownloadService$download$4\\55\\1196\\0":I
    :try_start_3b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\56":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v9, 0x0

    .line 369
    .local v9, "$i$a$-runCatching-AudioDownloadService$download$4$1\\56\\369\\55":I
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\56":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v9    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\56\\369\\55":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3b
    .catchall {:try_start_3b .. :try_end_3b} :catchall_10

    goto :goto_44

    :catchall_10
    move-exception v0

    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v7    # "it\\55":Ljava/net/HttpURLConnection;
    .end local v8    # "$i$a$-forEach-AudioDownloadService$download$4\\55\\1196\\0":I
    :goto_44
    nop

    .end local v6    # "element\\54":Ljava/lang/Object;
    goto :goto_43

    .line 1197
    :cond_60
    nop

    .line 369
    .end local v3    # "$this$forEach\\54":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach\\54\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_62

    .local v0, "$this$forEach\\57":[Ljava/lang/Object;
    const/4 v3, 0x0

    .line 1216
    .local v3, "$i$f$forEach\\57\\370":I
    array-length v4, v0

    const/4 v5, 0x0

    :goto_45
    if-ge v5, v4, :cond_61

    aget-object v6, v0, v5

    .local v6, "element\\57":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/io/File;

    .local v7, "it\\58":Ljava/io/File;
    const/4 v8, 0x0

    .line 370
    .local v8, "$i$a$-forEach-AudioDownloadService$download$5\\58\\1216\\0":I
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 1216
    .end local v7    # "it\\58":Ljava/io/File;
    .end local v8    # "$i$a$-forEach-AudioDownloadService$download$5\\58\\1216\\0":I
    nop

    .end local v6    # "element\\57":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_45

    .line 1217
    :cond_61
    nop

    .end local v0    # "$this$forEach\\57":[Ljava/lang/Object;
    .end local v3    # "$i$f$forEach\\57\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_62
    nop

    .line 340
    .restart local v2    # "fallbackError":Ljava/lang/Exception;
    .restart local v13    # "ytCommand":Ljava/lang/String;
    .restart local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .restart local v16    # "preferFast":Z
    .restart local v18    # "ytError":Ljava/lang/Exception;
    .restart local v19    # "refreshedAudio":Ljava/io/File;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v21    # "npFailures":I
    .restart local v23    # "ytText":Ljava/lang/String;
    .restart local v24    # "looksOutdated":Z
    .restart local v26    # "ytdlpOutput":Ljava/util/ArrayDeque;
    return-void

    .line 341
    :cond_63
    :try_start_3c
    new-instance v0, Ljava/lang/Exception;

    .line 343
    nop

    .line 344
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    .line 345
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "yt-dlp e NewPipe falharam.\nComando yt-dlp: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\nFalha yt-dlp: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\nFalha NewPipe: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 346
    move-object v4, v2

    check-cast v4, Ljava/lang/Throwable;

    .line 341
    invoke-direct {v0, v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 347
    .local v0, "combined":Ljava/lang/Exception;
    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    move-object/from16 v4, v18

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v3, v4}, Lkotlin/ExceptionsKt;->addSuppressed(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 348
    nop

    .end local v11    # "tempDir":Ljava/io/File;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    throw v0

    .line 329
    .end local v0    # "combined":Ljava/lang/Exception;
    .end local v2    # "fallbackError":Ljava/lang/Exception;
    .end local v13    # "ytCommand":Ljava/lang/String;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .local v7, "prefs":Landroid/content/SharedPreferences;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local v22    # "ytCommand":Ljava/lang/String;
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :cond_64
    move-object/from16 v20, v7

    move-object/from16 v13, v22

    .end local v7    # "prefs":Landroid/content/SharedPreferences;
    .end local v11    # "tempDir":Ljava/io/File;
    .end local v15    # "extractorFailure":Ljava/lang/Throwable;
    .end local v22    # "ytCommand":Ljava/lang/String;
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "suggestedTitle":Ljava/lang/String;
    .end local p3    # "thumbnail":Ljava/lang/String;
    .end local p4    # "channel":Ljava/lang/String;
    .end local p5    # "platform":Ljava/lang/String;
    .end local p6    # "duration":J
    .end local p8    # "outputFormat":Ljava/lang/String;
    .end local p9    # "videoId":Ljava/lang/String;
    .end local p10    # "origin":Ljava/lang/String;
    .restart local v13    # "ytCommand":Ljava/lang/String;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    throw v18
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_3c} :catch_18
    .catchall {:try_start_3c .. :try_end_3c} :catchall_11

    .line 368
    .end local v13    # "ytCommand":Ljava/lang/String;
    .end local v14    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local v16    # "preferFast":Z
    .end local v18    # "ytError":Ljava/lang/Exception;
    .end local v19    # "refreshedAudio":Ljava/io/File;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v21    # "npFailures":I
    .end local v23    # "ytText":Ljava/lang/String;
    .end local v24    # "looksOutdated":Z
    .end local v26    # "ytdlpOutput":Ljava/util/ArrayDeque;
    .restart local v11    # "tempDir":Ljava/io/File;
    .restart local v15    # "extractorFailure":Ljava/lang/Throwable;
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "suggestedTitle":Ljava/lang/String;
    .restart local p3    # "thumbnail":Ljava/lang/String;
    .restart local p4    # "channel":Ljava/lang/String;
    .restart local p5    # "platform":Ljava/lang/String;
    .restart local p6    # "duration":J
    .restart local p8    # "outputFormat":Ljava/lang/String;
    .restart local p9    # "videoId":Ljava/lang/String;
    .restart local p10    # "origin":Ljava/lang/String;
    :catchall_11
    move-exception v0

    :goto_46
    move-object v2, v0

    const/4 v9, 0x0

    goto/16 :goto_4d

    .line 361
    :catch_18
    move-exception v0

    .line 362
    .local v0, "error":Ljava/lang/Exception;
    :goto_47
    const/4 v9, 0x0

    :try_start_3d
    iput-boolean v9, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastDownloadSucceeded:Z

    .line 363
    iget-boolean v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    if-nez v2, :cond_66

    .line 364
    if-eqz v15, :cond_65

    move-object v2, v15

    .line 1180
    .local v2, "primary\\71":Ljava/lang/Throwable;
    const/4 v3, 0x0

    .line 364
    .local v3, "$i$a$-let-AudioDownloadService$download$combined$1\\71\\364\\0":I
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "NewPipe Extractor e yt-dlp falharam."

    move-object v6, v0

    check-cast v6, Ljava/lang/Throwable;

    invoke-direct {v4, v5, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v5, v4

    .line 1180
    .local v5, "$this$download_u24lambda_u2437_u24lambda_u2436\\72":Ljava/lang/Exception;
    const/4 v6, 0x0

    .line 364
    .local v6, "$i$a$-apply-AudioDownloadService$download$combined$1$1\\72\\364\\71":I
    move-object v7, v5

    check-cast v7, Ljava/lang/Throwable;

    invoke-static {v7, v2}, Lkotlin/ExceptionsKt;->addSuppressed(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .end local v2    # "primary\\71":Ljava/lang/Throwable;
    .end local v3    # "$i$a$-let-AudioDownloadService$download$combined$1\\71\\364\\0":I
    .end local v5    # "$this$download_u24lambda_u2437_u24lambda_u2436\\72":Ljava/lang/Exception;
    .end local v6    # "$i$a$-apply-AudioDownloadService$download$combined$1$1\\72\\364\\71":I
    goto :goto_48

    :cond_65
    move-object v4, v0

    .line 365
    .local v4, "combined":Ljava/lang/Exception;
    :goto_48
    move-object v2, v4

    check-cast v2, Ljava/lang/Throwable;

    invoke-direct {v1, v2}, Lbr/com/thomas/assistente/AudioDownloadService;->reportDownloadError(Ljava/lang/Throwable;)V
    :try_end_3d
    .catchall {:try_start_3d .. :try_end_3d} :catchall_13

    .line 368
    .end local v0    # "error":Ljava/lang/Exception;
    .end local v4    # "combined":Ljava/lang/Exception;
    :cond_66
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_67

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_67
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v2, "activeConnections"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach\\73":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1196
    .local v3, "$i$f$forEach\\73\\369":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_49
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_68

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element\\73":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Ljava/net/HttpURLConnection;

    .local v6, "it\\74":Ljava/net/HttpURLConnection;
    const/4 v7, 0x0

    .line 369
    .local v7, "$i$a$-forEach-AudioDownloadService$download$4\\74\\1196\\0":I
    :try_start_3e
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\75":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v8, 0x0

    .line 369
    .local v8, "$i$a$-runCatching-AudioDownloadService$download$4$1\\75\\369\\74":I
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\75":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v8    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\75\\369\\74":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3e
    .catchall {:try_start_3e .. :try_end_3e} :catchall_12

    goto :goto_4a

    :catchall_12
    move-exception v0

    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v6    # "it\\74":Ljava/net/HttpURLConnection;
    .end local v7    # "$i$a$-forEach-AudioDownloadService$download$4\\74\\1196\\0":I
    :goto_4a
    nop

    .end local v5    # "element\\73":Ljava/lang/Object;
    goto :goto_49

    .line 1197
    :cond_68
    nop

    .line 369
    .end local v2    # "$this$forEach\\73":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach\\73\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_6a

    .local v0, "$this$forEach\\76":[Ljava/lang/Object;
    const/4 v2, 0x0

    .line 1220
    .local v2, "$i$f$forEach\\76\\370":I
    array-length v3, v0

    move v14, v9

    :goto_4b
    if-ge v14, v3, :cond_69

    aget-object v4, v0, v14

    .local v4, "element\\76":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Ljava/io/File;

    .local v5, "it\\77":Ljava/io/File;
    const/4 v6, 0x0

    .line 370
    .local v6, "$i$a$-forEach-AudioDownloadService$download$5\\77\\1220\\0":I
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 1220
    .end local v5    # "it\\77":Ljava/io/File;
    .end local v6    # "$i$a$-forEach-AudioDownloadService$download$5\\77\\1220\\0":I
    nop

    .end local v4    # "element\\76":Ljava/lang/Object;
    add-int/lit8 v14, v14, 0x1

    goto :goto_4b

    .line 1221
    :cond_69
    nop

    .end local v0    # "$this$forEach\\76":[Ljava/lang/Object;
    .end local v2    # "$i$f$forEach\\76\\370":I
    :goto_4c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 371
    :cond_6a
    nop

    .line 372
    return-void

    .line 368
    :catchall_13
    move-exception v0

    move-object v2, v0

    :goto_4d
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_6b

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_6b
    const/4 v8, 0x0

    iput-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 369
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    const-string v3, "activeConnections"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach\\78":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1196
    .local v4, "$i$f$forEach\\78\\369":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element\\78":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/net/HttpURLConnection;

    .local v7, "it\\79":Ljava/net/HttpURLConnection;
    const/4 v8, 0x0

    .line 369
    .local v8, "$i$a$-forEach-AudioDownloadService$download$4\\79\\1196\\0":I
    :try_start_3f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    .line 1180
    .local v0, "$this$download_u24lambda_u2439_u24lambda_u2438\\80":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v10, 0x0

    .line 369
    .local v10, "$i$a$-runCatching-AudioDownloadService$download$4$1\\80\\369\\79":I
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$download_u24lambda_u2439_u24lambda_u2438\\80":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v10    # "$i$a$-runCatching-AudioDownloadService$download$4$1\\80\\369\\79":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3f
    .catchall {:try_start_3f .. :try_end_3f} :catchall_14

    goto :goto_4f

    :catchall_14
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1196
    .end local v7    # "it\\79":Ljava/net/HttpURLConnection;
    .end local v8    # "$i$a$-forEach-AudioDownloadService$download$4\\79\\1196\\0":I
    :goto_4f
    nop

    .end local v6    # "element\\78":Ljava/lang/Object;
    goto :goto_4e

    .line 1197
    :cond_6c
    nop

    .line 369
    .end local v3    # "$this$forEach\\78":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach\\78\\369":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->clear()V

    .line 370
    invoke-virtual {v11}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_6e

    .local v0, "$this$forEach\\81":[Ljava/lang/Object;
    const/4 v3, 0x0

    .line 1220
    .local v3, "$i$f$forEach\\81\\370":I
    array-length v4, v0

    move v14, v9

    :goto_50
    if-ge v14, v4, :cond_6d

    aget-object v5, v0, v14

    .local v5, "element\\81":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Ljava/io/File;

    .local v6, "it\\82":Ljava/io/File;
    const/4 v7, 0x0

    .line 370
    .local v7, "$i$a$-forEach-AudioDownloadService$download$5\\82\\1220\\0":I
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 1220
    .end local v6    # "it\\82":Ljava/io/File;
    .end local v7    # "$i$a$-forEach-AudioDownloadService$download$5\\82\\1220\\0":I
    nop

    .end local v5    # "element\\81":Ljava/lang/Object;
    add-int/lit8 v14, v14, 0x1

    goto :goto_50

    .line 1221
    :cond_6d
    nop

    .end local v0    # "$this$forEach\\81":[Ljava/lang/Object;
    .end local v3    # "$i$f$forEach\\81\\370":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 370
    :cond_6e
    throw v2
.end method

.method private static final download$lambda$28(Ljava/util/ArrayDeque;Lbr/com/thomas/assistente/AudioDownloadService;FJLjava/lang/String;)Lkotlin/Unit;
    .locals 17
    .param p0, "$ytdlpOutput"    # Ljava/util/ArrayDeque;
    .param p1, "this$0"    # Lbr/com/thomas/assistente/AudioDownloadService;
    .param p2, "progress"    # F
    .param p5, "line"    # Ljava/lang/String;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p5

    const-string v0, "line"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 254
    monitor-enter p0

    const/4 v0, 0x0

    .line 255
    .local v0, "$i$a$-synchronized-AudioDownloadService$download$finalAudio$1$1\\1\\254\\0":I
    :try_start_0
    invoke-virtual {v1, v3}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 256
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v4

    const/16 v5, 0x14

    if-le v4, v5, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    .line 257
    :cond_0
    nop

    .end local v0    # "$i$a$-synchronized-AudioDownloadService$download$finalAudio$1$1\\1\\254\\0":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 254
    monitor-exit p0

    .line 258
    move/from16 v4, p2

    float-to-int v0, v4

    const/16 v5, 0x64

    const/4 v6, 0x0

    invoke-static {v0, v6, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 259
    .local v0, "percent":I
    new-instance v5, Lkotlin/text/Regex;

    const-string v7, "(?i)ETA\\s+([^ ]+)"

    invoke-direct {v5, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static {v5, v7, v6, v8, v9}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v5, v9

    .line 260
    .local v5, "eta":Ljava/lang/String;
    :goto_1
    new-instance v10, Lkotlin/text/Regex;

    const-string v11, "(?i)at\\s+([^ ]+/s)"

    invoke-direct {v10, v11}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v11, v3

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v6, v8, v9}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-static {v6, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    goto :goto_2

    :cond_2
    move-object v6, v9

    .line 261
    .local v6, "speed":Ljava/lang/String;
    :goto_2
    if-eqz v5, :cond_3

    .line 1180
    move-object v7, v5

    .local v7, "it\\2":Ljava/lang/String;
    const/4 v8, 0x0

    .line 261
    .local v8, "$i$a$-let-AudioDownloadService$download$finalAudio$1$detail$1\\2\\261\\0":I
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " restantes"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .end local v7    # "it\\2":Ljava/lang/String;
    .end local v8    # "$i$a$-let-AudioDownloadService$download$finalAudio$1$detail$1\\2\\261\\0":I
    :cond_3
    filled-new-array {v6, v9}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/Iterable;

    .line 262
    const-string v7, " \u00b7 "

    move-object v9, v7

    check-cast v9, Ljava/lang/CharSequence;

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1180
    const/4 v7, 0x0

    .line 262
    .local v7, "$i$a$-ifBlank-AudioDownloadService$download$finalAudio$1$detail$2\\3\\262\\0":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "%"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .end local v7    # "$i$a$-ifBlank-AudioDownloadService$download$finalAudio$1$detail$2\\3\\262\\0":I
    :cond_4
    check-cast v7, Ljava/lang/String;

    .line 261
    nop

    .line 263
    .local v7, "detail":Ljava/lang/String;
    new-instance v8, Landroid/content/Intent;

    const-string v9, "br.com.thomas.assistente.AUDIO_DOWNLOAD_PROGRESS"

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v8

    .line 264
    const-string v9, "progress"

    invoke-virtual {v8, v9, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v8

    const-string v9, "status"

    invoke-virtual {v8, v9, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v8

    .line 263
    invoke-virtual {v2, v8}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    .line 265
    iget-object v8, v2, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    if-eqz v8, :cond_5

    .local v8, "id\\4":Ljava/lang/String;
    const/4 v9, 0x0

    .line 266
    .local v9, "$i$a$-let-AudioDownloadService$download$finalAudio$1$2\\4\\265\\0":I
    new-instance v10, Landroid/content/Intent;

    const-string v11, "br.com.thomas.assistente.AUDIO_DOWNLOAD_QUEUE_ITEM"

    invoke-direct {v10, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v10

    .line 267
    const-string v11, "item_id"

    invoke-virtual {v10, v11, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v10

    const-string v11, "state"

    const-string v12, "baixando"

    invoke-virtual {v10, v11, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v10

    .line 268
    const-string v11, "progress"

    invoke-virtual {v10, v11, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v10

    const-string v11, "status"

    invoke-virtual {v10, v11, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v10

    .line 266
    invoke-virtual {v2, v10}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    .line 269
    nop

    .line 265
    .end local v8    # "id\\4":Ljava/lang/String;
    .end local v9    # "$i$a$-let-AudioDownloadService$download$finalAudio$1$2\\4\\265\\0":I
    nop

    .line 270
    :cond_5
    const-class v8, Landroid/app/NotificationManager;

    invoke-virtual {v2, v8}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/NotificationManager;

    .line 271
    iget-object v9, v2, Lbr/com/thomas/assistente/AudioDownloadService;->activeAudio:Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-direct {v2, v9, v10}, Lbr/com/thomas/assistente/AudioDownloadService;->progressNotification(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/Integer;)Landroid/app/Notification;

    move-result-object v9

    .line 270
    const/16 v10, 0x322

    invoke-virtual {v8, v10, v9}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 272
    nop

    .line 273
    sget-object v8, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v8

    .line 254
    .end local v0    # "percent":I
    .end local v5    # "eta":Ljava/lang/String;
    .end local v6    # "speed":Ljava/lang/String;
    .end local v7    # "detail":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move/from16 v4, p2

    monitor-exit p0

    throw v0
.end method

.method private static final download$lambda$31(FJLjava/lang/String;)Lkotlin/Unit;
    .locals 0

    const-string p0, "<unused var>"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 312
    nop

    .line 313
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final downloadSearchFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .locals 9
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "outputFormat"    # Ljava/lang/String;
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "artist"    # Ljava/lang/String;
    .param p5, "dir"    # Ljava/io/File;

    .line 523
    const-string v0, "getContent(...)"

    sget-object v1, Lbr/com/thomas/assistente/NewPipeClient;->INSTANCE:Lbr/com/thomas/assistente/NewPipeClient;

    const-wide/16 v2, 0xf

    invoke-virtual {v1, v2, v3}, Lbr/com/thomas/assistente/NewPipeClient;->awaitInitialized(J)V

    .line 524
    sget-object v1, Lbr/com/thomas/assistente/NewPipeClient;->INSTANCE:Lbr/com/thomas/assistente/NewPipeClient;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v1, p1, v4, v2, v3}, Lbr/com/thomas/assistente/NewPipeClient;->getInfo$default(Lbr/com/thomas/assistente/NewPipeClient;Ljava/lang/String;ZILjava/lang/Object;)Lorg/schabi/newpipe/extractor/stream/StreamInfo;

    move-result-object v1

    .line 525
    .local v1, "info":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->chooseAudioStream(Lorg/schabi/newpipe/extractor/stream/StreamInfo;)Lorg/schabi/newpipe/extractor/stream/AudioStream;

    move-result-object v2

    .line 526
    .local v2, "stream":Lorg/schabi/newpipe/extractor/stream/AudioStream;
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getFormat()Lorg/schabi/newpipe/extractor/MediaFormat;

    move-result-object v4

    const-string v5, "Formato de \u00e1udio desconhecido."

    if-eqz v4, :cond_7

    iget-object v4, v4, Lorg/schabi/newpipe/extractor/MediaFormat;->suffix:Ljava/lang/String;

    if-eqz v4, :cond_7

    .line 527
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "audio-direct-fallback."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 526
    invoke-direct {v3, p5, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 528
    .local v3, "direct":Ljava/io/File;
    nop

    .line 529
    const/4 v4, 0x1

    :try_start_0
    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getContent()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "http"

    invoke-static {v6, v7, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 530
    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getContent()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v6, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->downloadYoutubeInParts(Ljava/lang/String;Ljava/io/File;)V

    goto :goto_0

    .line 531
    :cond_0
    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getContent()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v6, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->downloadSingle(Ljava/lang/String;Ljava/io/File;)V
    :try_end_0
    .catch Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 532
    :catch_0
    move-exception v6

    .line 533
    .local v6, "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    invoke-virtual {v6}, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;->getStatus()I

    move-result v7

    const/16 v8, 0x193

    if-ne v7, v8, :cond_6

    .line 534
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 535
    sget-object v7, Lbr/com/thomas/assistente/NewPipeClient;->INSTANCE:Lbr/com/thomas/assistente/NewPipeClient;

    invoke-virtual {v7, p1, v4}, Lbr/com/thomas/assistente/NewPipeClient;->getInfo(Ljava/lang/String;Z)Lorg/schabi/newpipe/extractor/stream/StreamInfo;

    move-result-object v1

    .line 536
    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->chooseAudioStream(Lorg/schabi/newpipe/extractor/stream/StreamInfo;)Lorg/schabi/newpipe/extractor/stream/AudioStream;

    move-result-object v2

    .line 537
    new-instance v4, Ljava/io/File;

    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getFormat()Lorg/schabi/newpipe/extractor/MediaFormat;

    move-result-object v7

    if-eqz v7, :cond_5

    iget-object v7, v7, Lorg/schabi/newpipe/extractor/MediaFormat;->suffix:Ljava/lang/String;

    if-eqz v7, :cond_5

    .line 538
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "audio-direct-fallback-retry."

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 537
    invoke-direct {v4, p5, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v4

    .line 539
    invoke-virtual {v2}, Lorg/schabi/newpipe/extractor/stream/AudioStream;->getContent()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v4, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->downloadYoutubeInParts(Ljava/lang/String;Ljava/io/File;)V

    .line 541
    .end local v6    # "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    :goto_0
    iget-boolean v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    if-nez v0, :cond_4

    .line 542
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_3

    .line 545
    const-string v0, "mp3"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 546
    invoke-direct {p0, v3, p5, p3, p4}, Lbr/com/thomas/assistente/AudioDownloadService;->convertToMp3(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    goto :goto_1

    .line 547
    :cond_1
    nop

    .line 548
    const-string v0, "aac"

    const-string v4, "mp4"

    const-string v5, "m4a"

    filled-new-array {v5, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 547
    invoke-static {v3}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v6, "ROOT"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "toLowerCase(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 549
    invoke-direct {p0, v3, p5}, Lbr/com/thomas/assistente/AudioDownloadService;->convertToM4a(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    goto :goto_1

    .line 550
    :cond_2
    move-object v0, v3

    .line 545
    :goto_1
    return-object v0

    .line 542
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 543
    const-string v4, "NewPipe n\u00e3o gerou o \u00e1udio reserva."

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 541
    :cond_4
    new-instance v0, Ljava/lang/InterruptedException;

    const-string v4, "Download cancelado"

    invoke-direct {v0, v4}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 537
    .restart local v6    # "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 538
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 533
    :cond_6
    throw v6

    .line 526
    .end local v3    # "direct":Ljava/io/File;
    .end local v6    # "error":Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 527
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final downloadSingle(Ljava/lang/String;Ljava/io/File;)V
    .locals 22
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "target"    # Ljava/io/File;

    .line 626
    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v6}, Lbr/com/thomas/assistente/AudioDownloadService;->openConnection$default(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/net/HttpURLConnection;

    move-result-object v8

    .line 627
    .local v8, "connection":Ljava/net/HttpURLConnection;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 628
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 629
    .local v6, "started":J
    nop

    .line 630
    :try_start_0
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    move v9, v0

    .line 631
    .local v9, "code":I
    const/16 v0, 0x193

    if-eq v9, v0, :cond_5

    .line 632
    const/16 v0, 0xc8

    if-gt v0, v9, :cond_0

    const/16 v0, 0x12c

    if-ge v9, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_4

    .line 633
    const-string v0, "Content-Length"

    const-wide/16 v2, -0x1

    invoke-virtual {v8, v0, v2, v3}, Ljava/net/HttpURLConnection;->getHeaderFieldLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 634
    .local v4, "total":J
    const-wide/16 v2, 0x0

    .line 635
    .local v2, "done":J
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    :try_start_1
    move-object v0, v11

    check-cast v0, Ljava/io/InputStream;

    move-object v12, v0

    .line 1180
    .local v12, "input\\1":Ljava/io/InputStream;
    const/4 v13, 0x0

    .local v13, "$i$a$-use-AudioDownloadService$downloadSingle$1\\1\\635\\0":I
    new-instance v0, Ljava/io/FileOutputStream;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 635
    move-object/from16 v14, p2

    :try_start_2
    invoke-direct {v0, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v15, v0

    check-cast v15, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    move-object v0, v15

    check-cast v0, Ljava/io/FileOutputStream;

    .local v0, "output\\2":Ljava/io/FileOutputStream;
    const/16 v16, 0x0

    .line 636
    .local v16, "$i$a$-use-AudioDownloadService$downloadSingle$1$1\\2\\635\\1":I
    const/high16 v10, 0x10000

    new-array v10, v10, [B
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 637
    .local v10, "buffer\\2":[B
    :goto_1
    nop

    .line 638
    move-wide/from16 v18, v2

    .end local v2    # "done":J
    .local v18, "done":J
    :try_start_4
    iget-boolean v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    if-nez v2, :cond_3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v2

    if-nez v2, :cond_3

    .line 639
    invoke-virtual {v12, v10}, Ljava/io/InputStream;->read([B)I

    move-result v2

    .line 640
    .local v2, "count\\2":I
    if-ltz v2, :cond_2

    .line 641
    const/4 v3, 0x0

    invoke-virtual {v0, v10, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-wide/from16 v20, v4

    .end local v4    # "total":J
    .local v20, "total":J
    int-to-long v3, v2

    add-long v3, v18, v3

    .line 642
    .end local v18    # "done":J
    .local v3, "done":J
    const-wide/16 v18, 0x0

    cmp-long v5, v20, v18

    if-lez v5, :cond_1

    move/from16 v17, v2

    move-wide v2, v3

    move-wide/from16 v4, v20

    const/16 v20, 0x0

    .end local v3    # "done":J
    .end local v20    # "total":J
    .local v2, "done":J
    .restart local v4    # "total":J
    .local v17, "count\\2":I
    :try_start_5
    invoke-direct/range {v1 .. v7}, Lbr/com/thomas/assistente/AudioDownloadService;->publishDirectProgress(JJJ)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .end local v17    # "count\\2":I
    goto :goto_1

    .end local v4    # "total":J
    .local v2, "count\\2":I
    .restart local v3    # "done":J
    .restart local v20    # "total":J
    :cond_1
    move/from16 v17, v2

    move-wide v2, v3

    move-wide/from16 v4, v20

    const/16 v20, 0x0

    .end local v3    # "done":J
    .end local v20    # "total":J
    .local v2, "done":J
    .restart local v4    # "total":J
    .restart local v17    # "count\\2":I
    goto :goto_1

    .line 640
    .end local v17    # "count\\2":I
    .local v2, "count\\2":I
    .restart local v18    # "done":J
    :cond_2
    move/from16 v17, v2

    .line 644
    .end local v2    # "count\\2":I
    nop

    .end local v0    # "output\\2":Ljava/io/FileOutputStream;
    .end local v10    # "buffer\\2":[B
    .end local v16    # "$i$a$-use-AudioDownloadService$downloadSingle$1$1\\2\\635\\1":I
    :try_start_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 635
    const/4 v0, 0x0

    :try_start_7
    invoke-static {v15, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 644
    nop

    .end local v12    # "input\\1":Ljava/io/InputStream;
    .end local v13    # "$i$a$-use-AudioDownloadService$downloadSingle$1\\1\\635\\0":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 635
    :try_start_8
    invoke-static {v11, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 645
    .end local v4    # "total":J
    .end local v9    # "code":I
    .end local v18    # "done":J
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 646
    return-void

    .line 638
    .restart local v0    # "output\\2":Ljava/io/FileOutputStream;
    .restart local v4    # "total":J
    .restart local v9    # "code":I
    .restart local v10    # "buffer\\2":[B
    .restart local v12    # "input\\1":Ljava/io/InputStream;
    .restart local v13    # "$i$a$-use-AudioDownloadService$downloadSingle$1\\1\\635\\0":I
    .restart local v16    # "$i$a$-use-AudioDownloadService$downloadSingle$1$1\\2\\635\\1":I
    .restart local v18    # "done":J
    :cond_3
    :try_start_9
    new-instance v2, Ljava/lang/InterruptedException;

    const-string v3, "Download cancelado"

    invoke-direct {v2, v3}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    .end local v4    # "total":J
    .end local v6    # "started":J
    .end local v8    # "connection":Ljava/net/HttpURLConnection;
    .end local v9    # "code":I
    .end local v12    # "input\\1":Ljava/io/InputStream;
    .end local v13    # "$i$a$-use-AudioDownloadService$downloadSingle$1\\1\\635\\0":I
    .end local v18    # "done":J
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "target":Ljava/io/File;
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 635
    .end local v0    # "output\\2":Ljava/io/FileOutputStream;
    .end local v10    # "buffer\\2":[B
    .end local v16    # "$i$a$-use-AudioDownloadService$downloadSingle$1$1\\2\\635\\1":I
    .restart local v4    # "total":J
    .restart local v6    # "started":J
    .restart local v8    # "connection":Ljava/net/HttpURLConnection;
    .restart local v9    # "code":I
    .restart local v12    # "input\\1":Ljava/io/InputStream;
    .restart local v13    # "$i$a$-use-AudioDownloadService$downloadSingle$1\\1\\635\\0":I
    .restart local v18    # "done":J
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "target":Ljava/io/File;
    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_2

    .end local v18    # "done":J
    .local v2, "done":J
    :catchall_1
    move-exception v0

    move-wide/from16 v18, v2

    move-object v2, v0

    .end local v2    # "done":J
    .end local v4    # "total":J
    .end local v6    # "started":J
    .end local v8    # "connection":Ljava/net/HttpURLConnection;
    .end local v9    # "code":I
    .end local v12    # "input\\1":Ljava/io/InputStream;
    .end local v13    # "$i$a$-use-AudioDownloadService$downloadSingle$1\\1\\635\\0":I
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "target":Ljava/io/File;
    :goto_2
    :try_start_a
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .restart local v4    # "total":J
    .restart local v6    # "started":J
    .restart local v8    # "connection":Ljava/net/HttpURLConnection;
    .restart local v9    # "code":I
    .restart local v12    # "input\\1":Ljava/io/InputStream;
    .restart local v13    # "$i$a$-use-AudioDownloadService$downloadSingle$1\\1\\635\\0":I
    .restart local v18    # "done":J
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "target":Ljava/io/File;
    :catchall_2
    move-exception v0

    :try_start_b
    invoke-static {v15, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v4    # "total":J
    .end local v6    # "started":J
    .end local v8    # "connection":Ljava/net/HttpURLConnection;
    .end local v9    # "code":I
    .end local v18    # "done":J
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "target":Ljava/io/File;
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .end local v12    # "input\\1":Ljava/io/InputStream;
    .end local v13    # "$i$a$-use-AudioDownloadService$downloadSingle$1\\1\\635\\0":I
    .restart local v4    # "total":J
    .restart local v6    # "started":J
    .restart local v8    # "connection":Ljava/net/HttpURLConnection;
    .restart local v9    # "code":I
    .restart local v18    # "done":J
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "target":Ljava/io/File;
    :catchall_3
    move-exception v0

    move-object v2, v0

    goto :goto_3

    .end local v18    # "done":J
    .restart local v2    # "done":J
    :catchall_4
    move-exception v0

    move-wide/from16 v18, v2

    move-object v2, v0

    goto :goto_3

    :catchall_5
    move-exception v0

    move-object/from16 v14, p2

    move-wide/from16 v18, v2

    move-object v2, v0

    .end local v2    # "done":J
    .end local v4    # "total":J
    .end local v6    # "started":J
    .end local v8    # "connection":Ljava/net/HttpURLConnection;
    .end local v9    # "code":I
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "target":Ljava/io/File;
    :goto_3
    :try_start_c
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .restart local v4    # "total":J
    .restart local v6    # "started":J
    .restart local v8    # "connection":Ljava/net/HttpURLConnection;
    .restart local v9    # "code":I
    .restart local v18    # "done":J
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "target":Ljava/io/File;
    :catchall_6
    move-exception v0

    :try_start_d
    invoke-static {v11, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v6    # "started":J
    .end local v8    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "target":Ljava/io/File;
    throw v0

    .line 632
    .end local v4    # "total":J
    .end local v18    # "done":J
    .restart local v6    # "started":J
    .restart local v8    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "target":Ljava/io/File;
    :cond_4
    move-object/from16 v14, p2

    new-instance v0, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;

    invoke-direct {v0, v9}, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;-><init>(I)V

    .end local v6    # "started":J
    .end local v8    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "target":Ljava/io/File;
    throw v0

    .line 631
    .restart local v6    # "started":J
    .restart local v8    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "target":Ljava/io/File;
    :cond_5
    move-object/from16 v14, p2

    new-instance v0, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;

    invoke-direct {v0, v9}, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;-><init>(I)V

    .end local v6    # "started":J
    .end local v8    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "target":Ljava/io/File;
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 645
    .end local v9    # "code":I
    .restart local v6    # "started":J
    .restart local v8    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "target":Ljava/io/File;
    :catchall_7
    move-exception v0

    goto :goto_4

    :catchall_8
    move-exception v0

    move-object/from16 v14, p2

    :goto_4
    iget-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v2, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method private final downloadYoutubeInParts(Ljava/lang/String;Ljava/io/File;)V
    .locals 22
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "target"    # Ljava/io/File;

    .line 554
    move-object/from16 v4, p0

    invoke-direct/range {p0 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService;->probeLength(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v10

    .line 555
    .local v10, "probe":Lkotlin/Pair;
    invoke-virtual {v10}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct/range {p0 .. p2}, Lbr/com/thomas/assistente/AudioDownloadService;->downloadSingle(Ljava/lang/String;Ljava/io/File;)V

    return-void

    .line 556
    :cond_0
    invoke-virtual {v10}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    .line 557
    .local v2, "total":J
    const-wide/32 v0, 0x100000

    add-long v5, v2, v0

    const-wide/16 v7, 0x1

    sub-long/2addr v5, v7

    div-long/2addr v5, v0

    long-to-int v0, v5

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v11

    .line 558
    .local v11, "partCount":I
    const/4 v0, 0x4

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v12

    .line 559
    .local v12, "pool":Ljava/util/concurrent/ExecutorService;
    iput-object v12, v4, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 560
    new-instance v7, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v0, 0x0

    invoke-direct {v7, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 561
    .local v7, "downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 562
    .local v8, "started":J
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "rw"

    move-object/from16 v13, p2

    invoke-direct {v0, v13, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v6

    .line 563
    .local v6, "channel":Ljava/nio/channels/FileChannel;
    invoke-virtual {v6, v2, v3}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;

    .line 564
    nop

    .line 565
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0, v11}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    move-object v15, v0

    .local v15, "$this$map\\1":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 1261
    .local v16, "$i$f$map\\1\\565":I
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v15, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination\\2":Ljava/util/Collection;
    move-object/from16 v17, v15

    .local v17, "$this$mapTo\\2":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 1262
    .local v18, "$i$f$mapTo\\2\\1261":I
    invoke-interface/range {v17 .. v17}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_0
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    move-object/from16 v1, v19

    check-cast v1, Lkotlin/collections/IntIterator;

    invoke-virtual {v1}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v1

    move/from16 v20, v1

    .line 1263
    .local v20, "item\\2":I
    nop

    .local v1, "index\\3":I
    const/16 v21, 0x0

    .line 566
    .local v21, "$i$a$-map-AudioDownloadService$downloadYoutubeInParts$futures$1\\3\\1263\\0":I
    move-object v5, v0

    .end local v0    # "destination\\2":Ljava/util/Collection;
    .local v5, "destination\\2":Ljava/util/Collection;
    new-instance v0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;

    move-object v14, v5

    move-object/from16 v5, p1

    .end local v5    # "destination\\2":Ljava/util/Collection;
    .local v14, "destination\\2":Ljava/util/Collection;
    invoke-direct/range {v0 .. v9}, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda4;-><init>(IJLbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;J)V

    invoke-interface {v12, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 592
    nop

    .line 1263
    .end local v1    # "index\\3":I
    .end local v21    # "$i$a$-map-AudioDownloadService$downloadYoutubeInParts$futures$1\\3\\1263\\0":I
    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v0, v14

    goto :goto_0

    .line 1264
    .end local v14    # "destination\\2":Ljava/util/Collection;
    .end local v20    # "item\\2":I
    .restart local v0    # "destination\\2":Ljava/util/Collection;
    :cond_1
    move-object v14, v0

    .end local v0    # "destination\\2":Ljava/util/Collection;
    .end local v17    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v18    # "$i$f$mapTo\\2\\1261":I
    move-object v0, v14

    check-cast v0, Ljava/util/List;

    .line 1261
    nop

    .line 565
    .end local v15    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v16    # "$i$f$map\\1\\565":I
    move-object v1, v0

    .line 594
    .local v1, "futures":Ljava/util/List;
    move-object v0, v1

    check-cast v0, Ljava/lang/Iterable;

    move-object v5, v0

    .local v5, "$this$forEach\\4":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 1265
    .local v14, "$i$f$forEach\\4\\594":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element\\4":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Ljava/util/concurrent/Future;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .local v16, "future\\5":Ljava/util/concurrent/Future;
    const/16 v17, 0x0

    .line 595
    .local v17, "$i$a$-forEach-AudioDownloadService$downloadYoutubeInParts$1\\5\\1265\\0":I
    :try_start_1
    invoke-interface/range {v16 .. v16}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 596
    nop

    .line 1265
    .end local v16    # "future\\5":Ljava/util/concurrent/Future;
    .end local v17    # "$i$a$-forEach-AudioDownloadService$downloadYoutubeInParts$1\\5\\1265\\0":I
    nop

    .end local v15    # "element\\4":Ljava/lang/Object;
    goto :goto_1

    .line 595
    .restart local v15    # "element\\4":Ljava/lang/Object;
    .restart local v16    # "future\\5":Ljava/util/concurrent/Future;
    .restart local v17    # "$i$a$-forEach-AudioDownloadService$downloadYoutubeInParts$1\\5\\1265\\0":I
    :catch_0
    move-exception v0

    move-object/from16 v18, v0

    .local v18, "error\\5":Ljava/util/concurrent/ExecutionException;
    :try_start_2
    invoke-virtual/range {v18 .. v18}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    move-object/from16 v19, v1

    .end local v1    # "futures":Ljava/util/List;
    .local v19, "futures":Ljava/util/List;
    instance-of v1, v0, Ljava/lang/Exception;

    if-eqz v1, :cond_2

    check-cast v0, Ljava/lang/Exception;

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_3

    :goto_3
    check-cast v0, Ljava/lang/Throwable;

    goto :goto_4

    :cond_3
    new-instance v0, Ljava/io/IOException;

    invoke-virtual/range {v18 .. v18}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_3

    .end local v2    # "total":J
    .end local v6    # "channel":Ljava/nio/channels/FileChannel;
    .end local v7    # "downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .end local v8    # "started":J
    .end local v10    # "probe":Lkotlin/Pair;
    .end local v11    # "partCount":I
    .end local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "target":Ljava/io/File;
    :goto_4
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1266
    .end local v15    # "element\\4":Ljava/lang/Object;
    .end local v16    # "future\\5":Ljava/util/concurrent/Future;
    .end local v17    # "$i$a$-forEach-AudioDownloadService$downloadYoutubeInParts$1\\5\\1265\\0":I
    .end local v18    # "error\\5":Ljava/util/concurrent/ExecutionException;
    .end local v19    # "futures":Ljava/util/List;
    .restart local v1    # "futures":Ljava/util/List;
    .restart local v2    # "total":J
    .restart local v6    # "channel":Ljava/nio/channels/FileChannel;
    .restart local v7    # "downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local v8    # "started":J
    .restart local v10    # "probe":Lkotlin/Pair;
    .restart local v11    # "partCount":I
    .restart local v12    # "pool":Ljava/util/concurrent/ExecutorService;
    .restart local p1    # "url":Ljava/lang/String;
    .restart local p2    # "target":Ljava/io/File;
    :cond_4
    move-object/from16 v19, v1

    .line 598
    .end local v1    # "futures":Ljava/util/List;
    .end local v5    # "$this$forEach\\4":Ljava/lang/Iterable;
    .end local v14    # "$i$f$forEach\\4\\594":I
    invoke-interface {v12}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    invoke-virtual {v6}, Ljava/nio/channels/FileChannel;->close()V

    const/4 v1, 0x0

    iput-object v1, v4, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    .line 599
    nop

    .line 600
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-nez v0, :cond_5

    .line 601
    return-void

    .line 600
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "O download direto ficou incompleto."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 598
    :catchall_0
    move-exception v0

    invoke-interface {v12}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    invoke-virtual {v6}, Ljava/nio/channels/FileChannel;->close()V

    const/4 v1, 0x0

    iput-object v1, v4, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    throw v0
.end method

.method private static final downloadYoutubeInParts$lambda$64$lambda$63(IJLbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;J)V
    .locals 24
    .param p0, "$index"    # I
    .param p1, "$total"    # J
    .param p3, "this$0"    # Lbr/com/thomas/assistente/AudioDownloadService;
    .param p4, "$url"    # Ljava/lang/String;
    .param p5, "$channel"    # Ljava/nio/channels/FileChannel;
    .param p6, "$downloaded"    # Ljava/util/concurrent/atomic/AtomicLong;
    .param p7, "$started"    # J

    .line 567
    move/from16 v8, p0

    int-to-long v0, v8

    const-wide/32 v2, 0x100000

    mul-long v9, v0, v2

    .line 568
    .local v9, "start":J
    const-wide/16 v11, 0x1

    sub-long v0, p1, v11

    add-long/2addr v2, v9

    sub-long/2addr v2, v11

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v13

    .line 569
    .local v13, "end":J
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-static/range {v1 .. v6}, Lbr/com/thomas/assistente/AudioDownloadService;->openConnection$default(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/net/HttpURLConnection;

    move-result-object v15

    .line 570
    .local v15, "connection":Ljava/net/HttpURLConnection;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0, v15}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 571
    nop

    .line 572
    :try_start_0
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    move v2, v0

    .line 573
    .local v2, "status":I
    const/16 v0, 0x193

    if-eq v2, v0, :cond_5

    .line 574
    const/16 v0, 0xce

    if-ne v2, v0, :cond_4

    .line 575
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    :try_start_1
    move-object v0, v3

    check-cast v0, Ljava/io/InputStream;

    .local v0, "input\\1":Ljava/io/InputStream;
    const/16 v16, 0x0

    .line 576
    .local v16, "$i$a$-use-AudioDownloadService$downloadYoutubeInParts$futures$1$1$1\\1\\575\\0":I
    const/high16 v4, 0x10000

    new-array v4, v4, [B

    .line 577
    .local v4, "buffer\\1":[B
    move-wide v5, v9

    .line 578
    .local v5, "position\\1":J
    :goto_0
    nop

    .line 579
    iget-boolean v7, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    if-nez v7, :cond_3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v7

    if-nez v7, :cond_3

    .line 580
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v7

    .line 581
    .local v7, "count\\1":I
    if-ltz v7, :cond_1

    .line 582
    move-wide/from16 v17, v11

    const/4 v11, 0x0

    invoke-static {v4, v11, v7}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 583
    .local v11, "bytes\\1":Ljava/nio/ByteBuffer;
    :goto_1
    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz v12, :cond_0

    move-object/from16 v12, p5

    move-object/from16 v19, v0

    .end local v0    # "input\\1":Ljava/io/InputStream;
    .local v19, "input\\1":Ljava/io/InputStream;
    :try_start_2
    invoke-virtual {v12, v11, v5, v6}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;J)I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    int-to-long v0, v0

    add-long/2addr v5, v0

    move-object/from16 v1, p3

    move-object/from16 v0, v19

    goto :goto_1

    .line 575
    .end local v4    # "buffer\\1":[B
    .end local v5    # "position\\1":J
    .end local v7    # "count\\1":I
    .end local v11    # "bytes\\1":Ljava/nio/ByteBuffer;
    .end local v16    # "$i$a$-use-AudioDownloadService$downloadYoutubeInParts$futures$1$1$1\\1\\575\\0":I
    .end local v19    # "input\\1":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object/from16 v1, p3

    move v8, v2

    move-wide/from16 v20, v9

    move-object v2, v0

    move-object v9, v3

    goto/16 :goto_3

    .line 584
    .restart local v0    # "input\\1":Ljava/io/InputStream;
    .restart local v4    # "buffer\\1":[B
    .restart local v5    # "position\\1":J
    .restart local v7    # "count\\1":I
    .restart local v11    # "bytes\\1":Ljava/nio/ByteBuffer;
    .restart local v16    # "$i$a$-use-AudioDownloadService$downloadYoutubeInParts$futures$1$1$1\\1\\575\\0":I
    :cond_0
    move-object/from16 v12, p5

    move-object/from16 v19, v0

    .end local v0    # "input\\1":Ljava/io/InputStream;
    .restart local v19    # "input\\1":Ljava/io/InputStream;
    int-to-long v0, v7

    move-object/from16 v8, p6

    :try_start_3
    invoke-virtual {v8, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 585
    .local v0, "done\\1":J
    move v8, v2

    move-wide/from16 v22, v5

    move-wide/from16 v20, v9

    move-object v9, v3

    move v10, v7

    move-wide/from16 v6, p7

    move-wide v2, v0

    move-object v0, v4

    move-wide/from16 v4, p1

    move-object/from16 v1, p3

    .end local v4    # "buffer\\1":[B
    .end local v5    # "position\\1":J
    .end local v7    # "count\\1":I
    .end local v9    # "start":J
    .local v0, "buffer\\1":[B
    .local v2, "done\\1":J
    .local v8, "status":I
    .local v10, "count\\1":I
    .local v20, "start":J
    .local v22, "position\\1":J
    :try_start_4
    invoke-direct/range {v1 .. v7}, Lbr/com/thomas/assistente/AudioDownloadService;->publishDirectProgress(JJJ)V

    move-object v4, v0

    move v2, v8

    move-object v3, v9

    move-wide/from16 v11, v17

    move-object/from16 v0, v19

    move-wide/from16 v9, v20

    move-wide/from16 v5, v22

    move/from16 v8, p0

    .end local v2    # "done\\1":J
    .end local v10    # "count\\1":I
    .end local v11    # "bytes\\1":Ljava/nio/ByteBuffer;
    goto :goto_0

    .line 575
    .end local v0    # "buffer\\1":[B
    .end local v8    # "status":I
    .end local v16    # "$i$a$-use-AudioDownloadService$downloadYoutubeInParts$futures$1$1$1\\1\\575\\0":I
    .end local v19    # "input\\1":Ljava/io/InputStream;
    .end local v20    # "start":J
    .end local v22    # "position\\1":J
    .local v2, "status":I
    .restart local v9    # "start":J
    :catchall_1
    move-exception v0

    move-object/from16 v1, p3

    goto :goto_2

    .line 581
    .local v0, "input\\1":Ljava/io/InputStream;
    .restart local v4    # "buffer\\1":[B
    .restart local v5    # "position\\1":J
    .restart local v7    # "count\\1":I
    .restart local v16    # "$i$a$-use-AudioDownloadService$downloadYoutubeInParts$futures$1$1$1\\1\\575\\0":I
    :cond_1
    move-object/from16 v19, v0

    move v8, v2

    move-object v0, v4

    move-wide/from16 v20, v9

    move-wide/from16 v17, v11

    move-object/from16 v12, p5

    move-object v9, v3

    move v10, v7

    .line 587
    .end local v2    # "status":I
    .end local v4    # "buffer\\1":[B
    .end local v7    # "count\\1":I
    .end local v9    # "start":J
    .local v0, "buffer\\1":[B
    .restart local v8    # "status":I
    .restart local v19    # "input\\1":Ljava/io/InputStream;
    .restart local v20    # "start":J
    add-long v2, v13, v17

    cmp-long v2, v5, v2

    if-nez v2, :cond_2

    .line 588
    nop

    .end local v0    # "buffer\\1":[B
    .end local v5    # "position\\1":J
    .end local v16    # "$i$a$-use-AudioDownloadService$downloadYoutubeInParts$futures$1$1$1\\1\\575\\0":I
    .end local v19    # "input\\1":Ljava/io/InputStream;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 575
    const/4 v0, 0x0

    :try_start_5
    invoke-static {v9, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 590
    .end local v8    # "status":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v0, v15}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 591
    nop

    .line 592
    return-void

    .line 587
    .restart local v0    # "buffer\\1":[B
    .restart local v5    # "position\\1":J
    .restart local v8    # "status":I
    .restart local v16    # "$i$a$-use-AudioDownloadService$downloadYoutubeInParts$futures$1$1$1\\1\\575\\0":I
    .restart local v19    # "input\\1":Ljava/io/InputStream;
    :cond_2
    :try_start_6
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Parte incompleta no download direto."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v8    # "status":I
    .end local v13    # "end":J
    .end local v15    # "connection":Ljava/net/HttpURLConnection;
    .end local v20    # "start":J
    .end local p0    # "$index":I
    .end local p1    # "$total":J
    .end local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local p4    # "$url":Ljava/lang/String;
    .end local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .end local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p7    # "$started":J
    throw v2

    .line 579
    .end local v19    # "input\\1":Ljava/io/InputStream;
    .local v0, "input\\1":Ljava/io/InputStream;
    .restart local v2    # "status":I
    .restart local v4    # "buffer\\1":[B
    .restart local v9    # "start":J
    .restart local v13    # "end":J
    .restart local v15    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$index":I
    .restart local p1    # "$total":J
    .restart local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local p4    # "$url":Ljava/lang/String;
    .restart local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .restart local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p7    # "$started":J
    :cond_3
    move-object/from16 v12, p5

    move-object/from16 v19, v0

    move v8, v2

    move-object v0, v4

    move-wide/from16 v20, v9

    move-object v9, v3

    .end local v2    # "status":I
    .end local v4    # "buffer\\1":[B
    .end local v9    # "start":J
    .local v0, "buffer\\1":[B
    .restart local v8    # "status":I
    .restart local v19    # "input\\1":Ljava/io/InputStream;
    .restart local v20    # "start":J
    new-instance v2, Ljava/lang/InterruptedException;

    const-string v3, "Download cancelado"

    invoke-direct {v2, v3}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    .end local v8    # "status":I
    .end local v13    # "end":J
    .end local v15    # "connection":Ljava/net/HttpURLConnection;
    .end local v20    # "start":J
    .end local p0    # "$index":I
    .end local p1    # "$total":J
    .end local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local p4    # "$url":Ljava/lang/String;
    .end local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .end local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p7    # "$started":J
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 575
    .end local v0    # "buffer\\1":[B
    .end local v5    # "position\\1":J
    .end local v16    # "$i$a$-use-AudioDownloadService$downloadYoutubeInParts$futures$1$1$1\\1\\575\\0":I
    .end local v19    # "input\\1":Ljava/io/InputStream;
    .restart local v8    # "status":I
    .restart local v13    # "end":J
    .restart local v15    # "connection":Ljava/net/HttpURLConnection;
    .restart local v20    # "start":J
    .restart local p0    # "$index":I
    .restart local p1    # "$total":J
    .restart local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local p4    # "$url":Ljava/lang/String;
    .restart local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .restart local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p7    # "$started":J
    :catchall_2
    move-exception v0

    move-object v2, v0

    goto :goto_3

    .end local v8    # "status":I
    .end local v20    # "start":J
    .restart local v2    # "status":I
    .restart local v9    # "start":J
    :catchall_3
    move-exception v0

    move-object/from16 v12, p5

    :goto_2
    move v8, v2

    move-wide/from16 v20, v9

    move-object v9, v3

    move-object v2, v0

    .end local v2    # "status":I
    .end local v9    # "start":J
    .end local v13    # "end":J
    .end local v15    # "connection":Ljava/net/HttpURLConnection;
    .end local p0    # "$index":I
    .end local p1    # "$total":J
    .end local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local p4    # "$url":Ljava/lang/String;
    .end local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .end local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p7    # "$started":J
    :goto_3
    :try_start_7
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .restart local v8    # "status":I
    .restart local v13    # "end":J
    .restart local v15    # "connection":Ljava/net/HttpURLConnection;
    .restart local v20    # "start":J
    .restart local p0    # "$index":I
    .restart local p1    # "$total":J
    .restart local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local p4    # "$url":Ljava/lang/String;
    .restart local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .restart local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p7    # "$started":J
    :catchall_4
    move-exception v0

    :try_start_8
    invoke-static {v9, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v13    # "end":J
    .end local v15    # "connection":Ljava/net/HttpURLConnection;
    .end local v20    # "start":J
    .end local p0    # "$index":I
    .end local p1    # "$total":J
    .end local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local p4    # "$url":Ljava/lang/String;
    .end local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .end local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p7    # "$started":J
    throw v0

    .line 574
    .end local v8    # "status":I
    .restart local v2    # "status":I
    .restart local v9    # "start":J
    .restart local v13    # "end":J
    .restart local v15    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$index":I
    .restart local p1    # "$total":J
    .restart local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local p4    # "$url":Ljava/lang/String;
    .restart local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .restart local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p7    # "$started":J
    :cond_4
    move-object/from16 v12, p5

    move v8, v2

    move-wide/from16 v20, v9

    .end local v2    # "status":I
    .end local v9    # "start":J
    .restart local v8    # "status":I
    .restart local v20    # "start":J
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "O servidor n\u00e3o aceitou o download por partes (HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v13    # "end":J
    .end local v15    # "connection":Ljava/net/HttpURLConnection;
    .end local v20    # "start":J
    .end local p0    # "$index":I
    .end local p1    # "$total":J
    .end local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local p4    # "$url":Ljava/lang/String;
    .end local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .end local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p7    # "$started":J
    throw v0

    .line 573
    .end local v8    # "status":I
    .restart local v2    # "status":I
    .restart local v9    # "start":J
    .restart local v13    # "end":J
    .restart local v15    # "connection":Ljava/net/HttpURLConnection;
    .restart local p0    # "$index":I
    .restart local p1    # "$total":J
    .restart local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local p4    # "$url":Ljava/lang/String;
    .restart local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .restart local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p7    # "$started":J
    :cond_5
    move-object/from16 v12, p5

    move v8, v2

    move-wide/from16 v20, v9

    .end local v2    # "status":I
    .end local v9    # "start":J
    .restart local v8    # "status":I
    .restart local v20    # "start":J
    new-instance v0, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;

    invoke-direct {v0, v8}, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;-><init>(I)V

    .end local v13    # "end":J
    .end local v15    # "connection":Ljava/net/HttpURLConnection;
    .end local v20    # "start":J
    .end local p0    # "$index":I
    .end local p1    # "$total":J
    .end local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local p4    # "$url":Ljava/lang/String;
    .end local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .end local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .end local p7    # "$started":J
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 590
    .end local v8    # "status":I
    .restart local v13    # "end":J
    .restart local v15    # "connection":Ljava/net/HttpURLConnection;
    .restart local v20    # "start":J
    .restart local p0    # "$index":I
    .restart local p1    # "$total":J
    .restart local p3    # "this$0":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local p4    # "$url":Ljava/lang/String;
    .restart local p5    # "$channel":Ljava/nio/channels/FileChannel;
    .restart local p6    # "$downloaded":Ljava/util/concurrent/atomic/AtomicLong;
    .restart local p7    # "$started":J
    :catchall_5
    move-exception v0

    goto :goto_4

    .end local v20    # "start":J
    .restart local v9    # "start":J
    :catchall_6
    move-exception v0

    move-object/from16 v12, p5

    move-wide/from16 v20, v9

    .end local v9    # "start":J
    .restart local v20    # "start":J
    :goto_4
    iget-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v2, v15}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method private final embedCover(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .locals 45
    .param p1, "audio"    # Ljava/io/File;
    .param p2, "cover"    # Ljava/io/File;
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "artist"    # Ljava/lang/String;
    .param p5, "dir"    # Ljava/io/File;

    .line 760
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    const-string v5, "\nC\u00f3digo de sa\u00edda: "

    const-string v6, "\nComando: ffmpeg "

    const-string v7, "\n"

    move-object/from16 v8, p1

    .line 761
    .local v8, "source":Ljava/io/File;
    invoke-static/range {p1 .. p1}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v10, "ROOT"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v9, "toLowerCase(...)"

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v9, v0

    .line 762
    .local v9, "ext":Ljava/lang/String;
    const-string v0, "opus"

    const-string v10, "ogg"

    const-string v11, "webm"

    filled-new-array {v11, v0, v10}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v10, 0x0

    if-eqz v0, :cond_0

    .line 763
    move-object/from16 v11, p1

    :try_start_0
    invoke-direct {v1, v11, v4}, Lbr/com/thomas/assistente/AudioDownloadService;->convertToM4a(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v8, v0

    .line 767
    const-string v9, "m4a"

    goto :goto_0

    .line 763
    :catch_0
    move-exception v0

    .line 764
    .local v0, "error":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Falha ao converter WebM/Opus para M4A: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 765
    return-object v10

    .line 762
    .end local v0    # "error":Ljava/lang/Exception;
    :cond_0
    move-object/from16 v11, p1

    .line 769
    :goto_0
    const-string v0, "mp4"

    const-string v12, "m4a"

    const-string v13, "aac"

    const-string v14, "mp3"

    filled-new-array {v12, v0, v13, v14}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v15, "n\u00e3o executado (formato n\u00e3o suportado)"

    if-nez v0, :cond_1

    .line 770
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ffmpeg n\u00e3o executado: formato ."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " n\u00e3o suportado"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegCommand:Ljava/lang/String;

    .line 771
    iput-object v15, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    .line 772
    const-string v0, "formato de \u00e1udio n\u00e3o suportado para anexar capa"

    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegOutput:Ljava/lang/String;

    .line 773
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Formato ."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " n\u00e3o suportado para embutir a capa em "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 774
    return-object v10

    .line 776
    :cond_1
    invoke-static {v9, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move-object v12, v9

    .line 777
    .local v12, "outputExt":Ljava/lang/String;
    :goto_1
    new-instance v0, Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v10

    const-string v10, "som-embedded-"

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, "."

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v10, v0

    .line 778
    .local v10, "target":Ljava/io/File;
    invoke-static {v9, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v13, "artist="

    const-string v14, "title="

    if-eqz v0, :cond_3

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v19

    .line 779
    nop

    .line 778
    nop

    .line 779
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v21

    .line 778
    nop

    .line 779
    nop

    .line 778
    nop

    .line 779
    nop

    .line 778
    nop

    .line 779
    nop

    .line 778
    nop

    .line 779
    nop

    .line 778
    nop

    .line 780
    nop

    .line 778
    nop

    .line 780
    nop

    .line 778
    nop

    .line 780
    nop

    .line 778
    nop

    .line 780
    nop

    .line 778
    nop

    .line 780
    nop

    .line 778
    nop

    .line 780
    nop

    .line 778
    nop

    .line 781
    nop

    .line 778
    nop

    .line 781
    nop

    .line 778
    nop

    .line 781
    nop

    .line 778
    nop

    .line 781
    nop

    .line 778
    nop

    .line 782
    nop

    .line 778
    nop

    .line 782
    nop

    .line 778
    nop

    .line 782
    nop

    .line 778
    nop

    .line 782
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v39

    .line 778
    nop

    .line 783
    nop

    .line 778
    nop

    .line 783
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v41

    .line 778
    nop

    .line 783
    nop

    .line 778
    nop

    .line 783
    nop

    .line 778
    nop

    .line 783
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v44

    const-string v17, "-y"

    const-string v18, "-i"

    const-string v20, "-i"

    const-string v22, "-map"

    const-string v23, "0:a"

    const-string v24, "-map"

    const-string v25, "1:v"

    const-string v26, "-c:a"

    const-string v27, "libmp3lame"

    const-string v28, "-b:a"

    const-string v29, "320k"

    const-string v30, "-c:v"

    const-string v31, "mjpeg"

    const-string v32, "-id3v2_version"

    const-string v33, "3"

    const-string v34, "-metadata:s:v"

    const-string v35, "title=Album cover"

    const-string v36, "-metadata:s:v"

    const-string v37, "comment=Cover (front)"

    const-string v38, "-metadata"

    const-string v40, "-metadata"

    const-string v42, "-metadata"

    const-string v43, "album=Som+"

    filled-new-array/range {v17 .. v44}, [Ljava/lang/String;

    move-result-object v0

    .line 778
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_2

    .line 784
    :cond_3
    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v21

    .line 785
    nop

    .line 784
    nop

    .line 785
    nop

    .line 784
    nop

    .line 785
    nop

    .line 784
    nop

    .line 785
    nop

    .line 784
    nop

    .line 785
    nop

    .line 784
    nop

    .line 785
    nop

    .line 784
    nop

    .line 785
    nop

    .line 784
    nop

    .line 785
    nop

    .line 784
    nop

    .line 786
    nop

    .line 784
    nop

    .line 786
    nop

    .line 784
    nop

    .line 787
    nop

    .line 784
    nop

    .line 787
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v33

    .line 784
    nop

    .line 787
    nop

    .line 784
    nop

    .line 787
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v35

    .line 784
    nop

    .line 788
    nop

    .line 784
    nop

    .line 788
    nop

    .line 784
    nop

    .line 789
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v38

    const-string v17, "-y"

    const-string v18, "-i"

    const-string v20, "-i"

    const-string v22, "-map"

    const-string v23, "0:a"

    const-string v24, "-map"

    const-string v25, "1:v"

    const-string v26, "-c:a"

    const-string v27, "copy"

    const-string v28, "-c:v"

    const-string v29, "mjpeg"

    const-string v30, "-disposition:v:0"

    const-string v31, "attached_pic"

    const-string v32, "-metadata"

    const-string v34, "-metadata"

    const-string v36, "-metadata"

    const-string v37, "album=Som+"

    filled-new-array/range {v17 .. v38}, [Ljava/lang/String;

    move-result-object v0

    .line 784
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 778
    :goto_2
    move-object v13, v0

    .line 790
    .local v13, "args":Ljava/util/List;
    move-object/from16 v17, v13

    check-cast v17, Ljava/lang/Iterable;

    const-string v14, " "

    move-object/from16 v18, v14

    check-cast v18, Ljava/lang/CharSequence;

    new-instance v23, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda7;

    invoke-direct/range {v23 .. v23}, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda7;-><init>()V

    const/16 v24, 0x1e

    const/16 v25, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v17 .. v25}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ffmpeg "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegCommand:Ljava/lang/String;

    .line 793
    :try_start_1
    move-object v0, v13

    check-cast v0, Ljava/util/Collection;

    .local v0, "$this$toTypedArray\\1":Ljava/util/Collection;
    const/4 v3, 0x0

    .line 1284
    .local v3, "$i$f$toTypedArray\\1\\793":I
    move-object/from16 v17, v0

    .line 1285
    .local v17, "this_\\1":Ljava/util/Collection;
    const/4 v2, 0x0

    move-object/from16 v19, v0

    .end local v0    # "$this$toTypedArray\\1":Ljava/util/Collection;
    .local v19, "$this$toTypedArray\\1":Ljava/util/Collection;
    new-array v0, v2, [Ljava/lang/String;

    move-object/from16 v2, v17

    .end local v17    # "this_\\1":Ljava/util/Collection;
    .local v2, "this_\\1":Ljava/util/Collection;
    invoke-interface {v2, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    .line 793
    .end local v2    # "this_\\1":Ljava/util/Collection;
    .end local v3    # "$i$f$toTypedArray\\1\\793":I
    .end local v19    # "$this$toTypedArray\\1":Ljava/util/Collection;
    check-cast v0, [Ljava/lang/String;

    array-length v2, v0

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->runFfmpeg([Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .local v2, "status":I
    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 802
    .local v3, "output":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    .line 803
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    const/16 v15, 0xc

    invoke-static {v0, v15}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    move-object/from16 v21, v0

    check-cast v21, Ljava/lang/Iterable;

    .line 804
    move-object/from16 v22, v7

    check-cast v22, Ljava/lang/CharSequence;

    const/16 v28, 0x3e

    const/16 v29, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-static/range {v21 .. v29}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 803
    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegOutput:Ljava/lang/String;

    .line 805
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    move-object v15, v0

    .line 806
    .local v15, "retriever":Landroid/media/MediaMetadataRetriever;
    nop

    .line 807
    move-object/from16 v17, v3

    .end local v3    # "output":Ljava/lang/String;
    .local v17, "output":Ljava/lang/String;
    const-string v3, "\n\u00daltimas linhas do ffmpeg:\n"

    if-nez v2, :cond_7

    :try_start_2
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v21

    const-wide/16 v23, 0x0

    cmp-long v0, v21, v23

    if-nez v0, :cond_4

    goto :goto_3

    .line 809
    :cond_4
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 810
    invoke-virtual {v15}, Landroid/media/MediaMetadataRetriever;->getEmbeddedPicture()[B

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    move/from16 v20, v0

    move-object/from16 v22, v7

    move-object/from16 v21, v8

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    goto/16 :goto_6

    :cond_5
    move-object/from16 v22, v7

    move-object/from16 v21, v8

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    const/16 v20, 0x0

    goto/16 :goto_6

    .line 807
    :cond_6
    :goto_3
    move-object/from16 v22, v7

    move-object/from16 v21, v8

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    goto/16 :goto_5

    .line 815
    :catchall_0
    move-exception v0

    move-object/from16 v21, v8

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    goto/16 :goto_4

    .line 812
    :catch_1
    move-exception v0

    .line 813
    .local v0, "error":Ljava/lang/Exception;
    move-object/from16 v19, v0

    .end local v0    # "error":Ljava/lang/Exception;
    .local v19, "error":Ljava/lang/Exception;
    :try_start_3
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v13

    check-cast v21, Ljava/lang/Iterable;

    move-object/from16 v22, v14

    check-cast v22, Ljava/lang/CharSequence;

    const/16 v28, 0x3e

    const/16 v29, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-static/range {v21 .. v29}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v21, v17

    check-cast v21, Ljava/lang/CharSequence;

    invoke-static/range {v21 .. v21}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v21

    move-object/from16 v22, v7

    invoke-static/range {v21 .. v21}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    move-object/from16 v21, v8

    const/16 v8, 0xc

    .end local v8    # "source":Ljava/io/File;
    .local v21, "source":Ljava/io/File;
    :try_start_4
    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v7

    move-object/from16 v23, v7

    check-cast v23, Ljava/lang/Iterable;

    move-object/from16 v24, v22

    check-cast v24, Ljava/lang/CharSequence;

    const/16 v30, 0x3e

    const/16 v31, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-static/range {v23 .. v31}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v8, v19

    check-cast v8, Ljava/lang/Throwable;

    invoke-static {v8}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-object/from16 v23, v9

    .end local v9    # "ext":Ljava/lang/String;
    .local v23, "ext":Ljava/lang/String;
    :try_start_5
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    move-object/from16 v24, v10

    .end local v10    # "target":Ljava/io/File;
    .local v24, "target":Ljava/io/File;
    :try_start_6
    const-string v10, "Falha na confer\u00eancia da capa em "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\nErro da confer\u00eancia: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 814
    nop

    .line 815
    .end local v19    # "error":Ljava/lang/Exception;
    invoke-virtual {v15}, Landroid/media/MediaMetadataRetriever;->release()V

    const/16 v20, 0x0

    goto :goto_7

    :catchall_1
    move-exception v0

    goto :goto_4

    .end local v24    # "target":Ljava/io/File;
    .restart local v10    # "target":Ljava/io/File;
    :catchall_2
    move-exception v0

    move-object/from16 v24, v10

    .end local v10    # "target":Ljava/io/File;
    .restart local v24    # "target":Ljava/io/File;
    goto :goto_4

    .end local v23    # "ext":Ljava/lang/String;
    .end local v24    # "target":Ljava/io/File;
    .restart local v9    # "ext":Ljava/lang/String;
    .restart local v10    # "target":Ljava/io/File;
    :catchall_3
    move-exception v0

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    .end local v9    # "ext":Ljava/lang/String;
    .end local v10    # "target":Ljava/io/File;
    .restart local v23    # "ext":Ljava/lang/String;
    .restart local v24    # "target":Ljava/io/File;
    goto :goto_4

    .end local v21    # "source":Ljava/io/File;
    .end local v23    # "ext":Ljava/lang/String;
    .end local v24    # "target":Ljava/io/File;
    .restart local v8    # "source":Ljava/io/File;
    .restart local v9    # "ext":Ljava/lang/String;
    .restart local v10    # "target":Ljava/io/File;
    :catchall_4
    move-exception v0

    move-object/from16 v21, v8

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    .end local v8    # "source":Ljava/io/File;
    .end local v9    # "ext":Ljava/lang/String;
    .end local v10    # "target":Ljava/io/File;
    .restart local v21    # "source":Ljava/io/File;
    .restart local v23    # "ext":Ljava/lang/String;
    .restart local v24    # "target":Ljava/io/File;
    :goto_4
    invoke-virtual {v15}, Landroid/media/MediaMetadataRetriever;->release()V

    throw v0

    .line 807
    .end local v21    # "source":Ljava/io/File;
    .end local v23    # "ext":Ljava/lang/String;
    .end local v24    # "target":Ljava/io/File;
    .restart local v8    # "source":Ljava/io/File;
    .restart local v9    # "ext":Ljava/lang/String;
    .restart local v10    # "target":Ljava/io/File;
    :cond_7
    move-object/from16 v22, v7

    move-object/from16 v21, v8

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    .end local v8    # "source":Ljava/io/File;
    .end local v9    # "ext":Ljava/lang/String;
    .end local v10    # "target":Ljava/io/File;
    .restart local v21    # "source":Ljava/io/File;
    .restart local v23    # "ext":Ljava/lang/String;
    .restart local v24    # "target":Ljava/io/File;
    :goto_5
    const/16 v20, 0x0

    .line 815
    :goto_6
    invoke-virtual {v15}, Landroid/media/MediaMetadataRetriever;->release()V

    .line 806
    :goto_7
    nop

    .line 816
    .local v20, "verified":Z
    if-eqz v20, :cond_8

    return-object v24

    .line 817
    :cond_8
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v25, v13

    check-cast v25, Ljava/lang/Iterable;

    move-object/from16 v26, v14

    check-cast v26, Ljava/lang/CharSequence;

    const/16 v32, 0x3e

    const/16 v33, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    invoke-static/range {v25 .. v33}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 818
    move-object/from16 v7, v17

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v7

    invoke-static {v7}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v7

    const/16 v8, 0xc

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v7

    move-object/from16 v25, v7

    check-cast v25, Ljava/lang/Iterable;

    move-object/from16 v26, v22

    check-cast v26, Ljava/lang/CharSequence;

    invoke-static/range {v25 .. v33}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 819
    if-nez v2, :cond_9

    if-nez v20, :cond_9

    const-string v8, "\nConfer\u00eancia: embeddedPicture nulo ou sa\u00edda inv\u00e1lida."

    goto :goto_8

    :cond_9
    const-string v8, ""

    :goto_8
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Falha ao embutir "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 817
    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 820
    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->delete()Z

    .line 821
    return-object v16

    .line 794
    .end local v2    # "status":I
    .end local v15    # "retriever":Landroid/media/MediaMetadataRetriever;
    .end local v17    # "output":Ljava/lang/String;
    .end local v20    # "verified":Z
    .end local v21    # "source":Ljava/io/File;
    .end local v23    # "ext":Ljava/lang/String;
    .end local v24    # "target":Ljava/io/File;
    .restart local v8    # "source":Ljava/io/File;
    .restart local v9    # "ext":Ljava/lang/String;
    .restart local v10    # "target":Ljava/io/File;
    :catch_2
    move-exception v0

    move-object/from16 v22, v7

    move-object/from16 v21, v8

    move-object/from16 v23, v9

    move-object/from16 v24, v10

    .line 795
    .end local v8    # "source":Ljava/io/File;
    .end local v9    # "ext":Ljava/lang/String;
    .end local v10    # "target":Ljava/io/File;
    .restart local v0    # "error":Ljava/lang/Exception;
    .restart local v21    # "source":Ljava/io/File;
    .restart local v23    # "ext":Ljava/lang/String;
    .restart local v24    # "target":Ljava/io/File;
    iput-object v15, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    .line 796
    move-object v2, v0

    check-cast v2, Ljava/lang/Throwable;

    invoke-static {v2}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v2

    .line 797
    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v2

    const/16 v8, 0xc

    invoke-static {v2, v8}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v2

    move-object/from16 v25, v2

    check-cast v25, Ljava/lang/Iterable;

    move-object/from16 v26, v22

    check-cast v26, Ljava/lang/CharSequence;

    const/16 v32, 0x3e

    const/16 v33, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    invoke-static/range {v25 .. v33}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 796
    iput-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegOutput:Ljava/lang/String;

    .line 798
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v25, v13

    check-cast v25, Ljava/lang/Iterable;

    move-object/from16 v26, v14

    check-cast v26, Ljava/lang/CharSequence;

    invoke-static/range {v25 .. v33}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    move-object v7, v0

    check-cast v7, Ljava/lang/Throwable;

    invoke-static {v7}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v7

    invoke-static {v7}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v7

    const/16 v8, 0xc

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v7

    move-object/from16 v25, v7

    check-cast v25, Ljava/lang/Iterable;

    move-object/from16 v26, v22

    check-cast v26, Ljava/lang/CharSequence;

    invoke-static/range {v25 .. v33}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Falha ao executar ffmpeg para "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u00daltimas linhas do ffmpeg: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 799
    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->delete()Z

    .line 800
    return-object v16
.end method

.method private static final embedCover$lambda$87(Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 7
    .param p0, "arg"    # Ljava/lang/String;

    .line 791
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    .local v0, "$this$any\\1":Ljava/lang/CharSequence;
    const/4 v1, 0x0

    .line 1297
    .local v1, "$i$f$any\\1\\791":I
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    invoke-interface {v0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    .local v4, "element\\1":C
    move v5, v4

    .local v5, "it\\2":C
    const/4 v6, 0x0

    .line 791
    .local v6, "$i$a$-any-AudioDownloadService$embedCover$1$1\\2\\1297\\0":I
    invoke-static {v5}, Lkotlin/text/CharsKt;->isWhitespace(C)Z

    move-result v5

    .line 1297
    .end local v5    # "it\\2":C
    .end local v6    # "$i$a$-any-AudioDownloadService$embedCover$1$1\\2\\1297\\0":I
    if-eqz v5, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    .end local v4    # "element\\1":C
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1298
    :cond_1
    nop

    .line 791
    .end local v0    # "$this$any\\1":Ljava/lang/CharSequence;
    .end local v1    # "$i$f$any\\1\\791":I
    :goto_1
    if-eqz v2, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    move-object v0, p0

    :goto_2
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private final errorNotification(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;)Landroid/app/Notification;
    .locals 9
    .param p1, "item"    # Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .param p2, "reason"    # Ljava/lang/String;

    .line 1062
    const-string v0, "build(...)"

    const-string v1, "Falha ao baixar"

    const-string v2, "audio_downloads_complete"

    const/4 v3, 0x1

    if-nez p1, :cond_0

    new-instance v4, Landroidx/core/app/NotificationCompat$Builder;

    move-object v5, p0

    check-cast v5, Landroid/content/Context;

    invoke-direct {v4, v5, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1063
    sget v2, Lbr/com/thomas/assistente/R$drawable;->ic_notification_note:I

    invoke-virtual {v4, v2}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 1064
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1065
    const/16 v2, 0x64

    invoke-static {p2, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1066
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1067
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1068
    invoke-virtual {v1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1062
    return-object v1

    :cond_0
    move-object v4, p1

    .line 1069
    .local v4, "audio":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    new-instance v5, Landroid/content/Intent;

    move-object v6, p0

    check-cast v6, Landroid/content/Context;

    const-class v7, Lbr/com/thomas/assistente/AudioDownloadService;

    invoke-direct {v5, v6, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1070
    const-string v6, "br.com.thomas.assistente.DOWNLOAD_AUDIO"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 1071
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "item_id"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 1072
    const-string v6, "url"

    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getUrl()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 1073
    const-string v6, "title"

    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 1074
    const-string v6, "thumbnail"

    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getThumbnail()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 1075
    const-string v6, "channel"

    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getChannel()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 1076
    const-string v6, "platform"

    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getPlatform()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 1077
    const-string v6, "duration"

    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getDuration()J

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v5

    .line 1078
    const-string v6, "output_format"

    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getOutputFormat()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 1079
    const-string v6, "video_id"

    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getVideoId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    .line 1080
    const-string v6, "origin"

    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getOrigin()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v5

    const-string v6, "putExtra(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1069
    nop

    .line 1082
    .local v5, "retry":Landroid/content/Intent;
    move-object v6, p0

    check-cast v6, Landroid/content/Context;

    .line 1083
    nop

    .line 1081
    const/16 v7, 0x323

    const/high16 v8, 0xc000000

    invoke-static {v6, v7, v5, v8}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v6

    .line 1084
    .local v6, "retryPending":Landroid/app/PendingIntent;
    new-instance v7, Landroidx/core/app/NotificationCompat$Builder;

    move-object v8, p0

    check-cast v8, Landroid/content/Context;

    invoke-direct {v7, v8, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1085
    sget v2, Lbr/com/thomas/assistente/R$drawable;->ic_notification_note:I

    invoke-virtual {v7, v2}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 1086
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1087
    invoke-virtual {v4}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getTitle()Ljava/lang/String;

    move-result-object v2

    const/16 v7, 0x50

    invoke-static {p2, v7}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, " \u00b7 "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1088
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2}, Landroidx/core/app/NotificationCompat$Builder;->setProgress(IIZ)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1089
    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1090
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1091
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1092
    const-string v2, "Tentar de novo"

    check-cast v2, Ljava/lang/CharSequence;

    const v3, 0x108004d

    invoke-virtual {v1, v3, v2, v6}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 1093
    invoke-virtual {v1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1084
    return-object v1
.end method

.method private final finalizeDownload(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/io/File;Ljava/lang/String;)V
    .locals 44
    .param p1, "audio"    # Ljava/io/File;
    .param p2, "sourceUrl"    # Ljava/lang/String;
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "artist"    # Ljava/lang/String;
    .param p5, "thumbnailUrl"    # Ljava/lang/String;
    .param p6, "videoId"    # Ljava/lang/String;
    .param p7, "platform"    # Ljava/lang/String;
    .param p8, "duration"    # J
    .param p10, "tempDir"    # Ljava/io/File;
    .param p11, "origin"    # Ljava/lang/String;

    .line 377
    move-object/from16 v1, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move-object/from16 v6, p10

    if-nez p6, :cond_0

    invoke-direct {v1, v8}, Lbr/com/thomas/assistente/AudioDownloadService;->videoIdFrom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v0

    goto :goto_0

    :cond_0
    move-object/from16 v17, p6

    :goto_0
    move-object/from16 v12, v17

    .line 378
    .local v12, "stableVideoId":Ljava/lang/String;
    invoke-direct {v1, v9, v10}, Lbr/com/thomas/assistente/AudioDownloadService;->cleanMetadataTitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 379
    .local v4, "cleanTitle":Ljava/lang/String;
    invoke-direct {v1, v10}, Lbr/com/thomas/assistente/AudioDownloadService;->cleanChannel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 380
    .local v5, "cleanArtist":Ljava/lang/String;
    const/4 v0, 0x0

    .local v0, "normalizedAudio":Ljava/lang/Object;
    move-object/from16 v0, p1

    .line 381
    invoke-static {v7}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "mp4"

    const/4 v13, 0x1

    invoke-static {v2, v3, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-direct/range {p0 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService;->hasVideoStream(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 384
    :cond_1
    invoke-static {v7}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "m4a"

    invoke-static {v2, v3, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_4

    .line 385
    invoke-static {v7}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "mp3"

    invoke-static {v2, v3, v13}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_4

    .line 386
    invoke-direct {v1, v7, v6}, Lbr/com/thomas/assistente/AudioDownloadService;->convertToM4a(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    move-object v2, v0

    goto :goto_2

    .line 382
    :cond_2
    :goto_1
    invoke-direct {v1, v7, v6}, Lbr/com/thomas/assistente/AudioDownloadService;->copyAudioStream(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_3

    invoke-direct {v1, v7, v6}, Lbr/com/thomas/assistente/AudioDownloadService;->convertToM4a(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    :cond_3
    move-object v0, v2

    .line 383
    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 389
    :cond_4
    move-object v2, v0

    .end local v0    # "normalizedAudio":Ljava/lang/Object;
    .local v2, "normalizedAudio":Ljava/lang/Object;
    :goto_2
    :try_start_0
    invoke-direct {v1, v11, v8, v12, v6}, Lbr/com/thomas/assistente/AudioDownloadService;->obtainBestThumbnail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v0

    goto :goto_3

    .line 390
    :catch_0
    move-exception v0

    .local v0, "error":Ljava/lang/Exception;
    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v3}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Falha ao obter miniatura: "

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 389
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_3
    nop

    .line 391
    .local v3, "cover":Ljava/io/File;
    const/4 v0, 0x0

    .local v0, "publishSource":Ljava/lang/Object;
    move-object v14, v2

    .line 392
    .end local v0    # "publishSource":Ljava/lang/Object;
    .local v14, "publishSource":Ljava/lang/Object;
    const-string v0, "ffmpeg n\u00e3o executado: miniatura indispon\u00edvel"

    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegCommand:Ljava/lang/String;

    .line 393
    const-string v0, "n\u00e3o executado"

    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    .line 394
    const-string v0, "nenhuma sa\u00edda do ffmpeg"

    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegOutput:Ljava/lang/String;

    .line 395
    const-string v15, "\n\u00daltimas linhas: "

    const-string v18, "\n"

    const-string v13, "item_id"

    if-eqz v3, :cond_7

    .line 396
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    if-eqz v0, :cond_5

    .local v0, "id\\1":Ljava/lang/String;
    const/16 v20, 0x0

    .line 397
    .local v20, "$i$a$-let-AudioDownloadService$finalizeDownload$1\\1\\396\\0":I
    move-object/from16 v21, v2

    .end local v2    # "normalizedAudio":Ljava/lang/Object;
    .local v21, "normalizedAudio":Ljava/lang/Object;
    new-instance v2, Landroid/content/Intent;

    move-object/from16 v22, v3

    .end local v3    # "cover":Ljava/io/File;
    .local v22, "cover":Ljava/io/File;
    const-string v3, "br.com.thomas.assistente.AUDIO_DOWNLOAD_QUEUE_ITEM"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 398
    invoke-virtual {v2, v13, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "state"

    move-object/from16 v23, v0

    .end local v0    # "id\\1":Ljava/lang/String;
    .local v23, "id\\1":Ljava/lang/String;
    const-string v0, "embutindo capa"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 399
    const-string v3, "status"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 397
    invoke-virtual {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    .line 400
    nop

    .end local v20    # "$i$a$-let-AudioDownloadService$finalizeDownload$1\\1\\396\\0":I
    .end local v23    # "id\\1":Ljava/lang/String;
    goto :goto_4

    .line 396
    .end local v21    # "normalizedAudio":Ljava/lang/Object;
    .end local v22    # "cover":Ljava/io/File;
    .restart local v2    # "normalizedAudio":Ljava/lang/Object;
    .restart local v3    # "cover":Ljava/io/File;
    :cond_5
    move-object/from16 v21, v2

    move-object/from16 v22, v3

    .end local v2    # "normalizedAudio":Ljava/lang/Object;
    .end local v3    # "cover":Ljava/io/File;
    .restart local v21    # "normalizedAudio":Ljava/lang/Object;
    .restart local v22    # "cover":Ljava/io/File;
    :goto_4
    nop

    .line 401
    move-object/from16 v2, v21

    move-object/from16 v3, v22

    .end local v21    # "normalizedAudio":Ljava/lang/Object;
    .end local v22    # "cover":Ljava/io/File;
    .restart local v2    # "normalizedAudio":Ljava/lang/Object;
    .restart local v3    # "cover":Ljava/io/File;
    :try_start_1
    invoke-direct/range {v1 .. v6}, Lbr/com/thomas/assistente/AudioDownloadService;->embedCover(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object/from16 v43, v6

    move-object v6, v2

    move-object/from16 v2, v43

    .end local v2    # "normalizedAudio":Ljava/lang/Object;
    .local v6, "normalizedAudio":Ljava/lang/Object;
    if-eqz v0, :cond_6

    .line 1180
    .local v0, "it\\2":Ljava/io/File;
    const/16 v20, 0x0

    .line 401
    .local v20, "$i$a$-let-AudioDownloadService$finalizeDownload$2\\2\\401\\0":I
    move-object v14, v0

    move-object/from16 v21, v12

    .end local v0    # "it\\2":Ljava/io/File;
    .end local v20    # "$i$a$-let-AudioDownloadService$finalizeDownload$2\\2\\401\\0":I
    goto/16 :goto_6

    :cond_6
    move-object/from16 v21, v12

    move-object/from16 v22, v14

    goto/16 :goto_5

    .line 402
    .end local v6    # "normalizedAudio":Ljava/lang/Object;
    .restart local v2    # "normalizedAudio":Ljava/lang/Object;
    :catch_1
    move-exception v0

    move-object/from16 v43, v6

    move-object v6, v2

    move-object/from16 v2, v43

    .line 403
    .end local v2    # "normalizedAudio":Ljava/lang/Object;
    .local v0, "error":Ljava/lang/Exception;
    .restart local v6    # "normalizedAudio":Ljava/lang/Object;
    move-object/from16 v20, v0

    .end local v0    # "error":Ljava/lang/Exception;
    .local v20, "error":Ljava/lang/Exception;
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    move-object/from16 v21, v20

    check-cast v21, Ljava/lang/Throwable;

    invoke-static/range {v21 .. v21}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v21

    check-cast v21, Ljava/lang/CharSequence;

    invoke-static/range {v21 .. v21}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v10

    move-object/from16 v21, v12

    const/16 v12, 0xc

    .end local v12    # "stableVideoId":Ljava/lang/String;
    .local v21, "stableVideoId":Ljava/lang/String;
    invoke-static {v10, v12}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v10

    move-object/from16 v22, v10

    check-cast v22, Ljava/lang/Iterable;

    move-object/from16 v23, v18

    check-cast v23, Ljava/lang/CharSequence;

    const/16 v29, 0x3e

    const/16 v30, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-static/range {v22 .. v30}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v14

    .end local v14    # "publishSource":Ljava/lang/Object;
    .local v22, "publishSource":Ljava/lang/Object;
    const-string v14, "Falha ao embutir capa. \u00c1udio original ser\u00e1 publicado.\nComando: ffmpeg -i "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, " -i "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " ...\nC\u00f3digo de sa\u00edda: "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    goto :goto_5

    .line 395
    .end local v6    # "normalizedAudio":Ljava/lang/Object;
    .end local v20    # "error":Ljava/lang/Exception;
    .end local v21    # "stableVideoId":Ljava/lang/String;
    .end local v22    # "publishSource":Ljava/lang/Object;
    .restart local v2    # "normalizedAudio":Ljava/lang/Object;
    .restart local v12    # "stableVideoId":Ljava/lang/String;
    .restart local v14    # "publishSource":Ljava/lang/Object;
    :cond_7
    move-object/from16 v21, v6

    move-object v6, v2

    move-object/from16 v2, v21

    move-object/from16 v21, v12

    move-object/from16 v22, v14

    .line 406
    .end local v2    # "normalizedAudio":Ljava/lang/Object;
    .end local v12    # "stableVideoId":Ljava/lang/String;
    .end local v14    # "publishSource":Ljava/lang/Object;
    .restart local v6    # "normalizedAudio":Ljava/lang/Object;
    .restart local v21    # "stableVideoId":Ljava/lang/String;
    .restart local v22    # "publishSource":Ljava/lang/Object;
    :goto_5
    move-object/from16 v14, v22

    .end local v22    # "publishSource":Ljava/lang/Object;
    .restart local v14    # "publishSource":Ljava/lang/Object;
    :goto_6
    const-string v7, "\nC\u00f3digo de sa\u00edda: "

    if-ne v14, v6, :cond_9

    .line 407
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$finalizeDownload_u24lambda_u2443\\3":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v8, 0x0

    .line 407
    .local v8, "$i$a$-runCatching-AudioDownloadService$finalizeDownload$3\\3\\407\\0":I
    invoke-direct {v0, v6, v4, v5, v2}, Lbr/com/thomas/assistente/AudioDownloadService;->writeAudioTags(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v10

    move-object v14, v10

    .end local v0    # "$this$finalizeDownload_u24lambda_u2443\\3":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v8    # "$i$a$-runCatching-AudioDownloadService$finalizeDownload$3\\3\\407\\0":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 408
    :goto_7
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_8

    .local v0, "error\\5":Ljava/lang/Throwable;
    const/4 v8, 0x0

    .line 409
    .local v8, "$i$a$-onFailure-AudioDownloadService$finalizeDownload$4\\5\\408\\0":I
    iget-object v10, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegCommand:Ljava/lang/String;

    iget-object v12, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    invoke-static {v0}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v20

    check-cast v20, Ljava/lang/CharSequence;

    invoke-static/range {v20 .. v20}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v20

    move-object/from16 v22, v0

    .end local v0    # "error\\5":Ljava/lang/Throwable;
    .local v22, "error\\5":Ljava/lang/Throwable;
    invoke-static/range {v20 .. v20}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    const/16 v2, 0x14

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, Ljava/lang/Iterable;

    move-object/from16 v24, v18

    check-cast v24, Ljava/lang/CharSequence;

    const/16 v30, 0x3e

    const/16 v31, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-static/range {v23 .. v31}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v6

    .end local v6    # "normalizedAudio":Ljava/lang/Object;
    .local v20, "normalizedAudio":Ljava/lang/Object;
    const-string v6, "\u00c1udio publicado sem etiquetas ffmpeg. Comando: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 410
    nop

    .end local v8    # "$i$a$-onFailure-AudioDownloadService$finalizeDownload$4\\5\\408\\0":I
    .end local v22    # "error\\5":Ljava/lang/Throwable;
    goto :goto_8

    .line 408
    .end local v20    # "normalizedAudio":Ljava/lang/Object;
    .restart local v6    # "normalizedAudio":Ljava/lang/Object;
    :cond_8
    move-object/from16 v20, v6

    .end local v6    # "normalizedAudio":Ljava/lang/Object;
    .restart local v20    # "normalizedAudio":Ljava/lang/Object;
    :goto_8
    nop

    .line 412
    move-object v8, v14

    goto :goto_9

    .line 406
    .end local v20    # "normalizedAudio":Ljava/lang/Object;
    .restart local v6    # "normalizedAudio":Ljava/lang/Object;
    :cond_9
    move-object/from16 v20, v6

    .end local v6    # "normalizedAudio":Ljava/lang/Object;
    .restart local v20    # "normalizedAudio":Ljava/lang/Object;
    move-object v8, v14

    .line 412
    .end local v14    # "publishSource":Ljava/lang/Object;
    .local v8, "publishSource":Ljava/lang/Object;
    :goto_9
    new-instance v0, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda0;

    invoke-direct {v0, v1, v3, v11}, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v8, v4, v5, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->publishAudio(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Landroid/net/Uri;

    move-result-object v10

    .line 416
    .local v10, "audioUri":Landroid/net/Uri;
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    move-object v12, v0

    .line 417
    .local v12, "retriever":Landroid/media/MediaMetadataRetriever;
    const-string v2, ""

    .line 418
    .local v2, "actualTitle":Ljava/lang/String;
    const-string v6, ""

    .line 419
    .local v6, "actualArtist":Ljava/lang/String;
    nop

    .line 420
    :try_start_3
    move-object v0, v1

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v12, v0, v10}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 421
    const/4 v0, 0x7

    invoke-virtual {v12, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const-string v15, ""

    if-nez v0, :cond_a

    move-object v0, v15

    :cond_a
    move-object v2, v0

    .line 422
    const/4 v0, 0x2

    :try_start_4
    invoke-virtual {v12, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_a

    :cond_b
    move-object v15, v0

    :goto_a
    move-object v6, v15

    .line 423
    move-object v0, v2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    move-object v0, v6

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Etiquetas ausentes ap\u00f3s publicar: title=\'"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "\', artist=\'"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "\'"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 424
    :cond_d
    invoke-virtual {v12}, Landroid/media/MediaMetadataRetriever;->getEmbeddedPicture()[B

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_b

    :cond_e
    const/4 v0, 0x0

    .line 429
    :goto_b
    invoke-virtual {v12}, Landroid/media/MediaMetadataRetriever;->release()V

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object/from16 v15, p7

    move-object/from16 v25, v3

    move-object v14, v5

    move-object/from16 v29, v8

    move-object v5, v10

    move-object v7, v12

    move-object/from16 v28, v20

    move-wide/from16 v12, p8

    move-object v3, v1

    move-object v10, v4

    goto/16 :goto_1e

    .line 425
    :catch_2
    move-exception v0

    .line 426
    .local v0, "error":Ljava/lang/Exception;
    :try_start_5
    iget-object v15, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegOutput:Ljava/lang/String;

    .line 427
    move-object/from16 v22, v0

    check-cast v22, Ljava/lang/Throwable;

    invoke-static/range {v22 .. v22}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v22, v0

    .end local v0    # "error":Ljava/lang/Exception;
    .local v22, "error":Ljava/lang/Exception;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "\nConfer\u00eancia: "

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v14, 0xbb8

    invoke-static {v0, v14}, Lkotlin/text/StringsKt;->takeLast(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 426
    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegOutput:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    .line 428
    nop

    .line 429
    .end local v22    # "error":Ljava/lang/Exception;
    invoke-virtual {v12}, Landroid/media/MediaMetadataRetriever;->release()V

    const/4 v0, 0x0

    :goto_c
    move-object v14, v2

    move-object v15, v6

    .line 419
    .end local v2    # "actualTitle":Ljava/lang/String;
    .end local v6    # "actualArtist":Ljava/lang/String;
    .local v14, "actualTitle":Ljava/lang/String;
    .local v15, "actualArtist":Ljava/lang/String;
    move/from16 v24, v0

    .line 430
    .local v24, "embedded":Z
    const/4 v2, 0x1

    invoke-static {v14, v4, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const-string v6, "title"

    if-eqz v0, :cond_10

    .line 431
    invoke-static {v15, v5, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_d

    :cond_f
    move/from16 v32, v2

    move-object/from16 v25, v3

    move-object/from16 v33, v6

    move-object/from16 v17, v8

    move-object/from16 v28, v20

    const/16 v27, 0x0

    move-object v8, v1

    move-object/from16 v20, v10

    goto/16 :goto_13

    .line 432
    :cond_10
    :goto_d
    move-object v0, v4

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v2, Lkotlin/text/Regex;

    const-string v1, "[\\\\/:*?\"<>|]"

    invoke-direct {v2, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v1, "_"

    invoke-virtual {v2, v0, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 433
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1180
    const/4 v0, 0x0

    .line 433
    .local v0, "$i$a$-ifBlank-AudioDownloadService$finalizeDownload$baseName$1\\6\\433\\0":I
    nop

    .end local v0    # "$i$a$-ifBlank-AudioDownloadService$finalizeDownload$baseName$1\\6\\433\\0":I
    const-string v0, "audio"

    :cond_11
    check-cast v0, Ljava/lang/String;

    .line 432
    move-object v1, v0

    .line 434
    .local v1, "baseName":Ljava/lang/String;
    :try_start_6
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .local v0, "$this$finalizeDownload_u24lambda_u2449\\7":Lbr/com/thomas/assistente/AudioDownloadService;
    const/16 v22, 0x0

    .line 435
    .local v22, "$i$a$-runCatching-AudioDownloadService$finalizeDownload$5\\7\\434\\0":I
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    move-object/from16 v25, v2

    .local v25, "$this$finalizeDownload_u24lambda_u2449_u24lambda_u2447\\8":Landroid/content/ContentValues;
    const/16 v26, 0x0

    .line 436
    .local v26, "$i$a$-apply-AudioDownloadService$finalizeDownload$5$values$1\\8\\435\\7":I
    move-object/from16 v27, v2

    move-object/from16 v2, v25

    .end local v25    # "$this$finalizeDownload_u24lambda_u2449_u24lambda_u2447\\8":Landroid/content/ContentValues;
    .local v2, "$this$finalizeDownload_u24lambda_u2449_u24lambda_u2447\\8":Landroid/content/ContentValues;
    invoke-virtual {v2, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    .line 437
    move-object/from16 v25, v3

    .end local v3    # "cover":Ljava/io/File;
    .local v25, "cover":Ljava/io/File;
    :try_start_7
    const-string v3, "artist"

    invoke-virtual {v2, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    const-string v3, "album"
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    move-object/from16 v28, v4

    .end local v4    # "cleanTitle":Ljava/lang/String;
    .local v28, "cleanTitle":Ljava/lang/String;
    :try_start_8
    const-string v4, "Som+"

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    const-string v3, "_display_name"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    nop

    .line 435
    .end local v2    # "$this$finalizeDownload_u24lambda_u2449_u24lambda_u2447\\8":Landroid/content/ContentValues;
    .end local v26    # "$i$a$-apply-AudioDownloadService$finalizeDownload$5$values$1\\8\\435\\7":I
    move-object/from16 v2, v27

    .line 441
    .local v2, "values\\7":Landroid/content/ContentValues;
    invoke-virtual {v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    const/4 v4, 0x0

    :try_start_9
    invoke-virtual {v3, v10, v2, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 442
    invoke-direct {v0, v10}, Lbr/com/thomas/assistente/AudioDownloadService;->publishedTrack(Landroid/net/Uri;)Lbr/com/thomas/assistente/Track;

    move-result-object v3

    if-eqz v3, :cond_12

    move-object/from16 v16, v3

    .local v16, "track\\9":Lbr/com/thomas/assistente/Track;
    const/16 v26, 0x0

    .line 443
    .local v26, "$i$a$-let-AudioDownloadService$finalizeDownload$5$1\\9\\442\\7":I
    sget-object v3, Lbr/com/thomas/assistente/MusicDatabase;->Companion:Lbr/com/thomas/assistente/MusicDatabase$Companion;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    :try_start_a
    move-object v4, v0

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v3, v4}, Lbr/com/thomas/assistente/MusicDatabase$Companion;->get(Landroid/content/Context;)Lbr/com/thomas/assistente/MusicDatabase;

    move-result-object v3

    invoke-virtual {v3}, Lbr/com/thomas/assistente/MusicDatabase;->library()Lbr/com/thomas/assistente/LibraryDao;

    move-result-object v3

    .line 444
    move-object v4, v0

    .end local v0    # "$this$finalizeDownload_u24lambda_u2449\\7":Lbr/com/thomas/assistente/AudioDownloadService;
    .local v4, "$this$finalizeDownload_u24lambda_u2449\\7":Lbr/com/thomas/assistente/AudioDownloadService;
    new-instance v0, Lbr/com/thomas/assistente/TrackOverride;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    move-object/from16 v29, v1

    move-object/from16 v30, v2

    .end local v1    # "baseName":Ljava/lang/String;
    .end local v2    # "values\\7":Landroid/content/ContentValues;
    .local v29, "baseName":Ljava/lang/String;
    .local v30, "values\\7":Landroid/content/ContentValues;
    :try_start_b
    invoke-virtual/range {v16 .. v16}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    move-object/from16 v31, v4

    move-object v4, v5

    .end local v5    # "cleanArtist":Ljava/lang/String;
    .local v4, "cleanArtist":Ljava/lang/String;
    .local v31, "$this$finalizeDownload_u24lambda_u2449\\7":Lbr/com/thomas/assistente/AudioDownloadService;
    :try_start_c
    const-string v5, "Som+"
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    move-object/from16 v32, v6

    :try_start_d
    invoke-virtual/range {v16 .. v16}, Lbr/com/thomas/assistente/Track;->getCoverPath()Ljava/lang/String;

    move-result-object v6
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    move-object/from16 v17, v10

    move-object v10, v3

    move-object/from16 v3, v28

    move-object/from16 v28, v20

    move-object/from16 v20, v17

    const/16 v27, 0x0

    move-object/from16 v17, v8

    move-object/from16 v33, v32

    const/16 v32, 0x1

    move-object/from16 v8, p0

    .end local v8    # "publishSource":Ljava/lang/Object;
    .end local v10    # "audioUri":Landroid/net/Uri;
    .local v3, "cleanTitle":Ljava/lang/String;
    .local v17, "publishSource":Ljava/lang/Object;
    .local v20, "audioUri":Landroid/net/Uri;
    .local v28, "normalizedAudio":Ljava/lang/Object;
    :try_start_e
    invoke-direct/range {v0 .. v6}, Lbr/com/thomas/assistente/TrackOverride;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    move-object v5, v4

    move-object v4, v3

    .line 443
    .end local v3    # "cleanTitle":Ljava/lang/String;
    .local v4, "cleanTitle":Ljava/lang/String;
    .restart local v5    # "cleanArtist":Ljava/lang/String;
    :try_start_f
    invoke-interface {v10, v0}, Lbr/com/thomas/assistente/LibraryDao;->saveOverride(Lbr/com/thomas/assistente/TrackOverride;)V

    .line 445
    nop

    .line 442
    .end local v16    # "track\\9":Lbr/com/thomas/assistente/Track;
    .end local v26    # "$i$a$-let-AudioDownloadService$finalizeDownload$5$1\\9\\442\\7":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_f

    .line 434
    .end local v5    # "cleanArtist":Ljava/lang/String;
    .end local v22    # "$i$a$-runCatching-AudioDownloadService$finalizeDownload$5\\7\\434\\0":I
    .end local v30    # "values\\7":Landroid/content/ContentValues;
    .end local v31    # "$this$finalizeDownload_u24lambda_u2449\\7":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local v3    # "cleanTitle":Ljava/lang/String;
    .local v4, "cleanArtist":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v5, v4

    move-object v4, v3

    .end local v3    # "cleanTitle":Ljava/lang/String;
    .local v4, "cleanTitle":Ljava/lang/String;
    .restart local v5    # "cleanArtist":Ljava/lang/String;
    goto/16 :goto_11

    .end local v5    # "cleanArtist":Ljava/lang/String;
    .end local v17    # "publishSource":Ljava/lang/Object;
    .local v4, "cleanArtist":Ljava/lang/String;
    .restart local v8    # "publishSource":Ljava/lang/Object;
    .restart local v10    # "audioUri":Landroid/net/Uri;
    .local v20, "normalizedAudio":Ljava/lang/Object;
    .local v28, "cleanTitle":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v5, v4

    move-object/from16 v17, v8

    move-object/from16 v4, v28

    move-object/from16 v33, v32

    goto :goto_e

    :catchall_4
    move-exception v0

    move-object v5, v4

    move-object/from16 v33, v6

    move-object/from16 v17, v8

    move-object/from16 v4, v28

    :goto_e
    const/16 v27, 0x0

    const/16 v32, 0x1

    move-object/from16 v8, p0

    move-object/from16 v28, v20

    move-object/from16 v20, v10

    .end local v8    # "publishSource":Ljava/lang/Object;
    .end local v10    # "audioUri":Landroid/net/Uri;
    .local v4, "cleanTitle":Ljava/lang/String;
    .restart local v5    # "cleanArtist":Ljava/lang/String;
    .restart local v17    # "publishSource":Ljava/lang/Object;
    .local v20, "audioUri":Landroid/net/Uri;
    .local v28, "normalizedAudio":Ljava/lang/Object;
    goto/16 :goto_11

    .end local v4    # "cleanTitle":Ljava/lang/String;
    .end local v17    # "publishSource":Ljava/lang/Object;
    .restart local v8    # "publishSource":Ljava/lang/Object;
    .restart local v10    # "audioUri":Landroid/net/Uri;
    .local v20, "normalizedAudio":Ljava/lang/Object;
    .local v28, "cleanTitle":Ljava/lang/String;
    :catchall_5
    move-exception v0

    move-object/from16 v33, v6

    move-object/from16 v17, v8

    move-object/from16 v4, v28

    const/16 v27, 0x0

    const/16 v32, 0x1

    move-object/from16 v8, p0

    move-object/from16 v28, v20

    move-object/from16 v20, v10

    .end local v8    # "publishSource":Ljava/lang/Object;
    .end local v10    # "audioUri":Landroid/net/Uri;
    .restart local v4    # "cleanTitle":Ljava/lang/String;
    .restart local v17    # "publishSource":Ljava/lang/Object;
    .local v20, "audioUri":Landroid/net/Uri;
    .local v28, "normalizedAudio":Ljava/lang/Object;
    goto/16 :goto_11

    .line 442
    .end local v4    # "cleanTitle":Ljava/lang/String;
    .end local v17    # "publishSource":Ljava/lang/Object;
    .end local v29    # "baseName":Ljava/lang/String;
    .restart local v0    # "$this$finalizeDownload_u24lambda_u2449\\7":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local v1    # "baseName":Ljava/lang/String;
    .restart local v2    # "values\\7":Landroid/content/ContentValues;
    .restart local v8    # "publishSource":Ljava/lang/Object;
    .restart local v10    # "audioUri":Landroid/net/Uri;
    .local v20, "normalizedAudio":Ljava/lang/Object;
    .restart local v22    # "$i$a$-runCatching-AudioDownloadService$finalizeDownload$5\\7\\434\\0":I
    .local v28, "cleanTitle":Ljava/lang/String;
    :cond_12
    move-object/from16 v31, v0

    move-object/from16 v29, v1

    move-object/from16 v30, v2

    move-object/from16 v27, v4

    move-object/from16 v33, v6

    move-object/from16 v17, v8

    move-object/from16 v4, v28

    const/16 v32, 0x1

    move-object/from16 v8, p0

    move-object/from16 v28, v20

    move-object/from16 v20, v10

    .end local v0    # "$this$finalizeDownload_u24lambda_u2449\\7":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v1    # "baseName":Ljava/lang/String;
    .end local v2    # "values\\7":Landroid/content/ContentValues;
    .end local v8    # "publishSource":Ljava/lang/Object;
    .end local v10    # "audioUri":Landroid/net/Uri;
    .restart local v4    # "cleanTitle":Ljava/lang/String;
    .restart local v17    # "publishSource":Ljava/lang/Object;
    .local v20, "audioUri":Landroid/net/Uri;
    .local v28, "normalizedAudio":Ljava/lang/Object;
    .restart local v29    # "baseName":Ljava/lang/String;
    .restart local v30    # "values\\7":Landroid/content/ContentValues;
    .restart local v31    # "$this$finalizeDownload_u24lambda_u2449\\7":Lbr/com/thomas/assistente/AudioDownloadService;
    move-object/from16 v0, v27

    .line 445
    :goto_f
    nop

    .line 434
    .end local v22    # "$i$a$-runCatching-AudioDownloadService$finalizeDownload$5\\7\\434\\0":I
    .end local v30    # "values\\7":Landroid/content/ContentValues;
    .end local v31    # "$this$finalizeDownload_u24lambda_u2449\\7":Lbr/com/thomas/assistente/AudioDownloadService;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    goto :goto_12

    :catchall_6
    move-exception v0

    goto :goto_11

    .end local v4    # "cleanTitle":Ljava/lang/String;
    .end local v17    # "publishSource":Ljava/lang/Object;
    .end local v29    # "baseName":Ljava/lang/String;
    .restart local v1    # "baseName":Ljava/lang/String;
    .restart local v8    # "publishSource":Ljava/lang/Object;
    .restart local v10    # "audioUri":Landroid/net/Uri;
    .local v20, "normalizedAudio":Ljava/lang/Object;
    .local v28, "cleanTitle":Ljava/lang/String;
    :catchall_7
    move-exception v0

    move-object/from16 v29, v1

    move-object/from16 v27, v4

    move-object/from16 v33, v6

    move-object/from16 v17, v8

    move-object/from16 v4, v28

    goto :goto_10

    :catchall_8
    move-exception v0

    move-object/from16 v29, v1

    move-object/from16 v33, v6

    move-object/from16 v17, v8

    move-object/from16 v4, v28

    const/16 v27, 0x0

    :goto_10
    const/16 v32, 0x1

    move-object/from16 v8, p0

    move-object/from16 v28, v20

    move-object/from16 v20, v10

    .end local v1    # "baseName":Ljava/lang/String;
    .end local v8    # "publishSource":Ljava/lang/Object;
    .end local v10    # "audioUri":Landroid/net/Uri;
    .restart local v4    # "cleanTitle":Ljava/lang/String;
    .restart local v17    # "publishSource":Ljava/lang/Object;
    .local v20, "audioUri":Landroid/net/Uri;
    .local v28, "normalizedAudio":Ljava/lang/Object;
    .restart local v29    # "baseName":Ljava/lang/String;
    goto :goto_11

    .end local v17    # "publishSource":Ljava/lang/Object;
    .end local v28    # "normalizedAudio":Ljava/lang/Object;
    .end local v29    # "baseName":Ljava/lang/String;
    .restart local v1    # "baseName":Ljava/lang/String;
    .restart local v8    # "publishSource":Ljava/lang/Object;
    .restart local v10    # "audioUri":Landroid/net/Uri;
    .local v20, "normalizedAudio":Ljava/lang/Object;
    :catchall_9
    move-exception v0

    move-object/from16 v29, v1

    move-object/from16 v33, v6

    move-object/from16 v17, v8

    move-object/from16 v28, v20

    const/16 v27, 0x0

    const/16 v32, 0x1

    move-object/from16 v8, p0

    move-object/from16 v20, v10

    .end local v1    # "baseName":Ljava/lang/String;
    .end local v8    # "publishSource":Ljava/lang/Object;
    .end local v10    # "audioUri":Landroid/net/Uri;
    .restart local v17    # "publishSource":Ljava/lang/Object;
    .local v20, "audioUri":Landroid/net/Uri;
    .restart local v28    # "normalizedAudio":Ljava/lang/Object;
    .restart local v29    # "baseName":Ljava/lang/String;
    goto :goto_11

    .end local v17    # "publishSource":Ljava/lang/Object;
    .end local v25    # "cover":Ljava/io/File;
    .end local v28    # "normalizedAudio":Ljava/lang/Object;
    .end local v29    # "baseName":Ljava/lang/String;
    .restart local v1    # "baseName":Ljava/lang/String;
    .local v3, "cover":Ljava/io/File;
    .restart local v8    # "publishSource":Ljava/lang/Object;
    .restart local v10    # "audioUri":Landroid/net/Uri;
    .local v20, "normalizedAudio":Ljava/lang/Object;
    :catchall_a
    move-exception v0

    move-object/from16 v29, v1

    move-object/from16 v25, v3

    move-object/from16 v33, v6

    move-object/from16 v17, v8

    move-object/from16 v28, v20

    const/16 v27, 0x0

    const/16 v32, 0x1

    move-object/from16 v8, p0

    move-object/from16 v20, v10

    .end local v1    # "baseName":Ljava/lang/String;
    .end local v3    # "cover":Ljava/io/File;
    .end local v8    # "publishSource":Ljava/lang/Object;
    .end local v10    # "audioUri":Landroid/net/Uri;
    .restart local v17    # "publishSource":Ljava/lang/Object;
    .local v20, "audioUri":Landroid/net/Uri;
    .restart local v25    # "cover":Ljava/io/File;
    .restart local v28    # "normalizedAudio":Ljava/lang/Object;
    .restart local v29    # "baseName":Ljava/lang/String;
    :goto_11
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 446
    :goto_12
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 1180
    .local v0, "it\\11":Ljava/lang/Throwable;
    const/4 v1, 0x0

    .line 446
    .local v1, "$i$a$-onFailure-AudioDownloadService$finalizeDownload$6\\11\\446\\0":I
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Falha ao salvar metadados no MediaStore/override: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v2}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 448
    .end local v0    # "it\\11":Ljava/lang/Throwable;
    .end local v1    # "$i$a$-onFailure-AudioDownloadService$finalizeDownload$6\\11\\446\\0":I
    .end local v29    # "baseName":Ljava/lang/String;
    :cond_13
    :goto_13
    if-nez v24, :cond_15

    .line 449
    nop

    .line 450
    iget-object v0, v8, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegCommand:Ljava/lang/String;

    .line 451
    iget-object v1, v8, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    .line 452
    iget-object v2, v8, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegOutput:Ljava/lang/String;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v2

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v2

    move-object/from16 v34, v2

    check-cast v34, Ljava/lang/Iterable;

    .line 453
    move-object/from16 v35, v18

    check-cast v35, Ljava/lang/CharSequence;

    const/16 v41, 0x3e

    const/16 v42, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    invoke-static/range {v34 .. v42}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ": embeddedPicture nulo ap\u00f3s publicar. Comando: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u00daltimas linhas do ffmpeg:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 449
    nop

    .line 454
    .local v0, "warning":Ljava/lang/String;
    invoke-direct {v8, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 455
    new-instance v1, Landroid/content/Intent;

    const-string v2, "br.com.thomas.assistente.AUDIO_DOWNLOAD_WARNING"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 456
    iget-object v2, v8, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    invoke-virtual {v1, v13, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 457
    const-string v2, "busca"

    move-object/from16 v3, p11

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 458
    const-string v2, "Baixado sem capa embutida; veja Diagn\u00f3stico de capas."

    goto :goto_14

    .line 459
    :cond_14
    const-string v2, "Capa n\u00e3o ficou embutida; veja Diagn\u00f3stico de capas."

    .line 457
    :goto_14
    const-string v6, "message"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 455
    invoke-virtual {v8, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_15

    .line 448
    .end local v0    # "warning":Ljava/lang/String;
    :cond_15
    move-object/from16 v3, p11

    .line 461
    :goto_15
    :try_start_10
    const-string v0, "audio_downloads"

    const/4 v1, 0x0

    invoke-virtual {v8, v0, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_error"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_error_detail"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_3

    goto :goto_16

    .line 462
    :catch_3
    move-exception v0

    .local v0, "error":Ljava/lang/Exception;
    move-object v1, v0

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v1}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Falha ao limpar estado de erro: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 463
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_16
    nop

    .line 464
    :try_start_11
    sget-object v0, Lbr/com/thomas/assistente/RecentDownloadStore;->INSTANCE:Lbr/com/thomas/assistente/RecentDownloadStore;

    move-object v1, v8

    check-cast v1, Landroid/content/Context;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_7

    :try_start_12
    new-instance v8, Lbr/com/thomas/assistente/RecentDownload;

    invoke-virtual/range {v20 .. v20}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v2, "toString(...)"

    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_6

    .line 465
    nop

    .line 464
    nop

    .line 465
    nop

    .line 464
    const/16 v22, 0x300

    const/16 v23, 0x0

    const-wide/16 v18, 0x0

    move-object/from16 v2, v20

    .end local v20    # "audioUri":Landroid/net/Uri;
    .local v2, "audioUri":Landroid/net/Uri;
    const/16 v20, 0x0

    move-object/from16 v16, p2

    move-object v10, v4

    move-object v7, v12

    move-object/from16 v26, v14

    move-object v6, v15

    move-object/from16 v29, v17

    move-object/from16 v17, v21

    move/from16 v4, v32

    move-object/from16 v15, p7

    move-object/from16 v21, v3

    move-object v14, v5

    move-object/from16 v3, p0

    move-object v5, v2

    move-object v2, v13

    move-wide/from16 v12, p8

    .end local v2    # "audioUri":Landroid/net/Uri;
    .end local v4    # "cleanTitle":Ljava/lang/String;
    .end local v12    # "retriever":Landroid/media/MediaMetadataRetriever;
    .end local v15    # "actualArtist":Ljava/lang/String;
    .end local v21    # "stableVideoId":Ljava/lang/String;
    .local v5, "audioUri":Landroid/net/Uri;
    .restart local v6    # "actualArtist":Ljava/lang/String;
    .local v7, "retriever":Landroid/media/MediaMetadataRetriever;
    .local v10, "cleanTitle":Ljava/lang/String;
    .local v14, "cleanArtist":Ljava/lang/String;
    .local v17, "stableVideoId":Ljava/lang/String;
    .local v26, "actualTitle":Ljava/lang/String;
    .local v29, "publishSource":Ljava/lang/Object;
    :try_start_13
    invoke-direct/range {v8 .. v23}, Lbr/com/thomas/assistente/RecentDownload;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_5

    move-object/from16 v21, v17

    .end local v17    # "stableVideoId":Ljava/lang/String;
    .restart local v21    # "stableVideoId":Ljava/lang/String;
    :try_start_14
    invoke-virtual {v0, v1, v8}, Lbr/com/thomas/assistente/RecentDownloadStore;->add(Landroid/content/Context;Lbr/com/thomas/assistente/RecentDownload;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_4

    goto :goto_19

    .line 466
    :catch_4
    move-exception v0

    goto :goto_18

    .end local v21    # "stableVideoId":Ljava/lang/String;
    .restart local v17    # "stableVideoId":Ljava/lang/String;
    :catch_5
    move-exception v0

    move-object/from16 v21, v17

    .end local v17    # "stableVideoId":Ljava/lang/String;
    .restart local v21    # "stableVideoId":Ljava/lang/String;
    goto :goto_18

    .end local v6    # "actualArtist":Ljava/lang/String;
    .end local v7    # "retriever":Landroid/media/MediaMetadataRetriever;
    .end local v10    # "cleanTitle":Ljava/lang/String;
    .end local v26    # "actualTitle":Ljava/lang/String;
    .end local v29    # "publishSource":Ljava/lang/Object;
    .restart local v4    # "cleanTitle":Ljava/lang/String;
    .local v5, "cleanArtist":Ljava/lang/String;
    .restart local v12    # "retriever":Landroid/media/MediaMetadataRetriever;
    .local v14, "actualTitle":Ljava/lang/String;
    .restart local v15    # "actualArtist":Ljava/lang/String;
    .local v17, "publishSource":Ljava/lang/Object;
    .restart local v20    # "audioUri":Landroid/net/Uri;
    :catch_6
    move-exception v0

    move-object/from16 v3, p0

    move-object v10, v4

    goto :goto_17

    :catch_7
    move-exception v0

    move-object v10, v4

    move-object v3, v8

    :goto_17
    move-object v7, v12

    move-object v2, v13

    move-object/from16 v26, v14

    move-object v6, v15

    move-object/from16 v29, v17

    move/from16 v4, v32

    move-object v14, v5

    move-object/from16 v5, v20

    .end local v4    # "cleanTitle":Ljava/lang/String;
    .end local v12    # "retriever":Landroid/media/MediaMetadataRetriever;
    .end local v15    # "actualArtist":Ljava/lang/String;
    .end local v17    # "publishSource":Ljava/lang/Object;
    .end local v20    # "audioUri":Landroid/net/Uri;
    .restart local v0    # "error":Ljava/lang/Exception;
    .local v5, "audioUri":Landroid/net/Uri;
    .restart local v6    # "actualArtist":Ljava/lang/String;
    .restart local v7    # "retriever":Landroid/media/MediaMetadataRetriever;
    .restart local v10    # "cleanTitle":Ljava/lang/String;
    .local v14, "cleanArtist":Ljava/lang/String;
    .restart local v26    # "actualTitle":Ljava/lang/String;
    .restart local v29    # "publishSource":Ljava/lang/Object;
    :goto_18
    move-object v1, v0

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v1}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u00c1udio publicado, falha ao registrar recente: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 467
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_19
    iput-boolean v4, v3, Lbr/com/thomas/assistente/AudioDownloadService;->lastDownloadSucceeded:Z

    .line 468
    nop

    .line 469
    :try_start_15
    new-instance v0, Landroid/content/Intent;

    const-string v1, "br.com.thomas.assistente.AUDIO_DOWNLOAD_COMPLETE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$finalizeDownload_u24lambda_u2451\\12":Landroid/content/Intent;
    const/4 v4, 0x0

    .line 470
    .local v4, "$i$a$-apply-AudioDownloadService$finalizeDownload$7\\12\\469\\0":I
    iget-object v8, v3, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    invoke-virtual {v1, v2, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "uri"

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v2, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 471
    move-object/from16 v2, v33

    invoke-virtual {v1, v2, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "thumbnail"

    invoke-virtual {v1, v2, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 472
    const-string v2, "channel"

    invoke-virtual {v1, v2, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "platform"
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_a

    move-object/from16 v15, p7

    :try_start_16
    invoke-virtual {v1, v2, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 473
    const-string v2, "duration"
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_9

    move-wide/from16 v12, p8

    :try_start_17
    invoke-virtual {v1, v2, v12, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 474
    nop

    .line 469
    .end local v1    # "$this$finalizeDownload_u24lambda_u2451\\12":Landroid/content/Intent;
    .end local v4    # "$i$a$-apply-AudioDownloadService$finalizeDownload$7\\12\\469\\0":I
    invoke-virtual {v3, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_8

    goto :goto_1c

    .line 475
    :catch_8
    move-exception v0

    goto :goto_1b

    :catch_9
    move-exception v0

    goto :goto_1a

    :catch_a
    move-exception v0

    move-object/from16 v15, p7

    :goto_1a
    move-wide/from16 v12, p8

    .restart local v0    # "error":Ljava/lang/Exception;
    :goto_1b
    move-object v1, v0

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v1}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u00c1udio publicado, falha ao notificar conclus\u00e3o: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 476
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_1c
    iput-object v10, v3, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedTitle:Ljava/lang/String;

    .line 477
    iput-object v14, v3, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedArtist:Ljava/lang/String;

    .line 478
    if-eqz v25, :cond_16

    move-object/from16 v0, v25

    .local v0, "it\\13":Ljava/io/File;
    const/4 v1, 0x0

    .line 479
    .local v1, "$i$a$-let-AudioDownloadService$finalizeDownload$8\\13\\478\\0":I
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 478
    .end local v0    # "it\\13":Ljava/io/File;
    .end local v1    # "$i$a$-let-AudioDownloadService$finalizeDownload$8\\13\\478\\0":I
    goto :goto_1d

    :cond_16
    move-object/from16 v0, v27

    :goto_1d
    iput-object v0, v3, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedCover:Landroid/graphics/Bitmap;

    .line 481
    return-void

    .line 429
    .end local v7    # "retriever":Landroid/media/MediaMetadataRetriever;
    .end local v14    # "cleanArtist":Ljava/lang/String;
    .end local v24    # "embedded":Z
    .end local v25    # "cover":Ljava/io/File;
    .end local v26    # "actualTitle":Ljava/lang/String;
    .end local v28    # "normalizedAudio":Ljava/lang/Object;
    .end local v29    # "publishSource":Ljava/lang/Object;
    .local v2, "actualTitle":Ljava/lang/String;
    .restart local v3    # "cover":Ljava/io/File;
    .local v4, "cleanTitle":Ljava/lang/String;
    .local v5, "cleanArtist":Ljava/lang/String;
    .restart local v8    # "publishSource":Ljava/lang/Object;
    .local v10, "audioUri":Landroid/net/Uri;
    .restart local v12    # "retriever":Landroid/media/MediaMetadataRetriever;
    .local v20, "normalizedAudio":Ljava/lang/Object;
    :catchall_b
    move-exception v0

    move-object/from16 v15, p7

    move-object/from16 v25, v3

    move-object v14, v5

    move-object/from16 v29, v8

    move-object v5, v10

    move-object v7, v12

    move-object/from16 v28, v20

    move-wide/from16 v12, p8

    move-object v3, v1

    move-object v10, v4

    .end local v3    # "cover":Ljava/io/File;
    .end local v4    # "cleanTitle":Ljava/lang/String;
    .end local v8    # "publishSource":Ljava/lang/Object;
    .end local v12    # "retriever":Landroid/media/MediaMetadataRetriever;
    .end local v20    # "normalizedAudio":Ljava/lang/Object;
    .local v5, "audioUri":Landroid/net/Uri;
    .restart local v7    # "retriever":Landroid/media/MediaMetadataRetriever;
    .local v10, "cleanTitle":Ljava/lang/String;
    .restart local v14    # "cleanArtist":Ljava/lang/String;
    .restart local v25    # "cover":Ljava/io/File;
    .restart local v28    # "normalizedAudio":Ljava/lang/Object;
    .restart local v29    # "publishSource":Ljava/lang/Object;
    :goto_1e
    invoke-virtual {v7}, Landroid/media/MediaMetadataRetriever;->release()V

    throw v0
.end method

.method private static final finalizeDownload$lambda$45(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/io/File;Ljava/lang/String;Landroid/net/Uri;)Lkotlin/Unit;
    .locals 4
    .param p0, "this$0"    # Lbr/com/thomas/assistente/AudioDownloadService;
    .param p1, "$cover"    # Ljava/io/File;
    .param p2, "$thumbnailUrl"    # Ljava/lang/String;
    .param p3, "uri"    # Landroid/net/Uri;

    const-string v0, "uri"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 413
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, p3, v0, p1, p2}, Lbr/com/thomas/assistente/AudioDownloadService;->saveDownloadCover(Landroid/net/Uri;Ljava/lang/Long;Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 414
    :catch_0
    move-exception v0

    .local v0, "error":Ljava/lang/Exception;
    move-object v1, v0

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v1}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Falha ao salvar capa travada: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 415
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private final friendlyError(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 6
    .param p1, "error"    # Ljava/lang/Throwable;

    .line 1097
    invoke-static {p1}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "ROOT"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1098
    .local v0, "text":Ljava/lang/String;
    move-object v1, v0
    check-cast v1, Ljava/lang/CharSequence;
    const-string v2, "page needs to be reloaded"
    check-cast v2, Ljava/lang/CharSequence;
    const/4 v3, 0x0
    const/4 v4, 0x2
    const/4 v5, 0x0
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :classify_error
    const-string v1, "O YouTube recusou o download. Toque em Configurações > Atualizar funções e tente de novo."
    return-object v1

    :classify_error
    nop

    move-object v1, v0
    check-cast v1, Ljava/lang/CharSequence;
    const-string v2, "requested format is not available"
    check-cast v2, Ljava/lang/CharSequence;
    const/4 v3, 0x0
    const/4 v4, 0x2
    const/4 v5, 0x0
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-nez v1, :cond_5

    move-object v1, v0
    check-cast v1, Ljava/lang/CharSequence;
    const-string v2, "format is not available"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :continue_error_classification
    goto :cond_5

    :continue_error_classification

    .line 1099
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "sign in to confirm"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "not a bot"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "http 403"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "http 429"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "forbidden"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_5

    .line 1100
    :cond_0
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "private"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "age"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "region"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "login"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "unavailable"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "not available"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_4

    .line 1101
    :cond_1
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "no space"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "enospc"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "permission"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "music/som+"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_3

    .line 1102
    :cond_2
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "timeout"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "timed out"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    .line 1103
    :cond_3
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "network"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "internet"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "resolve"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "connection"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "unknownhost"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    .line 1104
    :cond_4
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "extractor"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "unsupported url"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    .line 1105
    :cond_5
    const-string v1, "N\u00e3o foi poss\u00edvel baixar este \u00e1udio."

    goto :goto_6

    .line 1104
    :cond_6
    :goto_0
    const-string v1, "O yt-dlp pode estar desatualizado; tente novamente."

    goto :goto_6

    .line 1103
    :cond_7
    :goto_1
    const-string v1, "Sem internet ou conex\u00e3o interrompida."

    goto :goto_6

    .line 1102
    :cond_8
    :goto_2
    const-string v1, "O download excedeu o tempo limite."

    goto :goto_6

    .line 1101
    :cond_9
    :goto_3
    const-string v1, "Sem espa\u00e7o ou permiss\u00e3o para gravar em Music/Som+."

    goto :goto_6

    .line 1100
    :cond_a
    :goto_4
    const-string v1, "V\u00eddeo indispon\u00edvel, privado ou com restri\u00e7\u00e3o de idade/regi\u00e3o."

    goto :goto_6

    .line 1099
    :cond_b
    :goto_5
    const-string v1, "O YouTube bloqueou temporariamente; tente em alguns minutos."

    .line 1098
    :goto_6
    return-object v1
.end method

.method private final hasVideoStream(Ljava/io/File;)Z
    .locals 7
    .param p1, "file"    # Ljava/io/File;

    .line 861
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lbr/com/thomas/assistente/AudioDownloadService;

    .local v1, "$this$hasVideoStream_u24lambda_u2497\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v2, 0x0

    .line 862
    .local v2, "$i$a$-runCatching-AudioDownloadService$hasVideoStream$1\\1\\861\\0":I
    const-string v3, "-hide_banner"

    const-string v4, "-i"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->runFfmpeg([Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v3

    .line 863
    .local v3, "result\\1":Lkotlin/Pair;
    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    const-string v5, "Video:"

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    const-string v5, "attached pic"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    move v6, v0

    .end local v1    # "$this$hasVideoStream_u24lambda_u2497\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v2    # "$i$a$-runCatching-AudioDownloadService$hasVideoStream$1\\1\\861\\0":I
    .end local v3    # "result\\1":Lkotlin/Pair;
    :goto_0
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 861
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 864
    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v1, v0

    :cond_1
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private final jpegThumbnail(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 15
    .param p1, "source"    # Ljava/io/File;
    .param p2, "dir"    # Ljava/io/File;

    .line 745
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    move-object v2, v0

    .line 746
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v3, 0x44160000    # 600.0f

    div-float/2addr v3, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 747
    .local v3, "scale":F
    nop

    .line 748
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    float-to-int v0, v0

    const/4 v4, 0x1

    invoke-static {v0, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 749
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v3

    float-to-int v5, v5

    invoke-static {v5, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    .line 747
    invoke-static {v2, v0, v5, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v5, "createScaledBitmap(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v0

    .line 750
    .local v5, "resized":Landroid/graphics/Bitmap;
    new-instance v0, Ljava/io/File;

    const-string v6, "cover-600.jpg"

    move-object/from16 v7, p2

    invoke-direct {v0, v7, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v6, v0

    .local v6, "output":Ljava/io/File;
    new-instance v0, Ljava/io/FileOutputStream;

    .line 751
    invoke-direct {v0, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v8

    check-cast v0, Ljava/io/FileOutputStream;

    .local v0, "it\\1":Ljava/io/FileOutputStream;
    const/4 v9, 0x0

    .line 752
    .local v9, "$i$a$-use-AudioDownloadService$jpegThumbnail$ok$1\\1\\751\\0":I
    sget-object v10, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    move-object v11, v0

    check-cast v11, Ljava/io/OutputStream;

    const/16 v12, 0x5a

    invoke-virtual {v5, v10, v12, v11}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 751
    .end local v0    # "it\\1":Ljava/io/FileOutputStream;
    .end local v9    # "$i$a$-use-AudioDownloadService$jpegThumbnail$ok$1\\1\\751\\0":I
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 754
    .local v10, "ok":Z
    move-object v0, v6

    .line 1180
    .local v0, "it\\2":Ljava/io/File;
    const/4 v8, 0x0

    .line 754
    .local v8, "$i$a$-takeIf-AudioDownloadService$jpegThumbnail$1\\2\\754\\0":I
    if-eqz v10, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v11

    const-wide/16 v13, 0x0

    cmp-long v9, v11, v13

    if-lez v9, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .end local v0    # "it\\2":Ljava/io/File;
    .end local v8    # "$i$a$-takeIf-AudioDownloadService$jpegThumbnail$1\\2\\754\\0":I
    :goto_0
    if-eqz v4, :cond_2

    move-object v1, v6

    :cond_2
    return-object v1

    .line 751
    .end local v10    # "ok":Z
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v3    # "scale":F
    .end local v5    # "resized":Landroid/graphics/Bitmap;
    .end local v6    # "output":Ljava/io/File;
    .end local p1    # "source":Ljava/io/File;
    .end local p2    # "dir":Ljava/io/File;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v2    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v3    # "scale":F
    .restart local v5    # "resized":Landroid/graphics/Bitmap;
    .restart local v6    # "output":Ljava/io/File;
    .restart local p1    # "source":Ljava/io/File;
    .restart local p2    # "dir":Ljava/io/File;
    :catchall_1
    move-exception v0

    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private final obtainBestThumbnail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .locals 28
    .param p1, "thumbnailUrl"    # Ljava/lang/String;
    .param p2, "sourceUrl"    # Ljava/lang/String;
    .param p3, "videoId"    # Ljava/lang/String;
    .param p4, "tempDir"    # Ljava/io/File;

    .line 682
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v4, v0

    check-cast v4, Ljava/util/List;

    .line 683
    .local v4, "candidates":Ljava/util/List;
    const/4 v5, 0x0

    if-eqz p1, :cond_1

    move-object/from16 v0, p1

    .line 1180
    .local v0, "it\\1":Ljava/lang/String;
    const/4 v6, 0x0

    .line 683
    .local v6, "$i$a$-takeIf-AudioDownloadService$obtainBestThumbnail$1\\1\\683\\0":I
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    .end local v0    # "it\\1":Ljava/lang/String;
    .end local v6    # "$i$a$-takeIf-AudioDownloadService$obtainBestThumbnail$1\\1\\683\\0":I
    if-nez v7, :cond_0

    move-object/from16 v0, p1

    goto :goto_0

    :cond_0
    move-object v0, v5

    :goto_0
    if-eqz v0, :cond_1

    .line 1180
    .local v0, "it\\2":Ljava/lang/String;
    const/4 v6, 0x0

    .line 683
    .local v6, "$i$a$-let-AudioDownloadService$obtainBestThumbnail$2\\2\\683\\0":I
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 687
    .end local v0    # "it\\2":Ljava/lang/String;
    .end local v6    # "$i$a$-let-AudioDownloadService$obtainBestThumbnail$2\\2\\683\\0":I
    :cond_1
    nop

    .line 684
    const/4 v6, 0x2

    const/4 v7, 0x0

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .local v0, "$this$obtainBestThumbnail_u24lambda_u2473\\3":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v8, 0x0

    .line 686
    .local v8, "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$3\\3\\684\\0":I
    nop

    .line 685
    sget-object v9, Lbr/com/thomas/assistente/NewPipeClient;->INSTANCE:Lbr/com/thomas/assistente/NewPipeClient;

    invoke-static {v9, v2, v7, v6, v5}, Lbr/com/thomas/assistente/NewPipeClient;->getInfo$default(Lbr/com/thomas/assistente/NewPipeClient;Ljava/lang/String;ZILjava/lang/Object;)Lorg/schabi/newpipe/extractor/stream/StreamInfo;

    move-result-object v9

    invoke-virtual {v9}, Lorg/schabi/newpipe/extractor/stream/StreamInfo;->getThumbnails()Ljava/util/List;

    move-result-object v9

    const-string v10, "getThumbnails(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Ljava/lang/Iterable;

    .line 686
    nop

    .local v9, "$this$maxByOrNull\\4":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1267
    .local v10, "$i$f$maxByOrNull\\4\\686":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .line 1268
    .local v11, "iterator\\4":Ljava/util/Iterator;
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_2

    move-object v12, v5

    goto :goto_2

    .line 1269
    :cond_2
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 1270
    .local v12, "maxElem\\4":Ljava/lang/Object;
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_3

    goto :goto_2

    .line 1271
    :cond_3
    move-object v13, v12

    check-cast v13, Lorg/schabi/newpipe/extractor/Image;

    .local v13, "it\\5":Lorg/schabi/newpipe/extractor/Image;
    const/4 v14, 0x0

    .line 686
    .local v14, "$i$a$-maxByOrNull-AudioDownloadService$obtainBestThumbnail$3$1\\5\\1271\\3":I
    invoke-virtual {v13}, Lorg/schabi/newpipe/extractor/Image;->getWidth()I

    move-result v15

    invoke-virtual {v13}, Lorg/schabi/newpipe/extractor/Image;->getHeight()I

    move-result v5

    invoke-static {v15, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    .line 1271
    .end local v13    # "it\\5":Lorg/schabi/newpipe/extractor/Image;
    .end local v14    # "$i$a$-maxByOrNull-AudioDownloadService$obtainBestThumbnail$3$1\\5\\1271\\3":I
    nop

    .line 1273
    .local v5, "maxValue\\4":I
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 1274
    .local v13, "e\\4":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lorg/schabi/newpipe/extractor/Image;

    .local v14, "it\\6":Lorg/schabi/newpipe/extractor/Image;
    const/4 v15, 0x0

    .line 686
    .local v15, "$i$a$-maxByOrNull-AudioDownloadService$obtainBestThumbnail$3$1\\6\\1274\\3":I
    invoke-virtual {v14}, Lorg/schabi/newpipe/extractor/Image;->getWidth()I

    move-result v6

    invoke-virtual {v14}, Lorg/schabi/newpipe/extractor/Image;->getHeight()I

    move-result v7

    invoke-static {v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    .line 1274
    .end local v14    # "it\\6":Lorg/schabi/newpipe/extractor/Image;
    .end local v15    # "$i$a$-maxByOrNull-AudioDownloadService$obtainBestThumbnail$3$1\\6\\1274\\3":I
    nop

    .line 1275
    .local v6, "v\\4":I
    if-ge v5, v6, :cond_4

    .line 1276
    move-object v7, v13

    .line 1277
    .end local v12    # "maxElem\\4":Ljava/lang/Object;
    .local v7, "maxElem\\4":Ljava/lang/Object;
    move v5, v6

    move-object v12, v7

    .line 1279
    .end local v6    # "v\\4":I
    .end local v7    # "maxElem\\4":Ljava/lang/Object;
    .end local v13    # "e\\4":Ljava/lang/Object;
    .restart local v12    # "maxElem\\4":Ljava/lang/Object;
    :cond_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_6

    .line 1280
    nop

    .line 686
    .end local v5    # "maxValue\\4":I
    .end local v9    # "$this$maxByOrNull\\4":Ljava/lang/Iterable;
    .end local v10    # "$i$f$maxByOrNull\\4\\686":I
    .end local v11    # "iterator\\4":Ljava/util/Iterator;
    .end local v12    # "maxElem\\4":Ljava/lang/Object;
    :goto_2
    check-cast v12, Lorg/schabi/newpipe/extractor/Image;

    if-eqz v12, :cond_5

    .line 685
    nop

    .line 686
    invoke-virtual {v12}, Lorg/schabi/newpipe/extractor/Image;->getUrl()Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    :cond_5
    const/4 v5, 0x0

    .line 684
    .end local v0    # "$this$obtainBestThumbnail_u24lambda_u2473\\3":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v8    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$3\\3\\684\\0":I
    :goto_3
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    .line 1279
    .restart local v0    # "$this$obtainBestThumbnail_u24lambda_u2473\\3":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local v5    # "maxValue\\4":I
    .restart local v8    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$3\\3\\684\\0":I
    .restart local v9    # "$this$maxByOrNull\\4":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$maxByOrNull\\4\\686":I
    .restart local v11    # "iterator\\4":Ljava/util/Iterator;
    .restart local v12    # "maxElem\\4":Ljava/lang/Object;
    :cond_6
    const/4 v6, 0x2

    const/4 v7, 0x0

    goto :goto_1

    .line 684
    .end local v0    # "$this$obtainBestThumbnail_u24lambda_u2473\\3":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v5    # "maxValue\\4":I
    .end local v8    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$3\\3\\684\\0":I
    .end local v9    # "$this$maxByOrNull\\4":Ljava/lang/Iterable;
    .end local v10    # "$i$f$maxByOrNull\\4\\686":I
    .end local v11    # "iterator\\4":Ljava/util/Iterator;
    .end local v12    # "maxElem\\4":Ljava/lang/Object;
    :catchall_0
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 687
    :goto_4
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    const/4 v0, 0x0

    :cond_7
    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 684
    nop

    .line 687
    nop

    .line 1180
    .local v0, "it\\7":Ljava/lang/String;
    const/4 v5, 0x0

    .line 687
    .local v5, "$i$a$-let-AudioDownloadService$obtainBestThumbnail$4\\7\\687\\0":I
    invoke-interface {v4, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 688
    .end local v0    # "it\\7":Ljava/lang/String;
    .end local v5    # "$i$a$-let-AudioDownloadService$obtainBestThumbnail$4\\7\\687\\0":I
    :cond_8
    if-eqz p3, :cond_a

    move-object/from16 v0, p3

    .line 1180
    .local v0, "it\\8":Ljava/lang/String;
    const/4 v5, 0x0

    .line 688
    .local v5, "$i$a$-takeIf-AudioDownloadService$obtainBestThumbnail$5\\8\\688\\0":I
    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    .end local v0    # "it\\8":Ljava/lang/String;
    .end local v5    # "$i$a$-takeIf-AudioDownloadService$obtainBestThumbnail$5\\8\\688\\0":I
    if-nez v6, :cond_9

    move-object/from16 v0, p3

    goto :goto_5

    :cond_9
    const/4 v0, 0x0

    :goto_5
    if-eqz v0, :cond_a

    .local v0, "it\\9":Ljava/lang/String;
    const/4 v5, 0x0

    .line 689
    .local v5, "$i$a$-let-AudioDownloadService$obtainBestThumbnail$6\\9\\688\\0":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "https://i.ytimg.com/vi/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/maxresdefault.jpg"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 690
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/hqdefault.jpg"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 688
    .end local v0    # "it\\9":Ljava/lang/String;
    .end local v5    # "$i$a$-let-AudioDownloadService$obtainBestThumbnail$6\\9\\688\\0":I
    :cond_a
    nop

    .line 692
    move-object v0, v4

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1281
    .local v6, "$i$f$forEachIndexed\\10\\692":I
    const/4 v0, 0x0

    .line 1282
    .local v0, "index\\10":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "item\\10":Ljava/lang/Object;
    add-int/lit8 v9, v0, 0x1

    .end local v0    # "index\\10":I
    .local v9, "index\\10":I
    if-gez v0, :cond_b

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_b
    move-object v10, v8

    check-cast v10, Ljava/lang/String;

    .local v0, "index\\11":I
    .local v10, "candidate\\11":Ljava/lang/String;
    move v11, v0

    .end local v0    # "index\\11":I
    .local v11, "index\\11":I
    const/4 v12, 0x0

    .line 693
    .local v12, "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    new-instance v0, Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "cover-source-"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v0, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v13, v0

    .line 694
    .local v13, "raw\\11":Ljava/io/File;
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    move-object v14, v0

    .local v14, "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v15, 0x0

    .line 695
    .local v15, "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    move-object/from16 v19, v4

    .end local v4    # "candidates":Ljava/util/List;
    .local v19, "candidates":Ljava/util/List;
    :try_start_2
    const-string v4, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v4, v0

    .line 696
    .local v4, "connection\\12":Ljava/net/HttpURLConnection;
    const/16 v0, 0x2710

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 697
    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 698
    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 699
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    move-object/from16 v20, v4

    .end local v4    # "connection\\12":Ljava/net/HttpURLConnection;
    .local v20, "connection\\12":Ljava/net/HttpURLConnection;
    const/16 v4, 0xc8

    if-gt v4, v0, :cond_c

    const/16 v4, 0x12c

    if-ge v0, v4, :cond_c

    const/4 v0, 0x1

    goto :goto_7

    :cond_c
    const/4 v0, 0x0

    :goto_7
    if-nez v0, :cond_d

    move-object/from16 v23, v5

    move/from16 v26, v6

    move-object/from16 v17, v7

    move-object/from16 v21, v8

    move/from16 v27, v9

    const/4 v0, 0x0

    const/4 v7, 0x2

    goto :goto_8

    .line 700
    :cond_d
    invoke-virtual/range {v20 .. v20}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    :try_start_3
    move-object v0, v4

    check-cast v0, Ljava/io/InputStream;

    move-object/from16 v21, v0

    .line 1180
    .local v21, "input\\13":Ljava/io/InputStream;
    const/16 v22, 0x0

    .local v22, "$i$a$-use-AudioDownloadService$obtainBestThumbnail$7$downloaded$1$1\\13\\700\\12":I
    new-instance v0, Ljava/io/FileOutputStream;

    .line 700
    invoke-direct {v0, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    move-object/from16 v23, v5

    .end local v5    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .local v23, "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    :try_start_4
    move-object v5, v0

    check-cast v5, Ljava/io/Closeable;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    :try_start_5
    move-object v0, v5

    check-cast v0, Ljava/io/FileOutputStream;

    .line 1180
    .local v0, "it\\14":Ljava/io/FileOutputStream;
    const/16 v24, 0x0

    .line 700
    .local v24, "$i$a$-use-AudioDownloadService$obtainBestThumbnail$7$downloaded$1$1$1\\14\\700\\13":I
    invoke-static/range {v21 .. v21}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v25, v0

    .end local v0    # "it\\14":Ljava/io/FileOutputStream;
    .local v25, "it\\14":Ljava/io/FileOutputStream;
    move-object/from16 v0, v25

    check-cast v0, Ljava/io/OutputStream;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    move/from16 v26, v6

    move-object/from16 v17, v7

    move/from16 v27, v9

    move-object/from16 v6, v21

    const/4 v7, 0x2

    const/4 v9, 0x0

    move-object/from16 v21, v8

    const/4 v8, 0x0

    .end local v8    # "item\\10":Ljava/lang/Object;
    .end local v9    # "index\\10":I
    .local v6, "input\\13":Ljava/io/InputStream;
    .local v21, "item\\10":Ljava/lang/Object;
    .local v26, "$i$f$forEachIndexed\\10\\692":I
    .local v27, "index\\10":I
    :try_start_6
    invoke-static {v6, v0, v8, v7, v9}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v24    # "$i$a$-use-AudioDownloadService$obtainBestThumbnail$7$downloaded$1$1$1\\14\\700\\13":I
    .end local v25    # "it\\14":Ljava/io/FileOutputStream;
    :try_start_7
    invoke-static {v5, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .end local v6    # "input\\13":Ljava/io/InputStream;
    .end local v22    # "$i$a$-use-AudioDownloadService$obtainBestThumbnail$7$downloaded$1$1\\13\\700\\12":I
    :try_start_8
    invoke-static {v4, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 701
    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-lez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_8

    :cond_e
    const/4 v0, 0x0

    .end local v14    # "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v15    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    .end local v20    # "connection\\12":Ljava/net/HttpURLConnection;
    :goto_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 694
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto/16 :goto_c

    :catchall_1
    move-exception v0

    goto/16 :goto_b

    .line 700
    .restart local v6    # "input\\13":Ljava/io/InputStream;
    .restart local v14    # "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local v15    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    .restart local v20    # "connection\\12":Ljava/net/HttpURLConnection;
    .restart local v22    # "$i$a$-use-AudioDownloadService$obtainBestThumbnail$7$downloaded$1$1\\13\\700\\12":I
    :catchall_2
    move-exception v0

    move-object v8, v0

    goto :goto_9

    .end local v26    # "$i$f$forEachIndexed\\10\\692":I
    .end local v27    # "index\\10":I
    .local v6, "$i$f$forEachIndexed\\10\\692":I
    .restart local v8    # "item\\10":Ljava/lang/Object;
    .restart local v9    # "index\\10":I
    .local v21, "input\\13":Ljava/io/InputStream;
    :catchall_3
    move-exception v0

    move/from16 v26, v6

    move-object/from16 v17, v7

    move/from16 v27, v9

    move-object/from16 v6, v21

    const/4 v7, 0x2

    move-object/from16 v21, v8

    move-object v8, v0

    .end local v6    # "$i$f$forEachIndexed\\10\\692":I
    .end local v8    # "item\\10":Ljava/lang/Object;
    .end local v9    # "index\\10":I
    .end local v10    # "candidate\\11":Ljava/lang/String;
    .end local v11    # "index\\11":I
    .end local v12    # "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    .end local v13    # "raw\\11":Ljava/io/File;
    .end local v14    # "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v15    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    .end local v19    # "candidates":Ljava/util/List;
    .end local v20    # "connection\\12":Ljava/net/HttpURLConnection;
    .end local v21    # "input\\13":Ljava/io/InputStream;
    .end local v22    # "$i$a$-use-AudioDownloadService$obtainBestThumbnail$7$downloaded$1$1\\13\\700\\12":I
    .end local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local p1    # "thumbnailUrl":Ljava/lang/String;
    .end local p2    # "sourceUrl":Ljava/lang/String;
    .end local p3    # "videoId":Ljava/lang/String;
    .end local p4    # "tempDir":Ljava/io/File;
    :goto_9
    :try_start_9
    throw v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .local v6, "input\\13":Ljava/io/InputStream;
    .restart local v10    # "candidate\\11":Ljava/lang/String;
    .restart local v11    # "index\\11":I
    .restart local v12    # "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    .restart local v13    # "raw\\11":Ljava/io/File;
    .restart local v14    # "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local v15    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    .restart local v19    # "candidates":Ljava/util/List;
    .restart local v20    # "connection\\12":Ljava/net/HttpURLConnection;
    .local v21, "item\\10":Ljava/lang/Object;
    .restart local v22    # "$i$a$-use-AudioDownloadService$obtainBestThumbnail$7$downloaded$1$1\\13\\700\\12":I
    .restart local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .restart local v26    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v27    # "index\\10":I
    .restart local p1    # "thumbnailUrl":Ljava/lang/String;
    .restart local p2    # "sourceUrl":Ljava/lang/String;
    .restart local p3    # "videoId":Ljava/lang/String;
    .restart local p4    # "tempDir":Ljava/io/File;
    :catchall_4
    move-exception v0

    :try_start_a
    invoke-static {v5, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v10    # "candidate\\11":Ljava/lang/String;
    .end local v11    # "index\\11":I
    .end local v12    # "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    .end local v13    # "raw\\11":Ljava/io/File;
    .end local v14    # "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v15    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    .end local v19    # "candidates":Ljava/util/List;
    .end local v20    # "connection\\12":Ljava/net/HttpURLConnection;
    .end local v21    # "item\\10":Ljava/lang/Object;
    .end local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local v26    # "$i$f$forEachIndexed\\10\\692":I
    .end local v27    # "index\\10":I
    .end local p1    # "thumbnailUrl":Ljava/lang/String;
    .end local p2    # "sourceUrl":Ljava/lang/String;
    .end local p3    # "videoId":Ljava/lang/String;
    .end local p4    # "tempDir":Ljava/io/File;
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .end local v6    # "input\\13":Ljava/io/InputStream;
    .end local v22    # "$i$a$-use-AudioDownloadService$obtainBestThumbnail$7$downloaded$1$1\\13\\700\\12":I
    .restart local v10    # "candidate\\11":Ljava/lang/String;
    .restart local v11    # "index\\11":I
    .restart local v12    # "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    .restart local v13    # "raw\\11":Ljava/io/File;
    .restart local v14    # "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local v15    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    .restart local v19    # "candidates":Ljava/util/List;
    .restart local v20    # "connection\\12":Ljava/net/HttpURLConnection;
    .restart local v21    # "item\\10":Ljava/lang/Object;
    .restart local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .restart local v26    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v27    # "index\\10":I
    .restart local p1    # "thumbnailUrl":Ljava/lang/String;
    .restart local p2    # "sourceUrl":Ljava/lang/String;
    .restart local p3    # "videoId":Ljava/lang/String;
    .restart local p4    # "tempDir":Ljava/io/File;
    :catchall_5
    move-exception v0

    move-object v5, v0

    goto :goto_a

    .end local v21    # "item\\10":Ljava/lang/Object;
    .end local v26    # "$i$f$forEachIndexed\\10\\692":I
    .end local v27    # "index\\10":I
    .local v6, "$i$f$forEachIndexed\\10\\692":I
    .restart local v8    # "item\\10":Ljava/lang/Object;
    .restart local v9    # "index\\10":I
    :catchall_6
    move-exception v0

    move/from16 v26, v6

    move-object/from16 v17, v7

    move-object/from16 v21, v8

    move/from16 v27, v9

    const/4 v7, 0x2

    move-object v5, v0

    .end local v6    # "$i$f$forEachIndexed\\10\\692":I
    .end local v8    # "item\\10":Ljava/lang/Object;
    .end local v9    # "index\\10":I
    .restart local v21    # "item\\10":Ljava/lang/Object;
    .restart local v26    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v27    # "index\\10":I
    goto :goto_a

    .end local v21    # "item\\10":Ljava/lang/Object;
    .end local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local v26    # "$i$f$forEachIndexed\\10\\692":I
    .end local v27    # "index\\10":I
    .restart local v5    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v8    # "item\\10":Ljava/lang/Object;
    .restart local v9    # "index\\10":I
    :catchall_7
    move-exception v0

    move-object/from16 v23, v5

    move/from16 v26, v6

    move-object/from16 v17, v7

    move-object/from16 v21, v8

    move/from16 v27, v9

    const/4 v7, 0x2

    move-object v5, v0

    .end local v5    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEachIndexed\\10\\692":I
    .end local v8    # "item\\10":Ljava/lang/Object;
    .end local v9    # "index\\10":I
    .end local v10    # "candidate\\11":Ljava/lang/String;
    .end local v11    # "index\\11":I
    .end local v12    # "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    .end local v13    # "raw\\11":Ljava/io/File;
    .end local v14    # "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v15    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    .end local v19    # "candidates":Ljava/util/List;
    .end local v20    # "connection\\12":Ljava/net/HttpURLConnection;
    .end local p1    # "thumbnailUrl":Ljava/lang/String;
    .end local p2    # "sourceUrl":Ljava/lang/String;
    .end local p3    # "videoId":Ljava/lang/String;
    .end local p4    # "tempDir":Ljava/io/File;
    :goto_a
    :try_start_b
    throw v5
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    .restart local v10    # "candidate\\11":Ljava/lang/String;
    .restart local v11    # "index\\11":I
    .restart local v12    # "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    .restart local v13    # "raw\\11":Ljava/io/File;
    .restart local v14    # "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local v15    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    .restart local v19    # "candidates":Ljava/util/List;
    .restart local v20    # "connection\\12":Ljava/net/HttpURLConnection;
    .restart local v21    # "item\\10":Ljava/lang/Object;
    .restart local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .restart local v26    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v27    # "index\\10":I
    .restart local p1    # "thumbnailUrl":Ljava/lang/String;
    .restart local p2    # "sourceUrl":Ljava/lang/String;
    .restart local p3    # "videoId":Ljava/lang/String;
    .restart local p4    # "tempDir":Ljava/io/File;
    :catchall_8
    move-exception v0

    :try_start_c
    invoke-static {v4, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v10    # "candidate\\11":Ljava/lang/String;
    .end local v11    # "index\\11":I
    .end local v12    # "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    .end local v13    # "raw\\11":Ljava/io/File;
    .end local v19    # "candidates":Ljava/util/List;
    .end local v21    # "item\\10":Ljava/lang/Object;
    .end local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local v26    # "$i$f$forEachIndexed\\10\\692":I
    .end local v27    # "index\\10":I
    .end local p1    # "thumbnailUrl":Ljava/lang/String;
    .end local p2    # "sourceUrl":Ljava/lang/String;
    .end local p3    # "videoId":Ljava/lang/String;
    .end local p4    # "tempDir":Ljava/io/File;
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 694
    .end local v14    # "$this$obtainBestThumbnail_u24lambda_u2480_u24lambda_u2479\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v15    # "$i$a$-runCatching-AudioDownloadService$obtainBestThumbnail$7$downloaded$1\\12\\694\\11":I
    .end local v20    # "connection\\12":Ljava/net/HttpURLConnection;
    .restart local v5    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v8    # "item\\10":Ljava/lang/Object;
    .restart local v9    # "index\\10":I
    .restart local v10    # "candidate\\11":Ljava/lang/String;
    .restart local v11    # "index\\11":I
    .restart local v12    # "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    .restart local v13    # "raw\\11":Ljava/io/File;
    .restart local v19    # "candidates":Ljava/util/List;
    .restart local p1    # "thumbnailUrl":Ljava/lang/String;
    .restart local p2    # "sourceUrl":Ljava/lang/String;
    .restart local p3    # "videoId":Ljava/lang/String;
    .restart local p4    # "tempDir":Ljava/io/File;
    :catchall_9
    move-exception v0

    move-object/from16 v23, v5

    move/from16 v26, v6

    move-object/from16 v17, v7

    move-object/from16 v21, v8

    move/from16 v27, v9

    const/4 v7, 0x2

    .end local v5    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEachIndexed\\10\\692":I
    .end local v8    # "item\\10":Ljava/lang/Object;
    .end local v9    # "index\\10":I
    .restart local v21    # "item\\10":Ljava/lang/Object;
    .restart local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .restart local v26    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v27    # "index\\10":I
    goto :goto_b

    .end local v19    # "candidates":Ljava/util/List;
    .end local v21    # "item\\10":Ljava/lang/Object;
    .end local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local v26    # "$i$f$forEachIndexed\\10\\692":I
    .end local v27    # "index\\10":I
    .local v4, "candidates":Ljava/util/List;
    .restart local v5    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v8    # "item\\10":Ljava/lang/Object;
    .restart local v9    # "index\\10":I
    :catchall_a
    move-exception v0

    move-object/from16 v19, v4

    move-object/from16 v23, v5

    move/from16 v26, v6

    move-object/from16 v17, v7

    move-object/from16 v21, v8

    move/from16 v27, v9

    const/4 v7, 0x2

    .end local v4    # "candidates":Ljava/util/List;
    .end local v5    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEachIndexed\\10\\692":I
    .end local v8    # "item\\10":Ljava/lang/Object;
    .end local v9    # "index\\10":I
    .restart local v19    # "candidates":Ljava/util/List;
    .restart local v21    # "item\\10":Ljava/lang/Object;
    .restart local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .restart local v26    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v27    # "index\\10":I
    :goto_b
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 702
    :goto_c
    const/16 v18, 0x0

    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    move-object v0, v4

    :cond_f
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 694
    move v4, v0

    .line 703
    .local v4, "downloaded\\11":Z
    if-eqz v4, :cond_11

    .line 704
    :try_start_d
    invoke-direct {v1, v13, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->jpegThumbnail(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v9
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0

    goto :goto_d

    .line 705
    :catch_0
    move-exception v0

    .line 706
    .local v0, "error\\11":Ljava/lang/Exception;
    move-object v5, v0

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v5}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Falha ao converter miniatura para JPG: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 707
    const/4 v9, 0x0

    .line 704
    .end local v0    # "error\\11":Ljava/lang/Exception;
    :goto_d
    nop

    .line 709
    .local v9, "jpg\\11":Ljava/io/File;
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 710
    if-eqz v9, :cond_10

    return-object v9

    .line 711
    :cond_10
    nop

    .line 1282
    .end local v4    # "downloaded\\11":Z
    .end local v9    # "jpg\\11":Ljava/io/File;
    .end local v10    # "candidate\\11":Ljava/lang/String;
    .end local v11    # "index\\11":I
    .end local v12    # "$i$a$-forEachIndexed-AudioDownloadService$obtainBestThumbnail$7\\11\\1282\\0":I
    .end local v13    # "raw\\11":Ljava/io/File;
    :cond_11
    move-object/from16 v7, v17

    move-object/from16 v4, v19

    move-object/from16 v5, v23

    move/from16 v6, v26

    move/from16 v0, v27

    .end local v21    # "item\\10":Ljava/lang/Object;
    goto/16 :goto_6

    .line 1283
    .end local v19    # "candidates":Ljava/util/List;
    .end local v23    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local v26    # "$i$f$forEachIndexed\\10\\692":I
    .end local v27    # "index\\10":I
    .local v0, "index\\10":I
    .local v4, "candidates":Ljava/util/List;
    .restart local v5    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEachIndexed\\10\\692":I
    :cond_12
    move-object/from16 v19, v4

    .line 712
    .end local v0    # "index\\10":I
    .end local v4    # "candidates":Ljava/util/List;
    .end local v5    # "$this$forEachIndexed\\10":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEachIndexed\\10\\692":I
    .restart local v19    # "candidates":Ljava/util/List;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ": nenhuma miniatura v\u00e1lida para embutir"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 713
    const/16 v16, 0x0

    return-object v16
.end method

.method private static final onStartCommand$lambda$10(Ljava/util/Set;Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;)Z
    .locals 1
    .param p0, "$ids"    # Ljava/util/Set;
    .param p1, "it"    # Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    .line 75
    invoke-virtual {p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final onStartCommand$lambda$15(Lbr/com/thomas/assistente/AudioDownloadService;)V
    .locals 0
    .param p0, "this$0"    # Lbr/com/thomas/assistente/AudioDownloadService;

    .line 112
    invoke-direct {p0}, Lbr/com/thomas/assistente/AudioDownloadService;->processQueue()V

    return-void
.end method

.method private static final onStartCommand$lambda$4(Ljava/lang/String;Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;)Z
    .locals 1
    .param p0, "$id"    # Ljava/lang/String;
    .param p1, "it"    # Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    .line 61
    invoke-virtual {p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private final openConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 5
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "range"    # Ljava/lang/String;
    .param p3, "method"    # Ljava/lang/String;

    .line 649
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 650
    .local v0, "connection":Ljava/net/HttpURLConnection;
    move-object v1, v0

    .local v1, "$this$openConnection_u24lambda_u2468\\1":Ljava/net/HttpURLConnection;
    const/4 v2, 0x0

    .line 651
    .local v2, "$i$a$-apply-AudioDownloadService$openConnection$1\\1\\650\\0":I
    const/16 v3, 0x3a98

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    invoke-virtual {v1, p3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 652
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    const-string v3, "Accept-Encoding"

    const-string v4, "identity"

    invoke-virtual {v0, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 654
    if-eqz p2, :cond_0

    const-string v3, "Range"

    invoke-virtual {v0, v3, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 655
    :cond_0
    nop

    .line 650
    .end local v1    # "$this$openConnection_u24lambda_u2468\\1":Ljava/net/HttpURLConnection;
    .end local v2    # "$i$a$-apply-AudioDownloadService$openConnection$1\\1\\650\\0":I
    return-object v0
.end method

.method static synthetic openConnection$default(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/net/HttpURLConnection;
    .locals 0

    .line 648
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const-string p3, "GET"

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lbr/com/thomas/assistente/AudioDownloadService;->openConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    return-object p0
.end method

.method private final probeLength(Ljava/lang/String;)Lkotlin/Pair;
    .locals 16
    .param p1, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 604
    move-object/from16 v1, p0

    const-string v0, "Content-Length"

    const-string v2, "HEAD"

    const/4 v7, 0x0

    move-object/from16 v3, p1

    invoke-direct {v1, v3, v7, v2}, Lbr/com/thomas/assistente/AudioDownloadService;->openConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v8

    .line 605
    .local v8, "head":Ljava/net/HttpURLConnection;
    iget-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v2, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 606
    nop

    .line 607
    :try_start_0
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 608
    .local v2, "code":I
    const/16 v9, 0x193

    if-eq v2, v9, :cond_8

    .line 609
    const-wide/16 v10, -0x1

    invoke-virtual {v8, v0, v10, v11}, Ljava/net/HttpURLConnection;->getHeaderFieldLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 610
    .local v4, "size":J
    const/16 v6, 0xc8

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-gt v6, v2, :cond_0

    const/16 v6, 0x12c

    if-ge v2, v6, :cond_0

    move v6, v12

    goto :goto_0

    :cond_0
    move v6, v13

    :goto_0
    const-wide/16 v14, 0x0

    if-eqz v6, :cond_3

    cmp-long v6, v4, v14

    if-lez v6, :cond_3

    const-string v0, "Accept-Ranges"

    invoke-virtual {v8, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v6, "bytes"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v12}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v12

    goto :goto_1

    :cond_1
    move v0, v13

    :goto_1
    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    move v12, v13

    :goto_2
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v0, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 611
    .end local v2    # "code":I
    .end local v4    # "size":J
    iget-object v6, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v6, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 610
    .restart local v2    # "code":I
    .restart local v4    # "size":J
    return-object v0

    .line 611
    .end local v2    # "code":I
    .end local v4    # "size":J
    :cond_3
    iget-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v2, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 612
    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string v3, "bytes=0-0"

    const/4 v4, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v6}, Lbr/com/thomas/assistente/AudioDownloadService;->openConnection$default(Lbr/com/thomas/assistente/AudioDownloadService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/net/HttpURLConnection;

    move-result-object v3

    .line 613
    .local v3, "probe":Ljava/net/HttpURLConnection;
    iget-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->add(Ljava/lang/Object;)Z

    .line 614
    nop

    .line 615
    :try_start_1
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 616
    .restart local v2    # "code":I
    if-eq v2, v9, :cond_7

    .line 617
    const/16 v4, 0xce

    if-ne v2, v4, :cond_6

    .line 618
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "bytes 0-0/(\\d+)"

    sget-object v6, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v4, v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const-string v5, "Content-Range"

    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_4

    const-string v5, ""

    :cond_4
    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x2

    invoke-static {v4, v5, v13, v6, v7}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_5

    invoke-static {v4}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    goto :goto_3

    :cond_5
    move-wide v4, v10

    .line 619
    .local v4, "total":J
    :goto_3
    cmp-long v6, v4, v14

    if-lez v6, :cond_6

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v0, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 622
    .end local v2    # "code":I
    .end local v4    # "total":J
    iget-object v6, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v6, v3}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 619
    .restart local v2    # "code":I
    .restart local v4    # "total":J
    return-object v0

    .line 621
    .end local v4    # "total":J
    :cond_6
    :try_start_2
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v0, v10, v11}, Ljava/net/HttpURLConnection;->getHeaderFieldLong(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v4, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 622
    .end local v2    # "code":I
    iget-object v4, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 621
    .restart local v2    # "code":I
    return-object v0

    .line 616
    :cond_7
    :try_start_3
    new-instance v0, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;

    invoke-direct {v0, v2}, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;-><init>(I)V

    .end local v3    # "probe":Ljava/net/HttpURLConnection;
    .end local v8    # "head":Ljava/net/HttpURLConnection;
    .end local p1    # "url":Ljava/lang/String;
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 621
    .end local v2    # "code":I
    .restart local v3    # "probe":Ljava/net/HttpURLConnection;
    .restart local v8    # "head":Ljava/net/HttpURLConnection;
    .restart local p1    # "url":Ljava/lang/String;
    :catchall_0
    move-exception v0

    iget-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0

    .line 608
    .end local v3    # "probe":Ljava/net/HttpURLConnection;
    .restart local v2    # "code":I
    :cond_8
    :try_start_4
    new-instance v0, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;

    invoke-direct {v0, v2}, Lbr/com/thomas/assistente/AudioDownloadService$HttpStatusException;-><init>(I)V

    .end local v8    # "head":Ljava/net/HttpURLConnection;
    .end local p1    # "url":Ljava/lang/String;
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 611
    .end local v2    # "code":I
    .restart local v8    # "head":Ljava/net/HttpURLConnection;
    .restart local p1    # "url":Ljava/lang/String;
    :catchall_1
    move-exception v0

    iget-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-virtual {v2, v8}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method private final processQueue()V
    .locals 17

    .line 120
    move-object/from16 v1, p0

    :goto_0
    nop

    .line 121
    iget-object v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->queued:Ljava/util/List;

    const-string v0, "queued"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    monitor-enter v2

    .line 1180
    const/4 v0, 0x0

    .line 121
    .local v0, "$i$a$-synchronized-AudioDownloadService$processQueue$item$1\\1\\121\\0":I
    :try_start_0
    iget-object v3, v1, Lbr/com/thomas/assistente/AudioDownloadService;->queued:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    move-object v3, v4

    goto :goto_1

    :cond_0
    iget-object v3, v1, Lbr/com/thomas/assistente/AudioDownloadService;->queued:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .end local v0    # "$i$a$-synchronized-AudioDownloadService$processQueue$item$1\\1\\121\\0":I
    :goto_1
    monitor-exit v2

    if-nez v3, :cond_2

    .line 149
    iput-boolean v5, v1, Lbr/com/thomas/assistente/AudioDownloadService;->workerRunning:Z

    .line 150
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 0x18
    if-lt v0, v2, :cond_stop_foreground_legacy
    const/4 v0, 0x1
    invoke-virtual {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->stopForeground(I)V
    goto :cond_stop_foreground_done
    :cond_stop_foreground_legacy
    const/4 v0, 0x1
    invoke-virtual {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->stopForeground(Z)V
    :cond_stop_foreground_done
    const-class v0, Landroid/app/NotificationManager;
    invoke-virtual {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    const/16 v2, 0x322
    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->cancel(I)V

    .line 151
    iget v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchDone:I

    if-lez v0, :cond_1

    .line 152
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 153
    iget v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchDone:I

    invoke-direct {v1, v2}, Lbr/com/thomas/assistente/AudioDownloadService;->completedNotification(I)Landroid/app/Notification;

    move-result-object v2

    .line 152
    const/16 v3, 0x324

    invoke-virtual {v0, v3, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 155
    :cond_1
    invoke-virtual {v1}, Lbr/com/thomas/assistente/AudioDownloadService;->stopSelf()V

    .line 156
    return-void

    .line 122
    .local v3, "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    :cond_2
    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    .line 123
    iput-object v3, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeAudio:Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    .line 124
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 125
    invoke-direct {v1, v3, v4}, Lbr/com/thomas/assistente/AudioDownloadService;->progressNotification(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/Integer;)Landroid/app/Notification;

    move-result-object v2

    .line 124
    const/16 v6, 0x322

    invoke-virtual {v0, v6, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 126
    iput-boolean v5, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    .line 127
    iput-boolean v5, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastDownloadSucceeded:Z

    .line 128
    const-string v0, "baixando"

    invoke-direct {v1, v3, v0, v5}, Lbr/com/thomas/assistente/AudioDownloadService;->publishQueueState(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;I)V

    .line 129
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    move-object v6, v0

    .local v6, "$this$processQueue_u24lambda_u2417\\2":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v0, 0x0

    .line 130
    .local v0, "$i$a$-runCatching-AudioDownloadService$processQueue$1\\2\\129\\0":I
    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getUrl()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getTitle()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getThumbnail()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getChannel()Ljava/lang/String;

    move-result-object v10

    .line 131
    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getPlatform()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getDuration()J

    move-result-wide v12

    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getOutputFormat()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getVideoId()Ljava/lang/String;

    move-result-object v15

    .line 132
    invoke-virtual {v3}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getOrigin()Ljava/lang/String;

    move-result-object v16

    .line 130
    invoke-direct/range {v6 .. v16}, Lbr/com/thomas/assistente/AudioDownloadService;->download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    nop

    .end local v0    # "$i$a$-runCatching-AudioDownloadService$processQueue$1\\2\\129\\0":I
    .end local v6    # "$this$processQueue_u24lambda_u2417\\2":Lbr/com/thomas/assistente/AudioDownloadService;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 129
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    :goto_2
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastDownloadSucceeded:Z

    if-nez v0, :cond_4

    .line 135
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    if-eqz v0, :cond_3

    const-string v0, "cancelado"

    goto :goto_3

    :cond_3
    const-string v0, "erro"

    :goto_3
    invoke-direct {v1, v3, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->addHistoryEvent(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;)V

    goto :goto_4

    .line 137
    :cond_4
    iget v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchDone:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchDone:I

    .line 139
    :goto_4
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    if-nez v0, :cond_7

    .line 140
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastDownloadSucceeded:Z

    if-eqz v0, :cond_5

    const-string v0, "conclu\u00eddo"

    goto :goto_5

    :cond_5
    const-string v0, "erro"

    .line 141
    .local v0, "state":Ljava/lang/String;
    :goto_5
    iget-boolean v2, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastDownloadSucceeded:Z

    if-eqz v2, :cond_6

    const/16 v5, 0x64

    .line 142
    .local v5, "progress":I
    :cond_6
    invoke-direct {v1, v3, v0, v5}, Lbr/com/thomas/assistente/AudioDownloadService;->publishQueueState(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;I)V

    .line 144
    .end local v0    # "state":Ljava/lang/String;
    .end local v5    # "progress":I
    :cond_7
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    if-nez v0, :cond_8

    iget v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchProcessed:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchProcessed:I

    .line 145
    :cond_8
    invoke-direct {v1}, Lbr/com/thomas/assistente/AudioDownloadService;->broadcastQueue()V

    .line 146
    iput-object v4, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    .line 147
    iput-object v4, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeAudio:Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    .end local v3    # "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    goto/16 :goto_0

    .line 121
    :catchall_1
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method private final progressNotification(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/Integer;)Landroid/app/Notification;
    .locals 10
    .param p1, "item"    # Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .param p2, "percent"    # Ljava/lang/Integer;

    .line 1015
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    .line 1016
    new-instance v1, Landroid/content/Intent;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    const-class v3, Lbr/com/thomas/assistente/AudioDownloadService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "br.com.thomas.assistente.CANCEL_AUDIO_DOWNLOAD"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 1017
    nop

    .line 1014
    const/4 v2, 0x1

    const/high16 v3, 0xc000000

    invoke-static {v0, v2, v1, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 1018
    .local v0, "cancelIntent":Landroid/app/PendingIntent;
    iget v1, p0, Lbr/com/thomas/assistente/AudioDownloadService;->batchTotal:I

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    .line 1019
    .local v1, "total":I
    iget v3, p0, Lbr/com/thomas/assistente/AudioDownloadService;->batchProcessed:I

    add-int/2addr v3, v2

    invoke-static {v3, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v3

    .line 1020
    .local v3, "number":I
    const/4 v4, 0x0

    const/16 v5, 0x64

    if-eqz p2, :cond_0

    move-object v6, p2

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .local v6, "it\\1":I
    const/4 v7, 0x0

    .line 1021
    .local v7, "$i$a$-let-AudioDownloadService$progressNotification$queueProgress$1\\1\\1020\\0":I
    iget v8, p0, Lbr/com/thomas/assistente/AudioDownloadService;->batchProcessed:I

    mul-int/2addr v8, v5

    invoke-static {v6, v4, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v9

    add-int/2addr v8, v9

    div-int/2addr v8, v1

    invoke-static {v8, v4, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    .end local v6    # "it\\1":I
    .end local v7    # "$i$a$-let-AudioDownloadService$progressNotification$queueProgress$1\\1\\1020\\0":I
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 1020
    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 1023
    .local v6, "queueProgress":Ljava/lang/Integer;
    :goto_0
    new-instance v7, Landroidx/core/app/NotificationCompat$Builder;

    move-object v8, p0

    check-cast v8, Landroid/content/Context;

    const-string v9, "audio_downloads_progress"

    invoke-direct {v7, v8, v9}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1024
    sget v8, Lbr/com/thomas/assistente/R$drawable;->ic_notification_note:I

    invoke-virtual {v7, v8}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 1025
    if-eqz p1, :cond_1
    invoke-virtual {p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getTitle()Ljava/lang/String;
    move-result-object v8
    if-nez v8, :title_ready_notification_0
    :cond_1
    const-string v8, "Preparando download"
    :title_ready_notification_0
    new-instance v9, Ljava/lang/StringBuilder;
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Baixando: "
    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 1026
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getTitle()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_3

    :cond_2
    const-string v8, "Preparando download"

    :cond_3
    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v7

    .line 1027
    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v8

    goto :goto_2

    :cond_4
    move v8, v4

    :goto_2
    if-nez v6, :cond_5

    move v4, v2

    :cond_5
    invoke-virtual {v7, v5, v8, v4}, Landroidx/core/app/NotificationCompat$Builder;->setProgress(IIZ)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v4

    .line 1028
    invoke-virtual {v4, v2}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v4

    .line 1029
    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v4

    .line 1030
    invoke-virtual {v4, v2}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 1031
    const-string v4, "Cancelar"

    check-cast v4, Ljava/lang/CharSequence;

    const v5, 0x1080038

    invoke-virtual {v2, v5, v4, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v2

    .line 1032
    invoke-virtual {v2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    const-string v4, "build(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1023
    return-object v2
.end method

.method private final publishAudio(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Landroid/net/Uri;
    .locals 19
    .param p1, "source"    # Ljava/io/File;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "artist"    # Ljava/lang/String;
    .param p4, "beforePublish"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/net/Uri;",
            "Lkotlin/Unit;",
            ">;)",
            "Landroid/net/Uri;"
        }
    .end annotation

    .line 971
    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Lbr/com/thomas/assistente/AudioDownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 972
    .local v2, "resolver":Landroid/content/ContentResolver;
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "[\\/:*?\"<>|]"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v4, "_"

    invoke-virtual {v3, v0, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1180
    const/4 v0, 0x0

    .line 972
    .local v0, "$i$a$-ifBlank-AudioDownloadService$publishAudio$baseName$1\\1\\972\\0":I
    nop

    .end local v0    # "$i$a$-ifBlank-AudioDownloadService$publishAudio$baseName$1\\1\\972\\0":I
    const-string v0, "audio"

    :cond_0
    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    .line 973
    .local v3, "baseName":Ljava/lang/String;
    invoke-static/range {p1 .. p1}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "mp3"

    const/4 v5, 0x1

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    const-string v6, "m4a"

    if-eqz v0, :cond_1

    move-object v0, v4

    goto :goto_0

    :cond_1
    move-object v0, v6

    :goto_0
    move-object v7, v0

    .line 974
    .local v7, "extension":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :goto_1
    goto :goto_2

    :sswitch_0
    const-string v0, "webm"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 976
    :cond_2
    const-string v0, "audio/webm"

    goto :goto_3

    .line 974
    :sswitch_1
    const-string v0, "opus"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    .line 977
    :cond_3
    const-string v0, "audio/opus"

    goto :goto_3

    .line 974
    :sswitch_2
    const-string v0, "flac"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 980
    :cond_4
    const-string v0, "audio/flac"

    goto :goto_3

    .line 974
    :sswitch_3
    const-string v0, "wav"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_1

    .line 981
    :cond_5
    const-string v0, "audio/wav"

    goto :goto_3

    .line 974
    :sswitch_4
    const-string v0, "ogg"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_1

    .line 978
    :cond_6
    const-string v0, "audio/ogg"

    goto :goto_3

    .line 974
    :sswitch_5
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_1

    .line 979
    :cond_7
    const-string v0, "audio/mpeg"

    goto :goto_3

    .line 974
    :sswitch_6
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_1

    .line 975
    :cond_8
    const-string v0, "audio/mp4"

    goto :goto_3

    .line 982
    :goto_2
    const-string v0, "application/octet-stream"

    .line 974
    :goto_3
    move-object v4, v0

    .line 984
    .local v4, "mime":Ljava/lang/String;
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    move-object v6, v0

    .local v6, "$this$publishAudio_u24lambda_u24103\\2":Landroid/content/ContentValues;
    const/4 v8, 0x0

    .line 985
    .local v8, "$i$a$-apply-AudioDownloadService$publishAudio$values$1\\2\\984\\0":I
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v11, "_display_name"

    invoke-virtual {v6, v11, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 986
    const-string v9, "title"

    invoke-virtual {v6, v9, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 987
    move-object/from16 v9, p3

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_9

    .line 1180
    const/4 v9, 0x0

    .line 987
    .local v9, "$i$a$-ifBlank-AudioDownloadService$publishAudio$values$1$1\\3\\987\\2":I
    nop

    .end local v9    # "$i$a$-ifBlank-AudioDownloadService$publishAudio$values$1$1\\3\\987\\2":I
    const-string v9, "Artista desconhecido"

    :cond_9
    check-cast v9, Ljava/lang/String;

    const-string v11, "artist"

    invoke-virtual {v6, v11, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 988
    const-string v9, "album"

    const-string v11, "Som+"

    invoke-virtual {v6, v9, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 989
    const-string v9, "mime_type"

    invoke-virtual {v6, v9, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 990
    const-string v9, "is_music"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v6, v9, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 991
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v12, "is_pending"

    const/16 v13, 0x1d

    if-lt v9, v13, :cond_a

    .line 992
    const-string v9, "relative_path"

    const-string v10, "Music/Som+"

    invoke-virtual {v6, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 993
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v6, v12, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_4

    .line 995
    :cond_a
    new-instance v5, Ljava/io/File;

    sget-object v9, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    invoke-static {v9}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    invoke-direct {v5, v9, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v9, v5

    .line 1180
    .local v9, "$this$publishAudio_u24lambda_u24103_u24lambda_u24102\\4":Ljava/io/File;
    const/4 v11, 0x0

    .line 995
    .local v11, "$i$a$-apply-AudioDownloadService$publishAudio$values$1$musicFolder$1\\4\\995\\2":I
    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    .line 996
    .end local v9    # "$this$publishAudio_u24lambda_u24103_u24lambda_u24102\\4":Ljava/io/File;
    .end local v11    # "$i$a$-apply-AudioDownloadService$publishAudio$values$1$musicFolder$1\\4\\995\\2":I
    .local v5, "musicFolder\\2":Ljava/io/File;
    new-instance v9, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v5, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    const-string v10, "_data"

    invoke-virtual {v6, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 998
    .end local v5    # "musicFolder\\2":Ljava/io/File;
    :goto_4
    nop

    .line 984
    .end local v6    # "$this$publishAudio_u24lambda_u24103\\2":Landroid/content/ContentValues;
    .end local v8    # "$i$a$-apply-AudioDownloadService$publishAudio$values$1\\2\\984\\0":I
    move-object v5, v0

    .line 999
    .local v5, "values":Landroid/content/ContentValues;
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v13, :cond_b

    const-string v0, "external_primary"

    invoke-static {v0}, Landroid/provider/MediaStore$Audio$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_5

    :cond_b
    sget-object v0, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    :goto_5
    move-object v6, v0

    .line 1000
    .local v6, "collection":Landroid/net/Uri;
    invoke-virtual {v2, v6, v5}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_e

    move-object v8, v0

    .line 1001
    .local v8, "uri":Landroid/net/Uri;
    nop

    .line 1002
    :try_start_0
    invoke-virtual {v2, v8}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_d

    move-object v10, v0

    check-cast v10, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    move-object v0, v10

    check-cast v0, Ljava/io/OutputStream;

    move-object v11, v0

    .line 1180
    .local v11, "output\\5":Ljava/io/OutputStream;
    const/4 v14, 0x0

    .line 1002
    .local v14, "$i$a$-use-AudioDownloadService$publishAudio$1\\5\\1002\\0":I
    new-instance v0, Ljava/io/FileInputStream;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    move-object/from16 v15, p1

    :try_start_2
    invoke-direct {v0, v15}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v13, v0

    check-cast v13, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    move-object v0, v13

    check-cast v0, Ljava/io/FileInputStream;

    .line 1180
    .local v0, "input\\6":Ljava/io/FileInputStream;
    const/16 v16, 0x0

    .line 1002
    .local v16, "$i$a$-use-AudioDownloadService$publishAudio$1$1\\6\\1002\\5":I
    move-object v9, v0

    check-cast v9, Ljava/io/InputStream;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object/from16 v17, v0

    .end local v0    # "input\\6":Ljava/io/FileInputStream;
    .local v17, "input\\6":Ljava/io/FileInputStream;
    const/4 v0, 0x2

    const/4 v1, 0x0

    move-object/from16 v18, v3

    const/4 v3, 0x0

    .end local v3    # "baseName":Ljava/lang/String;
    .local v18, "baseName":Ljava/lang/String;
    :try_start_4
    invoke-static {v9, v11, v1, v0, v3}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .end local v16    # "$i$a$-use-AudioDownloadService$publishAudio$1$1\\6\\1002\\5":I
    .end local v17    # "input\\6":Ljava/io/FileInputStream;
    :try_start_5
    invoke-static {v13, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .end local v11    # "output\\5":Ljava/io/OutputStream;
    .end local v14    # "$i$a$-use-AudioDownloadService$publishAudio$1\\5\\1002\\0":I
    :try_start_6
    invoke-static {v10, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 1004
    move-object/from16 v3, p4

    :try_start_7
    invoke-interface {v3, v8}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1005
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1d

    if-lt v0, v9, :cond_c

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1180
    move-object v9, v0

    .local v9, "$this$publishAudio_u24lambda_u24106\\7":Landroid/content/ContentValues;
    const/4 v10, 0x0

    .line 1005
    .local v10, "$i$a$-apply-AudioDownloadService$publishAudio$2\\7\\1005\\0":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v9, v12, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .end local v9    # "$this$publishAudio_u24lambda_u24106\\7":Landroid/content/ContentValues;
    .end local v10    # "$i$a$-apply-AudioDownloadService$publishAudio$2\\7\\1005\\0":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const/4 v1, 0x0

    invoke-virtual {v2, v8, v0, v1, v1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 1006
    :cond_c
    return-object v8

    .line 1007
    :catch_0
    move-exception v0

    move-object/from16 v3, p4

    goto :goto_a

    .line 1002
    :catchall_0
    move-exception v0

    move-object/from16 v3, p4

    :goto_6
    move-object v1, v0

    goto :goto_9

    .restart local v11    # "output\\5":Ljava/io/OutputStream;
    .restart local v14    # "$i$a$-use-AudioDownloadService$publishAudio$1\\5\\1002\\0":I
    :catchall_1
    move-exception v0

    move-object/from16 v3, p4

    move-object v1, v0

    goto :goto_7

    .end local v18    # "baseName":Ljava/lang/String;
    .restart local v3    # "baseName":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v3, p4

    move-object v1, v0

    .end local v2    # "resolver":Landroid/content/ContentResolver;
    .end local v3    # "baseName":Ljava/lang/String;
    .end local v4    # "mime":Ljava/lang/String;
    .end local v5    # "values":Landroid/content/ContentValues;
    .end local v6    # "collection":Landroid/net/Uri;
    .end local v7    # "extension":Ljava/lang/String;
    .end local v8    # "uri":Landroid/net/Uri;
    .end local v11    # "output\\5":Ljava/io/OutputStream;
    .end local v14    # "$i$a$-use-AudioDownloadService$publishAudio$1\\5\\1002\\0":I
    .end local p1    # "source":Ljava/io/File;
    .end local p2    # "title":Ljava/lang/String;
    .end local p3    # "artist":Ljava/lang/String;
    .end local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    :goto_7
    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .restart local v2    # "resolver":Landroid/content/ContentResolver;
    .restart local v4    # "mime":Ljava/lang/String;
    .restart local v5    # "values":Landroid/content/ContentValues;
    .restart local v6    # "collection":Landroid/net/Uri;
    .restart local v7    # "extension":Ljava/lang/String;
    .restart local v8    # "uri":Landroid/net/Uri;
    .restart local v11    # "output\\5":Ljava/io/OutputStream;
    .restart local v14    # "$i$a$-use-AudioDownloadService$publishAudio$1\\5\\1002\\0":I
    .restart local v18    # "baseName":Ljava/lang/String;
    .restart local p1    # "source":Ljava/io/File;
    .restart local p2    # "title":Ljava/lang/String;
    .restart local p3    # "artist":Ljava/lang/String;
    .restart local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    :catchall_3
    move-exception v0

    :try_start_9
    invoke-static {v13, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "resolver":Landroid/content/ContentResolver;
    .end local v4    # "mime":Ljava/lang/String;
    .end local v5    # "values":Landroid/content/ContentValues;
    .end local v6    # "collection":Landroid/net/Uri;
    .end local v7    # "extension":Ljava/lang/String;
    .end local v8    # "uri":Landroid/net/Uri;
    .end local v18    # "baseName":Ljava/lang/String;
    .end local p1    # "source":Ljava/io/File;
    .end local p2    # "title":Ljava/lang/String;
    .end local p3    # "artist":Ljava/lang/String;
    .end local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .end local v11    # "output\\5":Ljava/io/OutputStream;
    .end local v14    # "$i$a$-use-AudioDownloadService$publishAudio$1\\5\\1002\\0":I
    .restart local v2    # "resolver":Landroid/content/ContentResolver;
    .restart local v4    # "mime":Ljava/lang/String;
    .restart local v5    # "values":Landroid/content/ContentValues;
    .restart local v6    # "collection":Landroid/net/Uri;
    .restart local v7    # "extension":Ljava/lang/String;
    .restart local v8    # "uri":Landroid/net/Uri;
    .restart local v18    # "baseName":Ljava/lang/String;
    .restart local p1    # "source":Ljava/io/File;
    .restart local p2    # "title":Ljava/lang/String;
    .restart local p3    # "artist":Ljava/lang/String;
    .restart local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    :catchall_4
    move-exception v0

    goto :goto_6

    .end local v18    # "baseName":Ljava/lang/String;
    .restart local v3    # "baseName":Ljava/lang/String;
    :catchall_5
    move-exception v0

    goto :goto_8

    :catchall_6
    move-exception v0

    move-object/from16 v15, p1

    :goto_8
    move-object/from16 v18, v3

    move-object/from16 v3, p4

    move-object v1, v0

    .end local v2    # "resolver":Landroid/content/ContentResolver;
    .end local v3    # "baseName":Ljava/lang/String;
    .end local v4    # "mime":Ljava/lang/String;
    .end local v5    # "values":Landroid/content/ContentValues;
    .end local v6    # "collection":Landroid/net/Uri;
    .end local v7    # "extension":Ljava/lang/String;
    .end local v8    # "uri":Landroid/net/Uri;
    .end local p1    # "source":Ljava/io/File;
    .end local p2    # "title":Ljava/lang/String;
    .end local p3    # "artist":Ljava/lang/String;
    .end local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    :goto_9
    :try_start_a
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .restart local v2    # "resolver":Landroid/content/ContentResolver;
    .restart local v4    # "mime":Ljava/lang/String;
    .restart local v5    # "values":Landroid/content/ContentValues;
    .restart local v6    # "collection":Landroid/net/Uri;
    .restart local v7    # "extension":Ljava/lang/String;
    .restart local v8    # "uri":Landroid/net/Uri;
    .restart local v18    # "baseName":Ljava/lang/String;
    .restart local p1    # "source":Ljava/io/File;
    .restart local p2    # "title":Ljava/lang/String;
    .restart local p3    # "artist":Ljava/lang/String;
    .restart local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    :catchall_7
    move-exception v0

    :try_start_b
    invoke-static {v10, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "resolver":Landroid/content/ContentResolver;
    .end local v4    # "mime":Ljava/lang/String;
    .end local v5    # "values":Landroid/content/ContentValues;
    .end local v6    # "collection":Landroid/net/Uri;
    .end local v7    # "extension":Ljava/lang/String;
    .end local v8    # "uri":Landroid/net/Uri;
    .end local v18    # "baseName":Ljava/lang/String;
    .end local p1    # "source":Ljava/io/File;
    .end local p2    # "title":Ljava/lang/String;
    .end local p3    # "artist":Ljava/lang/String;
    .end local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    throw v0

    .restart local v2    # "resolver":Landroid/content/ContentResolver;
    .restart local v3    # "baseName":Ljava/lang/String;
    .restart local v4    # "mime":Ljava/lang/String;
    .restart local v5    # "values":Landroid/content/ContentValues;
    .restart local v6    # "collection":Landroid/net/Uri;
    .restart local v7    # "extension":Ljava/lang/String;
    .restart local v8    # "uri":Landroid/net/Uri;
    .restart local p1    # "source":Ljava/io/File;
    .restart local p2    # "title":Ljava/lang/String;
    .restart local p3    # "artist":Ljava/lang/String;
    .restart local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    :cond_d
    move-object/from16 v15, p1

    move-object/from16 v18, v3

    move-object/from16 v3, p4

    .end local v3    # "baseName":Ljava/lang/String;
    .restart local v18    # "baseName":Ljava/lang/String;
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1003
    const-string v1, "N\u00e3o foi poss\u00edvel gravar o \u00e1udio."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "resolver":Landroid/content/ContentResolver;
    .end local v4    # "mime":Ljava/lang/String;
    .end local v5    # "values":Landroid/content/ContentValues;
    .end local v6    # "collection":Landroid/net/Uri;
    .end local v7    # "extension":Ljava/lang/String;
    .end local v8    # "uri":Landroid/net/Uri;
    .end local v18    # "baseName":Ljava/lang/String;
    .end local p1    # "source":Ljava/io/File;
    .end local p2    # "title":Ljava/lang/String;
    .end local p3    # "artist":Ljava/lang/String;
    .end local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    throw v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    .line 1007
    .restart local v2    # "resolver":Landroid/content/ContentResolver;
    .restart local v4    # "mime":Ljava/lang/String;
    .restart local v5    # "values":Landroid/content/ContentValues;
    .restart local v6    # "collection":Landroid/net/Uri;
    .restart local v7    # "extension":Ljava/lang/String;
    .restart local v8    # "uri":Landroid/net/Uri;
    .restart local v18    # "baseName":Ljava/lang/String;
    .restart local p1    # "source":Ljava/io/File;
    .restart local p2    # "title":Ljava/lang/String;
    .restart local p3    # "artist":Ljava/lang/String;
    .restart local p4    # "beforePublish":Lkotlin/jvm/functions/Function1;
    :catch_1
    move-exception v0

    goto :goto_a

    .end local v18    # "baseName":Ljava/lang/String;
    .restart local v3    # "baseName":Ljava/lang/String;
    :catch_2
    move-exception v0

    move-object/from16 v15, p1

    move-object/from16 v18, v3

    move-object/from16 v3, p4

    .line 1008
    .end local v3    # "baseName":Ljava/lang/String;
    .local v0, "error":Ljava/lang/Exception;
    .restart local v18    # "baseName":Ljava/lang/String;
    :goto_a
    const/4 v1, 0x0

    invoke-virtual {v2, v8, v1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1009
    throw v0

    .line 1000
    .end local v0    # "error":Ljava/lang/Exception;
    .end local v8    # "uri":Landroid/net/Uri;
    .end local v18    # "baseName":Ljava/lang/String;
    .restart local v3    # "baseName":Ljava/lang/String;
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "N\u00e3o foi poss\u00edvel criar o arquivo na biblioteca."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x19fda -> :sswitch_6
        0x1a6f0 -> :sswitch_5
        0x1ad8f -> :sswitch_4
        0x1caec -> :sswitch_3
        0x2fff68 -> :sswitch_2
        0x34283f -> :sswitch_1
        0x379f99 -> :sswitch_0
    .end sparse-switch
.end method

.method private final publishDirectProgress(JJJ)V
    .locals 20
    .param p1, "done"    # J
    .param p3, "total"    # J
    .param p5, "started"    # J

    .line 659
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    const-wide/16 v3, 0x0

    cmp-long v5, p3, v3

    const/16 v6, 0x322

    if-gtz v5, :cond_0

    .line 660
    const-class v3, Landroid/app/NotificationManager;

    invoke-virtual {v0, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationManager;

    .line 661
    iget-object v4, v0, Lbr/com/thomas/assistente/AudioDownloadService;->activeAudio:Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    const/4 v5, 0x0

    invoke-direct {v0, v4, v5}, Lbr/com/thomas/assistente/AudioDownloadService;->progressNotification(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/Integer;)Landroid/app/Notification;

    move-result-object v4

    .line 660
    invoke-virtual {v3, v6, v4}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 662
    return-void

    .line 664
    :cond_0
    const/16 v5, 0x64

    int-to-long v7, v5

    mul-long/2addr v7, v1

    div-long v7, v7, p3

    long-to-int v7, v7

    const/4 v8, 0x0

    invoke-static {v7, v8, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v5

    .line 665
    .local v5, "percent":I
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long v7, v7, p5

    const-wide/16 v9, 0x1

    invoke-static {v7, v8, v9, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v7

    long-to-double v7, v7

    const-wide v9, 0x408f400000000000L    # 1000.0

    div-double/2addr v7, v9

    .line 666
    .local v7, "elapsed":D
    long-to-double v9, v1

    div-double/2addr v9, v7

    .line 667
    .local v9, "bytesPerSecond":D
    const-wide/16 v11, 0x0

    cmpl-double v11, v9, v11

    if-lez v11, :cond_1

    sub-long v11, p3, v1

    long-to-double v11, v11

    div-double/2addr v11, v9

    double-to-long v11, v11

    invoke-static {v11, v12, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v3

    .line 668
    .local v3, "remainingSeconds":J
    :cond_1
    const/16 v11, 0x400

    int-to-double v11, v11

    div-double v11, v9, v11

    double-to-long v11, v11

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " KB/s"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 669
    .local v11, "speed":Ljava/lang/String;
    sget-object v12, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/16 v13, 0x3c

    int-to-long v13, v13

    div-long v15, v3, v13

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    rem-long v13, v3, v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    filled-new-array {v15, v13}, [Ljava/lang/Object;

    move-result-object v13

    const/4 v14, 0x2

    invoke-static {v13, v14}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v13

    const-string v14, "%02d:%02d restantes"

    invoke-static {v12, v14, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "format(...)"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 670
    .local v12, "eta":Ljava/lang/String;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " \u00b7 "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 671
    .local v13, "detail":Ljava/lang/String;
    new-instance v14, Landroid/content/Intent;

    const-string v15, "br.com.thomas.assistente.AUDIO_DOWNLOAD_PROGRESS"

    invoke-direct {v14, v15}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v14

    const-string v15, "progress"

    invoke-virtual {v14, v15, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v14

    const-string v6, "status"

    invoke-virtual {v14, v6, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v14

    invoke-virtual {v0, v14}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    .line 672
    iget-object v14, v0, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    if-eqz v14, :cond_2

    .line 1180
    .local v14, "it\\1":Ljava/lang/String;
    const/16 v17, 0x0

    .line 672
    .local v17, "$i$a$-let-AudioDownloadService$publishDirectProgress$1\\1\\672\\0":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "br.com.thomas.assistente.AUDIO_DOWNLOAD_QUEUE_ITEM"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "item_id"

    invoke-virtual {v1, v2, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "state"

    move-wide/from16 v18, v3

    .end local v3    # "remainingSeconds":J
    .local v18, "remainingSeconds":J
    const-string v3, "baixando"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v15, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v6, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    .end local v14    # "it\\1":Ljava/lang/String;
    .end local v17    # "$i$a$-let-AudioDownloadService$publishDirectProgress$1\\1\\672\\0":I
    goto :goto_0

    .end local v18    # "remainingSeconds":J
    .restart local v3    # "remainingSeconds":J
    :cond_2
    move-wide/from16 v18, v3

    .line 673
    .end local v3    # "remainingSeconds":J
    .restart local v18    # "remainingSeconds":J
    :goto_0
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    .line 674
    iget-object v2, v0, Lbr/com/thomas/assistente/AudioDownloadService;->activeAudio:Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->progressNotification(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/Integer;)Landroid/app/Notification;

    move-result-object v2

    .line 673
    const/16 v3, 0x322

    invoke-virtual {v1, v3, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 675
    return-void
.end method

.method private final publishQueueState(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;I)V
    .locals 3
    .param p1, "item"    # Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .param p2, "state"    # Ljava/lang/String;
    .param p3, "progress"    # I

    .line 960
    new-instance v0, Landroid/content/Intent;

    const-string v1, "br.com.thomas.assistente.AUDIO_DOWNLOAD_QUEUE_ITEM"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 961
    const-string v1, "item_id"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 962
    const-string v1, "url"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "state"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 963
    const-string v1, "status"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "progress"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 960
    invoke-virtual {p0, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    .line 964
    return-void
.end method

.method private final publishedTrack(Landroid/net/Uri;)Lbr/com/thomas/assistente/Track;
    .locals 23
    .param p1, "audioUri"    # Landroid/net/Uri;

    .line 838
    const/4 v1, 0x0

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    move-object v2, v0

    .local v2, "$this$publishedTrack_u24lambda_u2491\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v3, 0x0

    .line 839
    .local v3, "$i$a$-runCatching-AudioDownloadService$publishedTrack$1\\1\\838\\0":I
    const-string v4, "_id"

    const-string v5, "title"

    .line 840
    const-string v6, "artist"

    .line 839
    nop

    .line 840
    const-string v7, "album"

    .line 839
    nop

    .line 841
    const-string v8, "date_added"

    .line 839
    nop

    .line 841
    const-string v9, "relative_path"

    filled-new-array/range {v4 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 839
    move-object v6, v0

    .line 842
    .local v6, "columns\\1":[Ljava/lang/String;
    invoke-virtual {v2}, Lbr/com/thomas/assistente/AudioDownloadService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_5

    move-object v4, v0

    check-cast v4, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v4

    check-cast v0, Landroid/database/Cursor;

    .local v0, "cursor\\2":Landroid/database/Cursor;
    const/4 v5, 0x0

    .line 843
    .local v5, "$i$a$-use-AudioDownloadService$publishedTrack$1$1\\2\\842\\1":I
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v7, :cond_0

    .end local v0    # "cursor\\2":Landroid/database/Cursor;
    .end local v5    # "$i$a$-use-AudioDownloadService$publishedTrack$1$1\\2\\842\\1":I
    :try_start_2
    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object v1

    .line 844
    .local v0, "cursor\\1":Landroid/database/Cursor;
    .local v5, "$i$a$-use-AudioDownloadService$publishedTrack$1$1\\3\\842\\1":I
    :cond_0
    :try_start_3
    new-instance v7, Lbr/com/thomas/assistente/Track;

    const/4 v8, 0x0

    invoke-interface {v0, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    const/4 v10, 0x1

    invoke-interface {v0, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v11, ""

    if-nez v10, :cond_1

    move-object v10, v11

    :cond_1
    const/4 v12, 0x2

    :try_start_4
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_2

    move-object v12, v11

    .line 845
    :cond_2
    move-object v13, v11

    move-object v11, v12

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v14, "toString(...)"

    invoke-static {v12, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v14, 0x4

    invoke-interface {v0, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v16

    const/4 v14, 0x3

    invoke-interface {v0, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_3

    move-object/from16 v18, v13

    goto :goto_0

    :cond_3
    move-object/from16 v18, v14

    .line 846
    :goto_0
    const/4 v14, 0x5

    invoke-interface {v0, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_4

    move-object/from16 v19, v13

    goto :goto_1

    :cond_4
    move-object/from16 v19, v14

    .line 844
    :goto_1
    const/16 v21, 0x200

    const/16 v22, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v20, 0x0

    invoke-direct/range {v7 .. v22}, Lbr/com/thomas/assistente/Track;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 846
    nop

    .line 842
    .end local v0    # "cursor\\1":Landroid/database/Cursor;
    .end local v5    # "$i$a$-use-AudioDownloadService$publishedTrack$1$1\\3\\842\\1":I
    :try_start_5
    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v2    # "$this$publishedTrack_u24lambda_u2491\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v3    # "$i$a$-runCatching-AudioDownloadService$publishedTrack$1\\1\\838\\0":I
    .end local v6    # "columns\\1":[Ljava/lang/String;
    .end local p1    # "audioUri":Landroid/net/Uri;
    :try_start_6
    throw v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .restart local v2    # "$this$publishedTrack_u24lambda_u2491\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    .restart local v3    # "$i$a$-runCatching-AudioDownloadService$publishedTrack$1\\1\\838\\0":I
    .restart local v6    # "columns\\1":[Ljava/lang/String;
    .restart local p1    # "audioUri":Landroid/net/Uri;
    :catchall_1
    move-exception v0

    :try_start_7
    invoke-static {v4, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "audioUri":Landroid/net/Uri;
    throw v0

    .restart local p1    # "audioUri":Landroid/net/Uri;
    :cond_5
    move-object v7, v1

    .line 847
    :goto_2
    nop

    .line 838
    .end local v2    # "$this$publishedTrack_u24lambda_u2491\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v3    # "$i$a$-runCatching-AudioDownloadService$publishedTrack$1\\1\\838\\0":I
    .end local v6    # "columns\\1":[Ljava/lang/String;
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 848
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_4

    :cond_6
    move-object v1, v0

    :goto_4
    check-cast v1, Lbr/com/thomas/assistente/Track;

    return-object v1
.end method

.method private final recordCoverWarning(Ljava/lang/String;)V
    .locals 6
    .param p1, "message"    # Ljava/lang/String;

    .line 825
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .local v0, "$this$recordCoverWarning_u24lambda_u2488\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v1, 0x0

    .line 826
    .local v1, "$i$a$-runCatching-AudioDownloadService$recordCoverWarning$1\\1\\825\\0":I
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "avisos.txt"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 827
    .local v2, "file\\1":Ljava/io/File;
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy-MM-dd HH:mm:ss"

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v4, v5}, Lkotlin/io/FilesKt;->appendText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 828
    nop

    .end local v0    # "$this$recordCoverWarning_u24lambda_u2488\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v1    # "$i$a$-runCatching-AudioDownloadService$recordCoverWarning$1\\1\\825\\0":I
    .end local v2    # "file\\1":Ljava/io/File;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 825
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

    .line 829
    :goto_0
    return-void
.end method

.method private final recordRealError(Ljava/lang/String;)V
    .locals 6
    .param p1, "message"    # Ljava/lang/String;

    .line 832
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .local v0, "$this$recordRealError_u24lambda_u2489\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v1, 0x0

    .line 833
    .local v1, "$i$a$-runCatching-AudioDownloadService$recordRealError$1\\1\\832\\0":I
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "avisos.txt"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 834
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy-MM-dd HH:mm:ss"

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 833
    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v4, v5}, Lkotlin/io/FilesKt;->appendText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 835
    nop

    .end local v0    # "$this$recordRealError_u24lambda_u2489\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v1    # "$i$a$-runCatching-AudioDownloadService$recordRealError$1\\1\\832\\0":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 832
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

    .line 836
    :goto_0
    return-void
.end method

.method private final reportDownloadError(Ljava/lang/Throwable;)V
    .locals 28
    .param p1, "error"    # Ljava/lang/Throwable;

    .line 484
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService;->friendlyError(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    .line 485
    .local v1, "message":Ljava/lang/String;
    iget-object v2, v0, Lbr/com/thomas/assistente/AudioDownloadService;->activeAudio:Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    .line 486
    .local v2, "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    const-string v3, ""

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getVideoId()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    move-object v6, v5

    .line 1180
    .local v6, "it\\1":Ljava/lang/String;
    const/4 v7, 0x0

    .line 486
    .local v7, "$i$a$-takeIf-AudioDownloadService$reportDownloadError$errorVideoId$1\\1\\486\\0":I
    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    .end local v6    # "it\\1":Ljava/lang/String;
    .end local v7    # "$i$a$-takeIf-AudioDownloadService$reportDownloadError$errorVideoId$1\\1\\486\\0":I
    if-nez v8, :cond_0

    goto :goto_0

    :cond_0
    move-object v5, v4

    :goto_0
    if-nez v5, :cond_4

    .line 487
    :cond_1
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getUrl()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_2
    move-object v5, v4

    :goto_1
    if-nez v5, :cond_3

    move-object v5, v3

    :cond_3
    invoke-direct {v0, v5}, Lbr/com/thomas/assistente/AudioDownloadService;->videoIdFrom(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 486
    :cond_4
    nop

    .line 488
    .local v5, "errorVideoId":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object v7, v6

    .local v7, "$this$reportDownloadError_u24lambda_u2455\\2":Ljava/lang/StringBuilder;
    const/4 v8, 0x0

    .line 489
    .local v8, "$i$a$-buildString-AudioDownloadService$reportDownloadError$detail$1\\2\\488\\0":I
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Motivo: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v10, 0xa

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 490
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_5

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v9

    :cond_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Mensagem da exce\u00e7\u00e3o: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 491
    invoke-static/range {p1 .. p1}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Exce\u00e7\u00e3o completa:\n"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 492
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_6

    move-object v9, v3

    :cond_6
    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v9

    .local v9, "$this$firstOrNull\\3":Lkotlin/sequences/Sequence;
    const/4 v11, 0x0

    .line 1222
    .local v11, "$i$f$firstOrNull\\3\\492":I
    invoke-interface {v9}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const/4 v14, 0x0

    if-eqz v13, :cond_8

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element\\3":Ljava/lang/Object;
    move-object v15, v13

    check-cast v15, Ljava/lang/String;

    .local v15, "it\\4":Ljava/lang/String;
    const/16 v16, 0x0

    .line 492
    .local v16, "$i$a$-firstOrNull-AudioDownloadService$reportDownloadError$detail$1$1\\4\\1222\\2":I
    move-object v10, v15

    check-cast v10, Ljava/lang/CharSequence;

    const-string v17, "Comando yt-dlp:"

    move-object/from16 v18, v2

    .end local v2    # "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .local v18, "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    move-object/from16 v2, v17

    check-cast v2, Ljava/lang/CharSequence;

    move-object/from16 v17, v3

    const/4 v3, 0x2

    invoke-static {v10, v2, v14, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    .line 1222
    .end local v15    # "it\\4":Ljava/lang/String;
    .end local v16    # "$i$a$-firstOrNull-AudioDownloadService$reportDownloadError$detail$1$1\\4\\1222\\2":I
    if-eqz v2, :cond_7

    goto :goto_3

    :cond_7
    move-object/from16 v3, v17

    move-object/from16 v2, v18

    const/16 v10, 0xa

    goto :goto_2

    .line 1223
    .end local v13    # "element\\3":Ljava/lang/Object;
    .end local v18    # "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .restart local v2    # "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    :cond_8
    move-object/from16 v18, v2

    move-object/from16 v17, v3

    .end local v2    # "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .restart local v18    # "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    move-object v13, v4

    .line 492
    .end local v9    # "$this$firstOrNull\\3":Lkotlin/sequences/Sequence;
    .end local v11    # "$i$f$firstOrNull\\3\\492":I
    :goto_3
    check-cast v13, Ljava/lang/String;

    if-nez v13, :cond_9

    const-string v13, "n\u00e3o dispon\u00edvel"

    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Comando yt-dlp: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 493
    iget-object v2, v0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegCommand:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Comando ffmpeg: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 494
    iget-object v2, v0, Lbr/com/thomas/assistente/AudioDownloadService;->lastCoverFfmpegExit:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "C\u00f3digo ffmpeg: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 495
    invoke-static/range {p1 .. p1}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v2

    const/16 v3, 0x14

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->takeLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Ljava/lang/Iterable;

    const-string v2, "\n"

    move-object/from16 v20, v2

    check-cast v20, Ljava/lang/CharSequence;

    const/16 v26, 0x3e

    const/16 v27, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v19 .. v27}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u00daltimas 20 linhas da sa\u00edda:\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v9, 0xa

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 496
    nop

    .line 488
    .end local v7    # "$this$reportDownloadError_u24lambda_u2455\\2":Ljava/lang/StringBuilder;
    .end local v8    # "$i$a$-buildString-AudioDownloadService$reportDownloadError$detail$1\\2\\488\\0":I
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 497
    .local v3, "detail":Ljava/lang/String;
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v7, "yyyy-MM-dd HH:mm:ss"

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v6, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v6, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    if-nez v5, :cond_a

    const-string v7, "desconhecido"

    goto :goto_4

    :cond_a
    move-object v7, v5

    :goto_4
    if-eqz v18, :cond_b

    invoke-virtual/range {v18 .. v18}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getTitle()Ljava/lang/String;

    move-result-object v8

    goto :goto_5

    :cond_b
    move-object v8, v4

    :goto_5
    if-nez v8, :cond_c

    move-object/from16 v8, v17

    :cond_c
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Data: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "\nvideoId: "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\nT\u00edtulo: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lbr/com/thomas/assistente/AudioDownloadService;->recordRealError(Ljava/lang/String;)V

    .line 498
    const-string v2, "audio_downloads"

    invoke-virtual {v0, v2, v14}, Lbr/com/thomas/assistente/AudioDownloadService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 499
    const-string v6, "last_error"

    invoke-interface {v2, v6, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v6, "last_error_detail"

    invoke-interface {v2, v6, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 498
    nop

    .line 500
    .local v2, "errorPrefs":Landroid/content/SharedPreferences$Editor;
    if-eqz v5, :cond_d

    move-object v6, v5

    .local v6, "it\\5":Ljava/lang/String;
    const/4 v7, 0x0

    .line 501
    .local v7, "$i$a$-let-AudioDownloadService$reportDownloadError$1\\5\\500\\0":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "error_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\n\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v8, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 500
    .end local v6    # "it\\5":Ljava/lang/String;
    .end local v7    # "$i$a$-let-AudioDownloadService$reportDownloadError$1\\5\\500\\0":I
    nop

    .line 503
    :cond_d
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 504
    new-instance v6, Landroid/content/Intent;

    const-string v7, "br.com.thomas.assistente.AUDIO_DOWNLOAD_ERROR"

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    .line 505
    const-string v7, "item_id"

    iget-object v8, v0, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    invoke-virtual {v6, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    .line 506
    const-string v7, "message"

    invoke-virtual {v6, v7, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    const-string v7, "detail"

    invoke-virtual {v6, v7, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    .line 507
    const-string v7, "video_id"

    invoke-virtual {v6, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    if-eqz v18, :cond_e

    invoke-virtual/range {v18 .. v18}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getTitle()Ljava/lang/String;

    move-result-object v4

    :cond_e
    const-string v7, "title"

    invoke-virtual {v6, v7, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 504
    invoke-virtual {v0, v4}, Lbr/com/thomas/assistente/AudioDownloadService;->sendBroadcast(Landroid/content/Intent;)V

    .line 508
    const-class v4, Landroid/app/NotificationManager;

    invoke-virtual {v0, v4}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/NotificationManager;

    .line 509
    iget-object v6, v0, Lbr/com/thomas/assistente/AudioDownloadService;->activeAudio:Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    invoke-direct {v0, v6, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->errorNotification(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v6

    .line 508
    const/16 v7, 0x323

    invoke-virtual {v4, v7, v6}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 510
    return-void
.end method

.method private final varargs runFfmpeg([Ljava/lang/String;)Lkotlin/Pair;
    .locals 9
    .param p1, "args"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 948
    nop

    .line 949
    :try_start_0
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    invoke-virtual {p0}, Lbr/com/thomas/assistente/AudioDownloadService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v2, p1

    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lbr/com/thomas/assistente/DownloadEngine;->runFfmpeg(Landroid/content/Context;[Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 948
    return-object v0

    .line 950
    :catch_0
    move-exception v0

    .line 951
    .local v0, "error":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    :cond_0
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 952
    nop

    .local v1, "$this$firstOrNull\\1":Lkotlin/sequences/Sequence;
    const/4 v3, 0x0

    .line 1292
    .local v3, "$i$f$firstOrNull\\1\\952":I
    invoke-interface {v1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element\\1":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Ljava/lang/String;

    .local v6, "it\\2":Ljava/lang/String;
    const/4 v7, 0x0

    .line 952
    .local v7, "$i$a$-firstOrNull-AudioDownloadService$runFfmpeg$firstError$1\\2\\1292\\0":I
    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    .line 1292
    .end local v6    # "it\\2":Ljava/lang/String;
    .end local v7    # "$i$a$-firstOrNull-AudioDownloadService$runFfmpeg$firstError$1\\2\\1292\\0":I
    if-nez v8, :cond_1

    goto :goto_0

    .line 1293
    .end local v5    # "element\\1":Ljava/lang/Object;
    :cond_2
    const/4 v5, 0x0

    .end local v1    # "$this$firstOrNull\\1":Lkotlin/sequences/Sequence;
    .end local v3    # "$i$f$firstOrNull\\1\\952":I
    :goto_0
    check-cast v5, Ljava/lang/String;

    .line 952
    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    move-object v2, v5

    .line 951
    :goto_1
    nop

    .line 953
    .local v2, "firstError":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FFmpeg falhou: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v4, v0

    check-cast v4, Ljava/lang/Throwable;

    const-string v5, "SomPlus"

    invoke-static {v5, v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 954
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 955
    throw v0
.end method

.method private final saveDownloadCover(Landroid/net/Uri;Ljava/lang/Long;Ljava/io/File;Ljava/lang/String;)V
    .locals 17
    .param p1, "publishedUri"    # Landroid/net/Uri;
    .param p2, "mediaId"    # Ljava/lang/Long;
    .param p3, "coverFile"    # Ljava/io/File;
    .param p4, "thumbnailUrl"    # Ljava/lang/String;

    .line 719
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v0

    check-cast v3, Ljava/util/List;

    .line 720
    .local v3, "reasons":Ljava/util/List;
    if-eqz p2, :cond_2

    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    .line 1180
    .local v4, "id\\1":J
    const/4 v0, 0x0

    .line 720
    .local v0, "$i$a$-let-AudioDownloadService$saveDownloadCover$track$1\\1\\720\\0":I
    invoke-direct/range {p0 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService;->publishedTrack(Landroid/net/Uri;)Lbr/com/thomas/assistente/Track;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    move-object v8, v6

    .line 1180
    .local v8, "it\\2":Lbr/com/thomas/assistente/Track;
    const/4 v9, 0x0

    .line 720
    .local v9, "$i$a$-takeIf-AudioDownloadService$saveDownloadCover$track$1$1\\2\\720\\1":I
    invoke-virtual {v8}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v10

    cmp-long v10, v10, v4

    if-nez v10, :cond_0

    const/4 v10, 0x1

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    .end local v8    # "it\\2":Lbr/com/thomas/assistente/Track;
    .end local v9    # "$i$a$-takeIf-AudioDownloadService$saveDownloadCover$track$1$1\\2\\720\\1":I
    :goto_0
    if-eqz v10, :cond_1

    goto :goto_1

    :cond_1
    move-object v6, v7

    .end local v0    # "$i$a$-let-AudioDownloadService$saveDownloadCover$track$1\\1\\720\\0":I
    .end local v4    # "id\\1":J
    :goto_1
    if-nez v6, :cond_3

    .line 721
    :cond_2
    invoke-direct/range {p0 .. p1}, Lbr/com/thomas/assistente/AudioDownloadService;->publishedTrack(Landroid/net/Uri;)Lbr/com/thomas/assistente/Track;

    move-result-object v6

    .line 720
    :cond_3
    nop

    .line 722
    .local v6, "track":Lbr/com/thomas/assistente/Track;
    if-nez v6, :cond_4

    .line 723
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ": arquivo publicado sem faixa consult\u00e1vel"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 724
    return-void

    .line 726
    :cond_4
    if-eqz p3, :cond_8

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 727
    nop

    .line 728
    :try_start_0
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 729
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    if-nez v0, :cond_5

    .line 730
    const-string v4, "imagem JPG inv\u00e1lida"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v7, p4

    goto :goto_2

    .line 731
    :cond_5
    sget-object v4, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    move-object v5, v1

    check-cast v5, Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v7, p4

    :try_start_1
    invoke-virtual {v4, v5, v6, v0, v7}, Lbr/com/thomas/assistente/DownloadedCoverStore;->save(Landroid/content/Context;Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 732
    sget-object v4, Lbr/com/thomas/assistente/CoverArt;->INSTANCE:Lbr/com/thomas/assistente/CoverArt;

    invoke-virtual {v6}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v8

    invoke-virtual {v4, v8, v9}, Lbr/com/thomas/assistente/CoverArt;->invalidate(J)V

    .line 733
    return-void

    .line 735
    :cond_6
    const-string v4, "falha ao gravar capa travada"

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .end local v0    # "bitmap":Landroid/graphics/Bitmap;
    :goto_2
    goto :goto_4

    .line 737
    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    move-object/from16 v7, p4

    .line 738
    .local v0, "error":Ljava/lang/Exception;
    :goto_3
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_7

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    :cond_7
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 726
    .end local v0    # "error":Ljava/lang/Exception;
    :cond_8
    move-object/from16 v7, p4

    .line 741
    :goto_4
    move-object v8, v3

    check-cast v8, Ljava/lang/Iterable;

    const-string v0, "; "

    move-object v9, v0

    check-cast v9, Ljava/lang/CharSequence;

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 1180
    const/4 v0, 0x0

    .line 741
    .local v0, "$i$a$-ifBlank-AudioDownloadService$saveDownloadCover$1\\3\\741\\0":I
    nop

    .end local v0    # "$i$a$-ifBlank-AudioDownloadService$saveDownloadCover$1\\3\\741\\0":I
    const-string v0, "nenhuma miniatura dispon\u00edvel"

    :cond_9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->recordCoverWarning(Ljava/lang/String;)V

    .line 742
    return-void
.end method

.method private final videoIdFrom(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "url"    # Ljava/lang/String;

    .line 850
    const-string v0, "getPathSegments(...)"

    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lbr/com/thomas/assistente/AudioDownloadService;

    .local v2, "$this$videoIdFrom_u24lambda_u2496\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v3, 0x0

    .line 851
    .local v3, "$i$a$-runCatching-AudioDownloadService$videoIdFrom$1\\1\\850\\0":I
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 852
    .local v4, "uri\\1":Landroid/net/Uri;
    const-string v5, "v"

    invoke-virtual {v4, v5}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    move-object v6, v5

    .line 1180
    .local v6, "it\\2":Ljava/lang/String;
    const/4 v7, 0x0

    .line 852
    .local v7, "$i$a$-takeIf-AudioDownloadService$videoIdFrom$1$1\\2\\852\\1":I
    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    .end local v6    # "it\\2":Ljava/lang/String;
    .end local v7    # "$i$a$-takeIf-AudioDownloadService$videoIdFrom$1$1\\2\\852\\1":I
    if-nez v8, :cond_0

    goto :goto_0

    :cond_0
    move-object v5, v1

    :goto_0
    if-nez v5, :cond_7

    .line 853
    :cond_1
    invoke-virtual {v4}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "toLowerCase(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v5, :cond_3

    .local v5, "host\\3":Ljava/lang/String;
    const/4 v6, 0x0

    .line 854
    .local v6, "$i$a$-let-AudioDownloadService$videoIdFrom$1$2\\3\\853\\1":I
    const-string v7, "youtu.be"

    const/4 v8, 0x0

    const/4 v9, 0x2

    invoke-static {v5, v7, v8, v9, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v4}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_2
    move-object v7, v1

    .line 853
    .end local v5    # "host\\3":Ljava/lang/String;
    .end local v6    # "$i$a$-let-AudioDownloadService$videoIdFrom$1$2\\3\\853\\1":I
    :goto_1
    move-object v5, v7

    goto :goto_2

    :cond_3
    move-object v5, v1

    .line 852
    :goto_2
    if-nez v5, :cond_7

    .line 856
    invoke-virtual {v4}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$firstOrNull\\4":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1286
    .local v6, "$i$f$firstOrNull\\4\\856":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element\\4":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    .local v9, "it\\5":Ljava/lang/String;
    const/4 v10, 0x0

    .line 856
    .local v10, "$i$a$-firstOrNull-AudioDownloadService$videoIdFrom$1$3\\5\\1286\\1":I
    const-string v11, "shorts"

    invoke-static {v9, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    .line 1286
    .end local v9    # "it\\5":Ljava/lang/String;
    .end local v10    # "$i$a$-firstOrNull-AudioDownloadService$videoIdFrom$1$3\\5\\1286\\1":I
    if-eqz v11, :cond_4

    goto :goto_3

    .line 1287
    .end local v8    # "element\\4":Ljava/lang/Object;
    :cond_5
    move-object v8, v1

    .line 856
    .end local v5    # "$this$firstOrNull\\4":Ljava/lang/Iterable;
    .end local v6    # "$i$f$firstOrNull\\4\\856":I
    :goto_3
    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_6

    .local v8, "marker\\6":Ljava/lang/String;
    const/4 v5, 0x0

    .line 857
    .local v5, "$i$a$-let-AudioDownloadService$videoIdFrom$1$4\\6\\856\\1":I
    invoke-virtual {v4}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v6, v0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 856
    .end local v5    # "$i$a$-let-AudioDownloadService$videoIdFrom$1$4\\6\\856\\1":I
    .end local v8    # "marker\\6":Ljava/lang/String;
    move-object v5, v0

    goto :goto_4

    :cond_6
    move-object v5, v1

    .line 858
    :cond_7
    :goto_4
    nop

    .line 850
    .end local v2    # "$this$videoIdFrom_u24lambda_u2496\\1":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v3    # "$i$a$-runCatching-AudioDownloadService$videoIdFrom$1\\1\\850\\0":I
    .end local v4    # "uri\\1":Landroid/net/Uri;
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 859
    :goto_5
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_6

    :cond_8
    move-object v1, v0

    :goto_6
    check-cast v1, Ljava/lang/String;

    return-object v1
.end method

.method private final writeAudioTags(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
    .locals 18
    .param p1, "source"    # Ljava/io/File;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "artist"    # Ljava/lang/String;
    .param p4, "dir"    # Ljava/io/File;

    .line 914
    invoke-static/range {p1 .. p1}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "mp3"

    invoke-static {v0, v2, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "m4a"

    .line 915
    .local v2, "ext":Ljava/lang/String;
    :goto_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "som-tagged."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v3, p4

    invoke-direct {v0, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 916
    .local v0, "target":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    .line 917
    nop

    .line 916
    nop

    .line 917
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "title="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v4, p2

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 916
    nop

    .line 917
    nop

    .line 916
    nop

    .line 917
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "artist="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v5, p3

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 916
    nop

    .line 918
    nop

    .line 916
    nop

    .line 918
    nop

    .line 916
    nop

    .line 918
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v17

    const-string v4, "-y"

    const-string v5, "-i"

    const-string v7, "-map"

    const-string v8, "0:a"

    const-string v9, "-c:a"

    const-string v10, "copy"

    const-string v11, "-metadata"

    const-string v13, "-metadata"

    const-string v15, "-metadata"

    const-string v16, "album=Som+"

    filled-new-array/range {v4 .. v17}, [Ljava/lang/String;

    move-result-object v1

    .line 916
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 919
    .local v1, "args":Ljava/util/List;
    move-object v4, v1

    check-cast v4, Ljava/util/Collection;

    .local v4, "$this$toTypedArray\\1":Ljava/util/Collection;
    const/4 v5, 0x0

    .line 1290
    .local v5, "$i$f$toTypedArray\\1\\919":I
    move-object v6, v4

    .line 1291
    .local v6, "this_\\1":Ljava/util/Collection;
    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    .line 919
    .end local v4    # "$this$toTypedArray\\1":Ljava/util/Collection;
    .end local v5    # "$i$f$toTypedArray\\1\\919":I
    .end local v6    # "this_\\1":Ljava/util/Collection;
    check-cast v4, [Ljava/lang/String;

    array-length v5, v4

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    move-object/from16 v5, p0

    invoke-direct {v5, v4}, Lbr/com/thomas/assistente/AudioDownloadService;->runFfmpeg([Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v4

    invoke-virtual {v4}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .local v6, "status":I
    invoke-virtual {v4}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 920
    .local v4, "output":Ljava/lang/String;
    if-nez v6, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-eqz v7, :cond_1

    .line 922
    return-object v0

    .line 920
    :cond_1
    new-instance v7, Ljava/lang/IllegalStateException;

    .line 921
    const/16 v8, 0x1f4

    invoke-static {v4, v8}, Lkotlin/text/StringsKt;->takeLast(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "N\u00e3o foi poss\u00edvel gravar as etiquetas: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v7
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 48
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 5

    .line 1164
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 1165
    nop

    .line 1166
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 1167
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Downloads em andamento"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const-string v4, "audio_downloads_progress"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    move-object v2, v1

    .local v2, "$this$onCreate_u24lambda_u24109\\1":Landroid/app/NotificationChannel;
    const/4 v3, 0x0

    .line 1168
    .local v3, "$i$a$-apply-AudioDownloadService$onCreate$1\\1\\1167\\0":I
    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 1169
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 1170
    nop

    .line 1167
    .end local v2    # "$this$onCreate_u24lambda_u24109\\1":Landroid/app/NotificationChannel;
    .end local v3    # "$i$a$-apply-AudioDownloadService$onCreate$1\\1\\1167\\0":I
    nop

    .line 1166
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 1172
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 1173
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Downloads conclu\u00eddos"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x3

    const-string v4, "audio_downloads_complete"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 1172
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 1176
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 1110
    iget-object v0, p0, Lbr/com/thomas/assistente/AudioDownloadService;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 1111
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 1112
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 23
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .line 51
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v0, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v0

    :goto_0
    const/4 v4, 0x2

    if-eqz v3, :cond_1c

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v5

    const-string v6, "cancelado"

    const-string v7, "activeConnections"

    const-string v8, "item_id"

    const-string v9, "queued"

    const/4 v10, 0x1

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_10

    :sswitch_0
    const-string v0, "br.com.thomas.assistente.CANCEL_AUDIO_DOWNLOAD_ITEMS"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_10

    .line 67
    :cond_1
    const-string v0, "cancel_item_ids"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_2
    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v3

    .line 68
    .local v3, "ids":Ljava/util/Set;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 69
    iput-boolean v10, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    .line 70
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach\\10":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1187
    .local v7, "$i$f$forEach\\10\\70":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element\\10":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Ljava/net/HttpURLConnection;

    .local v11, "it\\11":Ljava/net/HttpURLConnection;
    const/4 v12, 0x0

    .line 70
    .local v12, "$i$a$-forEach-AudioDownloadService$onStartCommand$5\\11\\1187\\0":I
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$onStartCommand_u24lambda_u247_u24lambda_u246\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v13, 0x0

    .line 70
    .local v13, "$i$a$-runCatching-AudioDownloadService$onStartCommand$5$1\\12\\70\\11":I
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$onStartCommand_u24lambda_u247_u24lambda_u246\\12":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v13    # "$i$a$-runCatching-AudioDownloadService$onStartCommand$5$1\\12\\70\\11":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v13, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1187
    .end local v11    # "it\\11":Ljava/net/HttpURLConnection;
    .end local v12    # "$i$a$-forEach-AudioDownloadService$onStartCommand$5\\11\\1187\\0":I
    :goto_2
    nop

    .end local v10    # "element\\10":Ljava/lang/Object;
    goto :goto_1

    .line 1188
    :cond_3
    nop

    .line 71
    .end local v5    # "$this$forEach\\10":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach\\10\\70":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 72
    :cond_4
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$onStartCommand_u24lambda_u248\\13":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v5, 0x0

    .line 72
    .local v5, "$i$a$-runCatching-AudioDownloadService$onStartCommand$6\\13\\72\\0":I
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v7

    iget-object v8, v0, Lbr/com/thomas/assistente/AudioDownloadService;->processId:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/yausername/youtubedl_android/YoutubeDL;->destroyProcessById(Ljava/lang/String;)Z

    move-result v7

    .end local v0    # "$this$onStartCommand_u24lambda_u248\\13":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v5    # "$i$a$-runCatching-AudioDownloadService$onStartCommand$6\\13\\72\\0":I
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    :cond_5
    :goto_3
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->queued:Ljava/util/List;

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter\\14":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1189
    .local v5, "$i$f$filter\\14\\74":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination\\15":Ljava/util/Collection;
    move-object v8, v0

    .local v8, "$this$filterTo\\15":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1190
    .local v10, "$i$f$filterTo\\15\\1189":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_6
    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element\\15":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    .local v13, "it\\16":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    const/4 v14, 0x0

    .line 74
    .local v14, "$i$a$-filter-AudioDownloadService$onStartCommand$removed$2\\16\\1190\\0":I
    invoke-virtual {v13}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getId()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v3, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    .line 1190
    .end local v13    # "it\\16":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .end local v14    # "$i$a$-filter-AudioDownloadService$onStartCommand$removed$2\\16\\1190\\0":I
    if-eqz v13, :cond_6

    invoke-interface {v7, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1191
    .end local v12    # "element\\15":Ljava/lang/Object;
    :cond_7
    nop

    .end local v7    # "destination\\15":Ljava/util/Collection;
    .end local v8    # "$this$filterTo\\15":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filterTo\\15\\1189":I
    check-cast v7, Ljava/util/List;

    .line 1189
    nop

    .line 74
    .end local v0    # "$this$filter\\14":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filter\\14\\74":I
    nop

    .line 75
    .local v7, "removed":Ljava/util/List;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->queued:Ljava/util/List;

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda2;

    invoke-direct {v5, v3}, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda2;-><init>(Ljava/util/Set;)V

    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 76
    move-object v0, v7

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach\\17":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1192
    .local v5, "$i$f$forEach\\17\\76":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\17":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    .local v10, "it\\18":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    const/4 v11, 0x0

    .line 76
    .local v11, "$i$a$-forEach-AudioDownloadService$onStartCommand$8\\18\\1192\\0":I
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v10, v6}, Lbr/com/thomas/assistente/AudioDownloadService;->addHistoryEvent(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;)V

    .line 1192
    .end local v10    # "it\\18":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .end local v11    # "$i$a$-forEach-AudioDownloadService$onStartCommand$8\\18\\1192\\0":I
    nop

    .end local v9    # "element\\17":Ljava/lang/Object;
    goto :goto_5

    .line 1193
    :cond_8
    nop

    .line 77
    .end local v0    # "$this$forEach\\17":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach\\17\\76":I
    invoke-direct {v1}, Lbr/com/thomas/assistente/AudioDownloadService;->broadcastQueue()V

    .end local v3    # "ids":Ljava/util/Set;
    .end local v7    # "removed":Ljava/util/List;
    goto/16 :goto_10

    .line 51
    :sswitch_1
    const-string v5, "br.com.thomas.assistente.DOWNLOAD_AUDIO"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    goto/16 :goto_10

    .line 80
    :cond_9
    const-string v3, "url"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_a

    return v4

    :cond_a
    move-object v13, v3

    .line 81
    .local v13, "url":Ljava/lang/String;
    nop

    .line 82
    invoke-virtual {v2, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_b

    .line 83
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "toString(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v3

    goto :goto_6

    .line 82
    :cond_b
    move-object v12, v3

    .line 84
    :goto_6
    nop

    .line 85
    const-string v3, "title"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, ""

    if-nez v3, :cond_c

    move-object v3, v5

    :cond_c
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 1180
    const/4 v3, 0x0

    .line 85
    .local v3, "$i$a$-ifBlank-AudioDownloadService$onStartCommand$item$1\\19\\85\\0":I
    nop

    .end local v3    # "$i$a$-ifBlank-AudioDownloadService$onStartCommand$item$1\\19\\85\\0":I
    const-string v3, "\u00c1udio"

    :cond_d
    move-object v14, v3

    check-cast v14, Ljava/lang/String;

    .line 86
    const-string v3, "thumbnail"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 87
    const-string v3, "channel"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_e

    move-object/from16 v16, v5

    goto :goto_7

    :cond_e
    move-object/from16 v16, v3

    .line 88
    :goto_7
    const-string v3, "platform"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_f

    move-object/from16 v17, v5

    goto :goto_8

    :cond_f
    move-object/from16 v17, v3

    .line 89
    :goto_8
    const-string v3, "duration"

    const-wide/16 v6, 0x0

    invoke-virtual {v2, v3, v6, v7}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v18

    .line 90
    const-string v3, "output_format"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_10

    move-object v3, v5

    :cond_10
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_11

    .line 1180
    const/4 v3, 0x0

    .line 90
    .local v3, "$i$a$-ifBlank-AudioDownloadService$onStartCommand$item$2\\20\\90\\0":I
    nop

    .end local v3    # "$i$a$-ifBlank-AudioDownloadService$onStartCommand$item$2\\20\\90\\0":I
    const-string v3, "m4a"

    :cond_11
    move-object/from16 v20, v3

    check-cast v20, Ljava/lang/String;

    .line 91
    const-string v3, "video_id"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 92
    const-string v3, "origin"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_12

    move-object v3, v5

    :cond_12
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_13

    .line 1180
    const/4 v3, 0x0

    .line 92
    .local v3, "$i$a$-ifBlank-AudioDownloadService$onStartCommand$item$3\\21\\92\\0":I
    nop

    .end local v3    # "$i$a$-ifBlank-AudioDownloadService$onStartCommand$item$3\\21\\92\\0":I
    const-string v3, "link"

    :cond_13
    move-object/from16 v22, v3

    check-cast v22, Ljava/lang/String;

    .line 81
    new-instance v11, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    invoke-direct/range {v11 .. v22}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    .local v11, "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    iget-boolean v3, v1, Lbr/com/thomas/assistente/AudioDownloadService;->workerRunning:Z

    const/4 v6, 0x0

    if-nez v3, :cond_14

    .line 94
    iput v6, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchTotal:I

    .line 95
    iput v6, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchDone:I

    .line 96
    iput v6, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchProcessed:I

    .line 97
    iput-object v5, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedTitle:Ljava/lang/String;

    .line 98
    iput-object v5, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedArtist:Ljava/lang/String;

    .line 99
    iput-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->lastCompletedCover:Landroid/graphics/Bitmap;

    .line 100
    const-class v3, Landroid/app/NotificationManager;

    invoke-virtual {v1, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationManager;

    .line 101
    const/16 v5, 0x323

    invoke-virtual {v3, v5}, Landroid/app/NotificationManager;->cancel(I)V

    .line 102
    const-class v3, Landroid/app/NotificationManager;

    invoke-virtual {v1, v3}, Lbr/com/thomas/assistente/AudioDownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationManager;

    .line 103
    const/16 v5, 0x324

    invoke-virtual {v3, v5}, Landroid/app/NotificationManager;->cancel(I)V

    .line 105
    :cond_14
    iget-object v3, v1, Lbr/com/thomas/assistente/AudioDownloadService;->queued:Ljava/util/List;

    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    iget v3, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchTotal:I

    add-int/2addr v3, v10

    iput v3, v1, Lbr/com/thomas/assistente/AudioDownloadService;->batchTotal:I

    .line 107
    const-string v3, "esperando"

    invoke-direct {v1, v11, v3, v6}, Lbr/com/thomas/assistente/AudioDownloadService;->publishQueueState(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;I)V

    .line 108
    const/16 v3, 0x322

    invoke-direct {v1, v11, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->progressNotification(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/Integer;)Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lbr/com/thomas/assistente/AudioDownloadService;->startForeground(ILandroid/app/Notification;)V

    .line 109
    invoke-direct {v1}, Lbr/com/thomas/assistente/AudioDownloadService;->broadcastQueue()V

    .line 110
    iget-boolean v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->workerRunning:Z

    if-nez v0, :cond_1c

    .line 111
    iput-boolean v10, v1, Lbr/com/thomas/assistente/AudioDownloadService;->workerRunning:Z

    .line 112
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda3;

    invoke-direct {v3, v1}, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda3;-><init>(Lbr/com/thomas/assistente/AudioDownloadService;)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_10

    .line 51
    .end local v11    # "item":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .end local v13    # "url":Ljava/lang/String;
    :sswitch_2
    const-string v0, "br.com.thomas.assistente.CANCEL_AUDIO_DOWNLOAD"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 53
    invoke-virtual {v2, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 54
    .local v3, "id":Ljava/lang/String;
    if-eqz v3, :cond_19

    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeItemId:Ljava/lang/String;

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_b

    .line 60
    :cond_15
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->queued:Ljava/util/List;

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter\\5":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1182
    .local v5, "$i$f$filter\\5\\60":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination\\6":Ljava/util/Collection;
    move-object v8, v0

    .local v8, "$this$filterTo\\6":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1183
    .local v10, "$i$f$filterTo\\6\\1182":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_16
    :goto_9
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_17

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element\\6":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    .local v13, "it\\7":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    const/4 v14, 0x0

    .line 60
    .local v14, "$i$a$-filter-AudioDownloadService$onStartCommand$removed$1\\7\\1183\\0":I
    invoke-virtual {v13}, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;->getId()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    .line 1183
    .end local v13    # "it\\7":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .end local v14    # "$i$a$-filter-AudioDownloadService$onStartCommand$removed$1\\7\\1183\\0":I
    if-eqz v13, :cond_16

    invoke-interface {v7, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 1184
    .end local v12    # "element\\6":Ljava/lang/Object;
    :cond_17
    nop

    .end local v7    # "destination\\6":Ljava/util/Collection;
    .end local v8    # "$this$filterTo\\6":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filterTo\\6\\1182":I
    check-cast v7, Ljava/util/List;

    .line 1182
    nop

    .line 60
    .end local v0    # "$this$filter\\5":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filter\\5\\60":I
    nop

    .line 61
    .local v7, "removed":Ljava/util/List;
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->queued:Ljava/util/List;

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda1;

    invoke-direct {v5, v3}, Lbr/com/thomas/assistente/AudioDownloadService$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 62
    move-object v0, v7

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach\\8":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1185
    .local v5, "$i$f$forEach\\8\\62":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_18

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\8":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;

    .local v10, "it\\9":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    const/4 v11, 0x0

    .line 62
    .local v11, "$i$a$-forEach-AudioDownloadService$onStartCommand$4\\9\\1185\\0":I
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v10, v6}, Lbr/com/thomas/assistente/AudioDownloadService;->addHistoryEvent(Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;Ljava/lang/String;)V

    .line 1185
    .end local v10    # "it\\9":Lbr/com/thomas/assistente/AudioDownloadService$QueuedAudio;
    .end local v11    # "$i$a$-forEach-AudioDownloadService$onStartCommand$4\\9\\1185\\0":I
    nop

    .end local v9    # "element\\8":Ljava/lang/Object;
    goto :goto_a

    .line 1186
    :cond_18
    goto :goto_f

    .line 55
    .end local v0    # "$this$forEach\\8":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach\\8\\62":I
    .end local v7    # "removed":Ljava/util/List;
    :cond_19
    :goto_b
    iput-boolean v10, v1, Lbr/com/thomas/assistente/AudioDownloadService;->cancelled:Z

    .line 56
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->activeConnections:Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach\\1":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1179
    .local v6, "$i$f$forEach\\1\\56":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element\\1":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/net/HttpURLConnection;

    .local v9, "it\\2":Ljava/net/HttpURLConnection;
    const/4 v10, 0x0

    .line 56
    .local v10, "$i$a$-forEach-AudioDownloadService$onStartCommand$1\\2\\1179\\0":I
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$onStartCommand_u24lambda_u241_u24lambda_u240\\3":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v11, 0x0

    .line 56
    .local v11, "$i$a$-runCatching-AudioDownloadService$onStartCommand$1$1\\3\\56\\2":I
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .end local v0    # "$this$onStartCommand_u24lambda_u241_u24lambda_u240\\3":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v11    # "$i$a$-runCatching-AudioDownloadService$onStartCommand$1$1\\3\\56\\2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_d

    :catchall_2
    move-exception v0

    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1179
    .end local v9    # "it\\2":Ljava/net/HttpURLConnection;
    .end local v10    # "$i$a$-forEach-AudioDownloadService$onStartCommand$1\\2\\1179\\0":I
    :goto_d
    nop

    .end local v8    # "element\\1":Ljava/lang/Object;
    goto :goto_c

    .line 1181
    :cond_1a
    nop

    .line 57
    .end local v5    # "$this$forEach\\1":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach\\1\\56":I
    iget-object v0, v1, Lbr/com/thomas/assistente/AudioDownloadService;->segmentExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 58
    :cond_1b
    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/AudioDownloadService;

    .line 1180
    .local v0, "$this$onStartCommand_u24lambda_u242\\4":Lbr/com/thomas/assistente/AudioDownloadService;
    const/4 v5, 0x0

    .line 58
    .local v5, "$i$a$-runCatching-AudioDownloadService$onStartCommand$2\\4\\58\\0":I
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v6

    iget-object v7, v0, Lbr/com/thomas/assistente/AudioDownloadService;->processId:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lcom/yausername/youtubedl_android/YoutubeDL;->destroyProcessById(Ljava/lang/String;)Z

    move-result v6

    .end local v0    # "$this$onStartCommand_u24lambda_u242\\4":Lbr/com/thomas/assistente/AudioDownloadService;
    .end local v5    # "$i$a$-runCatching-AudioDownloadService$onStartCommand$2\\4\\58\\0":I
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_e

    :catchall_3
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_e
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 64
    :goto_f
    invoke-direct {v1}, Lbr/com/thomas/assistente/AudioDownloadService;->broadcastQueue()V

    .line 116
    .end local v3    # "id":Ljava/lang/String;
    :cond_1c
    :goto_10
    return v4

    :sswitch_data_0
    .sparse-switch
        -0x412c83f6 -> :sswitch_2
        0xf8a3b0b -> :sswitch_1
        0x508d1f2b -> :sswitch_0
    .end sparse-switch
.end method
