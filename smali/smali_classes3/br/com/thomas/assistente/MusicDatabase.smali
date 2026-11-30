.class public abstract Lbr/com/thomas/assistente/MusicDatabase;
.super Landroidx/room/RoomDatabase;
.source "MusicLibrary.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbr/com/thomas/assistente/MusicDatabase$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\'\u0018\u0000 \u00082\u00020\u0001:\u0001\u0008B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H&J\u0008\u0010\u0006\u001a\u00020\u0007H&\u00a8\u0006\t"
    }
    d2 = {
        "Lbr/com/thomas/assistente/MusicDatabase;",
        "Landroidx/room/RoomDatabase;",
        "<init>",
        "()V",
        "playlists",
        "Lbr/com/thomas/assistente/PlaylistDao;",
        "library",
        "Lbr/com/thomas/assistente/LibraryDao;",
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
.field public static final Companion:Lbr/com/thomas/assistente/MusicDatabase$Companion;

.field private static final MIGRATION_1_2:Lbr/com/thomas/assistente/MusicDatabase$Companion$MIGRATION_1_2$1;

.field private static volatile instance:Lbr/com/thomas/assistente/MusicDatabase;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lbr/com/thomas/assistente/MusicDatabase$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lbr/com/thomas/assistente/MusicDatabase$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lbr/com/thomas/assistente/MusicDatabase;->Companion:Lbr/com/thomas/assistente/MusicDatabase$Companion;

    .line 45
    new-instance v0, Lbr/com/thomas/assistente/MusicDatabase$Companion$MIGRATION_1_2$1;

    invoke-direct {v0}, Lbr/com/thomas/assistente/MusicDatabase$Companion$MIGRATION_1_2$1;-><init>()V

    sput-object v0, Lbr/com/thomas/assistente/MusicDatabase;->MIGRATION_1_2:Lbr/com/thomas/assistente/MusicDatabase$Companion$MIGRATION_1_2$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Landroidx/room/RoomDatabase;-><init>()V

    .line 39
    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lbr/com/thomas/assistente/MusicDatabase;
    .locals 1

    .line 39
    sget-object v0, Lbr/com/thomas/assistente/MusicDatabase;->instance:Lbr/com/thomas/assistente/MusicDatabase;

    return-object v0
.end method

.method public static final synthetic access$getMIGRATION_1_2$cp()Lbr/com/thomas/assistente/MusicDatabase$Companion$MIGRATION_1_2$1;
    .locals 1

    .line 39
    sget-object v0, Lbr/com/thomas/assistente/MusicDatabase;->MIGRATION_1_2:Lbr/com/thomas/assistente/MusicDatabase$Companion$MIGRATION_1_2$1;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lbr/com/thomas/assistente/MusicDatabase;)V
    .locals 0
    .param p0, "<set-?>"    # Lbr/com/thomas/assistente/MusicDatabase;

    .line 39
    sput-object p0, Lbr/com/thomas/assistente/MusicDatabase;->instance:Lbr/com/thomas/assistente/MusicDatabase;

    return-void
.end method


# virtual methods
.method public abstract library()Lbr/com/thomas/assistente/LibraryDao;
.end method

.method public abstract playlists()Lbr/com/thomas/assistente/PlaylistDao;
.end method
