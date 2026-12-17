.class public final Lbr/com/thomas/assistente/LibraryCache;
.super Ljava/lang/Object;

.field public static final INSTANCE:Lbr/com/thomas/assistente/LibraryCache;

.method static constructor <clinit>()V
    .locals 1
    new-instance v0, Lbr/com/thomas/assistente/LibraryCache;
    invoke-direct {v0}, Lbr/com/thomas/assistente/LibraryCache;-><init>()V
    sput-object v0, Lbr/com/thomas/assistente/LibraryCache;->INSTANCE:Lbr/com/thomas/assistente/LibraryCache;
    return-void
.end method

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final read(Landroid/content/Context;)Ljava/util/List;
    .locals 31
    :try_start_0
    const-string v0, "music_library_cache"
    const/4 v1, 0x0
    move-object/from16 v2, p1
    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "tracks"
    const-string v2, "[]"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    const/4 v3, 0x0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I
    move-result v4
    :goto_0
    if-ge v3, v4, :cond_0
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v5
    if-eqz v5, :cond_1
    const-string v6, "title"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    const-string v6, "artist"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v6, "uri"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v9
    const-string v6, "albumArt"
    const/4 v10, 0x0
    invoke-virtual {v5, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
    const-string v6, "duration"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J
    move-result-wide v11
    const-string v6, "dateAdded"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J
    move-result-wide v13
    const-string v6, "album"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v15
    const-string v6, "folder"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v16
    const-string v6, "coverPath"
    const/4 v0, 0x0
    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v17
    const-string v6, "id"
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J
    move-result-wide v5
    move-wide/from16 v18, v5
    move-object/from16 v20, v7
    move-object/from16 v21, v8
    move-object/from16 v22, v9
    move-object/from16 v23, v10
    move-wide/from16 v24, v11
    move-wide/from16 v26, v13
    move-object/from16 v28, v15
    move-object/from16 v29, v16
    move-object/from16 v30, v17
    move-object/from16 v16, v1
    move-object/from16 v17, v2
    move-object v14, v3
    move v15, v4
    new-instance v0, Lbr/com/thomas/assistente/Track;
    move-wide/from16 v1, v18
    move-object/from16 v3, v20
    move-object/from16 v4, v21
    move-object/from16 v5, v22
    move-object/from16 v6, v23
    move-wide/from16 v7, v24
    move-wide/from16 v9, v26
    move-object/from16 v11, v28
    move-object/from16 v12, v29
    move-object/from16 v13, v30
    invoke-direct/range {v0 .. v13}, Lbr/com/thomas/assistente/Track;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v1, v16
    move-object/from16 v2, v17
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move v3, v14
    move v4, v15
    :cond_1
    add-int/lit8 v3, v3, 0x1
    goto :goto_0
    :cond_0
    return-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    move-exception v0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    return-object v0
.end method

.method public final write(Landroid/content/Context;Ljava/util/List;)V
    .locals 12
    move-object/from16 v0, p2
    check-cast v0, Ljava/lang/Iterable;
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lbr/com/thomas/assistente/Track;
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V
    const-string v4, "id"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getId()J
    move-result-wide v5
    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    const-string v4, "title"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getTitle()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v4, "artist"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getArtist()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v4, "uri"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getUri()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v4, "albumArt"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getAlbumArt()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v4, "duration"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getDuration()J
    move-result-wide v5
    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    const-string v4, "dateAdded"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getDateAdded()J
    move-result-wide v5
    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    const-string v4, "album"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getAlbum()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v4, "folder"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getFolder()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v4, "coverPath"
    invoke-virtual {v2}, Lbr/com/thomas/assistente/Track;->getCoverPath()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :goto_0
    :cond_0
    const-string v0, "music_library_cache"
    const/4 v2, 0x0
    move-object/from16 v3, p1
    invoke-virtual {v3, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v2, "tracks"
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result v0
    return-void
.end method
