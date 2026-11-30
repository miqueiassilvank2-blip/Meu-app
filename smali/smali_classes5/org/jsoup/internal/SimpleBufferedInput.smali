.class Lorg/jsoup/internal/SimpleBufferedInput;
.super Ljava/io/FilterInputStream;
.source "SimpleBufferedInput.java"

# interfaces
.implements Lj$/io/InputStreamRetargetInterface;


# static fields
.field static final BufferPool:Lorg/jsoup/internal/SoftPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jsoup/internal/SoftPool<",
            "[B>;"
        }
    .end annotation
.end field

.field static final BufferSize:I = 0x2000


# instance fields
.field private bufLength:I

.field private bufMark:I

.field private bufPos:I

.field private byteBuf:[B

.field private capRemaining:I

.field private inReadFully:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Lorg/jsoup/internal/SoftPool;

    new-instance v1, Lorg/jsoup/internal/SimpleBufferedInput$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/jsoup/internal/SimpleBufferedInput$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, v1}, Lorg/jsoup/internal/SoftPool;-><init>(Ljava/util/function/Supplier;)V

    sput-object v0, Lorg/jsoup/internal/SimpleBufferedInput;->BufferPool:Lorg/jsoup/internal/SoftPool;

    return-void
.end method

.method constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .param p1, "in"    # Ljava/io/InputStream;

    .line 29
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 20
    const v0, 0x7fffffff

    iput v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining:I

    .line 25
    const/4 v0, -0x1

    iput v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    .line 26
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->inReadFully:Z

    .line 30
    if-nez p1, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->inReadFully:Z

    .line 31
    :cond_0
    return-void
.end method

