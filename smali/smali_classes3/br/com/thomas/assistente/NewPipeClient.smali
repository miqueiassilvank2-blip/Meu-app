.class public final Lbr/com/thomas/assistente/NewPipeClient;
.super Ljava/lang/Object;
.source "NewPipeClient.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNewPipeClient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NewPipeClient.kt\nbr/com/thomas/assistente/NewPipeClient\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,98:1\n1#2:99\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u001aB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u0011\u001a\u00020\u0012J\u0010\u0010\u0013\u001a\u00020\u00122\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0015J\u0018\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\r2\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u0019R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lbr/com/thomas/assistente/NewPipeClient;",
        "",
        "<init>",
        "()V",
        "initExecutor",
        "Ljava/util/concurrent/ExecutorService;",
        "kotlin.jvm.PlatformType",
        "initStarted",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "initDone",
        "Ljava/util/concurrent/CountDownLatch;",
        "cache",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
        "Lorg/schabi/newpipe/extractor/stream/StreamInfo;",
        "initError",
        "",
        "initializeAsync",
        "",
        "awaitInitialized",
        "timeoutSeconds",
        "",
        "getInfo",
        "url",
        "refresh",
        "",
        "BrowserDownloader",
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
.field public static final INSTANCE:Lbr/com/thomas/assistente/NewPipeClient;

.field private static final cache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lorg/schabi/newpipe/extractor/stream/StreamInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final initDone:Ljava/util/concurrent/CountDownLatch;

.field private static volatile initError:Ljava/lang/Throwable;

.field private static final initExecutor:Ljava/util/concurrent/ExecutorService;

.field private static final initStarted:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public static synthetic $r8$lambda$tk3v8qjEaIU8FrUt3ZylIbP-kTQ()V
    .locals 0

    invoke-static {}, Lbr/com/thomas/assistente/NewPipeClient;->initializeAsync$lambda$0()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lbr/com/thomas/assistente/NewPipeClient;

    invoke-direct {v0}, Lbr/com/thomas/assistente/NewPipeClient;-><init>()V

    sput-object v0, Lbr/com/thomas/assistente/NewPipeClient;->INSTANCE:Lbr/com/thomas/assistente/NewPipeClient;

    .line 21
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lbr/com/thomas/assistente/NewPipeClient;->initExecutor:Ljava/util/concurrent/ExecutorService;

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lbr/com/thomas/assistente/NewPipeClient;->initStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 23
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    sput-object v0, Lbr/com/thomas/assistente/NewPipeClient;->initDone:Ljava/util/concurrent/CountDownLatch;

    .line 24
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lbr/com/thomas/assistente/NewPipeClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic awaitInitialized$default(Lbr/com/thomas/assistente/NewPipeClient;JILjava/lang/Object;)V
    .locals 0

    .line 40
    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const-wide/16 p1, 0xf

    :cond_0
    invoke-virtual {p0, p1, p2}, Lbr/com/thomas/assistente/NewPipeClient;->awaitInitialized(J)V

    return-void
.end method

.method public static synthetic getInfo$default(Lbr/com/thomas/assistente/NewPipeClient;Ljava/lang/String;ZILjava/lang/Object;)Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .locals 0

    .line 48
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lbr/com/thomas/assistente/NewPipeClient;->getInfo(Ljava/lang/String;Z)Lorg/schabi/newpipe/extractor/stream/StreamInfo;

    move-result-object p0

    return-object p0
.end method

