.class Lbr/com/thomas/assistente/PlaylistDao_Impl$7;
.super Ljava/lang/Object;
.source "PlaylistDao_Impl.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/PlaylistDao_Impl;->all()Lkotlinx/coroutines/flow/Flow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/util/List<",
        "Lbr/com/thomas/assistente/PlaylistEntity;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/thomas/assistente/PlaylistDao_Impl;

.field final synthetic val$_statement:Landroidx/room/RoomSQLiteQuery;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/PlaylistDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
    .locals 0
    .param p1, "this$0"    # Lbr/com/thomas/assistente/PlaylistDao_Impl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$_statement"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 213
    iput-object p1, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl$7;->this$0:Lbr/com/thomas/assistente/PlaylistDao_Impl;

    iput-object p2, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl$7;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    invoke-virtual {p0}, Lbr/com/thomas/assistente/PlaylistDao_Impl$7;->call()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/PlaylistEntity;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl$7;->this$0:Lbr/com/thomas/assistente/PlaylistDao_Impl;

    invoke-static {v0}, Lbr/com/thomas/assistente/PlaylistDao_Impl;->-$$Nest$fget__db(Lbr/com/thomas/assistente/PlaylistDao_Impl;)Landroidx/room/RoomDatabase;

    move-result-object v0

    iget-object v1, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl$7;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    .line 219
    .local v0, "_cursor":Landroid/database/Cursor;
    :try_start_0
    const-string v1, "id"

    invoke-static {v0, v1}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 220
    .local v1, "_cursorIndexOfId":I
    const-string v2, "name"

    invoke-static {v0, v2}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    .line 221
    .local v2, "_cursorIndexOfName":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 222
    .local v3, "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/PlaylistEntity;>;"
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 225
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 227
    .local v4, "_tmpId":J
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 228
    .local v6, "_tmpName":Ljava/lang/String;
    new-instance v7, Lbr/com/thomas/assistente/PlaylistEntity;

    invoke-direct {v7, v4, v5, v6}, Lbr/com/thomas/assistente/PlaylistEntity;-><init>(JLjava/lang/String;)V

    .line 229
    .local v7, "_item":Lbr/com/thomas/assistente/PlaylistEntity;
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 230
    nop

    .end local v4    # "_tmpId":J
    .end local v6    # "_tmpName":Ljava/lang/String;
    .end local v7    # "_item":Lbr/com/thomas/assistente/PlaylistEntity;
    goto :goto_0

    .line 231
    :cond_0
    nop

    .line 233
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 231
    return-object v3

    .line 233
    .end local v1    # "_cursorIndexOfId":I
    .end local v2    # "_cursorIndexOfName":I
    .end local v3    # "_result":Ljava/util/List;, "Ljava/util/List<Lbr/com/thomas/assistente/PlaylistEntity;>;"
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 234
    throw v1
.end method

.method protected finalize()V
    .locals 1

    .line 239
    iget-object v0, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl$7;->val$_statement:Landroidx/room/RoomSQLiteQuery;

    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 240
    return-void
.end method
