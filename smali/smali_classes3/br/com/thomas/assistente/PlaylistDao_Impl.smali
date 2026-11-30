.class public final Lbr/com/thomas/assistente/PlaylistDao_Impl;
.super Ljava/lang/Object;
.source "PlaylistDao_Impl.java"

# interfaces
.implements Lbr/com/thomas/assistente/PlaylistDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __deletionAdapterOfPlaylistEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeletionOrUpdateAdapter<",
            "Lbr/com/thomas/assistente/PlaylistEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __insertionAdapterOfPlaylistEntity:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lbr/com/thomas/assistente/PlaylistEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __insertionAdapterOfPlaylistTrack:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lbr/com/thomas/assistente/PlaylistTrack;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfRemoveTrack:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfRemoveTrackEverywhere:Landroidx/room/SharedSQLiteStatement;

.field private final __updateAdapterOfPlaylistEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeletionOrUpdateAdapter<",
            "Lbr/com/thomas/assistente/PlaylistEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fget__db(Lbr/com/thomas/assistente/PlaylistDao_Impl;)Landroidx/room/RoomDatabase;
    .locals 0

    iget-object p0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1
    .param p1, "__db"    # Landroidx/room/RoomDatabase;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "__db"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 46
    new-instance v0, Lbr/com/thomas/assistente/PlaylistDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/PlaylistDao_Impl$1;-><init>(Lbr/com/thomas/assistente/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__insertionAdapterOfPlaylistEntity:Landroidx/room/EntityInsertionAdapter;

    .line 60
    new-instance v0, Lbr/com/thomas/assistente/PlaylistDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/PlaylistDao_Impl$2;-><init>(Lbr/com/thomas/assistente/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__insertionAdapterOfPlaylistTrack:Landroidx/room/EntityInsertionAdapter;

    .line 74
    new-instance v0, Lbr/com/thomas/assistente/PlaylistDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/PlaylistDao_Impl$3;-><init>(Lbr/com/thomas/assistente/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__deletionAdapterOfPlaylistEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;

    .line 87
    new-instance v0, Lbr/com/thomas/assistente/PlaylistDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/PlaylistDao_Impl$4;-><init>(Lbr/com/thomas/assistente/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__updateAdapterOfPlaylistEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;

    .line 102
    new-instance v0, Lbr/com/thomas/assistente/PlaylistDao_Impl$5;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/PlaylistDao_Impl$5;-><init>(Lbr/com/thomas/assistente/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__preparedStmtOfRemoveTrack:Landroidx/room/SharedSQLiteStatement;

    .line 110
    new-instance v0, Lbr/com/thomas/assistente/PlaylistDao_Impl$6;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/PlaylistDao_Impl$6;-><init>(Lbr/com/thomas/assistente/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__preparedStmtOfRemoveTrackEverywhere:Landroidx/room/SharedSQLiteStatement;

    .line 118
    return-void
.end method

.method public static getRequiredConverters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 378
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public add(Lbr/com/thomas/assistente/PlaylistEntity;)J
    .locals 3
    .param p1, "playlist"    # Lbr/com/thomas/assistente/PlaylistEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "playlist"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 123
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 125
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__insertionAdapterOfPlaylistEntity:Landroidx/room/EntityInsertionAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityInsertionAdapter;->insertAndReturnId(Ljava/lang/Object;)J

    move-result-wide v0

    .line 126
    .local v0, "_result":J
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    nop

    .line 129
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 127
    return-wide v0

    .line 129
    .end local v0    # "_result":J
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 130
    throw v0
.end method

.method public addTrack(Lbr/com/thomas/assistente/PlaylistTrack;)V
    .locals 2
    .param p1, "item"    # Lbr/com/thomas/assistente/PlaylistTrack;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "item"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 136
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 138
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__insertionAdapterOfPlaylistTrack:Landroidx/room/EntityInsertionAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityInsertionAdapter;->insert(Ljava/lang/Object;)V

    .line 139
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 142
    nop

    .line 143
    return-void

    .line 141
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 142
    throw v0
.end method

.method public all()Lkotlinx/coroutines/flow/Flow;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/PlaylistEntity;",
            ">;>;"
        }
    .end annotation

    .line 211
    const-string v0, "SELECT * FROM playlists ORDER BY name"

    .line 212
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM playlists ORDER BY name"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 213
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const-string v4, "playlists"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lbr/com/thomas/assistente/PlaylistDao_Impl$7;

    invoke-direct {v5, p0, v1}, Lbr/com/thomas/assistente/PlaylistDao_Impl$7;-><init>(Lbr/com/thomas/assistente/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v3, v2, v4, v5}, Landroidx/room/CoroutinesRoom;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    return-object v2
.end method

.method public allOnce()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/PlaylistEntity;",
            ">;"
        }
    .end annotation

    .line 246
    const-string v0, "SELECT * FROM playlists ORDER BY name"

    .line 247
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM playlists ORDER BY name"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 248
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 249
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x0

    invoke-static {v3, v1, v2, v4}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v2

    .line 251
    .local v2, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v3, "id"

    invoke-static {v2, v3}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 252
    .local v3, "_cursorIndexOfId":I
    const-string v4, "name"

    invoke-static {v2, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 253
    .local v4, "_cursorIndexOfName":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 254
    .local v5, "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/PlaylistEntity;>;"
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 257
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 259
    .local v6, "_tmpId":J
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 260
    .local v8, "_tmpName":Ljava/lang/String;
    new-instance v9, Lbr/com/thomas/assistente/PlaylistEntity;

    invoke-direct {v9, v6, v7, v8}, Lbr/com/thomas/assistente/PlaylistEntity;-><init>(JLjava/lang/String;)V

    .line 261
    .local v9, "_item":Lbr/com/thomas/assistente/PlaylistEntity;
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 262
    nop

    .end local v6    # "_tmpId":J
    .end local v8    # "_tmpName":Ljava/lang/String;
    .end local v9    # "_item":Lbr/com/thomas/assistente/PlaylistEntity;
    goto :goto_0

    .line 263
    :cond_0
    nop

    .line 265
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 266
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 263
    return-object v5

    .line 265
    .end local v3    # "_cursorIndexOfId":I
    .end local v4    # "_cursorIndexOfName":I
    .end local v5    # "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/PlaylistEntity;>;"
    :catchall_0
    move-exception v3

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 266
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 267
    throw v3
.end method

.method public byName(Ljava/lang/String;)Lbr/com/thomas/assistente/PlaylistEntity;
    .locals 10
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "name"
        }
    .end annotation

    .line 294
    const-string v0, "SELECT * FROM playlists WHERE name=? LIMIT 1"

    .line 295
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM playlists WHERE name=? LIMIT 1"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 296
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 297
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1}, Landroidx/room/RoomSQLiteQuery;->bindString(ILjava/lang/String;)V

    .line 298
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 299
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v3, v1, v4, v5}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v3

    .line 301
    .local v3, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v4, "id"

    invoke-static {v3, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 302
    .local v4, "_cursorIndexOfId":I
    const-string v5, "name"

    invoke-static {v3, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 304
    .local v5, "_cursorIndexOfName":I
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 306
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 308
    .local v6, "_tmpId":J
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 309
    .local v8, "_tmpName":Ljava/lang/String;
    new-instance v9, Lbr/com/thomas/assistente/PlaylistEntity;

    invoke-direct {v9, v6, v7, v8}, Lbr/com/thomas/assistente/PlaylistEntity;-><init>(JLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 310
    .end local v6    # "_tmpId":J
    .end local v8    # "_tmpName":Ljava/lang/String;
    .local v9, "_result":Lbr/com/thomas/assistente/PlaylistEntity;
    goto :goto_0

    .line 311
    .end local v9    # "_result":Lbr/com/thomas/assistente/PlaylistEntity;
    :cond_0
    const/4 v9, 0x0

    .line 313
    .restart local v9    # "_result":Lbr/com/thomas/assistente/PlaylistEntity;
    :goto_0
    nop

    .line 315
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 316
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 313
    return-object v9

    .line 315
    .end local v4    # "_cursorIndexOfId":I
    .end local v5    # "_cursorIndexOfName":I
    .end local v9    # "_result":Lbr/com/thomas/assistente/PlaylistEntity;
    :catchall_0
    move-exception v4

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 316
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 317
    throw v4
.end method

.method public contains(JJ)Ljava/lang/Long;
    .locals 6
    .param p1, "playlist"    # J
    .param p3, "track"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "playlist",
            "track"
        }
    .end annotation

    .line 322
    const-string v0, "SELECT trackId FROM playlist_tracks WHERE playlistId=? AND trackId=? LIMIT 1"

    .line 323
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT trackId FROM playlist_tracks WHERE playlistId=? AND trackId=? LIMIT 1"

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 324
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 325
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 326
    const/4 v2, 0x2

    .line 327
    invoke-virtual {v1, v2, p3, p4}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 328
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 329
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v3, v1, v5, v4}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v3

    .line 332
    .local v3, "_cursor":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 333
    invoke-interface {v3, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 334
    const/4 v4, 0x0

    .local v4, "_result":Ljava/lang/Long;
    goto :goto_0

    .line 336
    .end local v4    # "_result":Ljava/lang/Long;
    :cond_0
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .restart local v4    # "_result":Ljava/lang/Long;
    goto :goto_0

    .line 339
    .end local v4    # "_result":Ljava/lang/Long;
    :cond_1
    const/4 v4, 0x0

    .line 341
    .restart local v4    # "_result":Ljava/lang/Long;
    :goto_0
    nop

    .line 343
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 344
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 341
    return-object v4

    .line 343
    .end local v4    # "_result":Ljava/lang/Long;
    :catchall_0
    move-exception v4

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 344
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 345
    throw v4
.end method

.method public delete(Lbr/com/thomas/assistente/PlaylistEntity;)V
    .locals 2
    .param p1, "playlist"    # Lbr/com/thomas/assistente/PlaylistEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "playlist"
        }
    .end annotation

    .line 147
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 148
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 150
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__deletionAdapterOfPlaylistEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityDeletionOrUpdateAdapter;->handle(Ljava/lang/Object;)I

    .line 151
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 154
    nop

    .line 155
    return-void

    .line 153
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 154
    throw v0
.end method

.method public get(J)Lbr/com/thomas/assistente/PlaylistEntity;
    .locals 10
    .param p1, "id"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "id"
        }
    .end annotation

    .line 350
    const-string v0, "SELECT * FROM playlists WHERE id=?"

    .line 351
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT * FROM playlists WHERE id=?"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 352
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 353
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 354
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 355
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v3, v1, v4, v5}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v3

    .line 357
    .local v3, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v4, "id"

    invoke-static {v3, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 358
    .local v4, "_cursorIndexOfId":I
    const-string v5, "name"

    invoke-static {v3, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 360
    .local v5, "_cursorIndexOfName":I
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 362
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 364
    .local v6, "_tmpId":J
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 365
    .local v8, "_tmpName":Ljava/lang/String;
    new-instance v9, Lbr/com/thomas/assistente/PlaylistEntity;

    invoke-direct {v9, v6, v7, v8}, Lbr/com/thomas/assistente/PlaylistEntity;-><init>(JLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 366
    .end local v6    # "_tmpId":J
    .end local v8    # "_tmpName":Ljava/lang/String;
    .local v9, "_result":Lbr/com/thomas/assistente/PlaylistEntity;
    goto :goto_0

    .line 367
    .end local v9    # "_result":Lbr/com/thomas/assistente/PlaylistEntity;
    :cond_0
    const/4 v9, 0x0

    .line 369
    .restart local v9    # "_result":Lbr/com/thomas/assistente/PlaylistEntity;
    :goto_0
    nop

    .line 371
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 372
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 369
    return-object v9

    .line 371
    .end local v4    # "_cursorIndexOfId":I
    .end local v5    # "_cursorIndexOfName":I
    .end local v9    # "_result":Lbr/com/thomas/assistente/PlaylistEntity;
    :catchall_0
    move-exception v4

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 372
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 373
    throw v4
.end method

.method public removeTrack(JJ)V
    .locals 4
    .param p1, "playlist"    # J
    .param p3, "track"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "playlist",
            "track"
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 172
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__preparedStmtOfRemoveTrack:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 173
    .local v0, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 v1, 0x1

    .line 174
    .local v1, "_argIndex":I
    invoke-interface {v0, v1, p1, p2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 175
    const/4 v1, 0x2

    .line 176
    invoke-interface {v0, v1, p3, p4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 178
    :try_start_0
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 180
    :try_start_1
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 181
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 183
    :try_start_2
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 184
    nop

    .line 186
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__preparedStmtOfRemoveTrack:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 187
    nop

    .line 188
    return-void

    .line 183
    :catchall_0
    move-exception v2

    :try_start_3
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 184
    nop

    .end local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .end local v1    # "_argIndex":I
    .end local p1    # "playlist":J
    .end local p3    # "track":J
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 186
    .restart local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .restart local v1    # "_argIndex":I
    .restart local p1    # "playlist":J
    .restart local p3    # "track":J
    :catchall_1
    move-exception v2

    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__preparedStmtOfRemoveTrack:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 187
    throw v2
.end method

.method public removeTrackEverywhere(J)V
    .locals 4
    .param p1, "track"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "track"
        }
    .end annotation

    .line 192
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 193
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__preparedStmtOfRemoveTrackEverywhere:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 194
    .local v0, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 v1, 0x1

    .line 195
    .local v1, "_argIndex":I
    invoke-interface {v0, v1, p1, p2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 197
    :try_start_0
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 199
    :try_start_1
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 200
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 202
    :try_start_2
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 203
    nop

    .line 205
    iget-object v2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__preparedStmtOfRemoveTrackEverywhere:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 206
    nop

    .line 207
    return-void

    .line 202
    :catchall_0
    move-exception v2

    :try_start_3
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 203
    nop

    .end local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .end local v1    # "_argIndex":I
    .end local p1    # "track":J
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 205
    .restart local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .restart local v1    # "_argIndex":I
    .restart local p1    # "track":J
    :catchall_1
    move-exception v2

    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__preparedStmtOfRemoveTrackEverywhere:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 206
    throw v2
.end method

.method public rename(Lbr/com/thomas/assistente/PlaylistEntity;)V
    .locals 2
    .param p1, "playlist"    # Lbr/com/thomas/assistente/PlaylistEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "playlist"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 160
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 162
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__updateAdapterOfPlaylistEntity:Landroidx/room/EntityDeletionOrUpdateAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityDeletionOrUpdateAdapter;->handle(Ljava/lang/Object;)I

    .line 163
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 165
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 166
    nop

    .line 167
    return-void

    .line 165
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 166
    throw v0
.end method

.method public tracks(J)Ljava/util/List;
    .locals 8
    .param p1, "playlist"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "playlist"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 272
    const-string v0, "SELECT trackId FROM playlist_tracks WHERE playlistId=?"

    .line 273
    .local v0, "_sql":Ljava/lang/String;
    const-string v1, "SELECT trackId FROM playlist_tracks WHERE playlistId=?"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v1

    .line 274
    .local v1, "_statement":Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0x1

    .line 275
    .local v2, "_argIndex":I
    invoke-virtual {v1, v2, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 276
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 277
    iget-object v3, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v3, v1, v5, v4}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v3

    .line 279
    .local v3, "_cursor":Landroid/database/Cursor;
    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 280
    .local v4, "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 282
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 283
    .local v6, "_item":Ljava/lang/Long;
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 284
    nop

    .end local v6    # "_item":Ljava/lang/Long;
    goto :goto_0

    .line 285
    :cond_0
    nop

    .line 287
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 288
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 285
    return-object v4

    .line 287
    .end local v4    # "_result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    :catchall_0
    move-exception v4

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 288
    invoke-virtual {v1}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 289
    throw v4
.end method