.method private static final initializeAsync$lambda$0()V
    .locals 4

    .line 30
    nop

    .line 31
    :try_start_0
    new-instance v0, Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader;

    invoke-direct {v0}, Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader;-><init>()V

    check-cast v0, Lorg/schabi/newpipe/extractor/downloader/Downloader;

    new-instance v1, Lorg/schabi/newpipe/extractor/localization/Localization;

    const-string v2, "pt"

    const-string v3, "BR"

    invoke-direct {v1, v2, v3}, Lorg/schabi/newpipe/extractor/localization/Localization;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lorg/schabi/newpipe/extractor/NewPipe;->init(Lorg/schabi/newpipe/extractor/downloader/Downloader;Lorg/schabi/newpipe/extractor/localization/Localization;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 32
    :catchall_0
    move-exception v0

    .line 33
    .local v0, "error":Ljava/lang/Throwable;
    :try_start_1
    sput-object v0, Lbr/com/thomas/assistente/NewPipeClient;->initError:Ljava/lang/Throwable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 35
    .end local v0    # "error":Ljava/lang/Throwable;
    :goto_0
    sget-object v0, Lbr/com/thomas/assistente/NewPipeClient;->initDone:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 36
    nop

    .line 37
    return-void

    .line 35
    :catchall_1
    move-exception v0

    sget-object v1, Lbr/com/thomas/assistente/NewPipeClient;->initDone:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    throw v0
.end method


# virtual methods
.method public final awaitInitialized(J)V
    .locals 4
    .param p1, "timeoutSeconds"    # J

    .line 41
    invoke-virtual {p0}, Lbr/com/thomas/assistente/NewPipeClient;->initializeAsync()V

    .line 42
    sget-object v0, Lbr/com/thomas/assistente/NewPipeClient;->initDone:Ljava/util/concurrent/CountDownLatch;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1, p2, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 45
    sget-object v0, Lbr/com/thomas/assistente/NewPipeClient;->initError:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    .line 46
    return-void

    .line 99
    .local v0, "it\\1":Ljava/lang/Throwable;
    :cond_0
    const/4 v1, 0x0

    .line 45
    .local v1, "$i$a$-let-NewPipeClient$awaitInitialized$1\\1\\45\\0":I
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Falha ao inicializar NewPipe Extractor."

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 43
    .end local v0    # "it\\1":Ljava/lang/Throwable;
    .end local v1    # "$i$a$-let-NewPipeClient$awaitInitialized$1\\1\\45\\0":I
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Inicializa\u00e7\u00e3o do NewPipe excedeu o tempo limite."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getInfo(Ljava/lang/String;Z)Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .locals 5
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "refresh"    # Z

    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    const-wide/16 v0, 0x1e

    invoke-virtual {p0, v0, v1}, Lbr/com/thomas/assistente/NewPipeClient;->awaitInitialized(J)V

    .line 50
    if-nez p2, :cond_0

    sget-object v0, Lbr/com/thomas/assistente/NewPipeClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/schabi/newpipe/extractor/stream/StreamInfo;

    if-eqz v0, :cond_0

    .line 99
    .local v0, "it\\1":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    const/4 v1, 0x0

    .line 50
    .local v1, "$i$a$-let-NewPipeClient$getInfo$1\\1\\50\\0":I
    return-object v0

    .line 51
    .end local v0    # "it\\1":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    .end local v1    # "$i$a$-let-NewPipeClient$getInfo$1\\1\\50\\0":I
    :cond_0
    const/4 v1, 0x0
    :retry_info
    :try_start_info
    invoke-static {p1}, Lorg/schabi/newpipe/extractor/stream/StreamInfo;->getInfo(Ljava/lang/String;)Lorg/schabi/newpipe/extractor/stream/StreamInfo;

    move-result-object v0
    :try_end_info
    .catch Ljava/net/SocketException; {:try_start_info .. :try_end_info} :catch_socket

    goto :info_ready

    :catch_socket
    move-exception v0
    add-int/lit8 v1, v1, 0x1
    const/4 v2, 0x3
    if-ge v1, v2, :throw_socket

    const/16 v2, 0x1f4
    mul-int/2addr v2, v1
    int-to-long v2, v2
    :try_start_sleep
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_sleep
    .catch Ljava/lang/InterruptedException; {:try_start_sleep .. :try_end_sleep} :catch_interrupted
    goto :retry_info

    :catch_interrupted
    move-exception v4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/Thread;->interrupt()V
    goto :retry_info

    :throw_socket
    throw v0

    :info_ready

    .line 52
    .local v0, "info":Lorg/schabi/newpipe/extractor/stream/StreamInfo;
    sget-object v1, Lbr/com/thomas/assistente/NewPipeClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final initializeAsync()V
    .locals 3

    .line 28
    sget-object v0, Lbr/com/thomas/assistente/NewPipeClient;->initStarted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 29
    :cond_0
    sget-object v0, Lbr/com/thomas/assistente/NewPipeClient;->initExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lbr/com/thomas/assistente/NewPipeClient$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lbr/com/thomas/assistente/NewPipeClient$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 38
    return-void
.end method
