.class public final Lbr/com/thomas/assistente/RecentDownloadStore;
.super Ljava/lang/Object;
.source "DownloadModels.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDownloadModels.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DownloadModels.kt\nbr/com/thomas/assistente/RecentDownloadStore\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,99:1\n1617#2,9:100\n1869#2:109\n1870#2:112\n1626#2:113\n827#2:114\n855#2,2:115\n1869#2,2:117\n827#2:119\n855#2,2:120\n827#2:122\n855#2,2:123\n1869#2,2:125\n1#3:110\n1#3:111\n*S KotlinDebug\n*F\n+ 1 DownloadModels.kt\nbr/com/thomas/assistente/RecentDownloadStore\n*L\n40#1:100,9\n40#1:109\n40#1:112\n40#1:113\n57#1:114\n57#1:115,2\n62#1:117,2\n69#1:119\n69#1:120,2\n73#1:122\n73#1:123,2\n86#1:125,2\n40#1:111\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u0006\u0010\n\u001a\u00020\u000bJ\u0016\u0010\u000c\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\tJ\u0016\u0010\u000f\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u0005J\u0016\u0010\u0011\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\tJ\u000e\u0010\u0012\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000bJ\u001e\u0010\u0013\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0002J\u0014\u0010\u0015\u001a\n \u0017*\u0004\u0018\u00010\u00160\u0016*\u00020\tH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lbr/com/thomas/assistente/RecentDownloadStore;",
        "",
        "<init>",
        "()V",
        "PREFS",
        "",
        "KEY",
        "read",
        "",
        "Lbr/com/thomas/assistente/RecentDownload;",
        "context",
        "Landroid/content/Context;",
        "add",
        "",
        "item",
        "remove",
        "uri",
        "removeEntry",
        "clear",
        "write",
        "items",
        "toJson",
        "Lorg/json/JSONObject;",
        "kotlin.jvm.PlatformType",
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
.field public static final INSTANCE:Lbr/com/thomas/assistente/RecentDownloadStore;

.field private static final KEY:Ljava/lang/String; = "recent"

