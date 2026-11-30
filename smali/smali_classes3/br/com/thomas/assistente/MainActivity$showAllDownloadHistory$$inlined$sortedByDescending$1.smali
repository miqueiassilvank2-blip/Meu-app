.class public final Lbr/com/thomas/assistente/MainActivity$showAllDownloadHistory$$inlined$sortedByDescending$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;->showAllDownloadHistory()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 MainActivity.kt\nbr/com/thomas/assistente/MainActivity\n*L\n1#1,328:1\n5230#2:329\n*E\n"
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


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 5
    .param p1, "a"    # Ljava/lang/Object;
    .param p2, "b"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 121
    move-object v0, p2

    check-cast v0, Lbr/com/thomas/assistente/RecentDownload;

    .local v0, "it\\1":Lbr/com/thomas/assistente/RecentDownload;
    const/4 v1, 0x0

    .line 329
    .local v1, "$i$a$-sortedByDescending-MainActivity$showAllDownloadHistory$4\\1\\121\\0":I
    invoke-virtual {v0}, Lbr/com/thomas/assistente/RecentDownload;->getCompletedAtMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 121
    .end local v0    # "it\\1":Lbr/com/thomas/assistente/RecentDownload;
    .end local v1    # "$i$a$-sortedByDescending-MainActivity$showAllDownloadHistory$4\\1\\121\\0":I
    check-cast v0, Ljava/lang/Comparable;

    move-object v1, p1

    check-cast v1, Lbr/com/thomas/assistente/RecentDownload;

    .local v1, "it\\2":Lbr/com/thomas/assistente/RecentDownload;
    const/4 v2, 0x0

    .line 329
    .local v2, "$i$a$-sortedByDescending-MainActivity$showAllDownloadHistory$4\\2\\121\\0":I
    invoke-virtual {v1}, Lbr/com/thomas/assistente/RecentDownload;->getCompletedAtMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 121
    .end local v1    # "it\\2":Lbr/com/thomas/assistente/RecentDownload;
    .end local v2    # "$i$a$-sortedByDescending-MainActivity$showAllDownloadHistory$4\\2\\121\\0":I
    check-cast v1, Ljava/lang/Comparable;

    invoke-static {v0, v1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    return v0
.end method
