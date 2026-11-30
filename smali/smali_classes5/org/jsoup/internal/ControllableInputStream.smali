.class public Lorg/jsoup/internal/ControllableInputStream;
.super Ljava/io/FilterInputStream;
.source "ControllableInputStream.java"

# interfaces
.implements Lj$/io/InputStreamRetargetInterface;


# instance fields
.field private allowClose:Z

.field private final buff:Lorg/jsoup/internal/SimpleBufferedInput;

.field private contentLength:I

.field private interrupted:Z

.field private markPos:I

.field private maxSize:I

.field private progress:Lorg/jsoup/Progress;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jsoup/Progress<",
            "*>;"
        }
    .end annotation
.end field

.field private progressContext:Ljava/lang/Object;

.field private readPos:I

.field private remaining:I

.field private startTime:J

.field private timeout:J


# direct methods
.method private constructor <init>(Lorg/jsoup/internal/SimpleBufferedInput;I)V
    .locals 3
    .param p1, "in"    # Lorg/jsoup/internal/SimpleBufferedInput;
    .param p2, "maxSize"    # I

    .line 38
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 25
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/jsoup/internal/ControllableInputStream;->timeout:J

    .line 29
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/jsoup/internal/ControllableInputStream;->allowClose:Z

    .line 34
    const/4 v1, -0x1

    iput v1, p0, Lorg/jsoup/internal/ControllableInputStream;->contentLength:I

    .line 35
    const/4 v2, 0x0

    iput v2, p0, Lorg/jsoup/internal/ControllableInputStream;->readPos:I

    .line 39
    if-ltz p2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lorg/jsoup/helper/Validate;->isTrue(Z)V

    .line 40
    iput-object p1, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    .line 41
    iput p2, p0, Lorg/jsoup/internal/ControllableInputStream;->maxSize:I

    .line 42
    iput p2, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    .line 43
    iput v1, p0, Lorg/jsoup/internal/ControllableInputStream;->markPos:I

    .line 44
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/jsoup/internal/ControllableInputStream;->startTime:J

    .line 45
    return-void
.end method

.method private emitProgress()V
    .locals 6

    .line 219
    iget-object v0, p0, Lorg/jsoup/internal/ControllableInputStream;->progress:Lorg/jsoup/Progress;

    if-nez v0, :cond_0

    return-void

    .line 221
    :cond_0
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->contentLength:I

    const/high16 v1, 0x42c80000    # 100.0f

    if-lez v0, :cond_1

    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->readPos:I

    int-to-float v0, v0

    mul-float/2addr v0, v1

    iget v2, p0, Lorg/jsoup/internal/ControllableInputStream;->contentLength:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 223
    .local v0, "percent":F
    :goto_0
    iget-object v2, p0, Lorg/jsoup/internal/ControllableInputStream;->progress:Lorg/jsoup/Progress;

    iget v3, p0, Lorg/jsoup/internal/ControllableInputStream;->readPos:I

    iget v4, p0, Lorg/jsoup/internal/ControllableInputStream;->contentLength:I

    iget-object v5, p0, Lorg/jsoup/internal/ControllableInputStream;->progressContext:Ljava/lang/Object;

    invoke-interface {v2, v3, v4, v0, v5}, Lorg/jsoup/Progress;->onProgress(IIFLjava/lang/Object;)V

    .line 224
    cmpl-float v1, v0, v1

    if-nez v1, :cond_2

    const/4 v1, 0x0

    iput-object v1, p0, Lorg/jsoup/internal/ControllableInputStream;->progress:Lorg/jsoup/Progress;

    .line 225
    :cond_2
    return-void
.end method