.method private compact()V
    .locals 5

    .line 145
    iget-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    if-eqz v0, :cond_5

    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    if-nez v0, :cond_0

    goto :goto_1

    .line 146
    :cond_0
    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    if-ltz v0, :cond_1

    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    .line 147
    .local v0, "keepFrom":I
    :goto_0
    if-gtz v0, :cond_2

    return-void

    .line 149
    :cond_2
    iget v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    sub-int/2addr v1, v0

    .line 150
    .local v1, "remaining":I
    if-lez v1, :cond_3

    .line 151
    iget-object v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    iget-object v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    const/4 v4, 0x0

    invoke-static {v2, v0, v3, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 153
    :cond_3
    iput v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    .line 154
    iget v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    .line 155
    iget v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    if-ltz v2, :cond_4

    .line 156
    iget v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    sub-int/2addr v2, v0

    iput v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    .line 158
    :cond_4
    return-void

    .line 145
    .end local v0    # "keepFrom":I
    .end local v1    # "remaining":I
    :cond_5
    :goto_1
    return-void
.end method

.method private fill()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-boolean v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->inReadFully:Z

    if-eqz v0, :cond_0

    return-void

    .line 70
    :cond_0
    iget-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    if-nez v0, :cond_1

    .line 71
    sget-object v0, Lorg/jsoup/internal/SimpleBufferedInput;->BufferPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v0}, Lorg/jsoup/internal/SoftPool;->borrow()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    .line 74
    :cond_1
    invoke-direct {p0}, Lorg/jsoup/internal/SimpleBufferedInput;->compact()V

    .line 75
    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    iput v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    .line 76
    iget-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    array-length v0, v0

    iget v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    sub-int/2addr v0, v1

    iget v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 77
    .local v0, "toRead":I
    if-gtz v0, :cond_2

    return-void

    .line 78
    :cond_2
    iget-object v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->in:Ljava/io/InputStream;

    iget-object v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    iget v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    invoke-virtual {v1, v2, v3, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    .line 79
    .local v1, "read":I
    const/4 v2, 0x1

    if-lez v1, :cond_6

    .line 80
    iget v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    add-int/2addr v3, v1

    iput v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    .line 81
    iget v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining:I

    sub-int/2addr v3, v1

    iput v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining:I

    .line 82
    :goto_0
    iget-object v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    array-length v3, v3

    iget v4, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    sub-int/2addr v3, v4

    if-lez v3, :cond_6

    iget v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining:I

    if-lez v3, :cond_6

    .line 84
    :try_start_0
    iget-object v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->in:Ljava/io/InputStream;

    invoke-virtual {v3}, Ljava/io/InputStream;->available()I

    move-result v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-ge v3, v2, :cond_3

    goto :goto_1

    .line 87
    :cond_3
    nop

    .line 88
    iget-object v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    array-length v3, v3

    iget v4, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    sub-int/2addr v3, v4

    iget v4, p0, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 89
    if-gtz v0, :cond_4

    goto :goto_1

    .line 90
    :cond_4
    iget-object v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->in:Ljava/io/InputStream;

    iget-object v4, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    iget v5, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    invoke-virtual {v3, v4, v5, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    .line 91
    if-gtz v1, :cond_5

    goto :goto_1

    .line 92
    :cond_5
    iget v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    add-int/2addr v3, v1

    iput v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    .line 93
    iget v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining:I

    sub-int/2addr v3, v1

    iput v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining:I

    goto :goto_0

    .line 85
    :catch_0
    move-exception v3

    .line 86
    .local v3, "e":Ljava/io/IOException;
    nop

    .line 96
    .end local v3    # "e":Ljava/io/IOException;
    :cond_6
    :goto_1
    const/4 v3, -0x1

    if-ne v1, v3, :cond_7

    iput-boolean v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->inReadFully:Z

    .line 97
    :cond_7
    return-void
.end method

.method static synthetic lambda$static$0()[B
    .locals 1

    .line 19
    const/16 v0, 0x2000

    new-array v0, v0, [B

    return-object v0
.end method


# virtual methods
.method public available()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    iget v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    sub-int/2addr v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 120
    .local v0, "buffered":I
    :goto_0
    if-lez v0, :cond_1

    .line 121
    return v0

    .line 123
    :cond_1
    iget-boolean v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->inReadFully:Z

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1

    :goto_1
    return v1
.end method

.method baseReadFully()Z
    .locals 1

    .line 109
    iget-boolean v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->inReadFully:Z

    return v0
.end method

.method capRemaining(I)V
    .locals 1
    .param p1, "newRemaining"    # I

    .line 127
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining:I

    .line 128
    return-void
.end method

.method clearMark()V
    .locals 1

    .line 141
    const/4 v0, -0x1

    iput v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    .line 142
    return-void
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    iget-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->in:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    invoke-super {p0}, Ljava/io/FilterInputStream;->close()V

    .line 163
    :cond_0
    iget-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    if-nez v0, :cond_1

    return-void

    .line 164
    :cond_1
    sget-object v0, Lorg/jsoup/internal/SimpleBufferedInput;->BufferPool:Lorg/jsoup/internal/SoftPool;

    iget-object v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    invoke-virtual {v0, v1}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 165
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    .line 166
    return-void
.end method

.method getBuf()[B
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    invoke-static {v0}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 101
    iget-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->byteBuf:[B

    return-object v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    iget v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    if-lt v0, v1, :cond_0

    .line 36
    invoke-direct {p0}, Lorg/jsoup/internal/SimpleBufferedInput;->fill()V

    .line 37
    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    iget v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    if-lt v0, v1, :cond_0

    .line 38
    const/4 v0, -0x1

    return v0

    .line 40
    :cond_0
    invoke-virtual {p0}, Lorg/jsoup/internal/SimpleBufferedInput;->getBuf()[B

    move-result-object v0

    iget v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 4
    .param p1, "dest"    # [B
    .param p2, "offset"    # I
    .param p3, "desiredLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-static {p1}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 46
    if-ltz p2, :cond_3

    if-ltz p3, :cond_3

    array-length v0, p1

    sub-int/2addr v0, p2

    if-gt p3, v0, :cond_3

    .line 48
    if-nez p3, :cond_0

    .line 49
    const/4 v0, 0x0

    return v0

    .line 52
    :cond_0
    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    iget v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    sub-int/2addr v0, v1

    .line 53
    .local v0, "bufAvail":I
    if-gtz v0, :cond_1

    .line 54
    invoke-direct {p0}, Lorg/jsoup/internal/SimpleBufferedInput;->fill()V

    .line 55
    iget v1, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufLength:I

    iget v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    sub-int v0, v1, v2

    .line 58
    :cond_1
    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 59
    .local v1, "read":I
    if-gtz v1, :cond_2

    .line 60
    const/4 v2, -0x1

    return v2

    .line 63
    :cond_2
    invoke-virtual {p0}, Lorg/jsoup/internal/SimpleBufferedInput;->getBuf()[B

    move-result-object v2

    iget v3, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    invoke-static {v2, v3, p1, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 64
    iget v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    .line 65
    return v1

    .line 47
    .end local v0    # "bufAvail":I
    .end local v1    # "read":I
    :cond_3
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method resetFullyRead()V
    .locals 1

    .line 113
    iget-object v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->in:Ljava/io/InputStream;

    if-eqz v0, :cond_0

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->inReadFully:Z

    .line 115
    :cond_0
    return-void
.end method

.method rewindToMark()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 135
    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    if-ltz v0, :cond_0

    .line 137
    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    iput v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    .line 138
    return-void

    .line 136
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Resetting to invalid mark"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method setMark()V
    .locals 1

    .line 131
    iget v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufPos:I

    iput v0, p0, Lorg/jsoup/internal/SimpleBufferedInput;->bufMark:I

    .line 132
    return-void
.end method

.method public synthetic transferTo(Ljava/io/OutputStream;)J
    .locals 2

    invoke-static {p0, p1}, Lj$/io/DesugarInputStream;->transferTo(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    move-result-wide v0

    return-wide v0
.end method
