.class public final Lbr/com/thomas/assistente/MusicDatabase$Companion;
.super Ljava/lang/Object;
.source "MusicLibrary.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/MusicDatabase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMusicLibrary.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicLibrary.kt\nbr/com/thomas/assistente/MusicDatabase$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,109:1\n1#2:110\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000bR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0008\u00a8\u0006\u000c"
    }
    d2 = {
        "Lbr/com/thomas/assistente/MusicDatabase$Companion;",
        "",
        "<init>",
        "()V",
        "instance",
        "Lbr/com/thomas/assistente/MusicDatabase;",
        "MIGRATION_1_2",
        "br/com/thomas/assistente/MusicDatabase$Companion$MIGRATION_1_2$1",
        "Lbr/com/thomas/assistente/MusicDatabase$Companion$MIGRATION_1_2$1;",
        "get",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lbr/com/thomas/assistente/MusicDatabase$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final get(Landroid/content/Context;)Lbr/com/thomas/assistente/MusicDatabase;
    .locals 5
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    invoke-static {}, Lbr/com/thomas/assistente/MusicDatabase;->access$getInstance$cp()Lbr/com/thomas/assistente/MusicDatabase;

    move-result-object v0

    if-nez v0, :cond_1

    monitor-enter p0

    .line 110
    const/4 v0, 0x0

    .line 51
    .local v0, "$i$a$-synchronized-MusicDatabase$Companion$get$1\\1\\51\\0":I
    :try_start_0
    invoke-static {}, Lbr/com/thomas/assistente/MusicDatabase;->access$getInstance$cp()Lbr/com/thomas/assistente/MusicDatabase;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v2, Lbr/com/thomas/assistente/MusicDatabase;

    const-string v3, "thomas_music.db"

    invoke-static {v1, v2, v3}, Landroidx/room/Room;->databaseBuilder(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroidx/room/RoomDatabase$Builder;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Landroidx/room/migration/Migration;

    invoke-static {}, Lbr/com/thomas/assistente/MusicDatabase;->access$getMIGRATION_1_2$cp()Lbr/com/thomas/assistente/MusicDatabase$Companion$MIGRATION_1_2$1;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v1, v2}, Landroidx/room/RoomDatabase$Builder;->addMigrations([Landroidx/room/migration/Migration;)Landroidx/room/RoomDatabase$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/room/RoomDatabase$Builder;->build()Landroidx/room/RoomDatabase;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lbr/com/thomas/assistente/MusicDatabase;

    .line 110
    .local v2, "it\\2":Lbr/com/thomas/assistente/MusicDatabase;
    const/4 v3, 0x0

    .line 51
    .local v3, "$i$a$-also-MusicDatabase$Companion$get$1$1\\2\\51\\1":I
    sget-object v4, Lbr/com/thomas/assistente/MusicDatabase;->Companion:Lbr/com/thomas/assistente/MusicDatabase$Companion;

    invoke-static {v2}, Lbr/com/thomas/assistente/MusicDatabase;->access$setInstance$cp(Lbr/com/thomas/assistente/MusicDatabase;)V

    .end local v2    # "it\\2":Lbr/com/thomas/assistente/MusicDatabase;
    .end local v3    # "$i$a$-also-MusicDatabase$Companion$get$1$1\\2\\51\\1":I
    check-cast v1, Lbr/com/thomas/assistente/MusicDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "$i$a$-synchronized-MusicDatabase$Companion$get$1\\1\\51\\0":I
    :cond_0
    monitor-exit p0

    move-object v0, v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_1
    :goto_0
    return-object v0
.end method
