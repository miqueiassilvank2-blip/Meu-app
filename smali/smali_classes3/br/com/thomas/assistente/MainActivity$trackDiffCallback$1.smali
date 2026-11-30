.class public final Lbr/com/thomas/assistente/MainActivity$trackDiffCallback$1;
.super Landroidx/recyclerview/widget/DiffUtil$ItemCallback;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/thomas/assistente/MainActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/DiffUtil$ItemCallback<",
        "Lbr/com/thomas/assistente/Track;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0018\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u0002H\u0016J\u0018\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u0002H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "br/com/thomas/assistente/MainActivity$trackDiffCallback$1",
        "Landroidx/recyclerview/widget/DiffUtil$ItemCallback;",
        "Lbr/com/thomas/assistente/Track;",
        "areItemsTheSame",
        "",
        "oldItem",
        "newItem",
        "areContentsTheSame",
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
.method constructor <init>()V
    .locals 0

    .line 5300
    invoke-direct {p0}, Landroidx/recyclerview/widget/DiffUtil$ItemCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public areContentsTheSame(Lbr/com/thomas/assistente/Track;Lbr/com/thomas/assistente/Track;)Z
    .locals 1
    .param p1, "oldItem"    # Lbr/com/thomas/assistente/Track;
    .param p2, "newItem"    # Lbr/com/thomas/assistente/Track;

    const-string v0, "oldItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "newItem"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5302
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 2
    .param p1, "p0"    # Ljava/lang/Object;
    .param p2, "p1"    # Ljava/lang/Object;

    .line 5300
    move-object v0, p1

    check-cast v0, Lbr/com/thomas/assistente/Track;

    move-object v1, p2

    check-cast v1, Lbr/com/thomas/assistente/Track;

    invoke-virtual {p0, v0, v1}, Lbr/com/thomas/assistente/MainActivity$trackDiffCallback$1;->areContentsTheSame(Lbr/com/thomas/assistente/Track;Lbr/com/thomas/assistente/Track;)Z

    move-result v0

    return v0
.end method

.method public areItemsTheSame(Lbr/com/thomas/assistente/Track;Lbr/com/thomas/assistente/Track;)Z
    .locals 4
    .param p1, "oldItem"    # Lbr/com/thomas/assistente/Track;
    .param p2, "newItem"    # Lbr/com/thomas/assistente/Track;

    const-string v0, "oldItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "newItem"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5301
    invoke-virtual {p1}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v0

    invoke-virtual {p2}, Lbr/com/thomas/assistente/Track;->getId()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bridge synthetic areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 2
    .param p1, "p0"    # Ljava/lang/Object;
    .param p2, "p1"    # Ljava/lang/Object;

    .line 5300
    move-object v0, p1

    check-cast v0, Lbr/com/thomas/assistente/Track;

    move-object v1, p2

    check-cast v1, Lbr/com/thomas/assistente/Track;

    invoke-virtual {p0, v0, v1}, Lbr/com/thomas/assistente/MainActivity$trackDiffCallback$1;->areItemsTheSame(Lbr/com/thomas/assistente/Track;Lbr/com/thomas/assistente/Track;)Z

    move-result v0

    return v0
.end method
