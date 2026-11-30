.class Lbr/com/thomas/assistente/PlaylistDao_Impl$4;
.super Landroidx/room/EntityDeletionOrUpdateAdapter;
.source "PlaylistDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/PlaylistDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityDeletionOrUpdateAdapter<",
        "Lbr/com/thomas/assistente/PlaylistEntity;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/thomas/assistente/PlaylistDao_Impl;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/PlaylistDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0
    .param p1, "this$0"    # Lbr/com/thomas/assistente/PlaylistDao_Impl;
    .param p2, "database"    # Landroidx/room/RoomDatabase;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "database"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lbr/com/thomas/assistente/PlaylistDao_Impl$4;->this$0:Lbr/com/thomas/assistente/PlaylistDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityDeletionOrUpdateAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method protected bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lbr/com/thomas/assistente/PlaylistEntity;)V
    .locals 3
    .param p1, "statement"    # Landroidx/sqlite/db/SupportSQLiteStatement;
    .param p2, "entity"    # Lbr/com/thomas/assistente/PlaylistEntity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "statement",
            "entity"
        }
    .end annotation

    .line 97
    const/4 v0, 0x1

    invoke-virtual {p2}, Lbr/com/thomas/assistente/PlaylistEntity;->getId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 98
    const/4 v0, 0x2

    invoke-virtual {p2}, Lbr/com/thomas/assistente/PlaylistEntity;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 99
    const/4 v0, 0x3

    invoke-virtual {p2}, Lbr/com/thomas/assistente/PlaylistEntity;->getId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 100
    return-void
.end method

.method protected bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010
        }
        names = {
            "statement",
            "entity"
        }
    .end annotation

    .line 87
    check-cast p2, Lbr/com/thomas/assistente/PlaylistEntity;

    invoke-virtual {p0, p1, p2}, Lbr/com/thomas/assistente/PlaylistDao_Impl$4;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lbr/com/thomas/assistente/PlaylistEntity;)V

    return-void
.end method

.method protected createQuery()Ljava/lang/String;
    .locals 1

    .line 91
    const-string v0, "UPDATE OR ABORT `playlists` SET `id` = ?,`name` = ? WHERE `id` = ?"

    return-object v0
.end method
