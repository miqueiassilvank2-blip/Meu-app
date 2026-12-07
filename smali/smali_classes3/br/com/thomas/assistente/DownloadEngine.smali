.class public final Lbr/com/thomas/assistente/DownloadEngine;
.super Ljava/lang/Object;
.source "DownloadEngine.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDownloadEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DownloadEngine.kt\nbr/com/thomas/assistente/DownloadEngine\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 4 ReadWrite.kt\nkotlin/io/TextStreamsKt\n*L\n1#1,130:1\n1#2:131\n1#2:135\n183#3,2:132\n1321#3,2:136\n57#4:134\n*S KotlinDebug\n*F\n+ 1 DownloadEngine.kt\nbr/com/thomas/assistente/DownloadEngine\n*L\n71#1:135\n32#1:132,2\n72#1:136,2\n71#1:134\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0010\t\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J3\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00070\u00142\u0006\u0010\u0011\u001a\u00020\u00122\u0012\u0010\u0016\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00070\u0017\"\u00020\u0007\u00a2\u0006\u0002\u0010\u0018J5\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00070\u00142\u0006\u0010\u0011\u001a\u00020\u00122\u0012\u0010\u0016\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00070\u0017\"\u00020\u0007H\u0002\u00a2\u0006\u0002\u0010\u0018J\u000e\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u001b\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u001c\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u0007J6\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020\u00072\u001e\u0010%\u001a\u001a\u0012\u0004\u0012\u00020\'\u0012\u0004\u0012\u00020(\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00100&J\u0018\u0010)\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010*\u001a\u00020\u0007J\u000e\u0010+\u001a\u00020(2\u0006\u0010\u001d\u001a\u00020\u001eR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0008\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u0007@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000c\u001a\n \u000e*\u0004\u0018\u00010\r0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006,"
    }
    d2 = {
        "Lbr/com/thomas/assistente/DownloadEngine;",
        "",
        "<init>",
        "()V",
        "initialized",
        "",
        "value",
        "",
        "ffmpegCheck",
        "getFfmpegCheck",
        "()Ljava/lang/String;",
        "ffmpegFailedReason",
        "updater",
        "Ljava/util/concurrent/ExecutorService;",
        "kotlin.jvm.PlatformType",
        "initializeInBackground",
        "",
        "context",
        "Landroid/content/Context;",
        "runFfmpeg",
        "Lkotlin/Pair;",
        "",
        "args",
        "",
        "(Landroid/content/Context;[Ljava/lang/String;)Lkotlin/Pair;",
        "runFfmpegUnchecked",
        "initialize",
        "updateIfOnline",
        "updateInBackground",
        "info",
        "Lcom/yausername/youtubedl_android/mapper/VideoInfo;",
        "url",
        "execute",
        "Lcom/yausername/youtubedl_android/YoutubeDLResponse;",
        "request",
        "Lcom/yausername/youtubedl_android/YoutubeDLRequest;",
        "processId",
        "progress",
        "Lkotlin/Function3;",
        "",
        "",
        "stringProperty",
        "getter",
        "duration",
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
.field public static final INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

.field private static volatile ffmpegCheck:Ljava/lang/String;

.field private static volatile ffmpegFailedReason:Ljava/lang/String;

.field private static volatile initialized:Z

.field private static final updater:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$-TjDixYQt5X7XsiwMSK_iXtndjc(Ljava/lang/Process;Ljava/lang/StringBuilder;)V
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/DownloadEngine;->runFfmpegUnchecked$lambda$8(Ljava/lang/Process;Ljava/lang/StringBuilder;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DEovl-hFWJplEjAe4Jf3lQLw7Kg(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lbr/com/thomas/assistente/DownloadEngine;->updateInBackground$lambda$11(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$liV-0Ag63LaZIDaPuJGT767e2RM(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lbr/com/thomas/assistente/DownloadEngine;->initializeInBackground$lambda$2(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lvK2DQTMtoWdGNWBigHNm6FgH8U(Ljava/io/File;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lbr/com/thomas/assistente/DownloadEngine;->runFfmpegUnchecked$lambda$4(Ljava/io/File;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lbr/com/thomas/assistente/DownloadEngine;

    invoke-direct {v0}, Lbr/com/thomas/assistente/DownloadEngine;-><init>()V

    sput-object v0, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    .line 15
    const-string v0, "ffmpeg: teste pendente"

    sput-object v0, Lbr/com/thomas/assistente/DownloadEngine;->ffmpegCheck:Ljava/lang/String;

    .line 18
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lbr/com/thomas/assistente/DownloadEngine;->updater:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final initializeInBackground$lambda$2(Landroid/content/Context;)V
    .locals 15
    .param p0, "$context"    # Landroid/content/Context;

    .line 22
    const-string v0, "Teste ffmpeg falhou: "

    const-string v1, "getApplicationContext(...)"

    const-string v2, "\n"

    const-string v3, "avisos.txt"

    const-string v4, ")"

    .line 23
    const/4 v5, 0x2

    const/4 v6, 0x0

    :try_start_0
    sget-object v7, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Lbr/com/thomas/assistente/DownloadEngine;->initialize(Landroid/content/Context;)V

    .line 24
    sget-object v7, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "-version"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v8, v1}, Lbr/com/thomas/assistente/DownloadEngine;->runFfmpegUnchecked(Landroid/content/Context;[Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v1

    .line 25
    .local v1, "result":Lkotlin/Pair;
    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v7

    invoke-static {v7}, Lkotlin/sequences/SequencesKt;->firstOrNull(Lkotlin/sequences/Sequence;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_0

    const-string v7, ""

    .line 26
    .local v7, "version":Ljava/lang/String;
    :cond_0
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    if-nez v8, :cond_1

    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 27
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ffmpeg: funciona ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sput-object v8, Lbr/com/thomas/assistente/DownloadEngine;->ffmpegCheck:Ljava/lang/String;

    .line 28
    new-instance v8, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    invoke-direct {v8, v9, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 29
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Teste ffmpeg: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 28
    invoke-static {v8, v9, v6, v5, v6}, Lkotlin/io/FilesKt;->appendText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    goto/16 :goto_1

    .line 31
    :cond_1
    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v8

    .line 32
    nop

    .local v8, "$this$firstOrNull\\1":Lkotlin/sequences/Sequence;
    const/4 v9, 0x0

    .line 132
    .local v9, "$i$f$firstOrNull\\1\\32":I
    invoke-interface {v8}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element\\1":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    .local v12, "it\\2":Ljava/lang/String;
    const/4 v13, 0x0

    .line 32
    .local v13, "$i$a$-firstOrNull-DownloadEngine$initializeInBackground$1$1\\2\\132\\0":I
    move-object v14, v12

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    .line 132
    .end local v12    # "it\\2":Ljava/lang/String;
    .end local v13    # "$i$a$-firstOrNull-DownloadEngine$initializeInBackground$1$1\\2\\132\\0":I
    if-nez v14, :cond_2

    goto :goto_0

    .line 133
    .end local v11    # "element\\1":Ljava/lang/Object;
    :cond_3
    move-object v11, v6

    .line 32
    .end local v8    # "$this$firstOrNull\\1":Lkotlin/sequences/Sequence;
    .end local v9    # "$i$f$firstOrNull\\1\\32":I
    :goto_0
    check-cast v11, Ljava/lang/String;

    .line 31
    if-nez v11, :cond_4

    .line 32
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "c\u00f3digo "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 31
    :cond_4
    sput-object v11, Lbr/com/thomas/assistente/DownloadEngine;->ffmpegFailedReason:Ljava/lang/String;

    .line 33
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ffmpeg: N\u00c3O funciona (c\u00f3digo "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sput-object v8, Lbr/com/thomas/assistente/DownloadEngine;->ffmpegCheck:Ljava/lang/String;

    .line 34
    new-instance v8, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    invoke-direct {v8, v9, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 35
    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 34
    invoke-static {v8, v9, v6, v5, v6}, Lkotlin/io/FilesKt;->appendText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v1    # "result":Lkotlin/Pair;
    .end local v7    # "version":Ljava/lang/String;
    goto :goto_1

    .line 37
    :catch_0
    move-exception v1

    .line 38
    .local v1, "error":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_5

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    :cond_5
    sput-object v7, Lbr/com/thomas/assistente/DownloadEngine;->ffmpegFailedReason:Ljava/lang/String;

    .line 39
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ffmpeg: N\u00c3O funciona ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lbr/com/thomas/assistente/DownloadEngine;->ffmpegCheck:Ljava/lang/String;

    .line 40
    sget-object v4, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    :try_start_1
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 131
    .local v4, "$this$initializeInBackground_u24lambda_u242_u24lambda_u241\\3":Lbr/com/thomas/assistente/DownloadEngine;
    const/4 v7, 0x0

    .line 40
    .local v7, "$i$a$-runCatching-DownloadEngine$initializeInBackground$1$2\\3\\40\\0":I
    new-instance v8, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    invoke-direct {v8, v9, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 41
    move-object v3, v1

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v3}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 40
    invoke-static {v8, v0, v6, v5, v6}, Lkotlin/io/FilesKt;->appendText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 41
    nop

    .end local v4    # "$this$initializeInBackground_u24lambda_u242_u24lambda_u241\\3":Lbr/com/thomas/assistente/DownloadEngine;
    .end local v7    # "$i$a$-runCatching-DownloadEngine$initializeInBackground$1$2\\3\\40\\0":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 40
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .end local v1    # "error":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method private final varargs runFfmpegUnchecked(Landroid/content/Context;[Ljava/lang/String;)Lkotlin/Pair;
    .locals 21
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "args"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 52
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 53
    .local v1, "app":Landroid/content/Context;
    new-instance v0, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v3, "libffmpeg.so"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v0

    .line 54
    .local v2, "binary":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "youtubedl-android/packages"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v0

    .line 55
    .local v3, "packages":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    const-string v4, "python"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v0

    .line 56
    .local v4, "python":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    const-string v5, "ffmpeg"

    invoke-direct {v0, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v0

    .line 57
    .local v5, "ffmpeg":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    const-string v6, "aria2c"

    invoke-direct {v0, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v6, v0

    .line 58
    .local v6, "aria2c":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    move-object/from16 v7, p2

    invoke-static {v0, v7}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;[Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    .line 59
    .local v8, "command":Ljava/util/List;
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-direct {v0, v8}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v9

    .line 60
    .local v9, "builder":Ljava/lang/ProcessBuilder;
    invoke-virtual {v9}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v10

    .line 61
    .local v10, "env":Ljava/util/Map;
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v0, "LD_LIBRARY_PATH"

    filled-new-array {v4, v5, v6}, [Ljava/io/File;

    move-result-object v11

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Ljava/lang/Iterable;

    .line 62
    const-string v11, ":"

    move-object v13, v11

    check-cast v13, Ljava/lang/CharSequence;

    new-instance v18, Lbr/com/thomas/assistente/DownloadEngine$$ExternalSyntheticLambda1;

    invoke-direct/range {v18 .. v18}, Lbr/com/thomas/assistente/DownloadEngine$$ExternalSyntheticLambda1;-><init>()V

    const/16 v19, 0x1e

    const/16 v20, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v12 .. v20}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 61
    invoke-interface {v10, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    const-string v0, "PATH"

    const-string v11, "PATH"

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-nez v11, :cond_0

    const-string v11, ""

    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, ":"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    const-string v0, "SSL_CERT_FILE"

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/usr/etc/tls/cert.pem"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    const-string v0, "PYTHONHOME"

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/usr"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    const-string v0, "HOME"

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/usr"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    const-string v0, "TMPDIR"

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    invoke-virtual {v9}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v11

    .line 69
    .local v11, "process":Ljava/lang/Process;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v12, v0

    .line 70
    .local v12, "output":Ljava/lang/StringBuilder;
    new-instance v0, Ljava/lang/Thread;

    new-instance v13, Lbr/com/thomas/assistente/DownloadEngine$$ExternalSyntheticLambda2;

    invoke-direct {v13, v11, v12}, Lbr/com/thomas/assistente/DownloadEngine$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Process;Ljava/lang/StringBuilder;)V

    invoke-direct {v0, v13}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    move-object v13, v0

    .line 75
    .local v13, "reader":Ljava/lang/Thread;
    invoke-virtual {v13}, Ljava/lang/Thread;->start()V

    .line 76
    const-wide/16 v14, 0x78

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v11, v14, v15, v0}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v14

    .line 77
    .local v14, "finished":Z
    if-nez v14, :cond_2

    .line 78
    invoke-virtual {v11}, Ljava/lang/Process;->destroy()V

    .line 79
    move-object v15, v1

    .end local v1    # "app":Landroid/content/Context;
    .local v15, "app":Landroid/content/Context;
    const-wide/16 v0, 0x2

    move-object/from16 v16, v2

    .end local v2    # "binary":Ljava/io/File;
    .local v16, "binary":Ljava/io/File;
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v11, v0, v1, v2}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 80
    invoke-virtual {v11}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 81
    :cond_1
    invoke-virtual {v11}, Ljava/lang/Process;->waitFor()I

    .line 82
    const-wide/16 v0, 0x7d0

    invoke-virtual {v13, v0, v1}, Ljava/lang/Thread;->join(J)V

    .line 83
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {v11}, Ljava/lang/Process;->exitValue()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v3

    .end local v3    # "packages":Ljava/io/File;
    .local v17, "packages":Ljava/io/File;
    const-string v3, "ffmpeg excedeu 120 segundos (c\u00f3digo "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ").\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    .end local v15    # "app":Landroid/content/Context;
    .end local v16    # "binary":Ljava/io/File;
    .end local v17    # "packages":Ljava/io/File;
    .restart local v1    # "app":Landroid/content/Context;
    .restart local v2    # "binary":Ljava/io/File;
    .restart local v3    # "packages":Ljava/io/File;
    :cond_2
    move-object v15, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    .end local v1    # "app":Landroid/content/Context;
    .end local v2    # "binary":Ljava/io/File;
    .end local v3    # "packages":Ljava/io/File;
    .restart local v15    # "app":Landroid/content/Context;
    .restart local v16    # "binary":Ljava/io/File;
    .restart local v17    # "packages":Ljava/io/File;
    invoke-virtual {v13}, Ljava/lang/Thread;->join()V

    .line 86
    invoke-virtual {v11}, Ljava/lang/Process;->exitValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    monitor-enter v12

    .line 131
    const/4 v1, 0x0

    .line 86
    .local v1, "$i$a$-synchronized-DownloadEngine$runFfmpegUnchecked$2\\1\\86\\0":I
    :try_start_0
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v1    # "$i$a$-synchronized-DownloadEngine$runFfmpegUnchecked$2\\1\\86\\0":I
    monitor-exit v12

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v12

    throw v0
.end method

.method private static final runFfmpegUnchecked$lambda$4(Ljava/io/File;)Ljava/lang/CharSequence;
    .locals 2
    .param p0, "it"    # Ljava/io/File;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/usr/lib"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private static final runFfmpegUnchecked$lambda$8(Ljava/lang/Process;Ljava/lang/StringBuilder;)V
    .locals 17
    .param p0, "$process"    # Ljava/lang/Process;
    .param p1, "$output"    # Ljava/lang/StringBuilder;

    .line 71
    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const-string v2, "getInputStream(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v0, v3, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    if-eqz v0, :cond_0

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v0

    :goto_0
    check-cast v3, Ljava/io/Reader;

    .local v3, "$this$useLines\\1":Ljava/io/Reader;
    const/4 v4, 0x0

    .line 134
    .local v4, "$i$f$useLines\\1\\71":I
    instance-of v0, v3, Ljava/io/BufferedReader;

    if-eqz v0, :cond_1

    move-object v0, v3

    check-cast v0, Ljava/io/BufferedReader;

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    :goto_1
    move-object v2, v0

    check-cast v2, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v2

    check-cast v0, Ljava/io/BufferedReader;

    move-object v5, v0

    .line 135
    .local v5, "it\\1":Ljava/io/BufferedReader;
    const/4 v6, 0x0

    .line 134
    .local v6, "$i$a$-use-TextStreamsKt$useLines$1\\2\\135\\1":I
    invoke-static {v5}, Lkotlin/io/TextStreamsKt;->lineSequence(Ljava/io/BufferedReader;)Lkotlin/sequences/Sequence;

    move-result-object v0

    move-object v7, v0

    .local v7, "lines\\3":Lkotlin/sequences/Sequence;
    const/4 v8, 0x0

    .line 72
    .local v8, "$i$a$-useLines-DownloadEngine$runFfmpegUnchecked$reader$1$1\\3\\134\\0":I
    move-object v9, v7

    .local v9, "$this$forEach\\4":Lkotlin/sequences/Sequence;
    const/4 v10, 0x0

    .line 136
    .local v10, "$i$f$forEach\\4\\72":I
    invoke-interface {v9}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element\\4":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    .local v12, "it\\5":Ljava/lang/String;
    const/4 v13, 0x0

    .line 72
    .local v13, "$i$a$-forEach-DownloadEngine$runFfmpegUnchecked$reader$1$1$1\\5\\136\\3":I
    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 131
    const/4 v14, 0x0

    .line 72
    .local v14, "$i$a$-synchronized-DownloadEngine$runFfmpegUnchecked$reader$1$1$1$1\\6\\72\\5":I
    :try_start_1
    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v16, v0

    const/16 v0, 0xa

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .end local v14    # "$i$a$-synchronized-DownloadEngine$runFfmpegUnchecked$reader$1$1$1$1\\6\\72\\5":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit p1

    .line 136
    .end local v12    # "it\\5":Ljava/lang/String;
    .end local v13    # "$i$a$-forEach-DownloadEngine$runFfmpegUnchecked$reader$1$1$1\\5\\136\\3":I
    move-object/from16 v0, v16

    .end local v11    # "element\\4":Ljava/lang/Object;
    goto :goto_2

    .line 72
    .restart local v11    # "element\\4":Ljava/lang/Object;
    .restart local v12    # "it\\5":Ljava/lang/String;
    .restart local v13    # "$i$a$-forEach-DownloadEngine$runFfmpegUnchecked$reader$1$1$1\\5\\136\\3":I
    :catchall_0
    move-exception v0

    monitor-exit p1

    .end local v3    # "$this$useLines\\1":Ljava/io/Reader;
    .end local v4    # "$i$f$useLines\\1\\71":I
    .end local p0    # "$process":Ljava/lang/Process;
    .end local p1    # "$output":Ljava/lang/StringBuilder;
    throw v0

    .line 137
    .end local v11    # "element\\4":Ljava/lang/Object;
    .end local v12    # "it\\5":Ljava/lang/String;
    .end local v13    # "$i$a$-forEach-DownloadEngine$runFfmpegUnchecked$reader$1$1$1\\5\\136\\3":I
    .restart local v3    # "$this$useLines\\1":Ljava/io/Reader;
    .restart local v4    # "$i$f$useLines\\1\\71":I
    .restart local p0    # "$process":Ljava/lang/Process;
    .restart local p1    # "$output":Ljava/lang/StringBuilder;
    :cond_2
    nop

    .line 73
    .end local v9    # "$this$forEach\\4":Lkotlin/sequences/Sequence;
    .end local v10    # "$i$f$forEach\\4\\72":I
    nop

    .end local v7    # "lines\\3":Lkotlin/sequences/Sequence;
    .end local v8    # "$i$a$-useLines-DownloadEngine$runFfmpegUnchecked$reader$1$1\\3\\134\\0":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 134
    .end local v5    # "it\\1":Ljava/io/BufferedReader;
    .end local v6    # "$i$a$-use-TextStreamsKt$useLines$1\\2\\135\\1":I
    const/4 v0, 0x0

    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 74
    .end local v3    # "$this$useLines\\1":Ljava/io/Reader;
    .end local v4    # "$i$f$useLines\\1\\71":I
    return-void

    .line 134
    .restart local v3    # "$this$useLines\\1":Ljava/io/Reader;
    .restart local v4    # "$i$f$useLines\\1\\71":I
    :catchall_1
    move-exception v0

    move-object v5, v0

    .end local v3    # "$this$useLines\\1":Ljava/io/Reader;
    .end local v4    # "$i$f$useLines\\1\\71":I
    .end local p0    # "$process":Ljava/lang/Process;
    .end local p1    # "$output":Ljava/lang/StringBuilder;
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .restart local v3    # "$this$useLines\\1":Ljava/io/Reader;
    .restart local v4    # "$i$f$useLines\\1\\71":I
    .restart local p0    # "$process":Ljava/lang/Process;
    .restart local p1    # "$output":Ljava/lang/StringBuilder;
    :catchall_2
    move-exception v0

    invoke-static {v2, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static final updateInBackground$lambda$11(Landroid/content/Context;)V
    .locals 4
    .param p0, "$context"    # Landroid/content/Context;

    .line 114
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->INSTANCE:Lbr/com/thomas/assistente/DownloadEngine;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 131
    .local v0, "$this$updateInBackground_u24lambda_u2411_u24lambda_u2410\\1":Lbr/com/thomas/assistente/DownloadEngine;
    const/4 v1, 0x0

    .line 114
    .local v1, "$i$a$-runCatching-DownloadEngine$updateInBackground$1$1\\1\\114\\0":I
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getApplicationContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lbr/com/thomas/assistente/DownloadEngine;->updateIfOnline(Landroid/content/Context;)V

    .end local v0    # "$this$updateInBackground_u24lambda_u2411_u24lambda_u2410\\1":Lbr/com/thomas/assistente/DownloadEngine;
    .end local v1    # "$i$a$-runCatching-DownloadEngine$updateInBackground$1$1\\1\\114\\0":I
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


# virtual methods
.method public final duration(Lcom/yausername/youtubedl_android/mapper/VideoInfo;)J
    .locals 8
    .param p1, "info"    # Lcom/yausername/youtubedl_android/mapper/VideoInfo;

    const-string v0, "info"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    const-wide/16 v0, 0x0

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lbr/com/thomas/assistente/DownloadEngine;

    .line 131
    .local v2, "$this$duration_u24lambda_u2413\\1":Lbr/com/thomas/assistente/DownloadEngine;
    const/4 v3, 0x0

    .line 128
    .local v3, "$i$a$-runCatching-DownloadEngine$duration$1\\1\\128\\0":I
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getDuration"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v4, p1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_0

    check-cast v4, Ljava/lang/Number;

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    goto :goto_1

    :cond_1
    move-wide v4, v0

    .end local v2    # "$this$duration_u24lambda_u2413\\1":Lbr/com/thomas/assistente/DownloadEngine;
    .end local v3    # "$i$a$-runCatching-DownloadEngine$duration$1\\1\\128\\0":I
    :goto_1
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :goto_2
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v2, v0

    :cond_2
    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public final declared-synchronized execute(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)Lcom/yausername/youtubedl_android/YoutubeDLResponse;
    .locals 1
    .param p1, "request"    # Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .param p2, "processId"    # Ljava/lang/String;
    .param p3, "progress"    # Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yausername/youtubedl_android/YoutubeDLRequest;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Ljava/lang/Float;",
            "-",
            "Ljava/lang/Long;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/yausername/youtubedl_android/YoutubeDLResponse;"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    const-string v0, "request"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "processId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "progress"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/yausername/youtubedl_android/YoutubeDL;->execute(Lcom/yausername/youtubedl_android/YoutubeDLRequest;Ljava/lang/String;Lkotlin/jvm/functions/Function3;)Lcom/yausername/youtubedl_android/YoutubeDLResponse;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 122
    .end local p0    # "this":Lbr/com/thomas/assistente/DownloadEngine;
    .end local p1    # "request":Lcom/yausername/youtubedl_android/YoutubeDLRequest;
    .end local p2    # "processId":Ljava/lang/String;
    .end local p3    # "progress":Lkotlin/jvm/functions/Function3;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final getFfmpegCheck()Ljava/lang/String;
    .locals 1

    .line 15
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->ffmpegCheck:Ljava/lang/String;

    return-object v0
.end method

.method public final declared-synchronized info(Ljava/lang/String;)Lcom/yausername/youtubedl_android/mapper/VideoInfo;
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 118
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInfo(Ljava/lang/String;)Lcom/yausername/youtubedl_android/mapper/VideoInfo;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 118
    .end local p0    # "this":Lbr/com/thomas/assistente/DownloadEngine;
    .end local p1    # "url":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized initialize(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    sget-boolean v0, Lbr/com/thomas/assistente/DownloadEngine;->initialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 92
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/yausername/youtubedl_android/YoutubeDL;->init(Landroid/content/Context;)V

    .line 93
    invoke-static {}, Lcom/yausername/ffmpeg/FFmpeg;->getInstance()Lcom/yausername/ffmpeg/FFmpeg;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/yausername/ffmpeg/FFmpeg;->init(Landroid/content/Context;)V

    .line 94
    const/4 v0, 0x1

    sput-boolean v0, Lbr/com/thomas/assistente/DownloadEngine;->initialized:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 95
    monitor-exit p0

    return-void

    .line 90
    .end local p0    # "this":Lbr/com/thomas/assistente/DownloadEngine;
    .end local p1    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final initializeInBackground(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->updater:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lbr/com/thomas/assistente/DownloadEngine$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lbr/com/thomas/assistente/DownloadEngine$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 44
    return-void
.end method

.method public final varargs runFfmpeg(Landroid/content/Context;[Ljava/lang/String;)Lkotlin/Pair;
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "args"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 47
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "args"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->ffmpegFailedReason:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 48
    array-length v0, p2

    invoke-static {p2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lbr/com/thomas/assistente/DownloadEngine;->runFfmpegUnchecked(Landroid/content/Context;[Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v0

    return-object v0

    .line 131
    .local v0, "it\\1":Ljava/lang/String;
    :cond_0
    const/4 v1, 0x0

    .line 47
    .local v1, "$i$a$-let-DownloadEngine$runFfmpeg$1\\1\\47\\0":I
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "FFmpeg indispon\u00edvel: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final stringProperty(Lcom/yausername/youtubedl_android/mapper/VideoInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "info"    # Lcom/yausername/youtubedl_android/mapper/VideoInfo;
    .param p2, "getter"    # Ljava/lang/String;

    const-string v0, "info"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "getter"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lbr/com/thomas/assistente/DownloadEngine;

    .line 131
    .local v1, "$this$stringProperty_u24lambda_u2412\\1":Lbr/com/thomas/assistente/DownloadEngine;
    const/4 v2, 0x0

    .line 125
    .local v2, "$i$a$-runCatching-DownloadEngine$stringProperty$1\\1\\125\\0":I
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v3, p2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v0

    .end local v1    # "$this$stringProperty_u24lambda_u2412\\1":Lbr/com/thomas/assistente/DownloadEngine;
    .end local v2    # "$i$a$-runCatching-DownloadEngine$stringProperty$1\\1\\125\\0":I
    :goto_0
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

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

    :goto_1
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_2

    :cond_1
    move-object v0, v1

    :goto_2
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final declared-synchronized updateIfOnline(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    const-string v0, "audio_downloads"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 100
    .local v0, "prefs":Landroid/content/SharedPreferences;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "last_ytdlp_update"

    const-wide/16 v4, 0x0

    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x5265c00

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    monitor-exit p0

    return-void

    .line 101
    :cond_0
    :try_start_1
    const-string v1, "connectivity"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.net.ConnectivityManager"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 102
    .local v1, "manager":Landroid/net/ConnectivityManager;
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_1

    monitor-exit p0

    return-void

    .line 103
    .local v2, "network":Landroid/net/Network;
    :cond_1
    :try_start_2
    invoke-virtual {v1, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v3, :cond_2

    monitor-exit p0

    return-void

    .line 104
    .local v3, "capabilities":Landroid/net/NetworkCapabilities;
    :cond_2
    const/16 v4, 0xc

    :try_start_3
    invoke-virtual {v3, v4}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v4, :cond_3

    monitor-exit p0

    return-void

    .line 105
    :cond_3
    nop

    .line 106
    :try_start_4
    invoke-static {}, Lcom/yausername/youtubedl_android/YoutubeDL;->getInstance()Lcom/yausername/youtubedl_android/YoutubeDL;

    move-result-object v4

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "getApplicationContext(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$NIGHTLY;->INSTANCE:Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel$NIGHTLY;

    check-cast v6, Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;

    invoke-virtual {v4, v5, v6}, Lcom/yausername/youtubedl_android/YoutubeDL;->updateYoutubeDL(Landroid/content/Context;Lcom/yausername/youtubedl_android/YoutubeDL$UpdateChannel;)Lcom/yausername/youtubedl_android/YoutubeDL$UpdateStatus;

    .line 107
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "last_ytdlp_update"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-interface {v4, v5, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    .line 108
    .end local p0    # "this":Lbr/com/thomas/assistente/DownloadEngine;
    :catch_0
    move-exception v4

    .line 111
    :goto_0
    monitor-exit p0

    return-void

    .line 98
    .end local v0    # "prefs":Landroid/content/SharedPreferences;
    .end local v1    # "manager":Landroid/net/ConnectivityManager;
    .end local v2    # "network":Landroid/net/Network;
    .end local v3    # "capabilities":Landroid/net/NetworkCapabilities;
    .end local p1    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public final executeUpdateTask(Ljava/lang/Runnable;)V
    .locals 2

    :try_start_0
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->updater:Ljava/util/concurrent/ExecutorService;
    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method public final updateInBackground(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    sget-object v0, Lbr/com/thomas/assistente/DownloadEngine;->updater:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lbr/com/thomas/assistente/DownloadEngine$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lbr/com/thomas/assistente/DownloadEngine$$ExternalSyntheticLambda3;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 115
    return-void
.end method