.field private static final PREFS:Ljava/lang/String; = "audio_downloads"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lbr/com/thomas/assistente/RecentDownloadStore;

    invoke-direct {v0}, Lbr/com/thomas/assistente/RecentDownloadStore;-><init>()V

    sput-object v0, Lbr/com/thomas/assistente/RecentDownloadStore;->INSTANCE:Lbr/com/thomas/assistente/RecentDownloadStore;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final toJson(Lbr/com/thomas/assistente/RecentDownload;)Lorg/json/JSONObject;
    .locals 5
    .param p1, "$this$toJson"    # Lbr/com/thomas/assistente/RecentDownload;

    .line 91
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 92
    const-string v1, "uri"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 93
    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getThumbnail()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    :cond_0
    const-string v3, "thumbnail"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "duration"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getDurationSeconds()J

    move-result-wide v3

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    .line 94
    const-string v1, "channel"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getChannel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "platform"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getPlatform()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 95
    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getSourceUrl()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    move-object v1, v2

    :cond_1
    const-string v3, "sourceUrl"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getVideoId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, v1

    :goto_0
    const-string v1, "videoId"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 96
    const-string v1, "createdAt"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getCompletedAtMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "state"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 97
    const-string v1, "origin"

    invoke-virtual {p1}, Lbr/com/thomas/assistente/RecentDownload;->getOrigin()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private final write(Landroid/content/Context;Ljava/util/List;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "items"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/RecentDownload;",
            ">;)V"
        }
    .end annotation

    .line 85
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 86
    .local v0, "array":Lorg/json/JSONArray;
    move-object v1, p2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach\\1":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 125
    .local v2, "$i$f$forEach\\1\\86":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element\\1":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lbr/com/thomas/assistente/RecentDownload;

    .local v5, "it\\2":Lbr/com/thomas/assistente/RecentDownload;
    const/4 v6, 0x0

    .line 86
    .local v6, "$i$a$-forEach-RecentDownloadStore$write$1\\2\\125\\0":I
    sget-object v7, Lbr/com/thomas/assistente/RecentDownloadStore;->INSTANCE:Lbr/com/thomas/assistente/RecentDownloadStore;

    invoke-direct {v7, v5}, Lbr/com/thomas/assistente/RecentDownloadStore;->toJson(Lbr/com/thomas/assistente/RecentDownload;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 125
    .end local v5    # "it\\2":Lbr/com/thomas/assistente/RecentDownload;
    .end local v6    # "$i$a$-forEach-RecentDownloadStore$write$1\\2\\125\\0":I
    nop

    .end local v4    # "element\\1":Ljava/lang/Object;
    goto :goto_0

    .line 126
    :cond_0
    nop

    .line 87
    .end local v1    # "$this$forEach\\1":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach\\1\\86":I
    const-string v1, "audio_downloads"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 88
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "recent"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 89
    return-void
.end method


# virtual methods
.method public final add(Landroid/content/Context;Lbr/com/thomas/assistente/RecentDownload;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "item"    # Lbr/com/thomas/assistente/RecentDownload;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {p0, p1}, Lbr/com/thomas/assistente/RecentDownloadStore;->read(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filterNot\\1":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 114
    .local v2, "$i$f$filterNot\\1\\57":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination\\2":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$filterNotTo\\2":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 115
    .local v5, "$i$f$filterNotTo\\2\\114":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element\\2":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Lbr/com/thomas/assistente/RecentDownload;

    .local v9, "it\\3":Lbr/com/thomas/assistente/RecentDownload;
    const/4 v10, 0x0

    .line 58
    .local v10, "$i$a$-filterNot-RecentDownloadStore$add$items$1\\3\\115\\0":I
    invoke-virtual {p2}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_1

    invoke-virtual {v9}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p2}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    goto :goto_1

    .line 59
    :cond_1
    invoke-virtual {v9}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-virtual {v9}, Lbr/com/thomas/assistente/RecentDownload;->getVideoId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p2}, Lbr/com/thomas/assistente/RecentDownload;->getVideoId()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-virtual {v9}, Lbr/com/thomas/assistente/RecentDownload;->getState()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p2}, Lbr/com/thomas/assistente/RecentDownload;->getState()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    const/4 v8, 0x1

    .line 115
    .end local v9    # "it\\3":Lbr/com/thomas/assistente/RecentDownload;
    .end local v10    # "$i$a$-filterNot-RecentDownloadStore$add$items$1\\3\\115\\0":I
    :cond_2
    :goto_1
    if-nez v8, :cond_0

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 116
    .end local v7    # "element\\2":Ljava/lang/Object;
    :cond_3
    nop

    .end local v3    # "destination\\2":Ljava/util/Collection;
    .end local v4    # "$this$filterNotTo\\2":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterNotTo\\2\\114":I
    check-cast v3, Ljava/util/List;

    .line 114
    nop

    .end local v1    # "$this$filterNot\\1":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filterNot\\1\\57":I
    check-cast v3, Ljava/lang/Iterable;

    .line 57
    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 61
    .local v0, "items":Ljava/util/List;
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 62
    .local v1, "array":Lorg/json/JSONArray;
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach\\4":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 117
    .local v3, "$i$f$forEach\\4\\62":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element\\4":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lbr/com/thomas/assistente/RecentDownload;

    .local v6, "entry\\5":Lbr/com/thomas/assistente/RecentDownload;
    const/4 v7, 0x0

    .line 63
    .local v7, "$i$a$-forEach-RecentDownloadStore$add$1\\5\\117\\0":I
    sget-object v9, Lbr/com/thomas/assistente/RecentDownloadStore;->INSTANCE:Lbr/com/thomas/assistente/RecentDownloadStore;

    invoke-direct {v9, v6}, Lbr/com/thomas/assistente/RecentDownloadStore;->toJson(Lbr/com/thomas/assistente/RecentDownload;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v1, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 64
    nop

    .line 117
    .end local v6    # "entry\\5":Lbr/com/thomas/assistente/RecentDownload;
    .end local v7    # "$i$a$-forEach-RecentDownloadStore$add$1\\5\\117\\0":I
    nop

    .end local v5    # "element\\4":Ljava/lang/Object;
    goto :goto_2

    .line 118
    :cond_4
    nop

    .line 65
    .end local v2    # "$this$forEach\\4":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach\\4\\62":I
    const-string v2, "audio_downloads"

    invoke-virtual {p1, v2, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "recent"

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 66
    return-void
.end method

.method public final clear(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lbr/com/thomas/assistente/RecentDownloadStore;->write(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public final read(Landroid/content/Context;)Ljava/util/List;
    .locals 35
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/RecentDownload;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p1

    const-string v0, "optString(...)"

    const-string v2, "context"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v2, p0

    check-cast v2, Lbr/com/thomas/assistente/RecentDownloadStore;

    .local v2, "$this$read_u24lambda_u244\\1":Lbr/com/thomas/assistente/RecentDownloadStore;
    const/4 v3, 0x0

    .line 39
    .local v3, "$i$a$-runCatching-RecentDownloadStore$read$1\\1\\38\\0":I
    new-instance v4, Lorg/json/JSONArray;

    const-string v5, "audio_downloads"

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v7, "recent"

    const-string v8, "[]"

    invoke-interface {v5, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 40
    .local v4, "array\\1":Lorg/json/JSONArray;
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-static {v6, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$mapNotNull\\2":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 100
    .local v6, "$i$f$mapNotNull\\2\\40":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination\\3":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$mapNotNullTo\\3":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 108
    .local v9, "$i$f$mapNotNullTo\\3\\100":I
    move-object v10, v8

    .local v10, "$this$forEach\\4":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 109
    .local v11, "$i$f$forEach\\4\\108":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    move-object v13, v12

    check-cast v13, Lkotlin/collections/IntIterator;

    invoke-virtual {v13}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v13

    .local v13, "element\\4":I
    move v14, v13

    .local v14, "element\\5":I
    const/4 v15, 0x0

    .line 108
    .local v15, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\5\\109\\3":I
    move/from16 v16, v14

    .local v16, "index\\6":I
    const/16 v17, 0x0

    .line 41
    .local v17, "$i$a$-mapNotNull-RecentDownloadStore$read$1$1\\6\\108\\1":I
    move/from16 v1, v16

    .end local v16    # "index\\6":I
    .local v1, "index\\6":I
    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v16

    const/16 v18, 0x0

    if-nez v16, :cond_0

    move-object/from16 v20, v2

    move-object/from16 v19, v4

    move-object/from16 v21, v18

    move/from16 v18, v3

    goto/16 :goto_4

    :cond_0
    move-object/from16 v19, v16

    .line 42
    .local v19, "item\\6":Lorg/json/JSONObject;
    nop

    .line 43
    move/from16 v16, v1

    .end local v1    # "index\\6":I
    .restart local v16    # "index\\6":I
    const-string v1, "uri"

    move-object/from16 v20, v2

    move-object/from16 v2, v19

    .end local v19    # "item\\6":Lorg/json/JSONObject;
    .local v2, "item\\6":Lorg/json/JSONObject;
    .local v20, "$this$read_u24lambda_u244\\1":Lbr/com/thomas/assistente/RecentDownloadStore;
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v22, v1

    const-string v1, "title"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    move-object/from16 v23, v1

    const-string v1, "thumbnail"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 110
    move-object/from16 v19, v1

    .local v19, "it\\7":Ljava/lang/String;
    const/16 v21, 0x0

    .line 44
    .local v21, "$i$a$-takeIf-RecentDownloadStore$read$1$1$1\\7\\44\\7":I
    invoke-static/range {v19 .. v19}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v24, v19

    check-cast v24, Ljava/lang/CharSequence;

    invoke-static/range {v24 .. v24}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v24

    .end local v19    # "it\\7":Ljava/lang/String;
    .end local v21    # "$i$a$-takeIf-RecentDownloadStore$read$1$1$1\\7\\44\\7":I
    if-nez v24, :cond_1

    move-object/from16 v24, v1

    goto :goto_1

    :cond_1
    move-object/from16 v24, v18

    .line 45
    :goto_1
    const-string v1, "duration"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v25

    const-string v1, "channel"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    move-object/from16 v27, v1

    const-string v1, "platform"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    move-object/from16 v28, v1

    const-string v1, "sourceUrl"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 110
    move-object/from16 v19, v1

    .local v19, "it\\8":Ljava/lang/String;
    const/16 v21, 0x0

    .line 47
    .local v21, "$i$a$-takeIf-RecentDownloadStore$read$1$1$2\\8\\47\\7":I
    invoke-static/range {v19 .. v19}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v29, v19

    check-cast v29, Ljava/lang/CharSequence;

    invoke-static/range {v29 .. v29}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v29

    .end local v19    # "it\\8":Ljava/lang/String;
    .end local v21    # "$i$a$-takeIf-RecentDownloadStore$read$1$1$2\\8\\47\\7":I
    if-nez v29, :cond_2

    move-object/from16 v29, v1

    goto :goto_2

    :cond_2
    move-object/from16 v29, v18

    .line 48
    :goto_2
    const-string v1, "videoId"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 110
    move-object/from16 v19, v1

    .local v19, "it\\9":Ljava/lang/String;
    const/16 v21, 0x0

    .line 48
    .local v21, "$i$a$-takeIf-RecentDownloadStore$read$1$1$3\\9\\48\\7":I
    invoke-static/range {v19 .. v19}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v30, v19

    check-cast v30, Ljava/lang/CharSequence;

    invoke-static/range {v30 .. v30}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v30

    .end local v19    # "it\\9":Ljava/lang/String;
    .end local v21    # "$i$a$-takeIf-RecentDownloadStore$read$1$1$3\\9\\48\\7":I
    if-nez v30, :cond_3

    move-object/from16 v30, v1

    goto :goto_3

    :cond_3
    move-object/from16 v30, v18

    .line 49
    :goto_3
    const-string v1, "createdAt"

    move/from16 v18, v3

    move-object/from16 v19, v4

    .end local v3    # "$i$a$-runCatching-RecentDownloadStore$read$1\\1\\38\\0":I
    .end local v4    # "array\\1":Lorg/json/JSONArray;
    .local v18, "$i$a$-runCatching-RecentDownloadStore$read$1\\1\\38\\0":I
    .local v19, "array\\1":Lorg/json/JSONArray;
    const-wide/16 v3, 0x0

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v31

    .line 50
    const-string v1, "state"

    const-string v3, "conclu\u00eddo"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    const-string v3, "origin"

    const-string v4, "desconhecida"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    new-instance v21, Lbr/com/thomas/assistente/RecentDownload;

    move-object/from16 v33, v1

    move-object/from16 v34, v3

    invoke-direct/range {v21 .. v34}, Lbr/com/thomas/assistente/RecentDownload;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)V

    .line 52
    nop

    .line 108
    .end local v2    # "item\\6":Lorg/json/JSONObject;
    .end local v16    # "index\\6":I
    .end local v17    # "$i$a$-mapNotNull-RecentDownloadStore$read$1$1\\6\\108\\1":I
    :goto_4
    if-eqz v21, :cond_4

    move-object/from16 v1, v21

    .line 111
    .local v1, "it\\5":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 108
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\10\\111\\5":I
    invoke-interface {v7, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 109
    .end local v1    # "it\\5":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\10\\111\\5":I
    .end local v14    # "element\\5":I
    .end local v15    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\5\\109\\3":I
    :cond_4
    move-object/from16 v1, p1

    move/from16 v3, v18

    move-object/from16 v4, v19

    move-object/from16 v2, v20

    .end local v13    # "element\\4":I
    goto/16 :goto_0

    .line 112
    .end local v18    # "$i$a$-runCatching-RecentDownloadStore$read$1\\1\\38\\0":I
    .end local v19    # "array\\1":Lorg/json/JSONArray;
    .end local v20    # "$this$read_u24lambda_u244\\1":Lbr/com/thomas/assistente/RecentDownloadStore;
    .local v2, "$this$read_u24lambda_u244\\1":Lbr/com/thomas/assistente/RecentDownloadStore;
    .restart local v3    # "$i$a$-runCatching-RecentDownloadStore$read$1\\1\\38\\0":I
    .restart local v4    # "array\\1":Lorg/json/JSONArray;
    :cond_5
    move-object/from16 v20, v2

    move/from16 v18, v3

    move-object/from16 v19, v4

    .line 113
    .end local v2    # "$this$read_u24lambda_u244\\1":Lbr/com/thomas/assistente/RecentDownloadStore;
    .end local v3    # "$i$a$-runCatching-RecentDownloadStore$read$1\\1\\38\\0":I
    .end local v4    # "array\\1":Lorg/json/JSONArray;
    .end local v10    # "$this$forEach\\4":Ljava/lang/Iterable;
    .end local v11    # "$i$f$forEach\\4\\108":I
    .restart local v18    # "$i$a$-runCatching-RecentDownloadStore$read$1\\1\\38\\0":I
    .restart local v19    # "array\\1":Lorg/json/JSONArray;
    .restart local v20    # "$this$read_u24lambda_u244\\1":Lbr/com/thomas/assistente/RecentDownloadStore;
    nop

    .end local v7    # "destination\\3":Ljava/util/Collection;
    .end local v8    # "$this$mapNotNullTo\\3":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapNotNullTo\\3\\100":I
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 100
    nop

    .line 53
    .end local v5    # "$this$mapNotNull\\2":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapNotNull\\2\\40":I
    nop

    .line 38
    .end local v18    # "$i$a$-runCatching-RecentDownloadStore$read$1\\1\\38\\0":I
    .end local v19    # "array\\1":Lorg/json/JSONArray;
    .end local v20    # "$this$read_u24lambda_u244\\1":Lbr/com/thomas/assistente/RecentDownloadStore;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 54
    :goto_5
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v0, v1

    :cond_6
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final remove(Landroid/content/Context;Ljava/lang/String;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p0, p1}, Lbr/com/thomas/assistente/RecentDownloadStore;->read(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filterNot\\1":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 119
    .local v1, "$i$f$filterNot\\1\\69":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination\\2":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterNotTo\\2":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 120
    .local v4, "$i$f$filterNotTo\\2\\119":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element\\2":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lbr/com/thomas/assistente/RecentDownload;

    .local v7, "it\\3":Lbr/com/thomas/assistente/RecentDownload;
    const/4 v8, 0x0

    .line 69
    .local v8, "$i$a$-filterNot-RecentDownloadStore$remove$1\\3\\120\\0":I
    invoke-virtual {v7}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    .line 120
    .end local v7    # "it\\3":Lbr/com/thomas/assistente/RecentDownload;
    .end local v8    # "$i$a$-filterNot-RecentDownloadStore$remove$1\\3\\120\\0":I
    if-nez v7, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 121
    .end local v6    # "element\\2":Ljava/lang/Object;
    :cond_1
    nop

    .end local v2    # "destination\\2":Ljava/util/Collection;
    .end local v3    # "$this$filterNotTo\\2":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterNotTo\\2\\119":I
    check-cast v2, Ljava/util/List;

    .line 119
    nop

    .line 69
    .end local v0    # "$this$filterNot\\1":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filterNot\\1\\69":I
    invoke-direct {p0, p1, v2}, Lbr/com/thomas/assistente/RecentDownloadStore;->write(Landroid/content/Context;Ljava/util/List;)V

    .line 70
    return-void
.end method

.method public final removeEntry(Landroid/content/Context;Lbr/com/thomas/assistente/RecentDownload;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "item"    # Lbr/com/thomas/assistente/RecentDownload;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    invoke-virtual {p0, p1}, Lbr/com/thomas/assistente/RecentDownloadStore;->read(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filterNot\\1":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 122
    .local v1, "$i$f$filterNot\\1\\73":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination\\2":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterNotTo\\2":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 123
    .local v4, "$i$f$filterNotTo\\2\\122":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element\\2":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lbr/com/thomas/assistente/RecentDownload;

    .local v7, "it\\3":Lbr/com/thomas/assistente/RecentDownload;
    const/4 v8, 0x0

    .line 74
    .local v8, "$i$a$-filterNot-RecentDownloadStore$removeEntry$items$1\\3\\123\\0":I
    invoke-virtual {p2}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual {v7}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p2}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    goto :goto_1

    .line 75
    :cond_1
    invoke-virtual {v7}, Lbr/com/thomas/assistente/RecentDownload;->getUri()Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 76
    invoke-virtual {v7}, Lbr/com/thomas/assistente/RecentDownload;->getCompletedAtMillis()J

    move-result-wide v9

    invoke-virtual {p2}, Lbr/com/thomas/assistente/RecentDownload;->getCompletedAtMillis()J

    move-result-wide v11

    cmp-long v9, v9, v11

    if-nez v9, :cond_2

    .line 77
    invoke-virtual {v7}, Lbr/com/thomas/assistente/RecentDownload;->getVideoId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p2}, Lbr/com/thomas/assistente/RecentDownload;->getVideoId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v7}, Lbr/com/thomas/assistente/RecentDownload;->getState()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p2}, Lbr/com/thomas/assistente/RecentDownload;->getState()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x1

    goto :goto_1

    :cond_2
    const/4 v9, 0x0

    .line 123
    .end local v7    # "it\\3":Lbr/com/thomas/assistente/RecentDownload;
    .end local v8    # "$i$a$-filterNot-RecentDownloadStore$removeEntry$items$1\\3\\123\\0":I
    :goto_1
    if-nez v9, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 124
    .end local v6    # "element\\2":Ljava/lang/Object;
    :cond_3
    nop

    .end local v2    # "destination\\2":Ljava/util/Collection;
    .end local v3    # "$this$filterNotTo\\2":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterNotTo\\2\\122":I
    check-cast v2, Ljava/util/List;

    .line 122
    nop

    .line 73
    .end local v0    # "$this$filterNot\\1":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filterNot\\1\\73":I
    nop

    .line 79
    .local v2, "items":Ljava/util/List;
    invoke-direct {p0, p1, v2}, Lbr/com/thomas/assistente/RecentDownloadStore;->write(Landroid/content/Context;Ljava/util/List;)V

    .line 80
    return-void
.end method
