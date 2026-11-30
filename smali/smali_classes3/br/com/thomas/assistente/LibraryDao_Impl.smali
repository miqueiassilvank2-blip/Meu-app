.class public final Lbr/com/thomas/assistente/LibraryDao_Impl;
.super Ljava/lang/Object;
.source "LibraryDao_Impl.java"

# interfaces
.implements Lbr/com/thomas/assistente/LibraryDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfTrackOverride:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lbr/com/thomas/assistente/TrackOverride;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfDeleteOverride:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfDeletePlay:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfRecordPlay:Landroidx/room/SharedSQLiteStatement;


# direct methods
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

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 36
    new-instance v0, Lbr/com/thomas/assistente/LibraryDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/LibraryDao_Impl$1;-><init>(Lbr/com/thomas/assistente/LibraryDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__insertionAdapterOfTrackOverride:Landroidx/room/EntityInsertionAdapter;

    .line 57
    new-instance v0, Lbr/com/thomas/assistente/LibraryDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/LibraryDao_Impl$2;-><init>(Lbr/com/thomas/assistente/LibraryDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeleteOverride:Landroidx/room/SharedSQLiteStatement;

    .line 65
    new-instance v0, Lbr/com/thomas/assistente/LibraryDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/LibraryDao_Impl$3;-><init>(Lbr/com/thomas/assistente/LibraryDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfRecordPlay:Landroidx/room/SharedSQLiteStatement;

    .line 73
    new-instance v0, Lbr/com/thomas/assistente/LibraryDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lbr/com/thomas/assistente/LibraryDao_Impl$4;-><init>(Lbr/com/thomas/assistente/LibraryDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeletePlay:Landroidx/room/SharedSQLiteStatement;

    .line 81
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

    .line 274
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public deleteOverride(J)V
    .locals 4
    .param p1, "id"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "id"
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 98
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeleteOverride:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 99
    .local v0, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 v1, 0x1

    .line 100
    .local v1, "_argIndex":I
    invoke-interface {v0, v1, p1, p2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 102
    :try_start_0
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 104
    :try_start_1
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 105
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    :try_start_2
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 108
    nop

    .line 110
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeleteOverride:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 111
    nop

    .line 112
    return-void

    .line 107
    :catchall_0
    move-exception v2

    :try_start_3
    iget-object v3, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 108
    nop

    .end local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .end local v1    # "_argIndex":I
    .end local p1    # "id":J
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 110
    .restart local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .restart local v1    # "_argIndex":I
    .restart local p1    # "id":J
    :catchall_1
    move-exception v2

    iget-object v3, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeleteOverride:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 111
    throw v2
.end method

.method public deleteOverrideForTrack(J)V
    .locals 4
    .param p1, "id"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "id"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 159
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeleteOverride:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 160
    .local v0, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 v1, 0x1

    .line 161
    .local v1, "_argIndex":I
    invoke-interface {v0, v1, p1, p2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 163
    :try_start_0
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 165
    :try_start_1
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 166
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 168
    :try_start_2
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 169
    nop

    .line 171
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeleteOverride:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 172
    nop

    .line 173
    return-void

    .line 168
    :catchall_0
    move-exception v2

    :try_start_3
    iget-object v3, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 169
    nop

    .end local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .end local v1    # "_argIndex":I
    .end local p1    # "id":J
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 171
    .restart local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .restart local v1    # "_argIndex":I
    .restart local p1    # "id":J
    :catchall_1
    move-exception v2

    iget-object v3, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeleteOverride:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 172
    throw v2
.end method

.method public deletePlay(J)V
    .locals 4
    .param p1, "id"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "id"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 140
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeletePlay:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 141
    .local v0, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 v1, 0x1

    .line 142
    .local v1, "_argIndex":I
    invoke-interface {v0, v1, p1, p2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 144
    :try_start_0
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 146
    :try_start_1
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 147
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 149
    :try_start_2
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 150
    nop

    .line 152
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeletePlay:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 153
    nop

    .line 154
    return-void

    .line 149
    :catchall_0
    move-exception v2

    :try_start_3
    iget-object v3, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 150
    nop

    .end local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .end local v1    # "_argIndex":I
    .end local p1    # "id":J
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 152
    .restart local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .restart local v1    # "_argIndex":I
    .restart local p1    # "id":J
    :catchall_1
    move-exception v2

    iget-object v3, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfDeletePlay:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 153
    throw v2
.end method

.method public mostPlayed()Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/PlayEntity;",
            ">;"
        }
    .end annotation

    .line 177
    move-object/from16 v1, p0

    const-string v2, "SELECT * FROM plays ORDER BY count DESC, lastPlayedAt DESC LIMIT 50"

    .line 178
    .local v2, "_sql":Ljava/lang/String;
    const-string v0, "SELECT * FROM plays ORDER BY count DESC, lastPlayedAt DESC LIMIT 50"

    const/4 v3, 0x0

    invoke-static {v0, v3}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v4

    .line 179
    .local v4, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v0, v1, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 180
    iget-object v0, v1, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v5, 0x0

    invoke-static {v0, v4, v3, v5}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v3

    .line 182
    .local v3, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v0, "trackId"

    invoke-static {v3, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 183
    .local v0, "_cursorIndexOfTrackId":I
    const-string v5, "count"

    invoke-static {v3, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 184
    .local v5, "_cursorIndexOfCount":I
    const-string v6, "lastPlayedAt"

    invoke-static {v3, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    .line 185
    .local v6, "_cursorIndexOfLastPlayedAt":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 186
    .local v7, "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/PlayEntity;>;"
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 189
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    move-wide v11, v8

    .line 191
    .local v11, "_tmpTrackId":J
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    .line 193
    .local v13, "_tmpCount":J
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    .line 194
    .local v15, "_tmpLastPlayedAt":J
    new-instance v10, Lbr/com/thomas/assistente/PlayEntity;

    invoke-direct/range {v10 .. v16}, Lbr/com/thomas/assistente/PlayEntity;-><init>(JJJ)V

    .line 195
    .local v10, "_item":Lbr/com/thomas/assistente/PlayEntity;
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 196
    nop

    .end local v10    # "_item":Lbr/com/thomas/assistente/PlayEntity;
    .end local v11    # "_tmpTrackId":J
    .end local v13    # "_tmpCount":J
    .end local v15    # "_tmpLastPlayedAt":J
    goto :goto_0

    .line 197
    :cond_0
    nop

    .line 199
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 200
    invoke-virtual {v4}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 197
    return-object v7

    .line 199
    .end local v0    # "_cursorIndexOfTrackId":I
    .end local v5    # "_cursorIndexOfCount":I
    .end local v6    # "_cursorIndexOfLastPlayedAt":I
    .end local v7    # "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/PlayEntity;>;"
    :catchall_0
    move-exception v0

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 200
    invoke-virtual {v4}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 201
    throw v0
.end method

.method public overrides()Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/TrackOverride;",
            ">;"
        }
    .end annotation

    .line 235
    move-object/from16 v1, p0

    const-string v2, "SELECT * FROM overrides"

    .line 236
    .local v2, "_sql":Ljava/lang/String;
    const-string v0, "SELECT * FROM overrides"

    const/4 v3, 0x0

    invoke-static {v0, v3}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v4

    .line 237
    .local v4, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v0, v1, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 238
    iget-object v0, v1, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v5, 0x0

    invoke-static {v0, v4, v3, v5}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v3

    .line 240
    .local v3, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v0, "trackId"

    invoke-static {v3, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 241
    .local v0, "_cursorIndexOfTrackId":I
    const-string v5, "title"

    invoke-static {v3, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 242
    .local v5, "_cursorIndexOfTitle":I
    const-string v6, "artist"

    invoke-static {v3, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    .line 243
    .local v6, "_cursorIndexOfArtist":I
    const-string v7, "album"

    invoke-static {v3, v7}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    .line 244
    .local v7, "_cursorIndexOfAlbum":I
    const-string v8, "coverPath"

    invoke-static {v3, v8}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    .line 245
    .local v8, "_cursorIndexOfCoverPath":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 246
    .local v9, "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/TrackOverride;>;"
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v10

    if-eqz v10, :cond_1

    .line 249
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    move-wide v13, v10

    .line 251
    .local v13, "_tmpTrackId":J
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 253
    .local v15, "_tmpTitle":Ljava/lang/String;
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    .line 255
    .local v16, "_tmpArtist":Ljava/lang/String;
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    .line 257
    .local v17, "_tmpAlbum":Ljava/lang/String;
    invoke-interface {v3, v8}, Landroid/database/Cursor;->isNull(I)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 258
    const/4 v10, 0x0

    move-object/from16 v18, v10

    .local v10, "_tmpCoverPath":Ljava/lang/String;
    goto :goto_1

    .line 260
    .end local v10    # "_tmpCoverPath":Ljava/lang/String;
    :cond_0
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v18, v10

    .line 262
    .local v18, "_tmpCoverPath":Ljava/lang/String;
    :goto_1
    new-instance v12, Lbr/com/thomas/assistente/TrackOverride;

    invoke-direct/range {v12 .. v18}, Lbr/com/thomas/assistente/TrackOverride;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    .local v12, "_item":Lbr/com/thomas/assistente/TrackOverride;
    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 264
    nop

    .end local v12    # "_item":Lbr/com/thomas/assistente/TrackOverride;
    .end local v13    # "_tmpTrackId":J
    .end local v15    # "_tmpTitle":Ljava/lang/String;
    .end local v16    # "_tmpArtist":Ljava/lang/String;
    .end local v17    # "_tmpAlbum":Ljava/lang/String;
    .end local v18    # "_tmpCoverPath":Ljava/lang/String;
    goto :goto_0

    .line 265
    :cond_1
    nop

    .line 267
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 268
    invoke-virtual {v4}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 265
    return-object v9

    .line 267
    .end local v0    # "_cursorIndexOfTrackId":I
    .end local v5    # "_cursorIndexOfTitle":I
    .end local v6    # "_cursorIndexOfArtist":I
    .end local v7    # "_cursorIndexOfAlbum":I
    .end local v8    # "_cursorIndexOfCoverPath":I
    .end local v9    # "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/TrackOverride;>;"
    :catchall_0
    move-exception v0

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 268
    invoke-virtual {v4}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 269
    throw v0
.end method

.method public recentPlayed()Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/PlayEntity;",
            ">;"
        }
    .end annotation

    .line 206
    move-object/from16 v1, p0

    const-string v2, "SELECT * FROM plays ORDER BY lastPlayedAt DESC LIMIT 50"

    .line 207
    .local v2, "_sql":Ljava/lang/String;
    const-string v0, "SELECT * FROM plays ORDER BY lastPlayedAt DESC LIMIT 50"

    const/4 v3, 0x0

    invoke-static {v0, v3}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v4

    .line 208
    .local v4, "_statement":Landroidx/room/RoomSQLiteQuery;
    iget-object v0, v1, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 209
    iget-object v0, v1, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v5, 0x0

    invoke-static {v0, v4, v3, v5}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v3

    .line 211
    .local v3, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v0, "trackId"

    invoke-static {v3, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 212
    .local v0, "_cursorIndexOfTrackId":I
    const-string v5, "count"

    invoke-static {v3, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 213
    .local v5, "_cursorIndexOfCount":I
    const-string v6, "lastPlayedAt"

    invoke-static {v3, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    .line 214
    .local v6, "_cursorIndexOfLastPlayedAt":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 215
    .local v7, "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/PlayEntity;>;"
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 218
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    move-wide v11, v8

    .line 220
    .local v11, "_tmpTrackId":J
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    .line 222
    .local v13, "_tmpCount":J
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    .line 223
    .local v15, "_tmpLastPlayedAt":J
    new-instance v10, Lbr/com/thomas/assistente/PlayEntity;

    invoke-direct/range {v10 .. v16}, Lbr/com/thomas/assistente/PlayEntity;-><init>(JJJ)V

    .line 224
    .local v10, "_item":Lbr/com/thomas/assistente/PlayEntity;
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 225
    nop

    .end local v10    # "_item":Lbr/com/thomas/assistente/PlayEntity;
    .end local v11    # "_tmpTrackId":J
    .end local v13    # "_tmpCount":J
    .end local v15    # "_tmpLastPlayedAt":J
    goto :goto_0

    .line 226
    :cond_0
    nop

    .line 228
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 229
    invoke-virtual {v4}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 226
    return-object v7

    .line 228
    .end local v0    # "_cursorIndexOfTrackId":I
    .end local v5    # "_cursorIndexOfCount":I
    .end local v6    # "_cursorIndexOfLastPlayedAt":I
    .end local v7    # "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/PlayEntity;>;"
    :catchall_0
    move-exception v0

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 229
    invoke-virtual {v4}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 230
    throw v0
.end method

.method public recordPlay(JJ)V
    .locals 4
    .param p1, "id"    # J
    .param p3, "at"    # J
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "id",
            "at"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 117
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfRecordPlay:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 118
    .local v0, "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 v1, 0x1

    .line 119
    .local v1, "_argIndex":I
    invoke-interface {v0, v1, p1, p2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 120
    const/4 v1, 0x2

    .line 121
    invoke-interface {v0, v1, p3, p4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 122
    const/4 v1, 0x3

    .line 123
    invoke-interface {v0, v1, p3, p4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 125
    :try_start_0
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 127
    :try_start_1
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J

    .line 128
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 130
    :try_start_2
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 131
    nop

    .line 133
    iget-object v2, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfRecordPlay:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 134
    nop

    .line 135
    return-void

    .line 130
    :catchall_0
    move-exception v2

    :try_start_3
    iget-object v3, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v3}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 131
    nop

    .end local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .end local v1    # "_argIndex":I
    .end local p1    # "id":J
    .end local p3    # "at":J
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 133
    .restart local v0    # "_stmt":Landroidx/sqlite/db/SupportSQLiteStatement;
    .restart local v1    # "_argIndex":I
    .restart local p1    # "id":J
    .restart local p3    # "at":J
    :catchall_1
    move-exception v2

    iget-object v3, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__preparedStmtOfRecordPlay:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v3, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 134
    throw v2
.end method

.method public saveOverride(Lbr/com/thomas/assistente/TrackOverride;)V
    .locals 2
    .param p1, "value"    # Lbr/com/thomas/assistente/TrackOverride;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "value"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 86
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 88
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__insertionAdapterOfTrackOverride:Landroidx/room/EntityInsertionAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityInsertionAdapter;->insert(Ljava/lang/Object;)V

    .line 89
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    iget-object v0, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 92
    nop

    .line 93
    return-void

    .line 91
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lbr/com/thomas/assistente/LibraryDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 92
    throw v0
.end method
