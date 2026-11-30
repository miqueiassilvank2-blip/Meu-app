.class public Lorg/jsoup/internal/SimpleStreamReader;
.super Ljava/io/Reader;
.source "SimpleStreamReader.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private byteBuf:Ljava/nio/ByteBuffer;

.field private final decoder:Ljava/nio/charset/CharsetDecoder;

.field private final in:Ljava/io/InputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 21
    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    .locals 2
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "charset"    # Ljava/nio/charset/Charset;

    .line 26
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    .line 27
    iput-object p1, p0, Lorg/jsoup/internal/SimpleStreamReader;->in:Ljava/io/InputStream;

    .line 28
    invoke-virtual {p2}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    .line 29
    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    .line 30
    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    iput-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->decoder:Ljava/nio/charset/CharsetDecoder;

    .line 31
    sget-object v0, Lorg/jsoup/internal/SimpleBufferedInput;->BufferPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v0}, Lorg/jsoup/internal/SoftPool;->borrow()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 32
    .local v0, "buf":[B
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    .line 33
    iget-object v1, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 34
    return-void
.end method

.method private bufferUp()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_2

    .line 77
    iget-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->compact()Ljava/nio/ByteBuffer;

    .line 79
    :try_start_0
    iget-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 80
    .local v0, "pos":I
    iget-object v1, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    sub-int/2addr v1, v0

    .line 81
    .local v1, "remaining":I
    iget-object v2, p0, Lorg/jsoup/internal/SimpleStreamReader;->in:Ljava/io/InputStream;

    iget-object v3, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    iget-object v4, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {v2, v3, v4, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    .local v2, "read":I
    if-gez v2, :cond_0

    .line 86
    iget-object v3, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 82
    return v2

    .line 83
    :cond_0
    if-eqz v2, :cond_1

    .line 84
    :try_start_1
    iget-object v3, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    add-int v4, v0, v2

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    nop

    .end local v0    # "pos":I
    .end local v1    # "remaining":I
    .end local v2    # "read":I
    iget-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 87
    nop

    .line 88
    iget-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    return v0

    .line 83
    .restart local v0    # "pos":I
    .restart local v1    # "remaining":I
    .restart local v2    # "read":I
    :cond_1
    :try_start_2
    new-instance v3, Ljava/io/IOException;

    const-string v4, "Underlying input stream returned zero bytes"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 86
    .end local v0    # "pos":I
    .end local v1    # "remaining":I
    .end local v2    # "read":I
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 87
    throw v0

    .line 76
    :cond_2
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private hasAvailableBytes()Z
    .locals 2

    .line 69
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lorg/jsoup/internal/SimpleStreamReader;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 70
    :catch_0
    move-exception v1

    .line 71
    .local v1, "e":Ljava/io/IOException;
    return v0
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_0

    return-void

    .line 94
    :cond_0
    sget-object v0, Lorg/jsoup/internal/SimpleBufferedInput;->BufferPool:Lorg/jsoup/internal/SoftPool;

    iget-object v1, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    .line 96
    iget-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 97
    return-void
.end method

.method public read([CII)I
    .locals 5
    .param p1, "charArray"    # [C
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 39
    invoke-static {p1, p2, p3}, Ljava/nio/CharBuffer;->wrap([CII)Ljava/nio/CharBuffer;

    move-result-object v0

    .line 40
    .local v0, "charBuf":Ljava/nio/CharBuffer;
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->position()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->slice()Ljava/nio/CharBuffer;

    move-result-object v0

    .line 42
    :cond_0
    const/4 v1, 0x0

    .line 44
    .local v1, "readFully":Z
    :cond_1
    :goto_0
    iget-object v2, p0, Lorg/jsoup/internal/SimpleStreamReader;->decoder:Ljava/nio/charset/CharsetDecoder;

    iget-object v3, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v3, v0, v1}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v2

    .line 45
    .local v2, "result":Ljava/nio/charset/CoderResult;
    invoke-virtual {v2}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 46
    if-nez v1, :cond_4

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->position()I

    move-result v3

    if-lez v3, :cond_2

    invoke-direct {p0}, Lorg/jsoup/internal/SimpleStreamReader;->hasAvailableBytes()Z

    move-result v3

    if-nez v3, :cond_2

    .line 47
    goto :goto_1

    .line 48
    :cond_2
    invoke-direct {p0}, Lorg/jsoup/internal/SimpleStreamReader;->bufferUp()I

    move-result v3

    .line 49
    .local v3, "read":I
    if-gez v3, :cond_1

    .line 50
    const/4 v1, 0x1

    .line 51
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->position()I

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lorg/jsoup/internal/SimpleStreamReader;->byteBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v4

    if-nez v4, :cond_1

    .line 52
    goto :goto_1

    .line 56
    .end local v3    # "read":I
    :cond_3
    invoke-virtual {v2}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 60
    .end local v2    # "result":Ljava/nio/charset/CoderResult;
    :cond_4
    :goto_1
    if-eqz v1, :cond_5

    iget-object v2, p0, Lorg/jsoup/internal/SimpleStreamReader;->decoder:Ljava/nio/charset/CharsetDecoder;

    invoke-virtual {v2}, Ljava/nio/charset/CharsetDecoder;->reset()Ljava/nio/charset/CharsetDecoder;

    .line 61
    :cond_5
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->position()I

    move-result v2

    if-nez v2, :cond_7

    .line 62
    if-eqz v1, :cond_6

    const/4 v2, -0x1

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    :goto_2
    return v2

    .line 64
    :cond_7
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->position()I

    move-result v2

    return v2

    .line 57
    .restart local v2    # "result":Ljava/nio/charset/CoderResult;
    :cond_8
    invoke-virtual {v2}, Ljava/nio/charset/CoderResult;->throwException()V

    .line 58
    .end local v2    # "result":Ljava/nio/charset/CoderResult;
    goto :goto_0
.end method
