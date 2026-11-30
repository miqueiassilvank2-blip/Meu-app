.class public final Lbr/com/thomas/assistente/MusicDatabase_Impl;
.super Lbr/com/thomas/assistente/MusicDatabase;
.source "MusicDatabase_Impl.java"


# instance fields
.field private volatile _libraryDao:Lbr/com/thomas/assistente/LibraryDao;

.field private volatile _playlistDao:Lbr/com/thomas/assistente/PlaylistDao;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lbr/com/thomas/assistente/MusicDatabase;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lbr/com/thomas/assistente/MusicDatabase_Impl;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lbr/com/thomas/assistente/MusicDatabase_Impl;

    .line 29
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->mCallbacks:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$100(Lbr/com/thomas/assistente/MusicDatabase_Impl;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lbr/com/thomas/assistente/MusicDatabase_Impl;

    .line 29
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->mCallbacks:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$202(Lbr/com/thomas/assistente/MusicDatabase_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)Landroidx/sqlite/db/SupportSQLiteDatabase;
    .locals 0
    .param p0, "x0"    # Lbr/com/thomas/assistente/MusicDatabase_Impl;
    .param p1, "x1"    # Landroidx/sqlite/db/SupportSQLiteDatabase;

    .line 29
    iput-object p1, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->mDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;

    return-object p1
.end method

.method static synthetic access$300(Lbr/com/thomas/assistente/MusicDatabase_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    .locals 0
    .param p0, "x0"    # Lbr/com/thomas/assistente/MusicDatabase_Impl;
    .param p1, "x1"    # Landroidx/sqlite/db/SupportSQLiteDatabase;

    .line 29
    invoke-virtual {p0, p1}, Lbr/com/thomas/assistente/MusicDatabase_Impl;->internalInitInvalidationTracker(Landroidx/sqlite/db/SupportSQLiteDatabase;)V

    return-void
.end method

.method static synthetic access$400(Lbr/com/thomas/assistente/MusicDatabase_Impl;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lbr/com/thomas/assistente/MusicDatabase_Impl;

    .line 29
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->mCallbacks:Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public clearAllTables()V
    .locals 4

    .line 169
    const-string v0, "VACUUM"

    const-string v1, "PRAGMA wal_checkpoint(FULL)"

    invoke-super {p0}, Lbr/com/thomas/assistente/MusicDatabase;->assertNotMainThread()V

    .line 170
    invoke-super {p0}, Lbr/com/thomas/assistente/MusicDatabase;->getOpenHelper()Landroidx/sqlite/db/SupportSQLiteOpenHelper;

    move-result-object v2

    invoke-interface {v2}, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;

    move-result-object v2

    .line 172
    .local v2, "_db":Landroidx/sqlite/db/SupportSQLiteDatabase;
    :try_start_0
    invoke-super {p0}, Lbr/com/thomas/assistente/MusicDatabase;->beginTransaction()V

    .line 173
    const-string v3, "DELETE FROM `playlists`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 174
    const-string v3, "DELETE FROM `playlist_tracks`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 175
    const-string v3, "DELETE FROM `plays`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 176
    const-string v3, "DELETE FROM `overrides`"

    invoke-interface {v2, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 177
    invoke-super {p0}, Lbr/com/thomas/assistente/MusicDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 179
    invoke-super {p0}, Lbr/com/thomas/assistente/MusicDatabase;->endTransaction()V

    .line 180
    invoke-interface {v2, v1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 181
    invoke-interface {v2}, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z

    move-result v1

    if-nez v1, :cond_0

    .line 182
    invoke-interface {v2, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 185
    :cond_0
    return-void

    .line 179
    :catchall_0
    move-exception v3

    invoke-super {p0}, Lbr/com/thomas/assistente/MusicDatabase;->endTransaction()V

    .line 180
    invoke-interface {v2, v1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 181
    invoke-interface {v2}, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z

    move-result v1

    if-nez v1, :cond_1

    .line 182
    invoke-interface {v2, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 184
    :cond_1
    throw v3
.end method

.method protected createInvalidationTracker()Landroidx/room/InvalidationTracker;
    .locals 7

    .line 162
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 163
    .local v0, "_shadowTablesMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 164
    .local v2, "_viewTables":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    new-instance v1, Landroidx/room/InvalidationTracker;

    const-string v3, "plays"

    const-string v4, "overrides"

    const-string v5, "playlists"

    const-string v6, "playlist_tracks"

    filled-new-array {v5, v6, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p0, v0, v2, v3}, Landroidx/room/InvalidationTracker;-><init>(Landroidx/room/RoomDatabase;Ljava/util/Map;Ljava/util/Map;[Ljava/lang/String;)V

    return-object v1
.end method

.method protected createOpenHelper(Landroidx/room/DatabaseConfiguration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    .locals 4
    .param p1, "config"    # Landroidx/room/DatabaseConfiguration;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "config"
        }
    .end annotation

    .line 37
    new-instance v0, Landroidx/room/RoomOpenHelper;

    new-instance v1, Lbr/com/thomas/assistente/MusicDatabase_Impl$1;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lbr/com/thomas/assistente/MusicDatabase_Impl$1;-><init>(Lbr/com/thomas/assistente/MusicDatabase_Impl;I)V

    const-string v2, "75b237c25f0791b978481375c34bc8a3"

    const-string v3, "dc102b80636b68006940fd695ab26c6f"

    invoke-direct {v0, p1, v1, v2, v3}, Landroidx/room/RoomOpenHelper;-><init>(Landroidx/room/DatabaseConfiguration;Landroidx/room/RoomOpenHelper$Delegate;Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    .local v0, "_openCallback":Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;
    iget-object v1, p1, Landroidx/room/DatabaseConfiguration;->context:Landroid/content/Context;

    invoke-static {v1}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;->builder(Landroid/content/Context;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;

    move-result-object v1

    iget-object v2, p1, Landroidx/room/DatabaseConfiguration;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->name(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->callback(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->build()Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;

    move-result-object v1

    .line 155
    .local v1, "_sqliteConfig":Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;
    iget-object v2, p1, Landroidx/room/DatabaseConfiguration;->sqliteOpenHelperFactory:Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;

    invoke-interface {v2, v1}, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;->create(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;

    move-result-object v2

    .line 156
    .local v2, "_helper":Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    return-object v2
.end method

.method public getAutoMigrations(Ljava/util/Map;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "autoMigrationSpecs"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Landroidx/room/migration/AutoMigrationSpec;",
            ">;",
            "Landroidx/room/migration/AutoMigrationSpec;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/room/migration/Migration;",
            ">;"
        }
    .end annotation

    .line 207
    .local p1, "autoMigrationSpecs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Class<+Landroidx/room/migration/AutoMigrationSpec;>;Landroidx/room/migration/AutoMigrationSpec;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 208
    .local v0, "_autoMigrations":Ljava/util/List;, "Ljava/util/List<Landroidx/room/migration/Migration;>;"
    return-object v0
.end method

.method public getRequiredAutoMigrationSpecs()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "+",
            "Landroidx/room/migration/AutoMigrationSpec;",
            ">;>;"
        }
    .end annotation

    .line 199
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 200
    .local v0, "_autoMigrationSpecsSet":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Class<+Landroidx/room/migration/AutoMigrationSpec;>;>;"
    return-object v0
.end method

.method protected getRequiredTypeConverters()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;>;"
        }
    .end annotation

    .line 190
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 191
    .local v0, "_typeConvertersMap":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/Class<*>;Ljava/util/List<Ljava/lang/Class<*>;>;>;"
    const-class v1, Lbr/com/thomas/assistente/PlaylistDao;

    invoke-static {}, Lbr/com/thomas/assistente/PlaylistDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    const-class v1, Lbr/com/thomas/assistente/LibraryDao;

    invoke-static {}, Lbr/com/thomas/assistente/LibraryDao_Impl;->getRequiredConverters()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    return-object v0
.end method

.method public library()Lbr/com/thomas/assistente/LibraryDao;
    .locals 1

    .line 227
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_libraryDao:Lbr/com/thomas/assistente/LibraryDao;

    if-eqz v0, :cond_0

    .line 228
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_libraryDao:Lbr/com/thomas/assistente/LibraryDao;

    return-object v0

    .line 230
    :cond_0
    monitor-enter p0

    .line 231
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_libraryDao:Lbr/com/thomas/assistente/LibraryDao;

    if-nez v0, :cond_1

    .line 232
    new-instance v0, Lbr/com/thomas/assistente/LibraryDao_Impl;

    invoke-direct {v0, p0}, Lbr/com/thomas/assistente/LibraryDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_libraryDao:Lbr/com/thomas/assistente/LibraryDao;

    .line 234
    :cond_1
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_libraryDao:Lbr/com/thomas/assistente/LibraryDao;

    monitor-exit p0

    return-object v0

    .line 235
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public playlists()Lbr/com/thomas/assistente/PlaylistDao;
    .locals 1

    .line 213
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_playlistDao:Lbr/com/thomas/assistente/PlaylistDao;

    if-eqz v0, :cond_0

    .line 214
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_playlistDao:Lbr/com/thomas/assistente/PlaylistDao;

    return-object v0

    .line 216
    :cond_0
    monitor-enter p0

    .line 217
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_playlistDao:Lbr/com/thomas/assistente/PlaylistDao;

    if-nez v0, :cond_1

    .line 218
    new-instance v0, Lbr/com/thomas/assistente/PlaylistDao_Impl;

    invoke-direct {v0, p0}, Lbr/com/thomas/assistente/PlaylistDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_playlistDao:Lbr/com/thomas/assistente/PlaylistDao;

    .line 220
    :cond_1
    iget-object v0, p0, Lbr/com/thomas/assistente/MusicDatabase_Impl;->_playlistDao:Lbr/com/thomas/assistente/PlaylistDao;

    monitor-exit p0

    return-object v0

    .line 221
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
