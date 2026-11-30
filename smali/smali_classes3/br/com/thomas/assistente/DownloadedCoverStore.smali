.class public final Lbr/com/thomas/assistente/DownloadedCoverStore;
.super Ljava/lang/Object;
.source "DownloadedCoverStore.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDownloadedCoverStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DownloadedCoverStore.kt\nbr/com/thomas/assistente/DownloadedCoverStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 5 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 6 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,159:1\n1#2:160\n183#3,2:161\n774#4:163\n865#4,2:164\n1878#4,3:166\n1208#4,2:169\n1236#4,4:171\n774#4:175\n865#4,2:176\n1869#4,2:178\n774#4:180\n865#4,2:181\n1563#4:183\n1634#4,3:184\n1761#4,3:190\n1869#4,2:194\n18#5:187\n3919#6:188\n4434#6:189\n4435#6:193\n*S KotlinDebug\n*F\n+ 1 DownloadedCoverStore.kt\nbr/com/thomas/assistente/DownloadedCoverStore\n*L\n42#1:161,2\n55#1:163\n55#1:164,2\n58#1:166,3\n122#1:169,2\n122#1:171,4\n123#1:175\n123#1:176,2\n123#1:178,2\n135#1:180\n135#1:181,2\n135#1:183\n135#1:184,3\n138#1:190,3\n139#1:194,2\n136#1:187\n137#1:188\n137#1:189\n137#1:193\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u0018\u0010\n\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0008\u001a\u00020\tJ\u0018\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0008\u001a\u00020\tJ\u0018\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0008\u001a\u00020\tJ:\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u000b\u001a\u00020\u000c2*\u0010\u0013\u001a&\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u0015\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\t0\u0016\u0012\u0004\u0012\u00020\u00120\u0014J(\u0010\u0017\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0005J\u000e\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u000b\u001a\u00020\u000cJ\u0010\u0010\u001c\u001a\u00020\u000e2\u0006\u0010\u000b\u001a\u00020\u000cH\u0002J\u0018\u0010\u001d\u001a\u00020\u00122\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u001e\u001a\u00020\u000eH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lbr/com/thomas/assistente/DownloadedCoverStore;",
        "",
        "<init>",
        "()V",
        "PREFS",
        "",
        "isDownloaded",
        "",
        "track",
        "Lbr/com/thomas/assistente/Track;",
        "stableKey",
        "context",
        "Landroid/content/Context;",
        "entry",
        "Lorg/json/JSONObject;",
        "file",
        "Ljava/io/File;",
        "recoverIfEmpty",
        "",
        "progress",
        "Lkotlin/Function4;",
        "",
        "",
        "save",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "link",
        "migrate",
        "read",
        "write",
        "index",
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
.field public static final INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

.field private static final PREFS:Ljava/lang/String; = "downloaded_cover_migration"


