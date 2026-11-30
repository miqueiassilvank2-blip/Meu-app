.class Lbr/com/thomas/assistente/LibraryDao_Impl$1;
.super Landroidx/room/EntityInsertionAdapter;
.source "LibraryDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/LibraryDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityInsertionAdapter<",
        "Lbr/com/thomas/assistente/TrackOverride;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/thomas/assistente/LibraryDao_Impl;


# direct methods
.method constructor <init>(Lbr/com/thomas/assistente/LibraryDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0
    .param p1, "this$0"    # Lbr/com/thomas/assistente/LibraryDao_Impl;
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

    .line 36
    iput-object p1, p0, Lbr/com/thomas/assistente/LibraryDao_Impl$1;->this$0:Lbr/com/thomas/assistente/LibraryDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityInsertionAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method protected bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lbr/com/thomas/assistente/TrackOverride;)V
    .locals 3
    .param p1, "statement"    # Landroidx/sqlite/db/SupportSQLiteStatement;
    .param p2, "entity"    # Lbr/com/thomas/assistente/TrackOverride;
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

    .line 46
    const/4 v0, 0x1

    invoke-virtual {p2}, Lbr/com/thomas/assistente/TrackOverride;->getTrackId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 47
    const/4 v0, 0x2

    invoke-virtual {p2}, Lbr/com/thomas/assistente/TrackOverride;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 48
    const/4 v0, 0x3

    invoke-virtual {p2}, Lbr/com/thomas/assistente/TrackOverride;->getArtist()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 49
    const/4 v0, 0x4

    invoke-virtual {p2}, Lbr/com/thomas/assistente/TrackOverride;->getAlbum()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 50
    invoke-virtual {p2}, Lbr/com/thomas/assistente/TrackOverride;->getCoverPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    if-nez v0, :cond_0

    .line 51
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p2}, Lbr/com/thomas/assistente/TrackOverride;->getCoverPath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 55
    :goto_0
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

    .line 36
    check-cast p2, Lbr/com/thomas/assistente/TrackOverride;

    invoke-virtual {p0, p1, p2}, Lbr/com/thomas/assistente/LibraryDao_Impl$1;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lbr/com/thomas/assistente/TrackOverride;)V

    return-void
.end method

.method protected createQuery()Ljava/lang/String;
    .locals 1

    .line 40
    const-string v0, "INSERT OR REPLACE INTO `overrides` (`trackId`,`title`,`artist`,`album`,`coverPath`) VALUES (?,?,?,?,?)"

    return-object v0
.end method
