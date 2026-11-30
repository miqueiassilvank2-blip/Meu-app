.class public final Lbr/com/thomas/assistente/CoverRepairItem;
.super Ljava/lang/Object;
.source "CoverRepair.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\nH\u00c6\u0003J?\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0013\u0010\u001c\u001a\u00020\u001d2\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001J\t\u0010!\u001a\u00020\u0008H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\""
    }
    d2 = {
        "Lbr/com/thomas/assistente/CoverRepairItem;",
        "",
        "track",
        "Lbr/com/thomas/assistente/Track;",
        "current",
        "Landroid/graphics/Bitmap;",
        "replacement",
        "source",
        "",
        "groupHash",
        "",
        "<init>",
        "(Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;J)V",
        "getTrack",
        "()Lbr/com/thomas/assistente/Track;",
        "getCurrent",
        "()Landroid/graphics/Bitmap;",
        "getReplacement",
        "getSource",
        "()Ljava/lang/String;",
        "getGroupHash",
        "()J",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field private final current:Landroid/graphics/Bitmap;

.field private final groupHash:J

.field private final replacement:Landroid/graphics/Bitmap;

.field private final source:Ljava/lang/String;

.field private final track:Lbr/com/thomas/assistente/Track;


# direct methods
.method public constructor <init>(Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;J)V
    .locals 1
    .param p1, "track"    # Lbr/com/thomas/assistente/Track;
    .param p2, "current"    # Landroid/graphics/Bitmap;
    .param p3, "replacement"    # Landroid/graphics/Bitmap;
    .param p4, "source"    # Ljava/lang/String;
    .param p5, "groupHash"    # J

    const-string v0, "track"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lbr/com/thomas/assistente/CoverRepairItem;->track:Lbr/com/thomas/assistente/Track;

    .line 21
    iput-object p2, p0, Lbr/com/thomas/assistente/CoverRepairItem;->current:Landroid/graphics/Bitmap;

    .line 22
    iput-object p3, p0, Lbr/com/thomas/assistente/CoverRepairItem;->replacement:Landroid/graphics/Bitmap;

    .line 23
    iput-object p4, p0, Lbr/com/thomas/assistente/CoverRepairItem;->source:Ljava/lang/String;

    .line 24
    iput-wide p5, p0, Lbr/com/thomas/assistente/CoverRepairItem;->groupHash:J

    .line 19
    return-void
.end method

.method public static synthetic copy$default(Lbr/com/thomas/assistente/CoverRepairItem;Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;JILjava/lang/Object;)Lbr/com/thomas/assistente/CoverRepairItem;
    .locals 0

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lbr/com/thomas/assistente/CoverRepairItem;->track:Lbr/com/thomas/assistente/Track;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lbr/com/thomas/assistente/CoverRepairItem;->current:Landroid/graphics/Bitmap;

    :cond_1
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_2

    iget-object p3, p0, Lbr/com/thomas/assistente/CoverRepairItem;->replacement:Landroid/graphics/Bitmap;

    :cond_2
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_3

    iget-object p4, p0, Lbr/com/thomas/assistente/CoverRepairItem;->source:Ljava/lang/String;

    :cond_3
    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_4

    iget-wide p5, p0, Lbr/com/thomas/assistente/CoverRepairItem;->groupHash:J

    :cond_4
    move-wide p7, p5

    move-object p5, p3

    move-object p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lbr/com/thomas/assistente/CoverRepairItem;->copy(Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;J)Lbr/com/thomas/assistente/CoverRepairItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lbr/com/thomas/assistente/Track;
    .locals 1

    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->track:Lbr/com/thomas/assistente/Track;

    return-object v0
.end method

.method public final component2()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->current:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component3()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->replacement:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->source:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->groupHash:J

    return-wide v0
.end method

.method public final copy(Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;J)Lbr/com/thomas/assistente/CoverRepairItem;
    .locals 8

    const-string v0, "track"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lbr/com/thomas/assistente/CoverRepairItem;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p5

    invoke-direct/range {v1 .. v7}, Lbr/com/thomas/assistente/CoverRepairItem;-><init>(Lbr/com/thomas/assistente/Track;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/lang/String;J)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lbr/com/thomas/assistente/CoverRepairItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lbr/com/thomas/assistente/CoverRepairItem;

    iget-object v3, p0, Lbr/com/thomas/assistente/CoverRepairItem;->track:Lbr/com/thomas/assistente/Track;

    iget-object v4, v1, Lbr/com/thomas/assistente/CoverRepairItem;->track:Lbr/com/thomas/assistente/Track;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lbr/com/thomas/assistente/CoverRepairItem;->current:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lbr/com/thomas/assistente/CoverRepairItem;->current:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lbr/com/thomas/assistente/CoverRepairItem;->replacement:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lbr/com/thomas/assistente/CoverRepairItem;->replacement:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lbr/com/thomas/assistente/CoverRepairItem;->source:Ljava/lang/String;

    iget-object v4, v1, Lbr/com/thomas/assistente/CoverRepairItem;->source:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lbr/com/thomas/assistente/CoverRepairItem;->groupHash:J

    iget-wide v5, v1, Lbr/com/thomas/assistente/CoverRepairItem;->groupHash:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getCurrent()Landroid/graphics/Bitmap;
    .locals 1

    .line 21
    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->current:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getGroupHash()J
    .locals 2

    .line 24
    iget-wide v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->groupHash:J

    return-wide v0
.end method

.method public final getReplacement()Landroid/graphics/Bitmap;
    .locals 1

    .line 22
    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->replacement:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getSource()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->source:Ljava/lang/String;

    return-object v0
.end method

.method public final getTrack()Lbr/com/thomas/assistente/Track;
    .locals 1

    .line 20
    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->track:Lbr/com/thomas/assistente/Track;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->track:Lbr/com/thomas/assistente/Track;

    invoke-virtual {v0}, Lbr/com/thomas/assistente/Track;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lbr/com/thomas/assistente/CoverRepairItem;->current:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lbr/com/thomas/assistente/CoverRepairItem;->current:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lbr/com/thomas/assistente/CoverRepairItem;->replacement:Landroid/graphics/Bitmap;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lbr/com/thomas/assistente/CoverRepairItem;->replacement:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v0, v3

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lbr/com/thomas/assistente/CoverRepairItem;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lbr/com/thomas/assistente/CoverRepairItem;->groupHash:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lbr/com/thomas/assistente/CoverRepairItem;->track:Lbr/com/thomas/assistente/Track;

    iget-object v1, p0, Lbr/com/thomas/assistente/CoverRepairItem;->current:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lbr/com/thomas/assistente/CoverRepairItem;->replacement:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lbr/com/thomas/assistente/CoverRepairItem;->source:Ljava/lang/String;

    iget-wide v4, p0, Lbr/com/thomas/assistente/CoverRepairItem;->groupHash:J

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CoverRepairItem(track="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", current="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", replacement="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", source="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", groupHash="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
