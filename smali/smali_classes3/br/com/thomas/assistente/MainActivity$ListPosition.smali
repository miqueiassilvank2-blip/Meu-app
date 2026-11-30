.class final Lbr/com/thomas/assistente/MainActivity$ListPosition;
.super Ljava/lang/Object;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ListPosition"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u000c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0012H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008\u00a8\u0006\u0013"
    }
    d2 = {
        "Lbr/com/thomas/assistente/MainActivity$ListPosition;",
        "",
        "index",
        "",
        "offset",
        "<init>",
        "(II)V",
        "getIndex",
        "()I",
        "getOffset",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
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


# instance fields
.field private final index:I

.field private final offset:I


# direct methods
.method public constructor <init>(II)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "offset"    # I

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->index:I

    iput p2, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->offset:I

    return-void
.end method

.method public static synthetic copy$default(Lbr/com/thomas/assistente/MainActivity$ListPosition;IIILjava/lang/Object;)Lbr/com/thomas/assistente/MainActivity$ListPosition;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->index:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->offset:I

    :cond_1
    invoke-virtual {p0, p1, p2}, Lbr/com/thomas/assistente/MainActivity$ListPosition;->copy(II)Lbr/com/thomas/assistente/MainActivity$ListPosition;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->index:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->offset:I

    return v0
.end method

.method public final copy(II)Lbr/com/thomas/assistente/MainActivity$ListPosition;
    .locals 1

    new-instance v0, Lbr/com/thomas/assistente/MainActivity$ListPosition;

    invoke-direct {v0, p1, p2}, Lbr/com/thomas/assistente/MainActivity$ListPosition;-><init>(II)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lbr/com/thomas/assistente/MainActivity$ListPosition;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lbr/com/thomas/assistente/MainActivity$ListPosition;

    iget v3, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->index:I

    iget v4, v1, Lbr/com/thomas/assistente/MainActivity$ListPosition;->index:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->offset:I

    iget v1, v1, Lbr/com/thomas/assistente/MainActivity$ListPosition;->offset:I

    if-eq v3, v1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getIndex()I
    .locals 1

    .line 137
    iget v0, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->index:I

    return v0
.end method

.method public final getOffset()I
    .locals 1

    .line 137
    iget v0, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->offset:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->index:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->offset:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->index:I

    iget v1, p0, Lbr/com/thomas/assistente/MainActivity$ListPosition;->offset:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ListPosition(index="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", offset="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