.method private expired()Z
    .locals 8

    .line 237
    iget-wide v0, p0, Lorg/jsoup/internal/ControllableInputStream;->timeout:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 238
    return v1

    .line 240
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 241
    .local v2, "now":J
    iget-wide v4, p0, Lorg/jsoup/internal/ControllableInputStream;->startTime:J

    sub-long v4, v2, v4

    .line 242
    .local v4, "dur":J
    iget-wide v6, p0, Lorg/jsoup/internal/ControllableInputStream;->timeout:J

    cmp-long v0, v4, v6

    if-lez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static readToByteBuffer(Ljava/io/InputStream;I)Ljava/nio/ByteBuffer;
    .locals 13
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "max"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    const-string v3, "maxSize must be 0 (unlimited) or larger"

    invoke-static {v2, v3}, Lorg/jsoup/helper/Validate;->isTrue(ZLjava/lang/String;)V

    .line 124
    invoke-static {p0}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 125
    if-lez p1, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    .line 126
    .local v0, "capped":Z
    :goto_1
    sget-object v2, Lorg/jsoup/internal/SimpleBufferedInput;->BufferPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v2}, Lorg/jsoup/internal/SoftPool;->borrow()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 127
    .local v2, "readBuf":[B
    const/16 v3, 0x2000

    if-eqz v0, :cond_2

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    goto :goto_2

    :cond_2
    move v4, v3

    .line 128
    .local v4, "outSize":I
    :goto_2
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 131
    .local v5, "outBuf":Ljava/nio/ByteBuffer;
    move v6, p1

    .line 133
    .local v6, "remaining":I
    :cond_3
    if-eqz v0, :cond_4

    :try_start_0
    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v7

    goto :goto_3

    .line 150
    .end local v6    # "remaining":I
    :catchall_0
    move-exception v1

    goto :goto_4

    .line 133
    .restart local v6    # "remaining":I
    :cond_4
    move v7, v3

    :goto_3
    invoke-virtual {p0, v2, v1, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    move v8, v7

    .local v8, "read":I
    const/4 v9, -0x1

    if-eq v7, v9, :cond_6

    .line 134
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v7

    if-ge v7, v8, :cond_5

    .line 135
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v7

    int-to-double v9, v7

    const-wide/high16 v11, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v9, v11

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v7

    add-int/2addr v7, v8

    int-to-double v11, v7

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    double-to-int v7, v9

    .line 136
    .local v7, "newCapacity":I
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 137
    .local v9, "newBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 138
    invoke-virtual {v9, v5}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 139
    move-object v5, v9

    .line 141
    .end local v7    # "newCapacity":I
    .end local v9    # "newBuffer":Ljava/nio/ByteBuffer;
    :cond_5
    invoke-virtual {v5, v2, v1, v8}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 142
    if-eqz v0, :cond_3

    .line 143
    sub-int/2addr v6, v8

    .line 144
    if-gtz v6, :cond_3

    .line 147
    :cond_6
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    nop

    .line 150
    sget-object v1, Lorg/jsoup/internal/SimpleBufferedInput;->BufferPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v1, v2}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 148
    return-object v5

    .line 150
    .end local v6    # "remaining":I
    .end local v8    # "read":I
    :goto_4
    sget-object v3, Lorg/jsoup/internal/SimpleBufferedInput;->BufferPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v3, v2}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 151
    throw v1
.end method

.method public static wrap(Ljava/io/InputStream;I)Lorg/jsoup/internal/ControllableInputStream;
    .locals 2
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "maxSize"    # I

    .line 55
    instance-of v0, p0, Lorg/jsoup/internal/ControllableInputStream;

    if-eqz v0, :cond_0

    .line 56
    move-object v0, p0

    check-cast v0, Lorg/jsoup/internal/ControllableInputStream;

    return-object v0

    .line 58
    :cond_0
    new-instance v0, Lorg/jsoup/internal/ControllableInputStream;

    new-instance v1, Lorg/jsoup/internal/SimpleBufferedInput;

    invoke-direct {v1, p0}, Lorg/jsoup/internal/SimpleBufferedInput;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1, p1}, Lorg/jsoup/internal/ControllableInputStream;-><init>(Lorg/jsoup/internal/SimpleBufferedInput;I)V

    return-object v0
.end method

.method public static wrap(Ljava/io/InputStream;II)Lorg/jsoup/internal/ControllableInputStream;
    .locals 1
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "bufferSize"    # I
    .param p2, "maxSize"    # I

    .line 70
    invoke-static {p0, p2}, Lorg/jsoup/internal/ControllableInputStream;->wrap(Ljava/io/InputStream;I)Lorg/jsoup/internal/ControllableInputStream;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public allowClose(Z)V
    .locals 0
    .param p1, "allowClose"    # Z

    .line 205
    iput-boolean p1, p0, Lorg/jsoup/internal/ControllableInputStream;->allowClose:Z

    .line 206
    return-void
.end method

.method public baseReadFully()Z
    .locals 1

    .line 182
    iget-object v0, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    invoke-virtual {v0}, Lorg/jsoup/internal/SimpleBufferedInput;->baseReadFully()Z

    move-result v0

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    iget-boolean v0, p0, Lorg/jsoup/internal/ControllableInputStream;->allowClose:Z

    if-eqz v0, :cond_0

    invoke-super {p0}, Ljava/io/FilterInputStream;->close()V

    .line 210
    :cond_0
    return-void
