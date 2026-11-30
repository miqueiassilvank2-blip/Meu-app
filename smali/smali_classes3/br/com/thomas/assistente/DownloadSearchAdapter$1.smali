.class final Lbr/com/thomas/assistente/DownloadSearchAdapter$1;
.super Ljava/lang/Object;
.source "DownloadSearchAdapter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/DownloadSearchAdapter;-><init>(Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lbr/com/thomas/assistente/DownloadSearchAdapter$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lbr/com/thomas/assistente/DownloadSearchAdapter$1;

    invoke-direct {v0}, Lbr/com/thomas/assistente/DownloadSearchAdapter$1;-><init>()V

    sput-object v0, Lbr/com/thomas/assistente/DownloadSearchAdapter$1;->INSTANCE:Lbr/com/thomas/assistente/DownloadSearchAdapter$1;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 26
    move-object v0, p1

    check-cast v0, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    invoke-virtual {p0, v0}, Lbr/com/thomas/assistente/DownloadSearchAdapter$1;->invoke(Lbr/com/thomas/assistente/YouTubeSearch$Item;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lbr/com/thomas/assistente/YouTubeSearch$Item;)Ljava/lang/Void;
    .locals 1
    .param p1, "it"    # Lbr/com/thomas/assistente/YouTubeSearch$Item;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    const/4 v0, 0x0

    return-object v0
.end method
