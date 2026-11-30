.class final Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader;
.super Lorg/schabi/newpipe/extractor/downloader/Downloader;
.source "NewPipeClient.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/NewPipeClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BrowserDownloader"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNewPipeClient.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NewPipeClient.kt\nbr/com/thomas/assistente/NewPipeClient$BrowserDownloader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,98:1\n2746#2,3:99\n2746#2,3:102\n1869#2,2:107\n216#3:105\n217#3:109\n216#3,2:110\n1#4:106\n*S KotlinDebug\n*F\n+ 1 NewPipeClient.kt\nbr/com/thomas/assistente/NewPipeClient$BrowserDownloader\n*L\n65#1:99,3\n66#1:102,3\n71#1:107,2\n69#1:105\n69#1:109\n86#1:110,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0002\u0018\u0000 \u00082\u00020\u0001:\u0001\u0008B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader;",
        "Lorg/schabi/newpipe/extractor/downloader/Downloader;",
        "<init>",
        "()V",
        "execute",
        "Lorg/schabi/newpipe/extractor/downloader/Response;",
        "request",
        "Lorg/schabi/newpipe/extractor/downloader/Request;",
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
.field public static final Companion:Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader$Companion;

.field private static final USER_AGENT:Ljava/lang/String; = "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader;->Companion:Lbr/com/thomas/assistente/NewPipeClient$BrowserDownloader$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/downloader/Downloader;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lorg/schabi/newpipe/extractor/downloader/Request;)Lorg/schabi/newpipe/extractor/downloader/Response;
    .locals 18
    .param p1, "request"    # Lorg/schabi/newpipe/extractor/downloader/Request;

    const-string v0, "request"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    new-instance v0, Ljava/net/URL;

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/downloader/Request;->url()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 59
    .local v2, "connection":Ljava/net/HttpURLConnection;
    nop

    .line 60
    const/16 v0, 0x3a98

    :try_start_0
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 61
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 62
    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 63
    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/downloader/Request;->httpMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 64
    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/downloader/Request;->headers()Ljava/util/Map;

    move-result-object v3

    .line 65
    .local v3, "requestHeaders":Ljava/util/Map;
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$none\\1":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 99
    .local v5, "$i$f$none\\1\\65":I
    instance-of v6, v4, Ljava/util/Collection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const-string v7, "User-Agent"

    if-eqz v6, :cond_0

    :try_start_1
    move-object v6, v4

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    move v4, v0

    goto :goto_0

    .line 100
    :cond_0
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\1":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/lang/String;

    .local v10, "it\\2":Ljava/lang/String;
    const/4 v11, 0x0

    .line 65
    .local v11, "$i$a$-none-NewPipeClient$BrowserDownloader$execute$1\\2\\100\\0":I
    invoke-static {v10, v7, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    .line 100
    .end local v10    # "it\\2":Ljava/lang/String;
    .end local v11    # "$i$a$-none-NewPipeClient$BrowserDownloader$execute$1\\2\\100\\0":I
    if-eqz v12, :cond_1

    const/4 v4, 0x0

    goto :goto_0

    .line 101
    .end local v9    # "element\\1":Ljava/lang/Object;
    :cond_2
    move v4, v0

    .line 65
    .end local v4    # "$this$none\\1":Ljava/lang/Iterable;
    .end local v5    # "$i$f$none\\1\\65":I
    :goto_0
    if-eqz v4, :cond_3

    const-string v4, "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36"

    invoke-virtual {v2, v7, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    :cond_3
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$none\\3":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 102
    .local v5, "$i$f$none\\3\\66":I
    instance-of v6, v4, Ljava/util/Collection;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const-string v7, "Accept-Language"

    if-eqz v6, :cond_4

    :try_start_2
    move-object v6, v4

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    move v4, v0

    goto :goto_1

    .line 103
    :cond_4
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element\\3":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/lang/String;

    .local v10, "it\\4":Ljava/lang/String;
    const/4 v11, 0x0

    .line 66
    .local v11, "$i$a$-none-NewPipeClient$BrowserDownloader$execute$2\\4\\103\\0":I
    invoke-static {v10, v7, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    .line 103
    .end local v10    # "it\\4":Ljava/lang/String;
    .end local v11    # "$i$a$-none-NewPipeClient$BrowserDownloader$execute$2\\4\\103\\0":I
    if-eqz v12, :cond_5

    const/4 v4, 0x0

    goto :goto_1

    .line 104
    .end local v9    # "element\\3":Ljava/lang/Object;
    :cond_6
    move v4, v0

    .line 66
    .end local v4    # "$this$none\\3":Ljava/lang/Iterable;
    .end local v5    # "$i$f$none\\3\\66":I
    :goto_1
    if-eqz v4, :cond_7

    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/downloader/Request;->localization()Lorg/schabi/newpipe/extractor/localization/Localization;

    move-result-object v4

    if-eqz v4, :cond_7

    .local v4, "it\\5":Lorg/schabi/newpipe/extractor/localization/Localization;
    const/4 v5, 0x0

    .line 67
    .local v5, "$i$a$-let-NewPipeClient$BrowserDownloader$execute$3\\5\\66\\0":I
    invoke-virtual {v4}, Lorg/schabi/newpipe/extractor/localization/Localization;->getLanguageCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lorg/schabi/newpipe/extractor/localization/Localization;->getCountryCode()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4}, Lorg/schabi/newpipe/extractor/localization/Localization;->getLanguageCode()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v11, "-"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, ","

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, ";q=0.9"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v7, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    nop

    .line 66
    .end local v4    # "it\\5":Lorg/schabi/newpipe/extractor/localization/Localization;
    .end local v5    # "$i$a$-let-NewPipeClient$BrowserDownloader$execute$3\\5\\66\\0":I
    :cond_7
    nop

    .line 69
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v3

    .local v4, "$this$forEach\\6":Ljava/util/Map;
    const/4 v5, 0x0

    .line 105
    .local v5, "$i$f$forEach\\6\\69":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .local v7, "element\\6":Ljava/util/Map$Entry;
    const/4 v9, 0x0

    .local v9, "$i$a$-forEach-NewPipeClient$BrowserDownloader$execute$4\\7\\105\\0":I
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .local v10, "name\\7":Ljava/lang/String;
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 70
    .local v11, "values\\7":Ljava/util/List;
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_8

    .line 106
    .local v12, "it\\8":Ljava/lang/String;
    const/4 v13, 0x0

    .line 70
    .local v13, "$i$a$-let-NewPipeClient$BrowserDownloader$execute$4$1\\8\\70\\7":I
    invoke-virtual {v2, v10, v12}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .end local v12    # "it\\8":Ljava/lang/String;
    .end local v13    # "$i$a$-let-NewPipeClient$BrowserDownloader$execute$4$1\\8\\70\\7":I
    :cond_8
    move-object v12, v11

    check-cast v12, Ljava/lang/Iterable;

    invoke-static {v12, v0}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    .local v12, "$this$forEach\\9":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 107
    .local v13, "$i$f$forEach\\9\\71":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_9

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element\\9":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Ljava/lang/String;

    move-object/from16 v17, v16

    .local v17, "it\\10":Ljava/lang/String;
    const/16 v16, 0x0

    .line 71
    .local v16, "$i$a$-forEach-NewPipeClient$BrowserDownloader$execute$4$2\\10\\107\\7":I
    move-object/from16 v8, v17

    .end local v17    # "it\\10":Ljava/lang/String;
    .local v8, "it\\10":Ljava/lang/String;
    invoke-virtual {v2, v10, v8}, Ljava/net/HttpURLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    .end local v8    # "it\\10":Ljava/lang/String;
    .end local v16    # "$i$a$-forEach-NewPipeClient$BrowserDownloader$execute$4$2\\10\\107\\7":I
    nop

    .end local v15    # "element\\9":Ljava/lang/Object;
    goto :goto_3

    .line 108
    :cond_9
    nop

    .line 72
    .end local v12    # "$this$forEach\\9":Ljava/lang/Iterable;
    .end local v13    # "$i$f$forEach\\9\\71":I
    nop

    .line 105
    .end local v9    # "$i$a$-forEach-NewPipeClient$BrowserDownloader$execute$4\\7\\105\\0":I
    .end local v10    # "name\\7":Ljava/lang/String;
    .end local v11    # "values\\7":Ljava/util/List;
    nop

    .end local v7    # "element\\6":Ljava/util/Map$Entry;
    goto :goto_2

    .line 109
    :cond_a
    nop

    .line 73
    .end local v4    # "$this$forEach\\6":Ljava/util/Map;
    .end local v5    # "$i$f$forEach\\6\\69":I
    invoke-virtual {v1}, Lorg/schabi/newpipe/extractor/downloader/Request;->dataToSend()[B

    move-result-object v4

    .line 74
    .local v4, "body":[B
    const/4 v5, 0x0

    if-eqz v4, :cond_b

    .line 75
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 76
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    move-object v0, v6

    check-cast v0, Ljava/io/OutputStream;

    .line 106
    .local v0, "it\\11":Ljava/io/OutputStream;
    const/4 v7, 0x0

    .line 76
    .local v7, "$i$a$-use-NewPipeClient$BrowserDownloader$execute$5\\11\\76\\0":I
    invoke-virtual {v0, v4}, Ljava/io/OutputStream;->write([B)V

    .end local v0    # "it\\11":Ljava/io/OutputStream;
    .end local v7    # "$i$a$-use-NewPipeClient$BrowserDownloader$execute$5\\11\\76\\0":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v2    # "connection":Ljava/net/HttpURLConnection;
    .end local v3    # "requestHeaders":Ljava/util/Map;
    .end local v4    # "body":[B
    .end local p1    # "request":Lorg/schabi/newpipe/extractor/downloader/Request;
    :try_start_5
    throw v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .restart local v2    # "connection":Ljava/net/HttpURLConnection;
    .restart local v3    # "requestHeaders":Ljava/util/Map;
    .restart local v4    # "body":[B
    .restart local p1    # "request":Lorg/schabi/newpipe/extractor/downloader/Request;
    :catchall_1
    move-exception v0

    :try_start_6
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "request":Lorg/schabi/newpipe/extractor/downloader/Request;
    throw v0

    .line 78
    .restart local v2    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "request":Lorg/schabi/newpipe/extractor/downloader/Request;
    :cond_b
    :goto_4
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    move v7, v0

    .line 79
    .local v7, "status":I
    const/16 v0, 0x190

    if-lt v7, v0, :cond_c

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_5

    :cond_c
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    :goto_5
    move-object v12, v0

    .line 80
    .local v12, "input":Ljava/io/InputStream;
    if-eqz v12, :cond_d

    move-object v6, v12

    check-cast v6, Ljava/io/Closeable;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :try_start_7
    move-object v0, v6

    check-cast v0, Ljava/io/InputStream;

    .local v0, "stream\\12":Ljava/io/InputStream;
    const/4 v8, 0x0

    .line 81
    .local v8, "$i$a$-use-NewPipeClient$BrowserDownloader$execute$responseBody$1\\12\\80\\0":I
    new-instance v9, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v9}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 82
    .local v9, "output\\12":Ljava/io/ByteArrayOutputStream;
    move-object v10, v9

    check-cast v10, Ljava/io/OutputStream;

    const/4 v11, 0x2

    const/4 v13, 0x0

    invoke-static {v0, v10, v13, v11, v5}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J

    .line 83
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 80
    .end local v0    # "stream\\12":Ljava/io/InputStream;
    .end local v8    # "$i$a$-use-NewPipeClient$BrowserDownloader$execute$responseBody$1\\12\\80\\0":I
    .end local v9    # "output\\12":Ljava/io/ByteArrayOutputStream;
    :try_start_8
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    move-object v5, v10

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v5, v0

    .end local v2    # "connection":Ljava/net/HttpURLConnection;
    .end local v3    # "requestHeaders":Ljava/util/Map;
    .end local v4    # "body":[B
    .end local v7    # "status":I
    .end local v12    # "input":Ljava/io/InputStream;
    .end local p1    # "request":Lorg/schabi/newpipe/extractor/downloader/Request;
    :try_start_9
    throw v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .restart local v2    # "connection":Ljava/net/HttpURLConnection;
    .restart local v3    # "requestHeaders":Ljava/util/Map;
    .restart local v4    # "body":[B
    .restart local v7    # "status":I
    .restart local v12    # "input":Ljava/io/InputStream;
    .restart local p1    # "request":Lorg/schabi/newpipe/extractor/downloader/Request;
    :catchall_3
    move-exception v0

    :try_start_a
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "request":Lorg/schabi/newpipe/extractor/downloader/Request;
    throw v0

    .line 84
    .restart local v2    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "request":Lorg/schabi/newpipe/extractor/downloader/Request;
    :cond_d
    :goto_6
    if-nez v5, :cond_e

    const-string v5, ""

    :cond_e
    move-object v10, v5

    .line 80
    nop

    .line 85
    .local v10, "responseBody":Ljava/lang/String;
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v9, v0

    check-cast v9, Ljava/util/Map;

    .line 86
    .local v9, "responseHeaders":Ljava/util/Map;
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    const-string v5, "getHeaderFields(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .local v0, "$this$forEach\\13":Ljava/util/Map;
    const/4 v5, 0x0

    .line 110
    .local v5, "$i$f$forEach\\13\\86":I
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .local v8, "element\\13":Ljava/util/Map$Entry;
    const/4 v11, 0x0

    .local v11, "$i$a$-forEach-NewPipeClient$BrowserDownloader$execute$6\\14\\110\\0":I
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .local v13, "name\\14":Ljava/lang/String;
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/List;

    .line 86
    .local v14, "values\\14":Ljava/util/List;
    if-eqz v13, :cond_f

    if-eqz v14, :cond_f

    invoke-interface {v9, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .end local v11    # "$i$a$-forEach-NewPipeClient$BrowserDownloader$execute$6\\14\\110\\0":I
    .end local v13    # "name\\14":Ljava/lang/String;
    .end local v14    # "values\\14":Ljava/util/List;
    :cond_f
    nop

    .end local v8    # "element\\13":Ljava/util/Map$Entry;
    goto :goto_7

    .line 111
    :cond_10
    nop

    .line 87
    .end local v0    # "$this$forEach\\13":Ljava/util/Map;
    .end local v5    # "$i$f$forEach\\13\\86":I
    new-instance v6, Lorg/schabi/newpipe/extractor/downloader/Response;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v6 .. v11}, Lorg/schabi/newpipe/extractor/downloader/Response;-><init>(ILjava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 89
    .end local v3    # "requestHeaders":Ljava/util/Map;
    .end local v4    # "body":[B
    .end local v7    # "status":I
    .end local v9    # "responseHeaders":Ljava/util/Map;
    .end local v10    # "responseBody":Ljava/lang/String;
    .end local v12    # "input":Ljava/io/InputStream;
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 87
    .restart local v3    # "requestHeaders":Ljava/util/Map;
    .restart local v4    # "body":[B
    .restart local v7    # "status":I
    .restart local v9    # "responseHeaders":Ljava/util/Map;
    .restart local v10    # "responseBody":Ljava/lang/String;
    .restart local v12    # "input":Ljava/io/InputStream;
    return-object v6

    .line 89
    .end local v3    # "requestHeaders":Ljava/util/Map;
    .end local v4    # "body":[B
    .end local v7    # "status":I
    .end local v9    # "responseHeaders":Ljava/util/Map;
    .end local v10    # "responseBody":Ljava/lang/String;
    .end local v12    # "input":Ljava/io/InputStream;
    :catchall_4
    move-exception v0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method
