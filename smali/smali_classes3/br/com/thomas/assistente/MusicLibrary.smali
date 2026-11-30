.class public final Lbr/com/thomas/assistente/MusicLibrary;
.super Ljava/lang/Object;
.source "MusicLibrary.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMusicLibrary.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicLibrary.kt\nbr/com/thomas/assistente/MusicLibrary\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,109:1\n1#2:110\n1208#3,2:111\n1236#3,4:113\n1869#3:124\n2746#3,3:125\n1870#3:128\n827#3:129\n855#3,2:130\n1491#3:132\n1516#3,3:133\n1519#3,3:143\n1563#3:149\n1634#3,3:150\n1563#3:157\n1634#3,3:158\n11561#4:117\n11896#4,3:118\n3919#4:121\n4434#4,2:122\n382#5,7:136\n536#5:146\n521#5,2:147\n523#5,4:153\n*S KotlinDebug\n*F\n+ 1 MusicLibrary.kt\nbr/com/thomas/assistente/MusicLibrary\n*L\n57#1:111,2\n57#1:113,4\n94#1:124\n95#1:125,3\n94#1:128\n97#1:129\n97#1:130,2\n98#1:132\n98#1:133,3\n98#1:143,3\n100#1:149\n100#1:150,3\n103#1:157\n103#1:158,3\n70#1:117\n70#1:118,3\n94#1:121\n94#1:122,2\n98#1:136,7\n99#1:146\n99#1:147,2\n99#1:153,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0007\u001a\u00020\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lbr/com/thomas/assistente/MusicLibrary;",
        "",
        "<init>",
        "()V",
        "load",
        "",
        "Lbr/com/thomas/assistente/Track;",
        "context",
        "Landroid/content/Context;",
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
.field public static final INSTANCE:Lbr/com/thomas/assistente/MusicLibrary;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lbr/com/thomas/assistente/MusicLibrary;

    invoke-direct {v0}, Lbr/com/thomas/assistente/MusicLibrary;-><init>()V

    sput-object v0, Lbr/com/thomas/assistente/MusicLibrary;->INSTANCE:Lbr/com/thomas/assistente/MusicLibrary;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final load(Landroid/content/Context;)Ljava/util/List;
    .locals 56
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/Track;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p1

    const-string v0, "context"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    const/16 v2, 0xa

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lbr/com/thomas/assistente/MusicLibrary;

    .line 110
    .local v0, "$this$load_u24lambda_u241\\1":Lbr/com/thomas/assistente/MusicLibrary;
    const/4 v3, 0x0

    .line 57
    .local v3, "$i$a$-runCatching-MusicLibrary$load$overrides$1\\1\\57\\0":I
    sget-object v4, Lbr/com/thomas/assistente/MusicDatabase;->Companion:Lbr/com/thomas/assistente/MusicDatabase$Companion;

    invoke-virtual {v4, v1}, Lbr/com/thomas/assistente/MusicDatabase$Companion;->get(Landroid/content/Context;)Lbr/com/thomas/assistente/MusicDatabase;

    move-result-object v4

    invoke-virtual {v4}, Lbr/com/thomas/assistente/MusicDatabase;->library()Lbr/com/thomas/assistente/LibraryDao;

    move-result-object v4

    invoke-interface {v4}, Lbr/com/thomas/assistente/LibraryDao;->overrides()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$associateBy\\2":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 111
    .local v5, "$i$f$associateBy\\2\\57":I
    invoke-static {v4, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    .line 112
    .local v6, "capacity\\2":I
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7, v6}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v7, Ljava/util/Map;

    .local v7, "destination\\3":Ljava/util/Map;
    move-object v8, v4

    .local v8, "$this$associateByTo\\3":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 113
    .local v9, "$i$f$associateByTo\\3\\112":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 114
    .local v11, "element\\3":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lbr/com/thomas/assistente/TrackOverride;

    .local v12, "it\\4":Lbr/com/thomas/assistente/TrackOverride;
    const/4 v13, 0x0

    .line 57
    .local v13, "$i$a$-associateBy-MusicLibrary$load$overrides$1$1\\4\\114\\1":I
    invoke-virtual {v12}, Lbr/com/thomas/assistente/TrackOverride;->getTrackId()J

    move-result-wide v14

    .end local v12    # "it\\4":Lbr/com/thomas/assistente/TrackOverride;
    .end local v13    # "$i$a$-associateBy-MusicLibrary$load$overrides$1$1\\4\\114\\1":I
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    .line 114
    invoke-interface {v7, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 116
    .end local v11    # "element\\3":Ljava/lang/Object;
    :cond_0
    nop

    .line 112
    .end local v7    # "destination\\3":Ljava/util/Map;
    .end local v8    # "$this$associateByTo\\3":Ljava/lang/Iterable;
    .end local v9    # "$i$f$associateByTo\\3\\112":I
    nop

    .line 57
    .end local v4    # "$this$associateBy\\2":Ljava/lang/Iterable;
    .end local v5    # "$i$f$associateBy\\2\\57":I
    .end local v6    # "capacity\\2":I
    nop

    .end local v0    # "$this$load_u24lambda_u241\\1":Lbr/com/thomas/assistente/MusicLibrary;
    .end local v3    # "$i$a$-runCatching-MusicLibrary$load$overrides$1\\1\\57\\0":I
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v0, v3

    :cond_1
    move-object v3, v0

    check-cast v3, Ljava/util/Map;

    .line 58
    .local v3, "overrides":Ljava/util/Map;
    const-string v0, "library_filters"

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 59
    .local v5, "prefs":Landroid/content/SharedPreferences;
    const-string v0, "hidden_folders"

    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v5, v0, v6}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0

    :cond_2
    move-object v6, v0

    .line 60
    .local v6, "hiddenFolders":Ljava/util/Set;
    const-string v0, "hide_short"

    invoke-interface {v5, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .local v7, "hideShort":Z
    const-string v0, "short_seconds"

    const/16 v8, 0x1e

    invoke-interface {v5, v0, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 61
    .local v8, "shortSeconds":I
    const-string v0, "hide_whatsapp_voice"

    invoke-interface {v5, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    .line 62
    .local v9, "hideVoice":Z
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v0

    check-cast v10, Ljava/util/List;

    .line 63
    .local v10, "result":Ljava/util/List;
    const-string v0, "android.permission.READ_MEDIA_AUDIO"

    invoke-virtual {v1, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x21

    if-ge v0, v12, :cond_3

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {v1, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    move v0, v4

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v0, 0x1

    :goto_3
    move v12, v0

    .line 64
    .local v12, "allowed":Z
    if-eqz v12, :cond_27

    .line 65
    const-string v0, "external"

    invoke-static {v0}, Landroid/provider/MediaStore$Audio$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v14

    .line 66
    .local v14, "collection":Landroid/net/Uri;
    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v15, "_data"

    const-string v16, "date_added"

    const-string v17, "duration"

    const-string v18, "album"

    const-string v19, "album_id"

    const-string v20, "artist"

    const-string v21, "title"

    const-string v22, "_id"

    const/16 v2, 0x9

    const/16 v23, 0x1

    const/16 v11, 0x1d

    move/from16 v24, v4

    const/16 v25, 0x6

    const/16 v26, 0x5

    const/16 v27, 0x4

    const/16 v28, 0x3

    const/16 v29, 0x2

    const/4 v4, 0x7

    new-array v2, v2, [Ljava/lang/String;

    if-lt v13, v11, :cond_5

    aput-object v22, v2, v24

    aput-object v21, v2, v23

    aput-object v20, v2, v29

    aput-object v19, v2, v28

    aput-object v18, v2, v27

    aput-object v17, v2, v26

    aput-object v16, v2, v25

    const-string v13, "relative_path"

    aput-object v13, v2, v4

    const/16 v13, 0x8

    const-string v16, "_size"

    aput-object v16, v2, v13

    goto :goto_4

    :cond_5
    aput-object v22, v2, v24

    aput-object v21, v2, v23

    aput-object v20, v2, v29

    aput-object v19, v2, v28

    aput-object v18, v2, v27

    aput-object v17, v2, v26

    aput-object v16, v2, v25

    aput-object v15, v2, v4

    const/16 v13, 0x8

    const-string v16, "_size"

    aput-object v16, v2, v13

    .line 67
    .local v2, "columns":[Ljava/lang/String;
    :goto_4
    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v13, v11, :cond_6

    const-string v15, "relative_path"

    :cond_6
    move-object v11, v15

    .line 68
    .local v11, "folderColumn":Ljava/lang/String;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "(is_music != 0 OR "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, " LIKE ? OR title LIKE ? OR title LIKE ?)"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    .line 69
    .local v16, "selection":Ljava/lang/String;
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v13

    const-string v15, "AUD-%"

    const-string v4, "PTT-%"

    const-string v1, "%WhatsApp%"

    filled-new-array {v1, v15, v4}, [Ljava/lang/String;

    move-result-object v17

    const-string v18, "title COLLATE NOCASE"

    move-object v15, v2

    .end local v2    # "columns":[Ljava/lang/String;
    .local v15, "columns":[Ljava/lang/String;
    invoke-virtual/range {v13 .. v18}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_26

    check-cast v1, Ljava/io/Closeable;

    :try_start_1
    move-object v2, v1

    check-cast v2, Landroid/database/Cursor;

    .local v2, "c\\5":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 70
    .local v4, "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    move-object v13, v15

    .local v13, "$this$map\\6":[Ljava/lang/Object;
    const/16 v17, 0x0

    .line 117
    .local v17, "$i$f$map\\6\\70":I
    move/from16 v18, v4

    .end local v4    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .local v18, "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    new-instance v4, Ljava/util/ArrayList;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_e

    move-object/from16 v20, v5

    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .local v20, "prefs":Landroid/content/SharedPreferences;
    :try_start_2
    array-length v5, v13

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_d

    .local v4, "destination\\7":Ljava/util/Collection;
    move-object v5, v13

    .local v5, "$this$mapTo\\7":[Ljava/lang/Object;
    const/16 v21, 0x0

    .line 118
    .local v21, "$i$f$mapTo\\7\\117":I
    move/from16 v22, v7

    .end local v7    # "hideShort":Z
    .local v22, "hideShort":Z
    :try_start_3
    array-length v7, v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_c

    move-object/from16 v30, v5

    move/from16 v5, v24

    .end local v5    # "$this$mapTo\\7":[Ljava/lang/Object;
    .local v30, "$this$mapTo\\7":[Ljava/lang/Object;
    :goto_5
    if-ge v5, v7, :cond_7

    :try_start_4
    aget-object v31, v30, v5

    .line 119
    .local v31, "item\\7":Ljava/lang/Object;
    move-object/from16 v32, v31

    .local v32, "it\\8":Ljava/lang/String;
    const/16 v33, 0x0

    .line 70
    .local v33, "$i$a$-map-MusicLibrary$load$1$ix$1\\8\\119\\5":I
    move/from16 v34, v5

    move-object/from16 v5, v32

    .end local v32    # "it\\8":Ljava/lang/String;
    .local v5, "it\\8":Ljava/lang/String;
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v32

    .end local v5    # "it\\8":Ljava/lang/String;
    .end local v33    # "$i$a$-map-MusicLibrary$load$1$ix$1\\8\\119\\5":I
    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 119
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 118
    nop

    .end local v31    # "item\\7":Ljava/lang/Object;
    add-int/lit8 v5, v34, 0x1

    goto :goto_5

    .line 69
    .end local v2    # "c\\5":Landroid/database/Cursor;
    .end local v4    # "destination\\7":Ljava/util/Collection;
    .end local v13    # "$this$map\\6":[Ljava/lang/Object;
    .end local v17    # "$i$f$map\\6\\70":I
    .end local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .end local v21    # "$i$f$mapTo\\7\\117":I
    .end local v30    # "$this$mapTo\\7":[Ljava/lang/Object;
    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object/from16 v48, v3

    move-object/from16 v51, v6

    move/from16 v27, v9

    move-object/from16 v46, v10

    goto/16 :goto_19

    .line 120
    .restart local v2    # "c\\5":Landroid/database/Cursor;
    .restart local v4    # "destination\\7":Ljava/util/Collection;
    .restart local v13    # "$this$map\\6":[Ljava/lang/Object;
    .restart local v17    # "$i$f$map\\6\\70":I
    .restart local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .restart local v21    # "$i$f$mapTo\\7\\117":I
    .restart local v30    # "$this$mapTo\\7":[Ljava/lang/Object;
    :cond_7
    nop

    .end local v4    # "destination\\7":Ljava/util/Collection;
    .end local v21    # "$i$f$mapTo\\7\\117":I
    .end local v30    # "$this$mapTo\\7":[Ljava/lang/Object;
    :try_start_5
    check-cast v4, Ljava/util/List;

    .line 117
    nop

    .line 70
    .end local v13    # "$this$map\\6":[Ljava/lang/Object;
    .end local v17    # "$i$f$map\\6\\70":I
    nop

    .line 71
    .local v4, "ix\\5":Ljava/util/List;
    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    .line 72
    .local v5, "folderRegistry\\5":Ljava/util/LinkedHashSet;
    :goto_6
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_25

    .line 73
    move/from16 v7, v24

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v30

    move-wide/from16 v33, v30

    const/4 v7, 0x7

    .local v33, "id\\5":J
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v17
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_c

    if-ltz v17, :cond_8

    :try_start_6
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_9

    const-string v7, ""
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_7

    :cond_8
    :try_start_7
    const-string v7, ""

    :cond_9
    :goto_7
    move-object/from16 v44, v7

    move-object/from16 v7, v44

    .line 74
    .local v7, "path\\5":Ljava/lang/String;
    invoke-virtual {v5, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 75
    move/from16 v13, v26

    invoke-interface {v4, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Number;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->intValue()I

    move-result v13

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v39

    move/from16 v13, v23

    .local v39, "duration\\5":J
    invoke-interface {v4, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Number;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->intValue()I

    move-result v13

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_c

    if-nez v13, :cond_a

    :try_start_8
    const-string v13, "Sem t\u00edtulo"
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :cond_a
    move-object/from16 v21, v5

    move/from16 v5, v29

    .end local v5    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .local v13, "title0\\5":Ljava/lang/String;
    .local v21, "folderRegistry\\5":Ljava/util/LinkedHashSet;
    :try_start_9
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v29

    check-cast v29, Ljava/lang/Number;

    invoke-virtual/range {v29 .. v29}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_c

    if-nez v5, :cond_b

    :try_start_a
    const-string v5, "Artista desconhecido"
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :cond_b
    move-object/from16 v29, v5

    move/from16 v5, v27

    .local v29, "artist0\\5":Ljava/lang/String;
    :try_start_b
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v27

    check-cast v27, Ljava/lang/Number;

    invoke-virtual/range {v27 .. v27}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_c

    if-nez v5, :cond_c

    :try_start_c
    const-string v5, "\u00c1lbum desconhecido"
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    .line 76
    .local v5, "album0\\5":Ljava/lang/String;
    :cond_c
    move/from16 v27, v9

    .end local v9    # "hideVoice":Z
    .local v27, "hideVoice":Z
    :try_start_d
    invoke-static/range {v33 .. v34}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lbr/com/thomas/assistente/TrackOverride;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    .line 77
    .local v9, "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    if-eqz v9, :cond_f

    :try_start_e
    invoke-virtual {v9}, Lbr/com/thomas/assistente/TrackOverride;->getTitle()Ljava/lang/String;

    move-result-object v32

    if-eqz v32, :cond_f

    move-object/from16 v35, v32

    .line 110
    .local v35, "it\\9":Ljava/lang/String;
    const/16 v36, 0x0

    .line 77
    .local v36, "$i$a$-takeIf-MusicLibrary$load$1$title$1\\9\\77\\5":I
    move-object/from16 v37, v35

    check-cast v37, Ljava/lang/CharSequence;

    invoke-static/range {v37 .. v37}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v37

    .end local v35    # "it\\9":Ljava/lang/String;
    .end local v36    # "$i$a$-takeIf-MusicLibrary$load$1$title$1\\9\\77\\5":I
    if-nez v37, :cond_d

    goto :goto_8

    :cond_d
    const/16 v32, 0x0

    :goto_8
    if-nez v32, :cond_e

    goto :goto_9

    :cond_e
    move-object/from16 v35, v32

    goto :goto_a

    .line 69
    .end local v2    # "c\\5":Landroid/database/Cursor;
    .end local v4    # "ix\\5":Ljava/util/List;
    .end local v5    # "album0\\5":Ljava/lang/String;
    .end local v7    # "path\\5":Ljava/lang/String;
    .end local v9    # "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    .end local v13    # "title0\\5":Ljava/lang/String;
    .end local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .end local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .end local v29    # "artist0\\5":Ljava/lang/String;
    .end local v33    # "id\\5":J
    .end local v39    # "duration\\5":J
    :catchall_2
    move-exception v0

    move-object v2, v0

    move-object/from16 v48, v3

    move-object/from16 v51, v6

    move-object/from16 v46, v10

    goto/16 :goto_19

    .line 77
    .restart local v2    # "c\\5":Landroid/database/Cursor;
    .restart local v4    # "ix\\5":Ljava/util/List;
    .restart local v5    # "album0\\5":Ljava/lang/String;
    .restart local v7    # "path\\5":Ljava/lang/String;
    .restart local v9    # "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    .restart local v13    # "title0\\5":Ljava/lang/String;
    .restart local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .restart local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .restart local v29    # "artist0\\5":Ljava/lang/String;
    .restart local v33    # "id\\5":J
    .restart local v39    # "duration\\5":J
    :cond_f
    :goto_9
    move-object/from16 v35, v13

    :goto_a
    move-object/from16 v32, v35

    .line 78
    .local v32, "title\\5":Ljava/lang/String;
    if-eqz v9, :cond_11

    invoke-virtual {v9}, Lbr/com/thomas/assistente/TrackOverride;->getArtist()Ljava/lang/String;

    move-result-object v35

    if-eqz v35, :cond_11

    move-object/from16 v36, v35

    .line 110
    .local v36, "it\\10":Ljava/lang/String;
    const/16 v37, 0x0

    .line 78
    .local v37, "$i$a$-takeIf-MusicLibrary$load$1$artist$1\\10\\78\\5":I
    move-object/from16 v38, v36

    check-cast v38, Ljava/lang/CharSequence;

    invoke-static/range {v38 .. v38}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v38

    .end local v36    # "it\\10":Ljava/lang/String;
    .end local v37    # "$i$a$-takeIf-MusicLibrary$load$1$artist$1\\10\\78\\5":I
    if-nez v38, :cond_10

    goto :goto_b

    :cond_10
    const/16 v35, 0x0

    :goto_b
    if-nez v35, :cond_12

    :cond_11
    move-object/from16 v35, v29

    :cond_12
    move-object/from16 v46, v35

    .line 79
    .local v46, "artist\\5":Ljava/lang/String;
    if-eqz v9, :cond_14

    invoke-virtual {v9}, Lbr/com/thomas/assistente/TrackOverride;->getAlbum()Ljava/lang/String;

    move-result-object v35

    if-eqz v35, :cond_14

    move-object/from16 v36, v35

    .line 110
    .local v36, "it\\11":Ljava/lang/String;
    const/16 v37, 0x0

    .line 79
    .local v37, "$i$a$-takeIf-MusicLibrary$load$1$album$1\\11\\79\\5":I
    move-object/from16 v38, v36

    check-cast v38, Ljava/lang/CharSequence;

    invoke-static/range {v38 .. v38}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v38
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .end local v36    # "it\\11":Ljava/lang/String;
    .end local v37    # "$i$a$-takeIf-MusicLibrary$load$1$album$1\\11\\79\\5":I
    if-nez v38, :cond_13

    goto :goto_c

    :cond_13
    const/16 v35, 0x0

    :goto_c
    if-nez v35, :cond_15

    :cond_14
    move-object/from16 v35, v5

    :cond_15
    move-object/from16 v47, v35

    .line 80
    .local v47, "album\\5":Ljava/lang/String;
    move-object/from16 v48, v3

    .end local v3    # "overrides":Ljava/util/Map;
    .local v48, "overrides":Ljava/util/Map;
    :try_start_f
    const-string v3, "<unknown>"
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    move-object/from16 v49, v9

    move-object/from16 v9, v46

    move-object/from16 v46, v10

    const/4 v10, 0x1

    .end local v10    # "result":Ljava/util/List;
    .local v9, "artist\\5":Ljava/lang/String;
    .local v46, "result":Ljava/util/List;
    .local v49, "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    :try_start_10
    invoke-static {v9, v3, v10}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    if-nez v3, :cond_17

    :try_start_11
    const-string v3, "unknown"

    invoke-static {v9, v3, v10}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_17

    move-object v3, v9

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    if-eqz v3, :cond_16

    goto :goto_d

    :cond_16
    move-object/from16 v36, v9

    goto :goto_e

    .line 69
    .end local v2    # "c\\5":Landroid/database/Cursor;
    .end local v4    # "ix\\5":Ljava/util/List;
    .end local v5    # "album0\\5":Ljava/lang/String;
    .end local v7    # "path\\5":Ljava/lang/String;
    .end local v9    # "artist\\5":Ljava/lang/String;
    .end local v13    # "title0\\5":Ljava/lang/String;
    .end local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .end local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .end local v29    # "artist0\\5":Ljava/lang/String;
    .end local v32    # "title\\5":Ljava/lang/String;
    .end local v33    # "id\\5":J
    .end local v39    # "duration\\5":J
    .end local v47    # "album\\5":Ljava/lang/String;
    .end local v49    # "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    :catchall_3
    move-exception v0

    move-object v2, v0

    move-object/from16 v51, v6

    goto/16 :goto_19

    .line 80
    .restart local v2    # "c\\5":Landroid/database/Cursor;
    .restart local v4    # "ix\\5":Ljava/util/List;
    .restart local v5    # "album0\\5":Ljava/lang/String;
    .restart local v7    # "path\\5":Ljava/lang/String;
    .restart local v9    # "artist\\5":Ljava/lang/String;
    .restart local v13    # "title0\\5":Ljava/lang/String;
    .restart local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .restart local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .restart local v29    # "artist0\\5":Ljava/lang/String;
    .restart local v32    # "title\\5":Ljava/lang/String;
    .restart local v33    # "id\\5":J
    .restart local v39    # "duration\\5":J
    .restart local v47    # "album\\5":Ljava/lang/String;
    .restart local v49    # "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    :cond_17
    :goto_d
    :try_start_12
    const-string v3, "Desconhecido"

    move-object/from16 v36, v3

    .line 81
    .local v36, "cleanArtist\\5":Ljava/lang/String;
    :goto_e
    const-string v3, "<unknown>"

    move-object/from16 v10, v47

    move-object/from16 v47, v9

    const/4 v9, 0x1

    .end local v9    # "artist\\5":Ljava/lang/String;
    .local v10, "album\\5":Ljava/lang/String;
    .local v47, "artist\\5":Ljava/lang/String;
    invoke-static {v10, v3, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    if-nez v3, :cond_19

    :try_start_13
    const-string v3, "unknown"

    invoke-static {v10, v3, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_19

    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_3

    if-eqz v3, :cond_18

    goto :goto_f

    :cond_18
    move-object/from16 v43, v10

    goto :goto_10

    :cond_19
    :goto_f
    :try_start_14
    const-string v3, "Desconhecido"

    move-object/from16 v43, v3

    .line 82
    .local v43, "cleanAlbum\\5":Ljava/lang/String;
    :goto_10
    move-object v3, v7

    check-cast v3, Ljava/lang/CharSequence;

    const-string v9, "WhatsApp"

    check-cast v9, Ljava/lang/CharSequence;

    move-object/from16 v50, v10

    const/4 v10, 0x1

    .end local v10    # "album\\5":Ljava/lang/String;
    .local v50, "album\\5":Ljava/lang/String;
    invoke-static {v3, v9, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    if-nez v3, :cond_1c

    :try_start_15
    const-string v3, "AUD-"

    move-object/from16 v9, v32

    .end local v32    # "title\\5":Ljava/lang/String;
    .local v9, "title\\5":Ljava/lang/String;
    invoke-static {v9, v3, v10}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1b

    const-string v3, "PTT-"

    invoke-static {v9, v3, v10}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1b

    move-object v3, v7

    check-cast v3, Ljava/lang/CharSequence;

    const-string v10, "AUD-"

    check-cast v10, Ljava/lang/CharSequence;

    move-object/from16 v35, v9

    const/4 v9, 0x1

    .end local v9    # "title\\5":Ljava/lang/String;
    .local v35, "title\\5":Ljava/lang/String;
    invoke-static {v3, v10, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_1d

    move-object v3, v7

    check-cast v3, Ljava/lang/CharSequence;

    const-string v9, "PTT-"

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v10, 0x1

    invoke-static {v3, v9, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_3

    if-eqz v3, :cond_1a

    goto :goto_11

    :cond_1a
    const/4 v3, 0x0

    goto :goto_12

    .end local v35    # "title\\5":Ljava/lang/String;
    .restart local v9    # "title\\5":Ljava/lang/String;
    :cond_1b
    move-object/from16 v35, v9

    .end local v9    # "title\\5":Ljava/lang/String;
    .restart local v35    # "title\\5":Ljava/lang/String;
    goto :goto_11

    .end local v35    # "title\\5":Ljava/lang/String;
    .restart local v32    # "title\\5":Ljava/lang/String;
    :cond_1c
    move-object/from16 v35, v32

    .end local v32    # "title\\5":Ljava/lang/String;
    .restart local v35    # "title\\5":Ljava/lang/String;
    :cond_1d
    :goto_11
    const/4 v3, 0x1

    .line 83
    .local v3, "voice\\5":Z
    :goto_12
    :try_start_16
    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_24

    if-eqz v22, :cond_1f

    int-to-long v9, v8

    const-wide/16 v37, 0x3e8

    mul-long v9, v9, v37

    cmp-long v9, v39, v9

    if-ltz v9, :cond_1e

    goto :goto_14

    :cond_1e
    :goto_13
    move-object/from16 v5, v21

    move/from16 v9, v27

    move-object/from16 v10, v46

    move-object/from16 v3, v48

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v26, 0x5

    const/16 v27, 0x4

    const/16 v29, 0x2

    goto/16 :goto_6

    :cond_1f
    :goto_14
    if-eqz v27, :cond_20

    if-eqz v3, :cond_20

    goto :goto_13

    .line 84
    :cond_20
    move/from16 v9, v28

    invoke-interface {v4, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v37

    move-wide/from16 v51, v37

    .local v51, "albumId\\5":J
    move-wide/from16 v9, v33

    .end local v33    # "id\\5":J
    .local v9, "id\\5":J
    invoke-static {v0, v9, v10}, Landroid/provider/MediaStore$Audio$Media;->getContentUri(Ljava/lang/String;J)Landroid/net/Uri;

    move-result-object v32

    move-object/from16 v53, v0

    invoke-virtual/range {v32 .. v32}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    move/from16 v54, v3

    .end local v3    # "voice\\5":Z
    .local v54, "voice\\5":Z
    const-string v3, "toString(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v37, v0

    .line 85
    .local v37, "uri\\5":Ljava/lang/String;
    move-object v0, v5

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_8

    if-nez v0, :cond_22

    const/4 v0, 0x1

    :try_start_17
    new-array v3, v0, [C

    const/16 v23, 0x2f

    const/16 v24, 0x0

    aput-char v23, v3, v24
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_6

    :try_start_18
    invoke-static {v7, v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_21

    move-object/from16 v55, v5

    move-object v3, v6

    move-wide/from16 v5, v51

    goto :goto_16

    .line 86
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "content://media/external/audio/albumart/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_5

    move-object/from16 v55, v5

    move-object v3, v6

    move-wide/from16 v5, v51

    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v51    # "albumId\\5":J
    .local v3, "hiddenFolders":Ljava/util/Set;
    .local v5, "albumId\\5":J
    .local v55, "album0\\5":Ljava/lang/String;
    :try_start_19
    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_4

    move-object/from16 v38, v0

    goto :goto_17

    .line 69
    .end local v2    # "c\\5":Landroid/database/Cursor;
    .end local v4    # "ix\\5":Ljava/util/List;
    .end local v5    # "albumId\\5":J
    .end local v7    # "path\\5":Ljava/lang/String;
    .end local v9    # "id\\5":J
    .end local v13    # "title0\\5":Ljava/lang/String;
    .end local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .end local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .end local v29    # "artist0\\5":Ljava/lang/String;
    .end local v35    # "title\\5":Ljava/lang/String;
    .end local v36    # "cleanArtist\\5":Ljava/lang/String;
    .end local v37    # "uri\\5":Ljava/lang/String;
    .end local v39    # "duration\\5":J
    .end local v43    # "cleanAlbum\\5":Ljava/lang/String;
    .end local v47    # "artist\\5":Ljava/lang/String;
    .end local v49    # "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    .end local v50    # "album\\5":Ljava/lang/String;
    .end local v54    # "voice\\5":Z
    .end local v55    # "album0\\5":Ljava/lang/String;
    :catchall_4
    move-exception v0

    goto :goto_15

    .end local v3    # "hiddenFolders":Ljava/util/Set;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    :catchall_5
    move-exception v0

    move-object v3, v6

    move-object v2, v0

    move-object/from16 v51, v3

    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v3    # "hiddenFolders":Ljava/util/Set;
    goto/16 :goto_19

    .end local v3    # "hiddenFolders":Ljava/util/Set;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    :catchall_6
    move-exception v0

    move-object v3, v6

    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v3    # "hiddenFolders":Ljava/util/Set;
    :goto_15
    move-object v2, v0

    move-object/from16 v51, v3

    goto/16 :goto_19

    .line 85
    .end local v3    # "hiddenFolders":Ljava/util/Set;
    .restart local v2    # "c\\5":Landroid/database/Cursor;
    .restart local v4    # "ix\\5":Ljava/util/List;
    .local v5, "album0\\5":Ljava/lang/String;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v7    # "path\\5":Ljava/lang/String;
    .restart local v9    # "id\\5":J
    .restart local v13    # "title0\\5":Ljava/lang/String;
    .restart local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .restart local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .restart local v29    # "artist0\\5":Ljava/lang/String;
    .restart local v35    # "title\\5":Ljava/lang/String;
    .restart local v36    # "cleanArtist\\5":Ljava/lang/String;
    .restart local v37    # "uri\\5":Ljava/lang/String;
    .restart local v39    # "duration\\5":J
    .restart local v43    # "cleanAlbum\\5":Ljava/lang/String;
    .restart local v47    # "artist\\5":Ljava/lang/String;
    .restart local v49    # "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    .restart local v50    # "album\\5":Ljava/lang/String;
    .restart local v51    # "albumId\\5":J
    .restart local v54    # "voice\\5":Z
    :cond_22
    move-object/from16 v55, v5

    move-object v3, v6

    move-wide/from16 v5, v51

    const/16 v24, 0x0

    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v51    # "albumId\\5":J
    .restart local v3    # "hiddenFolders":Ljava/util/Set;
    .local v5, "albumId\\5":J
    .restart local v55    # "album0\\5":Ljava/lang/String;
    :goto_16
    const/16 v38, 0x0

    :goto_17
    nop

    .line 87
    .local v38, "albumArt\\5":Ljava/lang/String;
    :try_start_1a
    move-object/from16 v0, v46

    check-cast v0, Ljava/util/Collection;

    new-instance v32, Lbr/com/thomas/assistente/Track;
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_7

    .line 88
    move-object/from16 v51, v3

    move/from16 v3, v25

    .end local v3    # "hiddenFolders":Ljava/util/Set;
    .local v51, "hiddenFolders":Ljava/util/Set;
    :try_start_1b
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v25

    check-cast v25, Ljava/lang/Number;

    invoke-virtual/range {v25 .. v25}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v41

    if-eqz v49, :cond_23

    invoke-virtual/range {v49 .. v49}, Lbr/com/thomas/assistente/TrackOverride;->getCoverPath()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v45, v3

    goto :goto_18

    :cond_23
    const/16 v45, 0x0

    .line 87
    :goto_18
    move-object/from16 v44, v7

    move-wide/from16 v33, v9

    .end local v7    # "path\\5":Ljava/lang/String;
    .end local v9    # "id\\5":J
    .restart local v33    # "id\\5":J
    .local v44, "path\\5":Ljava/lang/String;
    invoke-direct/range {v32 .. v45}, Lbr/com/thomas/assistente/Track;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v3, v32

    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v5, v21

    move/from16 v9, v27

    move-object/from16 v10, v46

    move-object/from16 v3, v48

    move-object/from16 v6, v51

    move-object/from16 v0, v53

    const/16 v23, 0x1

    const/16 v25, 0x6

    const/16 v26, 0x5

    const/16 v27, 0x4

    const/16 v28, 0x3

    const/16 v29, 0x2

    goto/16 :goto_6

    .line 69
    .end local v2    # "c\\5":Landroid/database/Cursor;
    .end local v4    # "ix\\5":Ljava/util/List;
    .end local v5    # "albumId\\5":J
    .end local v13    # "title0\\5":Ljava/lang/String;
    .end local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .end local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .end local v29    # "artist0\\5":Ljava/lang/String;
    .end local v33    # "id\\5":J
    .end local v35    # "title\\5":Ljava/lang/String;
    .end local v36    # "cleanArtist\\5":Ljava/lang/String;
    .end local v37    # "uri\\5":Ljava/lang/String;
    .end local v38    # "albumArt\\5":Ljava/lang/String;
    .end local v39    # "duration\\5":J
    .end local v43    # "cleanAlbum\\5":Ljava/lang/String;
    .end local v44    # "path\\5":Ljava/lang/String;
    .end local v47    # "artist\\5":Ljava/lang/String;
    .end local v49    # "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    .end local v50    # "album\\5":Ljava/lang/String;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .end local v54    # "voice\\5":Z
    .end local v55    # "album0\\5":Ljava/lang/String;
    .restart local v3    # "hiddenFolders":Ljava/util/Set;
    :catchall_7
    move-exception v0

    move-object/from16 v51, v3

    move-object v2, v0

    .end local v3    # "hiddenFolders":Ljava/util/Set;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    goto/16 :goto_19

    .line 83
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local v2    # "c\\5":Landroid/database/Cursor;
    .local v3, "voice\\5":Z
    .restart local v4    # "ix\\5":Ljava/util/List;
    .local v5, "album0\\5":Ljava/lang/String;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v7    # "path\\5":Ljava/lang/String;
    .restart local v13    # "title0\\5":Ljava/lang/String;
    .restart local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .restart local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .restart local v29    # "artist0\\5":Ljava/lang/String;
    .restart local v33    # "id\\5":J
    .restart local v35    # "title\\5":Ljava/lang/String;
    .restart local v36    # "cleanArtist\\5":Ljava/lang/String;
    .restart local v39    # "duration\\5":J
    .restart local v43    # "cleanAlbum\\5":Ljava/lang/String;
    .restart local v47    # "artist\\5":Ljava/lang/String;
    .restart local v49    # "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    .restart local v50    # "album\\5":Ljava/lang/String;
    :cond_24
    move-object/from16 v53, v0

    move/from16 v54, v3

    move-object/from16 v55, v5

    move-object/from16 v51, v6

    move-object/from16 v44, v7

    const/16 v24, 0x0

    .end local v3    # "voice\\5":Z
    .end local v5    # "album0\\5":Ljava/lang/String;
    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v7    # "path\\5":Ljava/lang/String;
    .restart local v44    # "path\\5":Ljava/lang/String;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local v54    # "voice\\5":Z
    .restart local v55    # "album0\\5":Ljava/lang/String;
    move-object/from16 v5, v21

    move/from16 v9, v27

    move-object/from16 v10, v46

    move-object/from16 v3, v48

    const/16 v23, 0x1

    const/16 v25, 0x6

    const/16 v26, 0x5

    const/16 v27, 0x4

    const/16 v28, 0x3

    const/16 v29, 0x2

    goto/16 :goto_6

    .line 69
    .end local v2    # "c\\5":Landroid/database/Cursor;
    .end local v4    # "ix\\5":Ljava/util/List;
    .end local v13    # "title0\\5":Ljava/lang/String;
    .end local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .end local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .end local v29    # "artist0\\5":Ljava/lang/String;
    .end local v33    # "id\\5":J
    .end local v35    # "title\\5":Ljava/lang/String;
    .end local v36    # "cleanArtist\\5":Ljava/lang/String;
    .end local v39    # "duration\\5":J
    .end local v43    # "cleanAlbum\\5":Ljava/lang/String;
    .end local v44    # "path\\5":Ljava/lang/String;
    .end local v47    # "artist\\5":Ljava/lang/String;
    .end local v49    # "override\\5":Lbr/com/thomas/assistente/TrackOverride;
    .end local v50    # "album\\5":Ljava/lang/String;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .end local v54    # "voice\\5":Z
    .end local v55    # "album0\\5":Ljava/lang/String;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    :catchall_8
    move-exception v0

    move-object/from16 v51, v6

    move-object v2, v0

    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    goto/16 :goto_19

    .end local v46    # "result":Ljava/util/List;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .local v10, "result":Ljava/util/List;
    :catchall_9
    move-exception v0

    move-object/from16 v51, v6

    move-object/from16 v46, v10

    move-object v2, v0

    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v10    # "result":Ljava/util/List;
    .restart local v46    # "result":Ljava/util/List;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    goto/16 :goto_19

    .end local v46    # "result":Ljava/util/List;
    .end local v48    # "overrides":Ljava/util/Map;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .local v3, "overrides":Ljava/util/Map;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v10    # "result":Ljava/util/List;
    :catchall_a
    move-exception v0

    move-object/from16 v48, v3

    move-object/from16 v51, v6

    move-object/from16 v46, v10

    move-object v2, v0

    .end local v3    # "overrides":Ljava/util/Map;
    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v10    # "result":Ljava/util/List;
    .restart local v46    # "result":Ljava/util/List;
    .restart local v48    # "overrides":Ljava/util/Map;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    goto :goto_19

    .line 90
    .end local v27    # "hideVoice":Z
    .end local v46    # "result":Ljava/util/List;
    .end local v48    # "overrides":Ljava/util/Map;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local v2    # "c\\5":Landroid/database/Cursor;
    .restart local v3    # "overrides":Ljava/util/Map;
    .restart local v4    # "ix\\5":Ljava/util/List;
    .local v5, "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .local v9, "hideVoice":Z
    .restart local v10    # "result":Ljava/util/List;
    .restart local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    :cond_25
    move-object/from16 v48, v3

    move-object/from16 v21, v5

    move-object/from16 v51, v6

    move/from16 v27, v9

    move-object/from16 v46, v10

    .end local v3    # "overrides":Ljava/util/Map;
    .end local v5    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v9    # "hideVoice":Z
    .end local v10    # "result":Ljava/util/List;
    .restart local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    .restart local v27    # "hideVoice":Z
    .restart local v46    # "result":Ljava/util/List;
    .restart local v48    # "overrides":Ljava/util/Map;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    invoke-interface/range {v20 .. v20}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "all_folders"

    move-object/from16 v5, v21

    check-cast v5, Ljava/util/Set;

    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 91
    nop

    .end local v2    # "c\\5":Landroid/database/Cursor;
    .end local v4    # "ix\\5":Ljava/util/List;
    .end local v18    # "$i$a$-use-MusicLibrary$load$1\\5\\69\\0":I
    .end local v21    # "folderRegistry\\5":Ljava/util/LinkedHashSet;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_b

    .line 69
    const/4 v0, 0x0

    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1a

    :catchall_b
    move-exception v0

    move-object v2, v0

    goto :goto_19

    .end local v27    # "hideVoice":Z
    .end local v46    # "result":Ljava/util/List;
    .end local v48    # "overrides":Ljava/util/Map;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local v3    # "overrides":Ljava/util/Map;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v9    # "hideVoice":Z
    .restart local v10    # "result":Ljava/util/List;
    :catchall_c
    move-exception v0

    move-object/from16 v48, v3

    move-object/from16 v51, v6

    move/from16 v27, v9

    move-object/from16 v46, v10

    move-object v2, v0

    .end local v3    # "overrides":Ljava/util/Map;
    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v9    # "hideVoice":Z
    .end local v10    # "result":Ljava/util/List;
    .restart local v27    # "hideVoice":Z
    .restart local v46    # "result":Ljava/util/List;
    .restart local v48    # "overrides":Ljava/util/Map;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    goto :goto_19

    .end local v22    # "hideShort":Z
    .end local v27    # "hideVoice":Z
    .end local v46    # "result":Ljava/util/List;
    .end local v48    # "overrides":Ljava/util/Map;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local v3    # "overrides":Ljava/util/Map;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .local v7, "hideShort":Z
    .restart local v9    # "hideVoice":Z
    .restart local v10    # "result":Ljava/util/List;
    :catchall_d
    move-exception v0

    move-object/from16 v48, v3

    move-object/from16 v51, v6

    move/from16 v22, v7

    move/from16 v27, v9

    move-object/from16 v46, v10

    move-object v2, v0

    .end local v3    # "overrides":Ljava/util/Map;
    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v7    # "hideShort":Z
    .end local v9    # "hideVoice":Z
    .end local v10    # "result":Ljava/util/List;
    .restart local v22    # "hideShort":Z
    .restart local v27    # "hideVoice":Z
    .restart local v46    # "result":Ljava/util/List;
    .restart local v48    # "overrides":Ljava/util/Map;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    goto :goto_19

    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v22    # "hideShort":Z
    .end local v27    # "hideVoice":Z
    .end local v46    # "result":Ljava/util/List;
    .end local v48    # "overrides":Ljava/util/Map;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local v3    # "overrides":Ljava/util/Map;
    .local v5, "prefs":Landroid/content/SharedPreferences;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v7    # "hideShort":Z
    .restart local v9    # "hideVoice":Z
    .restart local v10    # "result":Ljava/util/List;
    :catchall_e
    move-exception v0

    move-object/from16 v48, v3

    move-object/from16 v20, v5

    move-object/from16 v51, v6

    move/from16 v22, v7

    move/from16 v27, v9

    move-object/from16 v46, v10

    move-object v2, v0

    .end local v3    # "overrides":Ljava/util/Map;
    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v7    # "hideShort":Z
    .end local v8    # "shortSeconds":I
    .end local v9    # "hideVoice":Z
    .end local v10    # "result":Ljava/util/List;
    .end local v11    # "folderColumn":Ljava/lang/String;
    .end local v12    # "allowed":Z
    .end local v14    # "collection":Landroid/net/Uri;
    .end local v15    # "columns":[Ljava/lang/String;
    .end local v16    # "selection":Ljava/lang/String;
    .end local p1    # "context":Landroid/content/Context;
    :goto_19
    :try_start_1c
    throw v2
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_f

    .restart local v8    # "shortSeconds":I
    .restart local v11    # "folderColumn":Ljava/lang/String;
    .restart local v12    # "allowed":Z
    .restart local v14    # "collection":Landroid/net/Uri;
    .restart local v15    # "columns":[Ljava/lang/String;
    .restart local v16    # "selection":Ljava/lang/String;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v22    # "hideShort":Z
    .restart local v27    # "hideVoice":Z
    .restart local v46    # "result":Ljava/util/List;
    .restart local v48    # "overrides":Ljava/util/Map;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_f
    move-exception v0

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v22    # "hideShort":Z
    .end local v27    # "hideVoice":Z
    .end local v46    # "result":Ljava/util/List;
    .end local v48    # "overrides":Ljava/util/Map;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local v3    # "overrides":Ljava/util/Map;
    .restart local v5    # "prefs":Landroid/content/SharedPreferences;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v7    # "hideShort":Z
    .restart local v9    # "hideVoice":Z
    .restart local v10    # "result":Ljava/util/List;
    :cond_26
    move-object/from16 v48, v3

    move-object/from16 v20, v5

    move-object/from16 v51, v6

    move/from16 v22, v7

    move/from16 v27, v9

    move-object/from16 v46, v10

    .end local v3    # "overrides":Ljava/util/Map;
    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v7    # "hideShort":Z
    .end local v9    # "hideVoice":Z
    .end local v10    # "result":Ljava/util/List;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v22    # "hideShort":Z
    .restart local v27    # "hideVoice":Z
    .restart local v46    # "result":Ljava/util/List;
    .restart local v48    # "overrides":Ljava/util/Map;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    goto :goto_1a

    .line 64
    .end local v11    # "folderColumn":Ljava/lang/String;
    .end local v14    # "collection":Landroid/net/Uri;
    .end local v15    # "columns":[Ljava/lang/String;
    .end local v16    # "selection":Ljava/lang/String;
    .end local v20    # "prefs":Landroid/content/SharedPreferences;
    .end local v22    # "hideShort":Z
    .end local v27    # "hideVoice":Z
    .end local v46    # "result":Ljava/util/List;
    .end local v48    # "overrides":Ljava/util/Map;
    .end local v51    # "hiddenFolders":Ljava/util/Set;
    .restart local v3    # "overrides":Ljava/util/Map;
    .restart local v5    # "prefs":Landroid/content/SharedPreferences;
    .restart local v6    # "hiddenFolders":Ljava/util/Set;
    .restart local v7    # "hideShort":Z
    .restart local v9    # "hideVoice":Z
    .restart local v10    # "result":Ljava/util/List;
    :cond_27
    move-object/from16 v48, v3

    move/from16 v24, v4

    move-object/from16 v20, v5

    move-object/from16 v51, v6

    move/from16 v22, v7

    move/from16 v27, v9

    move-object/from16 v46, v10

    .line 93
    .end local v3    # "overrides":Ljava/util/Map;
    .end local v5    # "prefs":Landroid/content/SharedPreferences;
    .end local v6    # "hiddenFolders":Ljava/util/Set;
    .end local v7    # "hideShort":Z
    .end local v9    # "hideVoice":Z
    .end local v10    # "result":Ljava/util/List;
    .restart local v20    # "prefs":Landroid/content/SharedPreferences;
    .restart local v22    # "hideShort":Z
    .restart local v27    # "hideVoice":Z
    .restart local v46    # "result":Ljava/util/List;
    .restart local v48    # "overrides":Ljava/util/Map;
    .restart local v51    # "hiddenFolders":Ljava/util/Set;
    :goto_1a
    new-instance v0, Ljava/io/File;

    sget-object v1, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "ThomasMusic"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 94
    .local v0, "appMusic":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    const-string v2, "toLowerCase(...)"

    if-eqz v1, :cond_31

    .local v1, "$this$filter\\12":[Ljava/lang/Object;
    const/4 v3, 0x0

    .line 121
    .local v3, "$i$f$filter\\12\\94":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination\\13":Ljava/util/Collection;
    move-object v5, v1

    .local v5, "$this$filterTo\\13":[Ljava/lang/Object;
    const/4 v6, 0x0

    .line 122
    .local v6, "$i$f$filterTo\\13\\121":I
    array-length v7, v5

    move/from16 v9, v24

    :goto_1b
    if-ge v9, v7, :cond_2b

    aget-object v10, v5, v9

    .local v10, "element\\13":Ljava/lang/Object;
    move-object v11, v10

    .local v11, "it\\14":Ljava/io/File;
    const/4 v13, 0x0

    .line 94
    .local v13, "$i$a$-filter-MusicLibrary$load$2\\14\\122\\0":I
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v14

    if-eqz v14, :cond_28

    const-string v32, "flac"

    const-string v33, "aac"

    const-string v28, "mp3"

    const-string v29, "m4a"

    const-string v30, "ogg"

    const-string v31, "wav"

    filled-new-array/range {v28 .. v33}, [Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v14

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v11}, Lkotlin/io/FilesKt;->getExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v0

    .end local v0    # "appMusic":Ljava/io/File;
    .local v16, "appMusic":Ljava/io/File;
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v15, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v14, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 v0, 0x1

    goto :goto_1c

    .end local v16    # "appMusic":Ljava/io/File;
    .restart local v0    # "appMusic":Ljava/io/File;
    :cond_28
    move-object/from16 v16, v0

    .end local v0    # "appMusic":Ljava/io/File;
    .restart local v16    # "appMusic":Ljava/io/File;
    :cond_29
    move/from16 v0, v24

    .line 122
    .end local v11    # "it\\14":Ljava/io/File;
    .end local v13    # "$i$a$-filter-MusicLibrary$load$2\\14\\122\\0":I
    :goto_1c
    if-eqz v0, :cond_2a

    invoke-interface {v4, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v10    # "element\\13":Ljava/lang/Object;
    :cond_2a
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, v16

    goto :goto_1b

    .line 123
    .end local v16    # "appMusic":Ljava/io/File;
    .restart local v0    # "appMusic":Ljava/io/File;
    :cond_2b
    move-object/from16 v16, v0

    .end local v0    # "appMusic":Ljava/io/File;
    .end local v4    # "destination\\13":Ljava/util/Collection;
    .end local v5    # "$this$filterTo\\13":[Ljava/lang/Object;
    .end local v6    # "$i$f$filterTo\\13\\121":I
    .restart local v16    # "appMusic":Ljava/io/File;
    move-object v0, v4

    check-cast v0, Ljava/util/List;

    .line 121
    nop

    .line 94
    .end local v1    # "$this$filter\\12":[Ljava/lang/Object;
    .end local v3    # "$i$f$filter\\12\\94":I
    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach\\15":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 124
    .local v1, "$i$f$forEach\\15\\94":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_30

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element\\15":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Ljava/io/File;

    .local v5, "f\\16":Ljava/io/File;
    const/4 v6, 0x0

    .line 95
    .local v6, "$i$a$-forEach-MusicLibrary$load$3\\16\\124\\0":I
    invoke-static {v5}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "toString(...)"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .local v7, "uri\\16":Ljava/lang/String;
    move-object/from16 v9, v46

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$none\\17":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 125
    .local v10, "$i$f$none\\17\\95":I
    instance-of v11, v9, Ljava/util/Collection;

    if-eqz v11, :cond_2c

    move-object v11, v9

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_2c

    move-object/from16 v17, v0

    const/4 v0, 0x1

    goto :goto_1f

    .line 126
    :cond_2c
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1e
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2e

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element\\17":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lbr/com/thomas/assistente/Track;

    .local v14, "it\\18":Lbr/com/thomas/assistente/Track;
    const/4 v15, 0x0

    .line 95
    .local v15, "$i$a$-none-MusicLibrary$load$3$1\\18\\126\\16":I
    move-object/from16 v17, v0

    .end local v0    # "$this$forEach\\15":Ljava/lang/Iterable;
    .local v17, "$this$forEach\\15":Ljava/lang/Iterable;
    invoke-virtual {v14}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 126
    .end local v14    # "it\\18":Lbr/com/thomas/assistente/Track;
    .end local v15    # "$i$a$-none-MusicLibrary$load$3$1\\18\\126\\16":I
    if-eqz v0, :cond_2d

    move/from16 v0, v24

    goto :goto_1f

    :cond_2d
    move-object/from16 v0, v17

    goto :goto_1e

    .line 127
    .end local v13    # "element\\17":Ljava/lang/Object;
    .end local v17    # "$this$forEach\\15":Ljava/lang/Iterable;
    .restart local v0    # "$this$forEach\\15":Ljava/lang/Iterable;
    :cond_2e
    move-object/from16 v17, v0

    .end local v0    # "$this$forEach\\15":Ljava/lang/Iterable;
    .restart local v17    # "$this$forEach\\15":Ljava/lang/Iterable;
    const/4 v0, 0x1

    .line 95
    .end local v9    # "$this$none\\17":Ljava/lang/Iterable;
    .end local v10    # "$i$f$none\\17\\95":I
    :goto_1f
    if-eqz v0, :cond_2f

    move-object/from16 v0, v46

    check-cast v0, Ljava/util/Collection;

    new-instance v28, Lbr/com/thomas/assistente/Track;

    invoke-virtual {v5}, Ljava/io/File;->hashCode()I

    move-result v9

    int-to-long v9, v9

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v5}, Lkotlin/io/FilesKt;->getNameWithoutExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v31

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    const/16 v11, 0x3e8

    move-object v15, v3

    move-object/from16 v18, v4

    .end local v4    # "element\\15":Ljava/lang/Object;
    .local v18, "element\\15":Ljava/lang/Object;
    int-to-long v3, v11

    div-long v37, v13, v3

    const/16 v42, 0x200

    const/16 v43, 0x0

    const-string v32, "Desconhecido"

    const/16 v34, 0x0

    const-wide/16 v35, 0x0

    const-string v39, "Desconhecido"

    const-string v40, "Music/ThomasMusic/"

    const/16 v41, 0x0

    move-object/from16 v33, v7

    move-wide/from16 v29, v9

    .end local v7    # "uri\\16":Ljava/lang/String;
    .local v33, "uri\\16":Ljava/lang/String;
    invoke-direct/range {v28 .. v43}, Lbr/com/thomas/assistente/Track;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, v28

    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_20

    .end local v18    # "element\\15":Ljava/lang/Object;
    .end local v33    # "uri\\16":Ljava/lang/String;
    .restart local v4    # "element\\15":Ljava/lang/Object;
    .restart local v7    # "uri\\16":Ljava/lang/String;
    :cond_2f
    move-object v15, v3

    move-object/from16 v18, v4

    move-object/from16 v33, v7

    .line 96
    .end local v4    # "element\\15":Ljava/lang/Object;
    .end local v7    # "uri\\16":Ljava/lang/String;
    .restart local v18    # "element\\15":Ljava/lang/Object;
    .restart local v33    # "uri\\16":Ljava/lang/String;
    :goto_20
    nop

    .line 124
    .end local v5    # "f\\16":Ljava/io/File;
    .end local v6    # "$i$a$-forEach-MusicLibrary$load$3\\16\\124\\0":I
    .end local v33    # "uri\\16":Ljava/lang/String;
    move-object v3, v15

    move-object/from16 v0, v17

    .end local v18    # "element\\15":Ljava/lang/Object;
    goto/16 :goto_1d

    .line 128
    .end local v17    # "$this$forEach\\15":Ljava/lang/Iterable;
    .restart local v0    # "$this$forEach\\15":Ljava/lang/Iterable;
    :cond_30
    move-object/from16 v17, v0

    .end local v0    # "$this$forEach\\15":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach\\15\\94":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_21

    .line 94
    .end local v16    # "appMusic":Ljava/io/File;
    .local v0, "appMusic":Ljava/io/File;
    :cond_31
    move-object/from16 v16, v0

    .line 97
    .end local v0    # "appMusic":Ljava/io/File;
    .restart local v16    # "appMusic":Ljava/io/File;
    :goto_21
    move-object/from16 v0, v46

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filterNot\\19":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 129
    .local v1, "$i$f$filterNot\\19\\97":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination\\20":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterNotTo\\20":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 130
    .local v5, "$i$f$filterNotTo\\20\\129":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_32
    :goto_22
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_33

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element\\20":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Lbr/com/thomas/assistente/Track;

    .local v9, "it\\21":Lbr/com/thomas/assistente/Track;
    const/4 v10, 0x0

    .line 97
    .local v10, "$i$a$-filterNot-MusicLibrary$load$sharedArt$1\\21\\130\\0":I
    sget-object v11, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    invoke-virtual {v11, v9}, Lbr/com/thomas/assistente/DownloadedCoverStore;->isDownloaded(Lbr/com/thomas/assistente/Track;)Z

    move-result v9

    .line 130
    .end local v9    # "it\\21":Lbr/com/thomas/assistente/Track;
    .end local v10    # "$i$a$-filterNot-MusicLibrary$load$sharedArt$1\\21\\130\\0":I
    if-nez v9, :cond_32

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_22

    .line 131
    .end local v7    # "element\\20":Ljava/lang/Object;
    :cond_33
    nop

    .end local v3    # "destination\\20":Ljava/util/Collection;
    .end local v4    # "$this$filterNotTo\\20":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterNotTo\\20\\129":I
    check-cast v3, Ljava/util/List;

    .line 129
    nop

    .end local v0    # "$this$filterNot\\19":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filterNot\\19\\97":I
    check-cast v3, Ljava/lang/Iterable;

    .line 98
    nop

    .local v3, "$this$groupBy\\22":Ljava/lang/Iterable;
    const/4 v0, 0x0

    .line 132
    .local v0, "$i$f$groupBy\\22\\98":I
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v1, Ljava/util/Map;

    .local v1, "destination\\23":Ljava/util/Map;
    move-object v4, v3

    .local v4, "$this$groupByTo\\23":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 133
    .local v5, "$i$f$groupByTo\\23\\132":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_23
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_35

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 134
    .local v7, "element\\23":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Lbr/com/thomas/assistente/Track;

    .local v9, "it\\26":Lbr/com/thomas/assistente/Track;
    const/4 v10, 0x0

    .line 98
    .local v10, "$i$a$-groupBy-MusicLibrary$load$sharedArt$2\\26\\134\\0":I
    invoke-virtual {v9}, Lbr/com/thomas/assistente/Track;->getAlbumArt()Ljava/lang/String;

    move-result-object v9

    .line 134
    .end local v9    # "it\\26":Lbr/com/thomas/assistente/Track;
    .end local v10    # "$i$a$-groupBy-MusicLibrary$load$sharedArt$2\\26\\134\\0":I
    nop

    .line 135
    .local v9, "key\\23":Ljava/lang/Object;
    move-object v10, v9

    .local v10, "key\\24":Ljava/lang/Object;
    move-object v11, v1

    .local v11, "$this$getOrPut\\24":Ljava/util/Map;
    const/4 v13, 0x0

    .line 136
    .local v13, "$i$f$getOrPut\\24\\135":I
    invoke-interface {v11, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    .line 137
    .local v14, "value\\24":Ljava/lang/Object;
    if-nez v14, :cond_34

    .line 138
    const/4 v15, 0x0

    .line 135
    .local v15, "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1\\25\\138\\23":I
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    check-cast v17, Ljava/util/List;

    .line 138
    .end local v15    # "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1\\25\\138\\23":I
    move-object/from16 v15, v17

    .line 139
    .local v15, "answer\\24":Ljava/lang/Object;
    invoke-interface {v11, v10, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    nop

    .end local v15    # "answer\\24":Ljava/lang/Object;
    goto :goto_24

    .line 142
    :cond_34
    move-object v15, v14

    .line 137
    :goto_24
    nop

    .line 135
    .end local v10    # "key\\24":Ljava/lang/Object;
    .end local v11    # "$this$getOrPut\\24":Ljava/util/Map;
    .end local v13    # "$i$f$getOrPut\\24\\135":I
    .end local v14    # "value\\24":Ljava/lang/Object;
    move-object v10, v15

    check-cast v10, Ljava/util/List;

    .line 143
    .local v10, "list\\23":Ljava/util/List;
    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    .line 145
    .end local v7    # "element\\23":Ljava/lang/Object;
    .end local v9    # "key\\23":Ljava/lang/Object;
    .end local v10    # "list\\23":Ljava/util/List;
    :cond_35
    nop

    .line 132
    .end local v1    # "destination\\23":Ljava/util/Map;
    .end local v4    # "$this$groupByTo\\23":Ljava/lang/Iterable;
    .end local v5    # "$i$f$groupByTo\\23\\132":I
    nop

    .line 99
    .end local v0    # "$i$f$groupBy\\22\\98":I
    .end local v3    # "$this$groupBy\\22":Ljava/lang/Iterable;
    nop

    .local v1, "$this$filter\\27":Ljava/util/Map;
    const/4 v0, 0x0

    .line 146
    .local v0, "$i$f$filter\\27\\99":I
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v3, Ljava/util/Map;

    .local v3, "destination\\28":Ljava/util/Map;
    move-object v4, v1

    .local v4, "$this$filterTo\\28":Ljava/util/Map;
    const/4 v5, 0x0

    .line 147
    .local v5, "$i$f$filterTo\\28\\146":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_25
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 148
    .local v7, "element\\28":Ljava/util/Map$Entry;
    const/4 v9, 0x0

    .local v9, "$i$a$-filter-MusicLibrary$load$sharedArt$3\\29\\148\\0":I
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .local v10, "art\\29":Ljava/lang/String;
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 99
    .local v11, "sameArt\\29":Ljava/util/List;
    if-eqz v10, :cond_37

    .line 100
    move-object v13, v11

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$map\\30":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 149
    .local v14, "$i$f$map\\30\\100":I
    new-instance v15, Ljava/util/ArrayList;

    move/from16 v18, v0

    move-object/from16 v17, v1

    const/16 v1, 0xa

    .end local v0    # "$i$f$filter\\27\\99":I
    .end local v1    # "$this$filter\\27":Ljava/util/Map;
    .local v17, "$this$filter\\27":Ljava/util/Map;
    .local v18, "$i$f$filter\\27\\99":I
    invoke-static {v13, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v15, v0}, Ljava/util/ArrayList;-><init>(I)V

    move-object v0, v15

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination\\31":Ljava/util/Collection;
    move-object v1, v13

    .local v1, "$this$mapTo\\31":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 150
    .local v15, "$i$f$mapTo\\31\\149":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_26
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_36

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .line 151
    .local v21, "item\\31":Ljava/lang/Object;
    move-object/from16 v25, v21

    check-cast v25, Lbr/com/thomas/assistente/Track;

    .local v25, "it\\32":Lbr/com/thomas/assistente/Track;
    const/16 v26, 0x0

    .line 100
    .local v26, "$i$a$-map-MusicLibrary$load$sharedArt$3$1\\32\\151\\29":I
    invoke-virtual/range {v25 .. v25}, Lbr/com/thomas/assistente/Track;->getTitle()Ljava/lang/String;

    move-result-object v28

    check-cast v28, Ljava/lang/CharSequence;

    invoke-static/range {v28 .. v28}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v28

    move-object/from16 v29, v1

    .end local v1    # "$this$mapTo\\31":Ljava/lang/Iterable;
    .local v29, "$this$mapTo\\31":Ljava/lang/Iterable;
    invoke-virtual/range {v28 .. v28}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v28, v4

    .end local v4    # "$this$filterTo\\28":Ljava/util/Map;
    .local v28, "$this$filterTo\\28":Ljava/util/Map;
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {v25 .. v25}, Lbr/com/thomas/assistente/Track;->getArtist()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    move/from16 v30, v5

    .end local v5    # "$i$f$filterTo\\28\\146":I
    .local v30, "$i$f$filterTo\\28\\146":I
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\u0000"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 151
    .end local v25    # "it\\32":Lbr/com/thomas/assistente/Track;
    .end local v26    # "$i$a$-map-MusicLibrary$load$sharedArt$3$1\\32\\151\\29":I
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v28

    move-object/from16 v1, v29

    move/from16 v5, v30

    goto :goto_26

    .line 152
    .end local v21    # "item\\31":Ljava/lang/Object;
    .end local v28    # "$this$filterTo\\28":Ljava/util/Map;
    .end local v29    # "$this$mapTo\\31":Ljava/lang/Iterable;
    .end local v30    # "$i$f$filterTo\\28\\146":I
    .restart local v1    # "$this$mapTo\\31":Ljava/lang/Iterable;
    .restart local v4    # "$this$filterTo\\28":Ljava/util/Map;
    .restart local v5    # "$i$f$filterTo\\28\\146":I
    :cond_36
    move-object/from16 v29, v1

    move-object/from16 v28, v4

    move/from16 v30, v5

    .end local v0    # "destination\\31":Ljava/util/Collection;
    .end local v1    # "$this$mapTo\\31":Ljava/lang/Iterable;
    .end local v4    # "$this$filterTo\\28":Ljava/util/Map;
    .end local v5    # "$i$f$filterTo\\28\\146":I
    .end local v15    # "$i$f$mapTo\\31\\149":I
    .restart local v28    # "$this$filterTo\\28":Ljava/util/Map;
    .restart local v30    # "$i$f$filterTo\\28\\146":I
    check-cast v0, Ljava/util/List;

    .line 149
    nop

    .end local v13    # "$this$map\\30":Ljava/lang/Iterable;
    .end local v14    # "$i$f$map\\30\\100":I
    check-cast v0, Ljava/lang/Iterable;

    .line 101
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 100
    const/4 v13, 0x1

    if-le v0, v13, :cond_38

    move v0, v13

    goto :goto_27

    .line 99
    .end local v17    # "$this$filter\\27":Ljava/util/Map;
    .end local v18    # "$i$f$filter\\27\\99":I
    .end local v28    # "$this$filterTo\\28":Ljava/util/Map;
    .end local v30    # "$i$f$filterTo\\28\\146":I
    .local v0, "$i$f$filter\\27\\99":I
    .local v1, "$this$filter\\27":Ljava/util/Map;
    .restart local v4    # "$this$filterTo\\28":Ljava/util/Map;
    .restart local v5    # "$i$f$filterTo\\28\\146":I
    :cond_37
    move/from16 v18, v0

    move-object/from16 v17, v1

    move-object/from16 v28, v4

    move/from16 v30, v5

    const/4 v13, 0x1

    .line 100
    .end local v0    # "$i$f$filter\\27\\99":I
    .end local v1    # "$this$filter\\27":Ljava/util/Map;
    .end local v4    # "$this$filterTo\\28":Ljava/util/Map;
    .end local v5    # "$i$f$filterTo\\28\\146":I
    .restart local v17    # "$this$filter\\27":Ljava/util/Map;
    .restart local v18    # "$i$f$filter\\27\\99":I
    .restart local v28    # "$this$filterTo\\28":Ljava/util/Map;
    .restart local v30    # "$i$f$filterTo\\28\\146":I
    :cond_38
    move/from16 v0, v24

    .line 101
    :goto_27
    nop

    .line 148
    .end local v9    # "$i$a$-filter-MusicLibrary$load$sharedArt$3\\29\\148\\0":I
    .end local v10    # "art\\29":Ljava/lang/String;
    .end local v11    # "sameArt\\29":Ljava/util/List;
    if-eqz v0, :cond_39

    .line 153
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, v17

    move/from16 v0, v18

    move-object/from16 v4, v28

    move/from16 v5, v30

    goto/16 :goto_25

    .line 148
    :cond_39
    move-object/from16 v1, v17

    move/from16 v0, v18

    move-object/from16 v4, v28

    move/from16 v5, v30

    goto/16 :goto_25

    .line 156
    .end local v7    # "element\\28":Ljava/util/Map$Entry;
    .end local v17    # "$this$filter\\27":Ljava/util/Map;
    .end local v18    # "$i$f$filter\\27\\99":I
    .end local v28    # "$this$filterTo\\28":Ljava/util/Map;
    .end local v30    # "$i$f$filterTo\\28\\146":I
    .restart local v0    # "$i$f$filter\\27\\99":I
    .restart local v1    # "$this$filter\\27":Ljava/util/Map;
    .restart local v4    # "$this$filterTo\\28":Ljava/util/Map;
    .restart local v5    # "$i$f$filterTo\\28\\146":I
    :cond_3a
    move/from16 v18, v0

    move-object/from16 v17, v1

    move-object/from16 v28, v4

    move/from16 v30, v5

    .line 146
    .end local v0    # "$i$f$filter\\27\\99":I
    .end local v1    # "$this$filter\\27":Ljava/util/Map;
    .end local v3    # "destination\\28":Ljava/util/Map;
    .end local v4    # "$this$filterTo\\28":Ljava/util/Map;
    .end local v5    # "$i$f$filterTo\\28\\146":I
    .restart local v17    # "$this$filter\\27":Ljava/util/Map;
    .restart local v18    # "$i$f$filter\\27\\99":I
    nop

    .line 102
    .end local v17    # "$this$filter\\27":Ljava/util/Map;
    .end local v18    # "$i$f$filter\\27\\99":I
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 97
    nop

    .line 103
    .local v0, "sharedArt":Ljava/util/Set;
    move-object/from16 v1, v46

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map\\33":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 157
    .local v2, "$i$f$map\\33\\103":I
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination\\34":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$mapTo\\34":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 158
    .local v5, "$i$f$mapTo\\34\\157":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_28
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 159
    .local v7, "item\\34":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Lbr/com/thomas/assistente/Track;

    .local v9, "track\\35":Lbr/com/thomas/assistente/Track;
    const/4 v10, 0x0

    .line 104
    .local v10, "$i$a$-map-MusicLibrary$load$4\\35\\159\\0":I
    invoke-virtual {v9}, Lbr/com/thomas/assistente/Track;->getAlbumArt()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3c

    sget-object v11, Lbr/com/thomas/assistente/DownloadedCoverStore;->INSTANCE:Lbr/com/thomas/assistente/DownloadedCoverStore;

    invoke-virtual {v11, v9}, Lbr/com/thomas/assistente/DownloadedCoverStore;->isDownloaded(Lbr/com/thomas/assistente/Track;)Z

    move-result v11

    if-eqz v11, :cond_3b

    goto :goto_29

    .line 105
    :cond_3b
    goto :goto_2a

    :cond_3c
    :goto_29
    const/16 v42, 0x3ef

    const/16 v43, 0x0

    const-wide/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const-wide/16 v35, 0x0

    const-wide/16 v37, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    move-object/from16 v28, v9

    .end local v9    # "track\\35":Lbr/com/thomas/assistente/Track;
    .local v28, "track\\35":Lbr/com/thomas/assistente/Track;
    invoke-static/range {v28 .. v43}, Lbr/com/thomas/assistente/Track;->copy$default(Lbr/com/thomas/assistente/Track;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lbr/com/thomas/assistente/Track;

    move-result-object v9

    .line 159
    .end local v10    # "$i$a$-map-MusicLibrary$load$4\\35\\159\\0":I
    .end local v28    # "track\\35":Lbr/com/thomas/assistente/Track;
    :goto_2a
    invoke-interface {v3, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 160
    .end local v7    # "item\\34":Ljava/lang/Object;
    :cond_3d
    nop

    .end local v3    # "destination\\34":Ljava/util/Collection;
    .end local v4    # "$this$mapTo\\34":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo\\34\\157":I
    check-cast v3, Ljava/util/List;

    .line 157
    nop

    .line 103
    .end local v1    # "$this$map\\33":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map\\33\\103":I
    return-object v3
.end method