# direct methods
.method public static synthetic $r8$lambda$NP8rUhcHq7UTKCYdIcZh-s-fIBo(B)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lbr/com/thomas/assistente/DownloadedCoverStore;->stableKey$lambda$2$lambda$1$lambda$0(B)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OKR7gOaG6DzOKjlZFPkHjqm6KEk(Landroid/content/SharedPreferences;Landroid/content/Context;Lkotlin/jvm/functions/Function4;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lbr/com/thomas/assistente/DownloadedCoverStore;->recoverIfEmpty$lambda$14(Landroid/content/SharedPreferences;Landroid/content/Context;Lkotlin/jvm/functions/Function4;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WnRobSSV7RUHnJd-m8tbYq6AFFs(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/DownloadedCoverStore;->migrate$lambda$29(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pKIXmKHRXz7dRAPX1G5tsU-ktjw(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/DownloadedCoverStore;->file$lambda$7$lambda$4(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lbr/com/thomas/assistente/DownloadedCoverStore;

    invoke-direct {v0}, Lbr/com/thomas/assistente/DownloadedCoverStore;-><init>()V

    sput-object v0, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final file$lambda$7$lambda$4(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1
    .param p0, "$index"    # Lorg/json/JSONObject;
    .param p1, "it"    # Ljava/lang/String;

    .line 41
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private static final migrate$lambda$29(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .locals 26
    .param p0, "$context"    # Landroid/content/Context;
    .param p1, "$prefs"    # Landroid/content/SharedPreferences;

    .line 121
    move-object/from16 v1, p0

    sget-object v0, Lbr/com/thomas/assistente/MusicLibrary;->INSTANCE:Lbr/com/thomas/assistente/MusicLibrary;

    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/MusicLibrary;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 122
    .local v2, "tracks":Ljava/util/List;
    sget-object v0, Lbr/com/thomas/assistente/RecentDownloadStore;->INSTANCE:Lbr/com/thomas/assistente/RecentDownloadStore;

    invoke-virtual {v0, v1}, Lbr/com/thomas/assistente/RecentDownloadStore;->read(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$associateBy\\1":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 169
    .local v3, "$i$f$associateBy\\1\\122":I
    const/16 v4, 0xa

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v5

    const/16 v6, 0x10

    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    .line 170
    .local v5, "capacity\\1":I
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6, v5}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v6, Ljava/util/Map;

    .local v6, "destination\\2":Ljava/util/Map;
    move-object v7, v0

    .local v7, "$this$associateByTo\\2":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 171
    .local v8, "$i$f$associateByTo\\2\\170":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 172
    .local v10, "element\\2":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lbr/com/thomas/assistente/RecentDownload;

    .local v11, "it\\3":Lbr/com/thomas/assistente/RecentDownload;
    const/4 v12, 0x0

    .line 122
    .local v12, "$i$a$-associateBy-DownloadedCoverStore$migrate$1$history$1\\3\\172\\0":I
    invoke-virtual {v11}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v11

    .line 172
    .end local v11    # "it\\3":Lbr/com/thomas/assistente/RecentDownload;
    .end local v12    # "$i$a$-associateBy-DownloadedCoverStore$migrate$1$history$1\\3\\172\\0":I
    invoke-interface {v6, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 174
    .end local v10    # "element\\2":Ljava/lang/Object;
    :cond_0
    nop

    .line 170
    .end local v6    # "destination\\2":Ljava/util/Map;
    .end local v7    # "$this$associateByTo\\2":Ljava/lang/Iterable;
    .end local v8    # "$i$f$associateByTo\\2\\170":I
    nop

    .line 122
    .end local v0    # "$this$associateBy\\1":Ljava/lang/Iterable;
    .end local v3    # "$i$f$associateBy\\1\\122":I
    .end local v5    # "capacity\\1":I
    nop

    .line 123
    .local v6, "history":Ljava/util/Map;
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter\\4":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 175
    .local v3, "$i$f$filter\\4\\123":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination\\5":Ljava/util/Collection;
    move-object v7, v0

    .local v7, "$this$filterTo\\5":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 176
    .local v8, "$i$f$filterTo\\5\\175":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element\\5":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lbr/com/thomas/assistente/Track;

    .local v11, "it\\6":Lbr/com/thomas/assistente/Track;
    const/4 v12, 0x0

    .line 123
    .local v12, "$i$a$-filter-DownloadedCoverStore$migrate$1$1\\6\\176\\0":I
    sget-object v13, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    invoke-virtual {v13, v11}, Lbr/com/thomas/assistente/DownloadedCoverStore;->isDownloaded(Lbr/com/thomas/assistente/Track;)Z

    move-result v11

    .line 176
    .end local v11    # "it\\6":Lbr/com/thomas/assistente/Track;
    .end local v12    # "$i$a$-filter-DownloadedCoverStore$migrate$1$1\\6\\176\\0":I
    if-eqz v11, :cond_1

    invoke-interface {v5, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 177
    .end local v10    # "element\\5":Ljava/lang/Object;
    :cond_2
    nop

    .end local v5    # "destination\\5":Ljava/util/Collection;
    .end local v7    # "$this$filterTo\\5":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo\\5\\175":I
    check-cast v5, Ljava/util/List;

    .line 175
    nop

    .end local v0    # "$this$filter\\4":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter\\4\\123":I
    check-cast v5, Ljava/lang/Iterable;

    .line 123
    nop

    .local v5, "$this$forEach\\7":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 178
    .local v3, "$i$f$forEach\\7\\123":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v8, 0x0

    if-eqz v0, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element\\7":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lbr/com/thomas/assistente/Track;

    .local v11, "track\\8":Lbr/com/thomas/assistente/Track;
    const/4 v12, 0x0

    .line 124
    .local v12, "$i$a$-forEach-DownloadedCoverStore$migrate$1$2\\8\\178\\0":I
    invoke-virtual {v11}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbr/com/thomas/assistente/RecentDownload;

    if-nez v0, :cond_3

    goto :goto_5

    :cond_3
    move-object v13, v0

    .line 125
    .local v13, "recent\\8":Lbr/com/thomas/assistente/RecentDownload;
    invoke-virtual {v13}, Lbr/com/thomas/assistente/RecentDownload;->getThumbnail()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_5

    :cond_4
    move-object v14, v0

    .line 126
    .local v14, "url\\8":Ljava/lang/String;
    sget-object v0, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    :try_start_0
    sget-object v15, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v15, v0

    .local v15, "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422\\9":Lbr/com/thomas/assistente/DownloadedCoverStore;
    const/16 v16, 0x0

    .line 127
    .local v16, "$i$a$-runCatching-DownloadedCoverStore$migrate$1$2$1\\9\\126\\8":I
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v14}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object/from16 v17, v0

    .local v17, "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422_u24lambda_u2420\\10":Ljava/net/URLConnection;
    const/16 v18, 0x0

    .line 128
    .local v18, "$i$a$-apply-DownloadedCoverStore$migrate$1$2$1$bytes$1\\10\\127\\9":I
    const/16 v4, 0x2710

    move-object/from16 v9, v17

    .end local v17    # "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422_u24lambda_u2420\\10":Ljava/net/URLConnection;
    .local v9, "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422_u24lambda_u2420\\10":Ljava/net/URLConnection;
    invoke-virtual {v9, v4}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {v9, v4}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 129
    nop

    .line 127
    .end local v9    # "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422_u24lambda_u2420\\10":Ljava/net/URLConnection;
    .end local v18    # "$i$a$-apply-DownloadedCoverStore$migrate$1$2$1$bytes$1\\10\\127\\9":I
    nop

    .line 129
    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v4

    check-cast v0, Ljava/io/InputStream;

    .line 160
    .local v0, "it\\11":Ljava/io/InputStream;
    const/4 v9, 0x0

    .line 129
    .local v9, "$i$a$-use-DownloadedCoverStore$migrate$1$2$1$bytes$2\\11\\129\\9":I
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v17
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it\\11":Ljava/io/InputStream;
    .end local v9    # "$i$a$-use-DownloadedCoverStore$migrate$1$2$1$bytes$2\\11\\129\\9":I
    :try_start_2
    invoke-static {v4, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 127
    move-object/from16 v0, v17

    .line 130
    .local v0, "bytes\\9":[B
    array-length v4, v0

    const/4 v8, 0x0

    invoke-static {v0, v8, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_5

    .line 131
    goto :goto_3

    .line 132
    .local v4, "bitmap\\9":Landroid/graphics/Bitmap;
    :cond_5
    invoke-virtual {v15, v1, v11, v4, v14}, Lbr/com/thomas/assistente/DownloadedCoverStore;->save(Landroid/content/Context;Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Ljava/lang/String;)Z

    .line 133
    nop

    .end local v0    # "bytes\\9":[B
    .end local v4    # "bitmap\\9":Landroid/graphics/Bitmap;
    .end local v15    # "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422\\9":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v16    # "$i$a$-runCatching-DownloadedCoverStore$migrate$1$2$1\\9\\126\\8":I
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 126
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    .line 129
    .restart local v15    # "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422\\9":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .restart local v16    # "$i$a$-runCatching-DownloadedCoverStore$migrate$1$2$1\\9\\126\\8":I
    :catchall_0
    move-exception v0

    move-object v8, v0

    .end local v2    # "tracks":Ljava/util/List;
    .end local v3    # "$i$f$forEach\\7\\123":I
    .end local v5    # "$this$forEach\\7":Ljava/lang/Iterable;
    .end local v6    # "history":Ljava/util/Map;
    .end local v10    # "element\\7":Ljava/lang/Object;
    .end local v11    # "track\\8":Lbr/com/thomas/assistente/Track;
    .end local v12    # "$i$a$-forEach-DownloadedCoverStore$migrate$1$2\\8\\178\\0":I
    .end local v13    # "recent\\8":Lbr/com/thomas/assistente/RecentDownload;
    .end local v14    # "url\\8":Ljava/lang/String;
    .end local v15    # "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422\\9":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v16    # "$i$a$-runCatching-DownloadedCoverStore$migrate$1$2$1\\9\\126\\8":I
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$prefs":Landroid/content/SharedPreferences;
    :try_start_3
    throw v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v2    # "tracks":Ljava/util/List;
    .restart local v3    # "$i$f$forEach\\7\\123":I
    .restart local v5    # "$this$forEach\\7":Ljava/lang/Iterable;
    .restart local v6    # "history":Ljava/util/Map;
    .restart local v10    # "element\\7":Ljava/lang/Object;
    .restart local v11    # "track\\8":Lbr/com/thomas/assistente/Track;
    .restart local v12    # "$i$a$-forEach-DownloadedCoverStore$migrate$1$2\\8\\178\\0":I
    .restart local v13    # "recent\\8":Lbr/com/thomas/assistente/RecentDownload;
    .restart local v14    # "url\\8":Ljava/lang/String;
    .restart local v15    # "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422\\9":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .restart local v16    # "$i$a$-runCatching-DownloadedCoverStore$migrate$1$2$1\\9\\126\\8":I
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$prefs":Landroid/content/SharedPreferences;
    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v4, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "tracks":Ljava/util/List;
    .end local v3    # "$i$f$forEach\\7\\123":I
    .end local v5    # "$this$forEach\\7":Ljava/lang/Iterable;
    .end local v6    # "history":Ljava/util/Map;
    .end local v10    # "element\\7":Ljava/lang/Object;
    .end local v11    # "track\\8":Lbr/com/thomas/assistente/Track;
    .end local v12    # "$i$a$-forEach-DownloadedCoverStore$migrate$1$2\\8\\178\\0":I
    .end local v13    # "recent\\8":Lbr/com/thomas/assistente/RecentDownload;
    .end local v14    # "url\\8":Ljava/lang/String;
    .end local p0    # "$context":Landroid/content/Context;
    .end local p1    # "$prefs":Landroid/content/SharedPreferences;
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 126
    .end local v15    # "$this$migrate_u24lambda_u2429_u24lambda_u2423_u24lambda_u2422\\9":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v16    # "$i$a$-runCatching-DownloadedCoverStore$migrate$1$2$1\\9\\126\\8":I
    .restart local v2    # "tracks":Ljava/util/List;
    .restart local v3    # "$i$f$forEach\\7\\123":I
    .restart local v5    # "$this$forEach\\7":Ljava/lang/Iterable;
    .restart local v6    # "history":Ljava/util/Map;
    .restart local v10    # "element\\7":Ljava/lang/Object;
    .restart local v11    # "track\\8":Lbr/com/thomas/assistente/Track;
    .restart local v12    # "$i$a$-forEach-DownloadedCoverStore$migrate$1$2\\8\\178\\0":I
    .restart local v13    # "recent\\8":Lbr/com/thomas/assistente/RecentDownload;
    .restart local v14    # "url\\8":Ljava/lang/String;
    .restart local p0    # "$context":Landroid/content/Context;
    .restart local p1    # "$prefs":Landroid/content/SharedPreferences;
    :catchall_2
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    :goto_4
    nop

    .line 178
    .end local v11    # "track\\8":Lbr/com/thomas/assistente/Track;
    .end local v12    # "$i$a$-forEach-DownloadedCoverStore$migrate$1$2\\8\\178\\0":I
    .end local v13    # "recent\\8":Lbr/com/thomas/assistente/RecentDownload;
    .end local v14    # "url\\8":Ljava/lang/String;
    :goto_5
    const/16 v4, 0xa

    .end local v10    # "element\\7":Ljava/lang/Object;
    goto/16 :goto_2

    .line 179
    :cond_6
    nop

    .line 135
    .end local v3    # "$i$f$forEach\\7\\123":I
    .end local v5    # "$this$forEach\\7":Ljava/lang/Iterable;
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter\\12":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 180
    .local v3, "$i$f$filter\\12\\135":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination\\13":Ljava/util/Collection;
    move-object v5, v0

    .local v5, "$this$filterTo\\13":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 181
    .local v7, "$i$f$filterTo\\13\\180":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_7
    :goto_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element\\13":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lbr/com/thomas/assistente/Track;

    .local v11, "it\\14":Lbr/com/thomas/assistente/Track;
    const/4 v12, 0x0

    .line 135
    .local v12, "$i$a$-filter-DownloadedCoverStore$migrate$1$downloadedIds$1\\14\\181\\0":I
    sget-object v13, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    invoke-virtual {v13, v11}, Lbr/com/thomas/assistente/DownloadedCoverStore;->isDownloaded(Lbr/com/thomas/assistente/Track;)Z

    move-result v11

    .line 181
    .end local v11    # "it\\14":Lbr/com/thomas/assistente/Track;
    .end local v12    # "$i$a$-filter-DownloadedCoverStore$migrate$1$downloadedIds$1\\14\\181\\0":I
    if-eqz v11, :cond_7

    invoke-interface {v4, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 182
    .end local v10    # "element\\13":Ljava/lang/Object;
    :cond_8
    nop

    .end local v4    # "destination\\13":Ljava/util/Collection;
    .end local v5    # "$this$filterTo\\13":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo\\13\\180":I
    check-cast v4, Ljava/util/List;

    .line 180
    nop

    .end local v0    # "$this$filter\\12":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter\\12\\135":I
    check-cast v4, Ljava/lang/Iterable;

    .line 135
    nop

    .local v4, "$this$map\\15":Ljava/lang/Iterable;
    const/4 v0, 0x0

    .line 183
    .local v0, "$i$f$map\\15\\135":I
    new-instance v3, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination\\16":Ljava/util/Collection;
    move-object v5, v4

    .local v5, "$this$mapTo\\16":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 184
    .local v7, "$i$f$mapTo\\16\\183":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 185
    .local v10, "item\\16":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lbr/com/thomas/assistente/Track;

    .local v11, "it\\17":Lbr/com/thomas/assistente/Track;
    const/4 v12, 0x0

    .line 135
    .local v12, "$i$a$-map-DownloadedCoverStore$migrate$1$downloadedIds$2\\17\\185\\0":I
    invoke-virtual {v11}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    .line 185
    .end local v11    # "it\\17":Lbr/com/thomas/assistente/Track;
    .end local v12    # "$i$a$-map-DownloadedCoverStore$migrate$1$downloadedIds$2\\17\\185\\0":I
    invoke-interface {v3, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 186
    .end local v10    # "item\\16":Ljava/lang/Object;
    :cond_9
    nop

    .end local v3    # "destination\\16":Ljava/util/Collection;
    .end local v5    # "$this$mapTo\\16":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo\\16\\183":I
    check-cast v3, Ljava/util/List;

    .line 183
    nop

    .end local v0    # "$i$f$map\\15\\135":I
    .end local v4    # "$this$map\\15":Ljava/lang/Iterable;
    check-cast v3, Ljava/lang/Iterable;

    .line 135
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    .line 136
    .local v0, "downloadedIds":Ljava/util/Set;
    new-instance v3, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "capas"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .local v3, "$this$orEmpty\\18":[Ljava/lang/Object;
    const/4 v4, 0x0

    .line 187
    .local v4, "$i$f$orEmpty\\18\\136":I
    if-nez v3, :cond_a

    const/4 v5, 0x0

    new-array v7, v5, [Ljava/io/File;

    move-object v3, v7

    .line 137
    .end local v3    # "$this$orEmpty\\18":[Ljava/lang/Object;
    .end local v4    # "$i$f$orEmpty\\18\\136":I
    :cond_a
    nop

    .local v3, "$this$filter\\19":[Ljava/lang/Object;
    const/4 v4, 0x0

    .line 188
    .local v4, "$i$f$filter\\19\\137":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination\\20":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$filterTo\\20":[Ljava/lang/Object;
    const/4 v9, 0x0

    .line 189
    .local v9, "$i$f$filterTo\\20\\188":I
    array-length v10, v7

    const/4 v11, 0x0

    :goto_8
    if-ge v11, v10, :cond_11

    aget-object v13, v7, v11

    .local v13, "element\\20":Ljava/lang/Object;
    move-object v14, v13

    .local v14, "file\\21":Ljava/io/File;
    const/4 v15, 0x0

    .line 137
    .local v15, "$i$a$-filter-DownloadedCoverStore$migrate$1$3\\21\\189\\0":I
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v8, "getName(...)"

    invoke-static {v12, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v18, v0

    .end local v0    # "downloadedIds":Ljava/util/Set;
    .local v18, "downloadedIds":Ljava/util/Set;
    const-string v0, "edit_"

    const/4 v1, 0x2

    move-object/from16 v19, v2

    move-object/from16 v20, v3

    const/4 v2, 0x0

    const/4 v3, 0x0

    .end local v2    # "tracks":Ljava/util/List;
    .end local v3    # "$this$filter\\19":[Ljava/lang/Object;
    .local v19, "tracks":Ljava/util/List;
    .local v20, "$this$filter\\19":[Ljava/lang/Object;
    invoke-static {v12, v0, v3, v1, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 138
    move-object/from16 v0, v18

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any\\22":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 190
    .local v2, "$i$f$any\\22\\138":I
    instance-of v3, v0, Ljava/util/Collection;

    if-eqz v3, :cond_b

    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b

    move/from16 v21, v4

    const/4 v3, 0x0

    const/4 v8, 0x0

    goto :goto_a

    .line 191
    :cond_b
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element\\22":Ljava/lang/Object;
    move-object v1, v12

    check-cast v1, Ljava/lang/String;

    .local v1, "it\\23":Ljava/lang/String;
    const/16 v22, 0x0

    .line 138
    .local v22, "$i$a$-any-DownloadedCoverStore$migrate$1$3$1\\23\\191\\21":I
    move-object/from16 v23, v0

    .end local v0    # "$this$any\\22":Ljava/lang/Iterable;
    .local v23, "$this$any\\22":Ljava/lang/Iterable;
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move/from16 v24, v2

    .end local v2    # "$i$f$any\\22\\138":I
    .local v24, "$i$f$any\\22\\138":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v25, v1

    .end local v1    # "it\\23":Ljava/lang/String;
    .local v25, "it\\23":Ljava/lang/String;
    const-string v1, "_"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v17, v3

    move/from16 v21, v4

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .end local v4    # "$i$f$filter\\19\\137":I
    .local v21, "$i$f$filter\\19\\137":I
    invoke-static {v0, v1, v4, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    .line 191
    .end local v22    # "$i$a$-any-DownloadedCoverStore$migrate$1$3$1\\23\\191\\21":I
    .end local v25    # "it\\23":Ljava/lang/String;
    if-eqz v0, :cond_c

    const/4 v8, 0x1

    goto :goto_a

    :cond_c
    move v1, v2

    move-object/from16 v3, v17

    move/from16 v4, v21

    move-object/from16 v0, v23

    move/from16 v2, v24

    goto :goto_9

    .line 192
    .end local v12    # "element\\22":Ljava/lang/Object;
    .end local v21    # "$i$f$filter\\19\\137":I
    .end local v23    # "$this$any\\22":Ljava/lang/Iterable;
    .end local v24    # "$i$f$any\\22\\138":I
    .restart local v0    # "$this$any\\22":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$any\\22\\138":I
    .restart local v4    # "$i$f$filter\\19\\137":I
    :cond_d
    move-object/from16 v23, v0

    move/from16 v24, v2

    move/from16 v21, v4

    const/4 v3, 0x0

    .end local v0    # "$this$any\\22":Ljava/lang/Iterable;
    .end local v2    # "$i$f$any\\22\\138":I
    .end local v4    # "$i$f$filter\\19\\137":I
    .restart local v21    # "$i$f$filter\\19\\137":I
    .restart local v23    # "$this$any\\22":Ljava/lang/Iterable;
    .restart local v24    # "$i$f$any\\22\\138":I
    const/4 v8, 0x0

    .line 138
    .end local v23    # "$this$any\\22":Ljava/lang/Iterable;
    .end local v24    # "$i$f$any\\22\\138":I
    :goto_a
    if-eqz v8, :cond_f

    const/4 v8, 0x1

    goto :goto_b

    .line 137
    .end local v21    # "$i$f$filter\\19\\137":I
    .restart local v4    # "$i$f$filter\\19\\137":I
    :cond_e
    move/from16 v21, v4

    const/4 v3, 0x0

    .line 138
    .end local v4    # "$i$f$filter\\19\\137":I
    .restart local v21    # "$i$f$filter\\19\\137":I
    :cond_f
    const/4 v8, 0x0

    .line 189
    .end local v14    # "file\\21":Ljava/io/File;
    .end local v15    # "$i$a$-filter-DownloadedCoverStore$migrate$1$3\\21\\189\\0":I
    :goto_b
    if-eqz v8, :cond_10

    invoke-interface {v5, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v13    # "element\\20":Ljava/lang/Object;
    :cond_10
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p0

    move-object v8, v3

    move-object/from16 v0, v18

    move-object/from16 v2, v19

    move-object/from16 v3, v20

    move/from16 v4, v21

    goto/16 :goto_8

    .line 193
    .end local v18    # "downloadedIds":Ljava/util/Set;
    .end local v19    # "tracks":Ljava/util/List;
    .end local v20    # "$this$filter\\19":[Ljava/lang/Object;
    .end local v21    # "$i$f$filter\\19\\137":I
    .local v0, "downloadedIds":Ljava/util/Set;
    .local v2, "tracks":Ljava/util/List;
    .restart local v3    # "$this$filter\\19":[Ljava/lang/Object;
    .restart local v4    # "$i$f$filter\\19\\137":I
    :cond_11
    move-object/from16 v18, v0

    move-object/from16 v19, v2

    move-object/from16 v20, v3

    move/from16 v21, v4

    .end local v0    # "downloadedIds":Ljava/util/Set;
    .end local v2    # "tracks":Ljava/util/List;
    .end local v3    # "$this$filter\\19":[Ljava/lang/Object;
    .end local v4    # "$i$f$filter\\19\\137":I
    .end local v5    # "destination\\20":Ljava/util/Collection;
    .end local v7    # "$this$filterTo\\20":[Ljava/lang/Object;
    .end local v9    # "$i$f$filterTo\\20\\188":I
    .restart local v18    # "downloadedIds":Ljava/util/Set;
    .restart local v19    # "tracks":Ljava/util/List;
    .restart local v20    # "$this$filter\\19":[Ljava/lang/Object;
    .restart local v21    # "$i$f$filter\\19\\137":I
    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 188
    nop

    .end local v20    # "$this$filter\\19":[Ljava/lang/Object;
    .end local v21    # "$i$f$filter\\19\\137":I
    check-cast v0, Ljava/lang/Iterable;

    .line 139
    nop

    .local v0, "$this$forEach\\24":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 194
    .local v1, "$i$f$forEach\\24\\139":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element\\24":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Ljava/io/File;

    .local v4, "it\\25":Ljava/io/File;
    const/4 v5, 0x0

    .line 139
    .local v5, "$i$a$-forEach-DownloadedCoverStore$migrate$1$4\\25\\194\\0":I
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 194
    .end local v4    # "it\\25":Ljava/io/File;
    .end local v5    # "$i$a$-forEach-DownloadedCoverStore$migrate$1$4\\25\\194\\0":I
    nop

    .end local v3    # "element\\24":Ljava/lang/Object;
    goto :goto_c

    .line 195
    :cond_12
    nop

    .line 140
    .end local v0    # "$this$forEach\\24":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach\\24\\139":I
    invoke-interface/range {p1 .. p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "done"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "running"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 141
    return-void
.end method

.method private final read(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 6
    .param p1, "context"    # Landroid/content/Context;

    .line 144
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lbr/com/thomas/assistente/DownloadedCoverStore;

    .local v0, "$this$read_u24lambda_u2431\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    const/4 v1, 0x0

    .line 145
    .local v1, "$i$a$-runCatching-DownloadedCoverStore$read$1\\1\\144\\0":I
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "capas_baixadas.json"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 146
    .local v2, "file\\1":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Lorg/json/JSONObject;

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v2, v5, v4, v5}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 144
    .end local v0    # "$this$read_u24lambda_u2431\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v1    # "$i$a$-runCatching-DownloadedCoverStore$read$1\\1\\144\\0":I
    .end local v2    # "file\\1":Ljava/io/File;
    :goto_0
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 147
    :goto_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v0, v1

    :cond_1
    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method private static final recoverIfEmpty$lambda$14(Landroid/content/SharedPreferences;Landroid/content/Context;Lkotlin/jvm/functions/Function4;)V
    .locals 21
    .param p0, "$prefs"    # Landroid/content/SharedPreferences;
    .param p1, "$context"    # Landroid/content/Context;
    .param p2, "$progress"    # Lkotlin/jvm/functions/Function4;

    .line 54
    move-object/from16 v1, p1

    sget-object v0, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 160
    .local v0, "$this$recoverIfEmpty_u24lambda_u2414_u24lambda_u249\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    const/4 v2, 0x0

    .line 54
    .local v2, "$i$a$-runCatching-DownloadedCoverStore$recoverIfEmpty$1$tracks$1\\1\\54\\0":I
    sget-object v3, Lbr/com/thomas/assistente/MusicLibrary;->INSTANCE:Lbr/com/thomas/assistente/MusicLibrary;

    invoke-virtual {v3, v1}, Lbr/com/thomas/assistente/MusicLibrary;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    .end local v0    # "$this$recoverIfEmpty_u24lambda_u2414_u24lambda_u249\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v2    # "$i$a$-runCatching-DownloadedCoverStore$recoverIfEmpty$1$tracks$1\\1\\54\\0":I
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 55
    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v0, v2

    :cond_0
    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter\\2":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 163
    .local v2, "$i$f$filter\\2\\55":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination\\3":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo\\3":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 164
    .local v5, "$i$f$filterTo\\3\\163":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element\\3":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Lbr/com/thomas/assistente/Track;

    .local v9, "it\\4":Lbr/com/thomas/assistente/Track;
    const/4 v10, 0x0

    .line 55
    .local v10, "$i$a$-filter-DownloadedCoverStore$recoverIfEmpty$1$tracks$2\\4\\164\\0":I
    sget-object v11, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    invoke-virtual {v11, v9}, Lbr/com/thomas/assistente/DownloadedCoverStore;->isDownloaded(Lbr/com/thomas/assistente/Track;)Z

    move-result v11

    if-eqz v11, :cond_2

    sget-object v11, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    invoke-virtual {v11, v1, v9}, Lbr/com/thomas/assistente/DownloadedCoverStore;->file(Landroid/content/Context;Lbr/com/thomas/assistente/Track;)Ljava/io/File;

    move-result-object v11

    if-nez v11, :cond_2

    const/4 v8, 0x1

    goto :goto_2

    :cond_2
    const/4 v8, 0x0

    .line 164
    .end local v9    # "it\\4":Lbr/com/thomas/assistente/Track;
    .end local v10    # "$i$a$-filter-DownloadedCoverStore$recoverIfEmpty$1$tracks$2\\4\\164\\0":I
    :goto_2
    if-eqz v8, :cond_1

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 165
    .end local v7    # "element\\3":Ljava/lang/Object;
    :cond_3
    nop

    .end local v3    # "destination\\3":Ljava/util/Collection;
    .end local v4    # "$this$filterTo\\3":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo\\3\\163":I
    check-cast v3, Ljava/util/List;

    .line 163
    nop

    .line 55
    .end local v0    # "$this$filter\\2":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter\\2\\55":I
    nop

    .line 54
    nop

    .line 56
    .local v3, "tracks":Ljava/util/List;
    const/4 v0, 0x0

    .line 57
    .local v0, "recovered":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 58
    .local v2, "recoveredTracks":Ljava/util/List;
    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEachIndexed\\5":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 166
    .local v5, "$i$f$forEachIndexed\\5\\58":I
    const/4 v6, 0x0

    .line 167
    .local v6, "index\\5":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move/from16 v20, v6

    move v6, v0

    move/from16 v0, v20

    .local v0, "index\\5":I
    .local v6, "recovered":I
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "item\\5":Ljava/lang/Object;
    add-int/lit8 v10, v0, 0x1

    .end local v0    # "index\\5":I
    .local v10, "index\\5":I
    if-gez v0, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_4
    move-object v11, v9

    check-cast v11, Lbr/com/thomas/assistente/Track;

    .local v0, "index\\6":I
    .local v11, "track\\6":Lbr/com/thomas/assistente/Track;
    move v12, v0

    .end local v0    # "index\\6":I
    .local v12, "index\\6":I
    const/4 v13, 0x0

    .line 59
    .local v13, "$i$a$-forEachIndexed-DownloadedCoverStore$recoverIfEmpty$1$1\\6\\167\\0":I
    sget-object v0, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    :try_start_1
    sget-object v15, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v15, v0

    .local v15, "$this$recoverIfEmpty_u24lambda_u2414_u24lambda_u2413_u24lambda_u2412\\7":Lbr/com/thomas/assistente/DownloadedCoverStore;
    const/16 v16, 0x0

    .line 60
    .local v16, "$i$a$-runCatching-DownloadedCoverStore$recoverIfEmpty$1$1$embedded$1\\7\\59\\6":I
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    move-object/from16 v17, v0

    .line 61
    .local v17, "retriever\\7":Landroid/media/MediaMetadataRetriever;
    nop

    .line 62
    :try_start_2
    invoke-virtual {v11}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 63
    .local v0, "uri\\7":Landroid/net/Uri;
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v14

    const-string v8, "content"

    invoke-static {v14, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    if-nez v8, :cond_6

    :try_start_3
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v8

    const-string v14, "file"

    invoke-static {v8, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    move-object/from16 v14, v17

    goto :goto_4

    .line 65
    :cond_5
    invoke-virtual {v11}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object/from16 v14, v17

    .end local v17    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .local v14, "retriever\\7":Landroid/media/MediaMetadataRetriever;
    :try_start_4
    invoke-virtual {v14, v8}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_5

    .line 69
    .end local v0    # "uri\\7":Landroid/net/Uri;
    :catchall_1
    move-exception v0

    move-object/from16 v19, v3

    goto :goto_7

    .end local v14    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .restart local v17    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    :catchall_2
    move-exception v0

    move-object/from16 v14, v17

    move-object/from16 v19, v3

    .end local v17    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .restart local v14    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    goto :goto_7

    .line 63
    .end local v14    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .restart local v0    # "uri\\7":Landroid/net/Uri;
    .restart local v17    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    :cond_6
    move-object/from16 v14, v17

    .line 64
    .end local v17    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .restart local v14    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    :goto_4
    :try_start_5
    invoke-virtual {v14, v1, v0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 66
    :goto_5
    invoke-virtual {v14}, Landroid/media/MediaMetadataRetriever;->getEmbeddedPicture()[B

    move-result-object v8

    if-eqz v8, :cond_7

    .local v8, "it\\8":[B
    const/16 v17, 0x0

    .line 67
    .local v17, "$i$a$-let-DownloadedCoverStore$recoverIfEmpty$1$1$embedded$1$1\\8\\66\\7":I
    move-object/from16 v18, v0

    .end local v0    # "uri\\7":Landroid/net/Uri;
    .local v18, "uri\\7":Landroid/net/Uri;
    array-length v0, v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    move-object/from16 v19, v3

    const/4 v3, 0x0

    .end local v3    # "tracks":Ljava/util/List;
    .local v19, "tracks":Ljava/util/List;
    :try_start_6
    invoke-static {v8, v3, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 66
    .end local v8    # "it\\8":[B
    .end local v17    # "$i$a$-let-DownloadedCoverStore$recoverIfEmpty$1$1$embedded$1$1\\8\\66\\7":I
    goto :goto_6

    .line 69
    .end local v18    # "uri\\7":Landroid/net/Uri;
    :catchall_3
    move-exception v0

    goto :goto_7

    .line 66
    .end local v19    # "tracks":Ljava/util/List;
    .restart local v0    # "uri\\7":Landroid/net/Uri;
    .restart local v3    # "tracks":Ljava/util/List;
    :cond_7
    move-object/from16 v18, v0

    move-object/from16 v19, v3

    .end local v0    # "uri\\7":Landroid/net/Uri;
    .end local v3    # "tracks":Ljava/util/List;
    .restart local v18    # "uri\\7":Landroid/net/Uri;
    .restart local v19    # "tracks":Ljava/util/List;
    const/4 v0, 0x0

    .line 69
    .end local v18    # "uri\\7":Landroid/net/Uri;
    :goto_6
    :try_start_7
    invoke-virtual {v14}, Landroid/media/MediaMetadataRetriever;->release()V

    .line 59
    .end local v14    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .end local v15    # "$this$recoverIfEmpty_u24lambda_u2414_u24lambda_u2413_u24lambda_u2412\\7":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v16    # "$i$a$-runCatching-DownloadedCoverStore$recoverIfEmpty$1$1$embedded$1\\7\\59\\6":I
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_9

    .line 69
    .end local v19    # "tracks":Ljava/util/List;
    .restart local v3    # "tracks":Ljava/util/List;
    .restart local v14    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .restart local v15    # "$this$recoverIfEmpty_u24lambda_u2414_u24lambda_u2413_u24lambda_u2412\\7":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .restart local v16    # "$i$a$-runCatching-DownloadedCoverStore$recoverIfEmpty$1$1$embedded$1\\7\\59\\6":I
    :catchall_4
    move-exception v0

    move-object/from16 v19, v3

    .end local v3    # "tracks":Ljava/util/List;
    .restart local v19    # "tracks":Ljava/util/List;
    goto :goto_7

    .end local v14    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .end local v19    # "tracks":Ljava/util/List;
    .restart local v3    # "tracks":Ljava/util/List;
    .local v17, "retriever\\7":Landroid/media/MediaMetadataRetriever;
    :catchall_5
    move-exception v0

    move-object/from16 v19, v3

    move-object/from16 v14, v17

    .end local v3    # "tracks":Ljava/util/List;
    .end local v17    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .restart local v14    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .restart local v19    # "tracks":Ljava/util/List;
    :goto_7
    invoke-virtual {v14}, Landroid/media/MediaMetadataRetriever;->release()V

    .end local v2    # "recoveredTracks":Ljava/util/List;
    .end local v4    # "$this$forEachIndexed\\5":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEachIndexed\\5\\58":I
    .end local v6    # "recovered":I
    .end local v9    # "item\\5":Ljava/lang/Object;
    .end local v10    # "index\\5":I
    .end local v11    # "track\\6":Lbr/com/thomas/assistente/Track;
    .end local v12    # "index\\6":I
    .end local v13    # "$i$a$-forEachIndexed-DownloadedCoverStore$recoverIfEmpty$1$1\\6\\167\\0":I
    .end local v19    # "tracks":Ljava/util/List;
    .end local p0    # "$prefs":Landroid/content/SharedPreferences;
    .end local p1    # "$context":Landroid/content/Context;
    .end local p2    # "$progress":Lkotlin/jvm/functions/Function4;
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 59
    .end local v14    # "retriever\\7":Landroid/media/MediaMetadataRetriever;
    .end local v15    # "$this$recoverIfEmpty_u24lambda_u2414_u24lambda_u2413_u24lambda_u2412\\7":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v16    # "$i$a$-runCatching-DownloadedCoverStore$recoverIfEmpty$1$1$embedded$1\\7\\59\\6":I
    .restart local v2    # "recoveredTracks":Ljava/util/List;
    .restart local v4    # "$this$forEachIndexed\\5":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$forEachIndexed\\5\\58":I
    .restart local v6    # "recovered":I
    .restart local v9    # "item\\5":Ljava/lang/Object;
    .restart local v10    # "index\\5":I
    .restart local v11    # "track\\6":Lbr/com/thomas/assistente/Track;
    .restart local v12    # "index\\6":I
    .restart local v13    # "$i$a$-forEachIndexed-DownloadedCoverStore$recoverIfEmpty$1$1\\6\\167\\0":I
    .restart local v19    # "tracks":Ljava/util/List;
    .restart local p0    # "$prefs":Landroid/content/SharedPreferences;
    .restart local p1    # "$context":Landroid/content/Context;
    .restart local p2    # "$progress":Lkotlin/jvm/functions/Function4;
    :catchall_6
    move-exception v0

    goto :goto_8

    .end local v19    # "tracks":Ljava/util/List;
    .restart local v3    # "tracks":Ljava/util/List;
    :catchall_7
    move-exception v0

    move-object/from16 v19, v3

    .end local v3    # "tracks":Ljava/util/List;
    .restart local v19    # "tracks":Ljava/util/List;
    :goto_8
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 70
    :goto_9
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const/4 v0, 0x0

    :cond_8
    check-cast v0, Landroid/graphics/Bitmap;

    .line 59
    nop

    .line 71
    .local v0, "embedded\\6":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_9

    sget-object v3, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    const/4 v8, 0x0

    invoke-virtual {v3, v1, v11, v0, v8}, Lbr/com/thomas/assistente/DownloadedCoverStore;->save(Landroid/content/Context;Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 72
    add-int/lit8 v6, v6, 0x1

    .line 73
    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    :cond_9
    add-int/lit8 v3, v12, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface/range {v19 .. v19}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    move-object v15, v2

    check-cast v15, Ljava/lang/Iterable;

    invoke-static {v15}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v15

    move-object/from16 v1, p2

    invoke-interface {v1, v3, v8, v14, v15}, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    nop

    .line 167
    .end local v0    # "embedded\\6":Landroid/graphics/Bitmap;
    .end local v11    # "track\\6":Lbr/com/thomas/assistente/Track;
    .end local v12    # "index\\6":I
    .end local v13    # "$i$a$-forEachIndexed-DownloadedCoverStore$recoverIfEmpty$1$1\\6\\167\\0":I
    move-object/from16 v1, p1

    move v0, v10

    move-object/from16 v3, v19

    .end local v9    # "item\\5":Ljava/lang/Object;
    goto/16 :goto_3

    .line 168
    .end local v10    # "index\\5":I
    .end local v19    # "tracks":Ljava/util/List;
    .local v0, "index\\5":I
    .restart local v3    # "tracks":Ljava/util/List;
    :cond_a
    move-object/from16 v19, v3

    .line 77
    .end local v0    # "index\\5":I
    .end local v3    # "tracks":Ljava/util/List;
    .end local v4    # "$this$forEachIndexed\\5":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEachIndexed\\5\\58":I
    .restart local v19    # "tracks":Ljava/util/List;
    invoke-interface/range {p0 .. p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "running"

    const/4 v4, 0x0

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 78
    return-void
.end method

.method private static final stableKey$lambda$2$lambda$1$lambda$0(B)Ljava/lang/CharSequence;
    .locals 2
    .param p0, "it"    # B

    .line 28
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%02x"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private final write(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "index"    # Lorg/json/JSONObject;

    .line 150
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "capas_baixadas.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 151
    .local v0, "file":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "capas_baixadas.json.tmp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 152
    .local v1, "temp":Ljava/io/File;
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v1, v2, v4, v5, v4}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 153
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 154
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v2, v4, v5, v4}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 155
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 157
    :cond_0
    return-void
.end method


# virtual methods
.method public final entry(Landroid/content/Context;Lbr/com/thomas/assistente/Track;)Lorg/json/JSONObject;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "track"    # Lbr/com/thomas/assistente/Track;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "track"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-virtual {p0, p1, p2}, Lbr/com/thomas/assistente/DownloadedCoverStore;->stableKey(Landroid/content/Context;Lbr/com/thomas/assistente/Track;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 34
    .local v0, "key":Ljava/lang/String;
    :cond_0
    invoke-direct {p0, p1}, Lbr/com/thomas/assistente/DownloadedCoverStore;->read(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    return-object v1
.end method

.method public final file(Landroid/content/Context;Lbr/com/thomas/assistente/Track;)Ljava/io/File;
    .locals 17
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "track"    # Lbr/com/thomas/assistente/Track;

    move-object/from16 v1, p1

    const-string v0, "context"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "track"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    invoke-virtual/range {p0 .. p2}, Lbr/com/thomas/assistente/DownloadedCoverStore;->entry(Landroid/content/Context;Lbr/com/thomas/assistente/Track;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "file"

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object v5, v0

    .line 160
    .local v5, "it\\1":Ljava/lang/String;
    const/4 v6, 0x0

    .line 38
    .local v6, "$i$a$-takeIf-DownloadedCoverStore$file$name$1\\1\\38\\0":I
    move-object v7, v5

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    .end local v5    # "it\\1":Ljava/lang/String;
    .end local v6    # "$i$a$-takeIf-DownloadedCoverStore$file$name$1\\1\\38\\0":I
    if-nez v7, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v4

    :goto_0
    if-nez v0, :cond_8

    .line 39
    :cond_1
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lbr/com/thomas/assistente/DownloadedCoverStore;

    .local v0, "$this$file_u24lambda_u247\\2":Lbr/com/thomas/assistente/DownloadedCoverStore;
    const/4 v5, 0x0

    .line 40
    .local v5, "$i$a$-runCatching-DownloadedCoverStore$file$name$2\\2\\39\\0":I
    invoke-direct {v0, v1}, Lbr/com/thomas/assistente/DownloadedCoverStore;->read(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v6

    .line 44
    .local v6, "index\\2":Lorg/json/JSONObject;
    nop

    .line 41
    invoke-virtual {v6}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    const-string v8, "keys(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v7

    new-instance v8, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda2;

    invoke-direct {v8, v6}, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda2;-><init>(Lorg/json/JSONObject;)V

    invoke-static {v7, v8}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v7

    .line 42
    nop

    .local v7, "$this$firstOrNull\\3":Lkotlin/sequences/Sequence;
    const/4 v8, 0x0

    .line 161
    .local v8, "$i$f$firstOrNull\\3\\42":I
    invoke-interface {v7}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element\\3":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lorg/json/JSONObject;

    .local v11, "it\\4":Lorg/json/JSONObject;
    const/4 v12, 0x0

    .line 42
    .local v12, "$i$a$-firstOrNull-DownloadedCoverStore$file$name$2$2\\4\\161\\2":I
    const-string v13, "uri"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    .line 43
    const-string v13, "id"

    const-wide/16 v14, -0x1

    invoke-virtual {v11, v13, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v15

    cmp-long v13, v13, v15

    if-nez v13, :cond_3

    goto :goto_1

    :cond_3
    const/4 v13, 0x0

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v13, 0x1

    .line 161
    .end local v11    # "it\\4":Lorg/json/JSONObject;
    .end local v12    # "$i$a$-firstOrNull-DownloadedCoverStore$file$name$2$2\\4\\161\\2":I
    :goto_2
    if-eqz v13, :cond_2

    goto :goto_3

    .line 162
    .end local v10    # "element\\3":Ljava/lang/Object;
    :cond_5
    move-object v10, v4

    .line 42
    .end local v7    # "$this$firstOrNull\\3":Lkotlin/sequences/Sequence;
    .end local v8    # "$i$f$firstOrNull\\3\\42":I
    :goto_3
    check-cast v10, Lorg/json/JSONObject;

    .line 44
    if-eqz v10, :cond_6

    .line 41
    nop

    .line 44
    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 41
    nop

    .line 44
    move-object v7, v3

    .line 160
    .local v7, "it\\5":Ljava/lang/String;
    const/4 v8, 0x0

    .line 44
    .local v8, "$i$a$-takeIf-DownloadedCoverStore$file$name$2$3\\5\\44\\2":I
    move-object v9, v7

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    .end local v7    # "it\\5":Ljava/lang/String;
    .end local v8    # "$i$a$-takeIf-DownloadedCoverStore$file$name$2$3\\5\\44\\2":I
    if-nez v9, :cond_6

    goto :goto_4

    :cond_6
    move-object v3, v4

    .line 39
    .end local v0    # "$this$file_u24lambda_u247\\2":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v5    # "$i$a$-runCatching-DownloadedCoverStore$file$name$2\\2\\39\\0":I
    .end local v6    # "index\\2":Lorg/json/JSONObject;
    :goto_4
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 45
    :goto_5
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    move-object v0, v4

    :cond_7
    check-cast v0, Ljava/lang/String;

    .line 38
    if-nez v0, :cond_8

    .line 45
    return-object v4

    .line 46
    .local v0, "name":Ljava/lang/String;
    :cond_8
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "capas_baixadas"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v3, v5, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v3

    .line 160
    .local v5, "it\\6":Ljava/io/File;
    const/4 v6, 0x0

    .line 46
    .local v6, "$i$a$-takeIf-DownloadedCoverStore$file$1\\6\\46\\0":I
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v5

    .end local v5    # "it\\6":Ljava/io/File;
    .end local v6    # "$i$a$-takeIf-DownloadedCoverStore$file$1\\6\\46\\0":I
    if-eqz v5, :cond_9

    move-object v4, v3

    :cond_9
    return-object v4
.end method

.method public final isDownloaded(Lbr/com/thomas/assistente/Track;)Z
    .locals 3
    .param p1, "track"    # Lbr/com/thomas/assistente/Track;

    const-string v0, "track"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getFolder()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "Music/Som+"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 18
    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getAlbum()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Som+"

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    nop

    :goto_1
    return v2
.end method

.method public final migrate(Landroid/content/Context;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    const-string v0, "downloaded_cover_migration"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 111
    .local v0, "prefs":Landroid/content/SharedPreferences;
    const-string v2, "done"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 112
    :cond_0
    const-string v2, "running"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    .line 113
    :cond_1
    const-string v3, "android.permission.READ_MEDIA_AUDIO"

    invoke-virtual {p1, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    .line 115
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x21

    if-ge v3, v5, :cond_3

    .line 116
    nop

    .line 115
    const-string v3, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p1, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_3

    :cond_2
    move v1, v4

    .line 113
    :cond_3
    nop

    .line 118
    .local v1, "permitted":Z
    if-nez v1, :cond_4

    return-void

    .line 119
    :cond_4
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 120
    new-instance v2, Ljava/lang/Thread;

    .line 141
    new-instance v3, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda1;

    invoke-direct {v3, p1, v0}, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 120
    const-string v5, "download-cover-migration"

    invoke-direct {v2, v3, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 141
    nop

    .line 160
    .local v2, "$this$migrate_u24lambda_u2430\\1":Ljava/lang/Thread;
    const/4 v3, 0x0

    .line 141
    .local v3, "$i$a$-apply-DownloadedCoverStore$migrate$2\\1\\141\\0":I
    invoke-virtual {v2, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 142
    .end local v2    # "$this$migrate_u24lambda_u2430\\1":Ljava/lang/Thread;
    .end local v3    # "$i$a$-apply-DownloadedCoverStore$migrate$2\\1\\141\\0":I
    return-void
.end method

.method public final recoverIfEmpty(Landroid/content/Context;Lkotlin/jvm/functions/Function4;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "progress"    # Lkotlin/jvm/functions/Function4;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lkotlin/jvm/functions/Function4<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/Track;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "progress"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    const-string v0, "cover_recovery"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 51
    .local v0, "prefs":Landroid/content/SharedPreferences;
    const-string v2, "running"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 52
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 53
    new-instance v1, Ljava/lang/Thread;

    .line 78
    new-instance v2, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0, p1, p2}, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda3;-><init>(Landroid/content/SharedPreferences;Landroid/content/Context;Lkotlin/jvm/functions/Function4;)V

    .line 53
    const-string v4, "cover-recovery"

    invoke-direct {v1, v2, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 78
    nop

    .line 160
    .local v1, "$this$recoverIfEmpty_u24lambda_u2415\\1":Ljava/lang/Thread;
    const/4 v2, 0x0

    .line 78
    .local v2, "$i$a$-apply-DownloadedCoverStore$recoverIfEmpty$2\\1\\78\\0":I
    invoke-virtual {v1, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 79
    .end local v1    # "$this$recoverIfEmpty_u24lambda_u2415\\1":Ljava/lang/Thread;
    .end local v2    # "$i$a$-apply-DownloadedCoverStore$recoverIfEmpty$2\\1\\78\\0":I
    return-void
.end method

.method public final declared-synchronized save(Landroid/content/Context;Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Ljava/lang/String;)Z
    .locals 20
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "track"    # Lbr/com/thomas/assistente/Track;
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;
    .param p4, "link"    # Ljava/lang/String;

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    monitor-enter p0

    :try_start_0
    const-string v0, "context"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "track"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bitmap"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 81
    const/4 v4, 0x0

    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lbr/com/thomas/assistente/DownloadedCoverStore;

    move-object v5, v0

    .local v5, "$this$save_u24lambda_u2417\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    const/4 v6, 0x0

    .line 82
    .local v6, "$i$a$-runCatching-DownloadedCoverStore$save$1\\1\\81\\0":I
    invoke-virtual {v5, v1, v2}, Lbr/com/thomas/assistente/DownloadedCoverStore;->stableKey(Landroid/content/Context;Lbr/com/thomas/assistente/Track;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-nez v0, :cond_0

    monitor-exit p0

    return v4

    :cond_0
    move-object v7, v0

    .line 83
    .local v7, "key\\1":Ljava/lang/String;
    :try_start_2
    new-instance v0, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "capas_baixadas"

    invoke-direct {v0, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v8, v0

    .line 84
    .local v8, "dir\\1":Ljava/io/File;
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, ".jpg"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 86
    .local v9, "name\\1":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v11, v0

    .line 87
    .local v11, "target\\1":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v10, 0x1

    if-nez v0, :cond_4

    .line 88
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    invoke-static {v0, v12}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v12, 0x44160000    # 600.0f

    div-float/2addr v12, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v12}, Ljava/lang/Math;->min(FF)F

    move-result v0

    move/from16 v16, v0

    .line 89
    .local v16, "scale\\1":F
    nop

    .line 90
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v16

    float-to-int v0, v0

    invoke-static {v0, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 91
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float v12, v12, v16

    float-to-int v12, v12

    invoke-static {v12, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v12

    .line 89
    invoke-static {v3, v0, v12, v10}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v12, "createScaledBitmap(...)"

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v0

    .line 92
    .local v12, "copy\\1":Landroid/graphics/Bitmap;
    new-instance v0, Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ".tmp"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v0, v8, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v13, v0

    .local v13, "temp\\1":Ljava/io/File;
    new-instance v0, Ljava/io/FileOutputStream;

    .line 93
    invoke-direct {v0, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v14, v0

    check-cast v14, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    move-object v0, v14

    check-cast v0, Ljava/io/FileOutputStream;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 160
    .local v0, "it\\2":Ljava/io/FileOutputStream;
    const/4 v15, 0x0

    .line 93
    .local v15, "$i$a$-use-DownloadedCoverStore$save$1$ok$1\\2\\93\\1":I
    move/from16 v17, v4

    :try_start_4
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    move-object v10, v0

    check-cast v10, Ljava/io/OutputStream;

    move-object/from16 v19, v0

    .end local v0    # "it\\2":Ljava/io/FileOutputStream;
    .local v19, "it\\2":Ljava/io/FileOutputStream;
    const/16 v0, 0x5a

    invoke-virtual {v12, v4, v0, v10}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .end local v15    # "$i$a$-use-DownloadedCoverStore$save$1$ok$1\\2\\93\\1":I
    .end local v19    # "it\\2":Ljava/io/FileOutputStream;
    const/4 v4, 0x0

    :try_start_5
    invoke-static {v14, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 94
    .local v0, "ok\\1":Z
    if-nez v0, :cond_1

    monitor-exit p0

    return v17

    .line 95
    :cond_1
    :try_start_6
    invoke-virtual {v13, v11}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 96
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    const/4 v14, 0x4

    const/4 v15, 0x0

    move-object v4, v12

    .end local v12    # "copy\\1":Landroid/graphics/Bitmap;
    .local v4, "copy\\1":Landroid/graphics/Bitmap;
    const/4 v12, 0x0

    move-object v10, v13

    .end local v13    # "temp\\1":Ljava/io/File;
    .local v10, "temp\\1":Ljava/io/File;
    const/4 v13, 0x0

    const/16 v18, 0x1

    invoke-static/range {v10 .. v15}, Lkotlin/io/FilesKt;->copyTo$default(Ljava/io/File;Ljava/io/File;ZIILjava/lang/Object;)Ljava/io/File;

    goto :goto_0

    .end local v4    # "copy\\1":Landroid/graphics/Bitmap;
    .end local v10    # "temp\\1":Ljava/io/File;
    .restart local v12    # "copy\\1":Landroid/graphics/Bitmap;
    .restart local v13    # "temp\\1":Ljava/io/File;
    :cond_2
    move-object v4, v12

    move-object v10, v13

    const/16 v18, 0x1

    .line 97
    .end local v12    # "copy\\1":Landroid/graphics/Bitmap;
    .end local v13    # "temp\\1":Ljava/io/File;
    .restart local v4    # "copy\\1":Landroid/graphics/Bitmap;
    .restart local v10    # "temp\\1":Ljava/io/File;
    :goto_0
    invoke-virtual {v10}, Ljava/io/File;->delete()Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_2

    .line 95
    .end local v4    # "copy\\1":Landroid/graphics/Bitmap;
    .end local v10    # "temp\\1":Ljava/io/File;
    .restart local v12    # "copy\\1":Landroid/graphics/Bitmap;
    .restart local v13    # "temp\\1":Ljava/io/File;
    :cond_3
    move-object v4, v12

    move-object v10, v13

    const/16 v18, 0x1

    .end local v12    # "copy\\1":Landroid/graphics/Bitmap;
    .end local v13    # "temp\\1":Ljava/io/File;
    .restart local v4    # "copy\\1":Landroid/graphics/Bitmap;
    .restart local v10    # "temp\\1":Ljava/io/File;
    goto :goto_2

    .line 93
    .end local v0    # "ok\\1":Z
    .end local v4    # "copy\\1":Landroid/graphics/Bitmap;
    .end local v10    # "temp\\1":Ljava/io/File;
    .restart local v12    # "copy\\1":Landroid/graphics/Bitmap;
    .restart local v13    # "temp\\1":Ljava/io/File;
    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move/from16 v17, v4

    :goto_1
    move-object v4, v12

    move-object v10, v13

    move-object v12, v0

    .end local v5    # "$this$save_u24lambda_u2417\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v6    # "$i$a$-runCatching-DownloadedCoverStore$save$1\\1\\81\\0":I
    .end local v7    # "key\\1":Ljava/lang/String;
    .end local v8    # "dir\\1":Ljava/io/File;
    .end local v9    # "name\\1":Ljava/lang/String;
    .end local v11    # "target\\1":Ljava/io/File;
    .end local v12    # "copy\\1":Landroid/graphics/Bitmap;
    .end local v13    # "temp\\1":Ljava/io/File;
    .end local v16    # "scale\\1":F
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "track":Lbr/com/thomas/assistente/Track;
    .end local p3    # "bitmap":Landroid/graphics/Bitmap;
    .end local p4    # "link":Ljava/lang/String;
    :try_start_7
    throw v12
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .restart local v4    # "copy\\1":Landroid/graphics/Bitmap;
    .restart local v5    # "$this$save_u24lambda_u2417\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .restart local v6    # "$i$a$-runCatching-DownloadedCoverStore$save$1\\1\\81\\0":I
    .restart local v7    # "key\\1":Ljava/lang/String;
    .restart local v8    # "dir\\1":Ljava/io/File;
    .restart local v9    # "name\\1":Ljava/lang/String;
    .restart local v10    # "temp\\1":Ljava/io/File;
    .restart local v11    # "target\\1":Ljava/io/File;
    .restart local v16    # "scale\\1":F
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "track":Lbr/com/thomas/assistente/Track;
    .restart local p3    # "bitmap":Landroid/graphics/Bitmap;
    .restart local p4    # "link":Ljava/lang/String;
    :catchall_2
    move-exception v0

    :try_start_8
    invoke-static {v14, v12}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "track":Lbr/com/thomas/assistente/Track;
    .end local p3    # "bitmap":Landroid/graphics/Bitmap;
    .end local p4    # "link":Ljava/lang/String;
    throw v0

    .line 87
    .end local v4    # "copy\\1":Landroid/graphics/Bitmap;
    .end local v10    # "temp\\1":Ljava/io/File;
    .end local v16    # "scale\\1":F
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "track":Lbr/com/thomas/assistente/Track;
    .restart local p3    # "bitmap":Landroid/graphics/Bitmap;
    .restart local p4    # "link":Ljava/lang/String;
    :cond_4
    move/from16 v17, v4

    move/from16 v18, v10

    .line 100
    :goto_2
    invoke-direct {v5, v1}, Lbr/com/thomas/assistente/DownloadedCoverStore;->read(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    .line 101
    .local v0, "index\\1":Lorg/json/JSONObject;
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "file"

    invoke-virtual {v4, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v10, "id"

    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v12

    invoke-virtual {v4, v10, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v4

    .line 102
    const-string v10, "uri"

    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v10, "link"

    if-nez p4, :cond_5

    const-string v12, ""

    goto :goto_3

    :cond_5
    move-object/from16 v12, p4

    :goto_3
    invoke-virtual {v4, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    .line 103
    const-string v10, "date"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v4, v10, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v4

    .line 101
    invoke-virtual {v0, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 104
    invoke-direct {v5, v1, v0}, Lbr/com/thomas/assistente/DownloadedCoverStore;->write(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 105
    sget-object v4, Lbr/com/thomas/assistente/CoverArt;->INSTANCE:Lbr/com/thomas/assistente/CoverArt;

    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v12

    invoke-virtual {v4, v12, v13}, Lbr/com/thomas/assistente/CoverArt;->invalidate(J)V

    .line 106
    nop

    .end local v0    # "index\\1":Lorg/json/JSONObject;
    .end local v5    # "$this$save_u24lambda_u2417\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v6    # "$i$a$-runCatching-DownloadedCoverStore$save$1\\1\\81\\0":I
    .end local v7    # "key\\1":Ljava/lang/String;
    .end local v8    # "dir\\1":Ljava/io/File;
    .end local v9    # "name\\1":Ljava/lang/String;
    .end local v11    # "target\\1":Ljava/io/File;
    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 81
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    goto :goto_4

    :catchall_4
    move-exception v0

    move/from16 v17, v4

    :goto_4
    :try_start_9
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 107
    :goto_5
    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    move-object v0, v4

    :cond_6
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    monitor-exit p0

    return v0

    .line 80
    .end local p0    # "this":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "track":Lbr/com/thomas/assistente/Track;
    .end local p3    # "bitmap":Landroid/graphics/Bitmap;
    .end local p4    # "link":Ljava/lang/String;
    :catchall_5
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    throw v0
.end method

.method public final stableKey(Landroid/content/Context;Lbr/com/thomas/assistente/Track;)Ljava/lang/String;
    .locals 24
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "track"    # Lbr/com/thomas/assistente/Track;

    const-string v0, "context"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "track"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    const/4 v3, 0x0

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lbr/com/thomas/assistente/DownloadedCoverStore;

    move-object v4, v0

    .local v4, "$this$stableKey_u24lambda_u242\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    const/4 v5, 0x0

    .line 21
    .local v5, "$i$a$-runCatching-DownloadedCoverStore$stableKey$1\\1\\20\\0":I
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    move-object v7, v0

    .line 22
    .local v7, "uri\\1":Landroid/net/Uri;
    const-string v0, "_display_name"

    .line 23
    const-string v6, "_size"

    filled-new-array {v0, v6}, [Ljava/lang/String;

    move-result-object v8

    .line 22
    nop

    .line 24
    .local v8, "columns\\1":[Ljava/lang/String;
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_2

    move-object v6, v0

    check-cast v6, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v6

    check-cast v0, Landroid/database/Cursor;

    .local v0, "cursor\\2":Landroid/database/Cursor;
    const/4 v9, 0x0

    .line 25
    .local v9, "$i$a$-use-DownloadedCoverStore$stableKey$1$1\\2\\24\\1":I
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v10, :cond_0

    .end local v0    # "cursor\\2":Landroid/database/Cursor;
    .end local v9    # "$i$a$-use-DownloadedCoverStore$stableKey$1$1\\2\\24\\1":I
    :try_start_2
    invoke-static {v6, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v11, v3

    goto :goto_1

    .line 26
    .local v0, "cursor\\1":Landroid/database/Cursor;
    .local v9, "$i$a$-use-DownloadedCoverStore$stableKey$1$1\\3\\24\\1":I
    :cond_0
    const/4 v10, 0x0

    :try_start_3
    invoke-interface {v0, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v11, ""

    if-nez v10, :cond_1

    move-object v10, v11

    :cond_1
    const/4 v12, 0x1

    :try_start_4
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v14, "|"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 27
    .local v10, "raw\\1":Ljava/lang/String;
    const-string v12, "SHA-256"

    invoke-static {v12}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v12

    sget-object v13, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v13

    const-string v14, "getBytes(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v15

    const-string v12, "digest(...)"

    invoke-static {v15, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    move-object/from16 v16, v11

    check-cast v16, Ljava/lang/CharSequence;

    new-instance v21, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda0;

    invoke-direct/range {v21 .. v21}, Lbr/com/thomas/assistente/DownloadedCoverStore$$ExternalSyntheticLambda0;-><init>()V

    const/16 v22, 0x1e

    const/16 v23, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v15 .. v23}, Lkotlin/collections/ArraysKt;->joinToString$default([BLjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 24
    .end local v0    # "cursor\\1":Landroid/database/Cursor;
    .end local v9    # "$i$a$-use-DownloadedCoverStore$stableKey$1$1\\3\\24\\1":I
    .end local v10    # "raw\\1":Ljava/lang/String;
    :try_start_5
    invoke-static {v6, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v9, v0

    .end local v4    # "$this$stableKey_u24lambda_u242\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v5    # "$i$a$-runCatching-DownloadedCoverStore$stableKey$1\\1\\20\\0":I
    .end local v7    # "uri\\1":Landroid/net/Uri;
    .end local v8    # "columns\\1":[Ljava/lang/String;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "track":Lbr/com/thomas/assistente/Track;
    :try_start_6
    throw v9
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .restart local v4    # "$this$stableKey_u24lambda_u242\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .restart local v5    # "$i$a$-runCatching-DownloadedCoverStore$stableKey$1\\1\\20\\0":I
    .restart local v7    # "uri\\1":Landroid/net/Uri;
    .restart local v8    # "columns\\1":[Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "track":Lbr/com/thomas/assistente/Track;
    :catchall_1
    move-exception v0

    :try_start_7
    invoke-static {v6, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "track":Lbr/com/thomas/assistente/Track;
    throw v0

    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "track":Lbr/com/thomas/assistente/Track;
    :cond_2
    move-object v11, v3

    .line 29
    :goto_0
    nop

    .line 20
    .end local v4    # "$this$stableKey_u24lambda_u242\\1":Lbr/com/thomas/assistente/DownloadedCoverStore;
    .end local v5    # "$i$a$-runCatching-DownloadedCoverStore$stableKey$1\\1\\20\\0":I
    .end local v7    # "uri\\1":Landroid/net/Uri;
    .end local v8    # "columns\\1":[Ljava/lang/String;
    :goto_1
    invoke-static {v11}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 30
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_3

    :cond_3
    move-object v3, v0

    :goto_3
    check-cast v3, Ljava/lang/String;

    return-object v3
.end method