.end method

.method public inputStream()Ljava/io/BufferedInputStream;
    .locals 2

    .line 247
    new-instance v0, Ljava/io/BufferedInputStream;

    iget-object v1, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public mark(I)V
    .locals 1
    .param p1, "readlimit"    # I

    .line 172
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->readPos:I

    iput v0, p0, Lorg/jsoup/internal/ControllableInputStream;->markPos:I

    .line 173
    iget-object v0, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    invoke-virtual {v0}, Lorg/jsoup/internal/SimpleBufferedInput;->setMark()V

    .line 174
    return-void
.end method

.method public markSupported()Z
    .locals 1

    .line 115
    const/4 v0, 0x1

    return v0
.end method

.method public max()I
    .locals 1

    .line 194
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->maxSize:I

    return v0
.end method

.method public max(I)V
    .locals 2
    .param p1, "newMax"    # I

    .line 198
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    iget v1, p0, Lorg/jsoup/internal/ControllableInputStream;->maxSize:I

    sub-int v1, p1, v1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    .line 199
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    if-gez v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    .line 200
    :cond_0
    iput p1, p0, Lorg/jsoup/internal/ControllableInputStream;->maxSize:I

    .line 201
    iget-object v0, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    if-nez p1, :cond_1

    const v1, 0x7fffffff

    goto :goto_0

    :cond_1
    iget v1, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    :goto_0
    invoke-virtual {v0, v1}, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining(I)V

    .line 202
    return-void
.end method

.method public onProgress(ILorg/jsoup/Progress;Ljava/lang/Object;)Lorg/jsoup/internal/ControllableInputStream;
    .locals 0
    .param p1, "contentLength"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ProgressContext:",
            "Ljava/lang/Object;",
            ">(I",
            "Lorg/jsoup/Progress<",
            "TProgressContext;>;TProgressContext;)",
            "Lorg/jsoup/internal/ControllableInputStream;"
        }
    .end annotation

    .line 228
    .local p2, "callback":Lorg/jsoup/Progress;, "Lorg/jsoup/Progress<TProgressContext;>;"
    .local p3, "context":Ljava/lang/Object;, "TProgressContext;"
    invoke-static {p2}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 229
    invoke-static {p3}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 230
    iput p1, p0, Lorg/jsoup/internal/ControllableInputStream;->contentLength:I

    .line 231
    iput-object p2, p0, Lorg/jsoup/internal/ControllableInputStream;->progress:Lorg/jsoup/Progress;

    .line 232
    iput-object p3, p0, Lorg/jsoup/internal/ControllableInputStream;->progressContext:Ljava/lang/Object;

    .line 233
    return-object p0
.end method

