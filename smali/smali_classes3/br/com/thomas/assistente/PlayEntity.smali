.class public final Lbr/com/thomas/assistente/PlayEntity;
.super Ljava/lang/Object;
.source "MusicLibrary.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u000f\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0014H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0016\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\u0017"
    }
    d2 = {
        "Lbr/com/thomas/assistente/PlayEntity;",
        "",
        "trackId",
        "",
        "count",
        "lastPlayedAt",
        "<init>",
        "(JJJ)V",
        "getTrackId",
        "()J",
        "getCount",
        "getLastPlayedAt",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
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
.field private final count:J

.field private final lastPlayedAt:J

.field private final trackId:J


# direct methods
.method public constructor <init>(JJJ)V
    .locals 0
    .param p1, "trackId"    # J
    .param p3, "count"    # J
    .param p5, "lastPlayedAt"    # J

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lbr/com/thomas/assistente/PlayEntity;->trackId:J

    iput-wide p3, p0, Lbr/com/thomas/assistente/PlayEntity;->count:J

    iput-wide p5, p0, Lbr/com/thomas/assistente/PlayEntity;->lastPlayedAt:J

    return-void
.end method

.method public static synthetic copy$default(Lbr/com/thomas/assistente/PlayEntity;JJJILjava/lang/Object;)Lbr/com/thomas/assistente/PlayEntity;
    .locals 7

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-wide p1, p0, Lbr/com/thomas/assistente/PlayEntity;->trackId:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lbr/com/thomas/assistente/PlayEntity;->count:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    iget-wide p5, p0, Lbr/com/thomas/assistente/PlayEntity;->lastPlayedAt:J

    :cond_2
    move-object v0, p0

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lbr/com/thomas/assistente/PlayEntity;->copy(JJJ)Lbr/com/thomas/assistente/PlayEntity;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lbr/com/thomas/assistente/PlayEntity;->trackId:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lbr/com/thomas/assistente/PlayEntity;->count:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lbr/com/thomas/assistente/PlayEntity;->lastPlayedAt:J

    return-wide v0
.end method

.method public final copy(JJJ)Lbr/com/thomas/assistente/PlayEntity;
    .locals 7

    new-instance v0, Lbr/com/thomas/assistente/PlayEntity;

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    invoke-direct/range {v0 .. v6}, Lbr/com/thomas/assistente/PlayEntity;-><init>(JJJ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lbr/com/thomas/assistente/PlayEntity;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lbr/com/thomas/assistente/PlayEntity;

    iget-wide v3, p0, Lbr/com/thomas/assistente/PlayEntity;->trackId:J

    iget-wide v5, v1, Lbr/com/thomas/assistente/PlayEntity;->trackId:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lbr/com/thomas/assistente/PlayEntity;->count:J

    iget-wide v5, v1, Lbr/com/thomas/assistente/PlayEntity;->count:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lbr/com/thomas/assistente/PlayEntity;->lastPlayedAt:J

    iget-wide v5, v1, Lbr/com/thomas/assistente/PlayEntity;->lastPlayedAt:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getCount()J
    .locals 2

    .line 13
    iget-wide v0, p0, Lbr/com/thomas/assistente/PlayEntity;->count:J

    return-wide v0
.end method

.method public final getLastPlayedAt()J
    .locals 2

    .line 13
    iget-wide v0, p0, Lbr/com/thomas/assistente/PlayEntity;->lastPlayedAt:J

    return-wide v0
.end method

.method public final getTrackId()J
    .locals 2

    .line 13
    iget-wide v0, p0, Lbr/com/thomas/assistente/PlayEntity;->trackId:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lbr/com/thomas/assistente/PlayEntity;->trackId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lbr/com/thomas/assistente/PlayEntity;->count:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lbr/com/thomas/assistente/PlayEntity;->lastPlayedAt:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-wide v0, p0, Lbr/com/thomas/assistente/PlayEntity;->trackId:J

    iget-wide v2, p0, Lbr/com/thomas/assistente/PlayEntity;->count:J

    iget-wide v4, p0, Lbr/com/thomas/assistente/PlayEntity;->lastPlayedAt:J

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PlayEntity(trackId="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lastPlayedAt="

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