.method public read([BII)I
    .locals 8
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->readPos:I

    if-nez v0, :cond_0

    invoke-direct {p0}, Lorg/jsoup/internal/ControllableInputStream;->emitProgress()V

    .line 77
    :cond_0
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->maxSize:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 78
    .local v0, "capped":Z
    :goto_0
    iget-boolean v2, p0, Lorg/jsoup/internal/ControllableInputStream;->interrupted:Z

    const/4 v3, -0x1

    if-nez v2, :cond_a

    if-eqz v0, :cond_2

    iget v2, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    if-gtz v2, :cond_2

    goto :goto_4

    .line 80
    :cond_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 82
    iput-boolean v1, p0, Lorg/jsoup/internal/ControllableInputStream;->interrupted:Z

    .line 83
    return v3

    .line 86
    :cond_3
    if-eqz v0, :cond_4

    iget v1, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    if-le p3, v1, :cond_4

    .line 87
    iget p3, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    .line 88
    :cond_4
    iget-object v1, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    if-eqz v0, :cond_5

    iget v2, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    goto :goto_1

    :cond_5
    const v2, 0x7fffffff

    :goto_1
    invoke-virtual {v1, v2}, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining(I)V

    .line 91
    :goto_2
    invoke-direct {p0}, Lorg/jsoup/internal/ControllableInputStream;->expired()Z

    move-result v1

    if-nez v1, :cond_9

    .line 95
    :try_start_0
    invoke-super {p0, p1, p2, p3}, Ljava/io/FilterInputStream;->read([BII)I

    move-result v1

    .line 96
    .local v1, "read":I
    if-ne v1, v3, :cond_6

    .line 97
    iget v2, p0, Lorg/jsoup/internal/ControllableInputStream;->readPos:I

    iput v2, p0, Lorg/jsoup/internal/ControllableInputStream;->contentLength:I

    goto :goto_3

    .line 99
    :cond_6
    if-eqz v0, :cond_7

    if-lez v1, :cond_7

    .line 100
    iget v2, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    sub-int/2addr v2, v1

    iput v2, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    .line 102
    :cond_7
    iget v2, p0, Lorg/jsoup/internal/ControllableInputStream;->readPos:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/jsoup/internal/ControllableInputStream;->readPos:I

    .line 104
    :goto_3
    invoke-direct {p0}, Lorg/jsoup/internal/ControllableInputStream;->emitProgress()V
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    return v1

    .line 106
    .end local v1    # "read":I
    :catch_0
    move-exception v1

    .line 107
    .local v1, "e":Ljava/net/SocketTimeoutException;
    invoke-direct {p0}, Lorg/jsoup/internal/ControllableInputStream;->expired()Z

    move-result v2

    if-nez v2, :cond_8

    iget-wide v4, p0, Lorg/jsoup/internal/ControllableInputStream;->timeout:J

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-eqz v2, :cond_8

    .line 109
    .end local v1    # "e":Ljava/net/SocketTimeoutException;
    goto :goto_2

    .line 108
    .restart local v1    # "e":Ljava/net/SocketTimeoutException;
    :cond_8
    throw v1

    .line 92
    .end local v1    # "e":Ljava/net/SocketTimeoutException;
    :cond_9
    new-instance v1, Ljava/net/SocketTimeoutException;

    const-string v2, "Read timeout"

    invoke-direct {v1, v2}, Ljava/net/SocketTimeoutException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 79
    :cond_a
    :goto_4
    return v3
.end method

.method public reset()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->markPos:I

    if-ltz v0, :cond_1

    .line 157
    iget-object v0, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    invoke-virtual {v0}, Lorg/jsoup/internal/SimpleBufferedInput;->rewindToMark()V

    .line 158
    iget-object v0, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    invoke-virtual {v0}, Lorg/jsoup/internal/SimpleBufferedInput;->clearMark()V

    .line 159
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->maxSize:I

    if-eqz v0, :cond_0

    .line 160
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->maxSize:I

    iget v1, p0, Lorg/jsoup/internal/ControllableInputStream;->markPos:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    .line 161
    iget-object v0, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    iget v1, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    invoke-virtual {v0, v1}, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining(I)V

    goto :goto_0

    .line 163
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lorg/jsoup/internal/ControllableInputStream;->remaining:I

    .line 164
    iget-object v0, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Lorg/jsoup/internal/SimpleBufferedInput;->capRemaining(I)V

    .line 166
    :goto_0
    iget v0, p0, Lorg/jsoup/internal/ControllableInputStream;->markPos:I

    iput v0, p0, Lorg/jsoup/internal/ControllableInputStream;->readPos:I

    .line 167
    const/4 v0, -0x1

    iput v0, p0, Lorg/jsoup/internal/ControllableInputStream;->markPos:I

    .line 168
    return-void

    .line 156
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Resetting to invalid mark"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public resetFullyRead()V
    .locals 1

    .line 186
    iget-object v0, p0, Lorg/jsoup/internal/ControllableInputStream;->buff:Lorg/jsoup/internal/SimpleBufferedInput;

    invoke-virtual {v0}, Lorg/jsoup/internal/SimpleBufferedInput;->resetFullyRead()V

    .line 187
    return-void
.end method

.method public timeout(JJ)Lorg/jsoup/internal/ControllableInputStream;
    .locals 2
    .param p1, "startTimeNanos"    # J
    .param p3, "timeoutMillis"    # J

    .line 213
    iput-wide p1, p0, Lorg/jsoup/internal/ControllableInputStream;->startTime:J

    .line 214
    const-wide/32 v0, 0xf4240

    mul-long/2addr v0, p3

    iput-wide v0, p0, Lorg/jsoup/internal/ControllableInputStream;->timeout:J

    .line 215
    return-object p0
.end method

.method public synthetic transferTo(Ljava/io/OutputStream;)J
    .locals 2

    invoke-static {p0, p1}, Lj$/io/DesugarInputStream;->transferTo(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    move-result-wide v0

    return-wide v0
.end method
