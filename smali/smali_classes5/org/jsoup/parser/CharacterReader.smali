.class public final Lorg/jsoup/parser/CharacterReader;
.super Ljava/lang/Object;
.source "CharacterReader.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jsoup/parser/CharacterReader$CharPredicate;
    }
.end annotation


# static fields
.field private static final BufferPool:Lorg/jsoup/internal/SoftPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jsoup/internal/SoftPool<",
            "[C>;"
        }
    .end annotation
.end field

.field static final BufferSize:I = 0x800

.field static final EOF:C = '\uffff'

.field private static final MaxStringCacheLen:I = 0xc

.field static final RefillPoint:I = 0x400

.field private static final RewindLimit:I = 0x400

.field private static final StringCacheSize:I = 0x200

.field private static final StringPool:Lorg/jsoup/internal/SoftPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/jsoup/internal/SoftPool<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private bufLength:I

.field private bufMark:I

.field private bufPos:I

.field private charBuf:[C

.field private consumed:I

.field private fillPoint:I

.field private lastIcIndex:I

.field private lastIcSeq:Ljava/lang/String;

.field private lineNumberOffset:I

.field private newlinePositions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private readFully:Z

.field private reader:Ljava/io/Reader;

.field private stringCache:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Lorg/jsoup/internal/SoftPool;

    new-instance v1, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, v1}, Lorg/jsoup/internal/SoftPool;-><init>(Ljava/util/function/Supplier;)V

    sput-object v0, Lorg/jsoup/parser/CharacterReader;->StringPool:Lorg/jsoup/internal/SoftPool;

    .line 42
    new-instance v0, Lorg/jsoup/internal/SoftPool;

    new-instance v1, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {v0, v1}, Lorg/jsoup/internal/SoftPool;-><init>(Ljava/util/function/Supplier;)V

    sput-object v0, Lorg/jsoup/parser/CharacterReader;->BufferPool:Lorg/jsoup/internal/SoftPool;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 1
    .param p1, "input"    # Ljava/io/Reader;

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const/4 v0, 0x0

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->fillPoint:I

    .line 39
    const/4 v0, -0x1

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufMark:I

    .line 44
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    .line 45
    const/4 v0, 0x1

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->lineNumberOffset:I

    .line 52
    invoke-static {p1}, Lorg/jsoup/helper/Validate;->notNull(Ljava/lang/Object;)V

    .line 53
    iput-object p1, p0, Lorg/jsoup/parser/CharacterReader;->reader:Ljava/io/Reader;

    .line 54
    sget-object v0, Lorg/jsoup/parser/CharacterReader;->BufferPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v0}, Lorg/jsoup/internal/SoftPool;->borrow()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    iput-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    .line 55
    sget-object v0, Lorg/jsoup/parser/CharacterReader;->StringPool:Lorg/jsoup/internal/SoftPool;

    invoke-virtual {v0}, Lorg/jsoup/internal/SoftPool;->borrow()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    .line 56
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 57
    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;I)V
    .locals 0
    .param p1, "input"    # Ljava/io/Reader;
    .param p2, "sz"    # I

    .line 48
    invoke-direct {p0, p1}, Lorg/jsoup/parser/CharacterReader;-><init>(Ljava/io/Reader;)V

    .line 49
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "input"    # Ljava/lang/String;

    .line 60
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/jsoup/parser/CharacterReader;-><init>(Ljava/io/Reader;)V

    .line 61
    return-void
.end method

.method private bufferUp()V
    .locals 2

    .line 81
    iget-boolean v0, p0, Lorg/jsoup/parser/CharacterReader;->readFully:Z

    if-nez v0, :cond_1

    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->fillPoint:I

    if-lt v0, v1, :cond_1

    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufMark:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->doBufferUp()V

    .line 84
    return-void

    .line 82
    :cond_1
    :goto_0
    return-void
.end method

.method private static cacheString([C[Ljava/lang/String;II)Ljava/lang/String;
    .locals 5
    .param p0, "charBuf"    # [C
    .param p1, "stringCache"    # [Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "count"    # I

    .line 644
    const/16 v0, 0xc

    if-le p3, v0, :cond_0

    .line 645
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0, p2, p3}, Ljava/lang/String;-><init>([CII)V

    return-object v0

    .line 646
    :cond_0
    const/4 v0, 0x1

    if-ge p3, v0, :cond_1

    .line 647
    const-string v0, ""

    return-object v0

    .line 650
    :cond_1
    const/4 v0, 0x0

    .line 651
    .local v0, "hash":I
    add-int v1, p3, p2

    .line 652
    .local v1, "end":I
    move v2, p2

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_2

    .line 653
    mul-int/lit8 v3, v0, 0x1f

    aget-char v4, p0, v2

    add-int v0, v3, v4

    .line 652
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 657
    .end local v2    # "i":I
    :cond_2
    and-int/lit16 v2, v0, 0x1ff

    .line 658
    .local v2, "index":I
    aget-object v3, p1, v2

    .line 660
    .local v3, "cached":Ljava/lang/String;
    if-eqz v3, :cond_3

    invoke-static {p0, p2, p3, v3}, Lorg/jsoup/parser/CharacterReader;->rangeEquals([CIILjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 661
    return-object v3

    .line 663
    :cond_3
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p0, p2, p3}, Ljava/lang/String;-><init>([CII)V

    .line 664
    .end local v3    # "cached":Ljava/lang/String;
    .local v4, "cached":Ljava/lang/String;
    aput-object v4, p1, v2

    .line 667
    return-object v4
.end method

.method private doBufferUp()V
    .locals 5

    .line 99
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->consumed:I

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->consumed:I

    .line 100
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    .line 101
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 102
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    iget-object v3, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v4, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    invoke-static {v0, v2, v3, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 103
    :cond_0
    iput v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 104
    :goto_0
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    const/16 v1, 0x800

    if-ge v0, v1, :cond_3

    .line 106
    :try_start_0
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->reader:Ljava/io/Reader;

    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iget-object v3, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    array-length v3, v3

    iget v4, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    sub-int/2addr v3, v4

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/Reader;->read([CII)I

    move-result v0

    .line 107
    .local v0, "read":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 108
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/jsoup/parser/CharacterReader;->readFully:Z

    .line 109
    goto :goto_1

    .line 111
    :cond_1
    if-nez v0, :cond_2

    .line 112
    goto :goto_1

    .line 114
    :cond_2
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 117
    .end local v0    # "read":I
    goto :goto_0

    .line 115
    :catch_0
    move-exception v0

    .line 116
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1

    .line 119
    .end local v0    # "e":Ljava/io/IOException;
    :cond_3
    :goto_1
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    const/16 v1, 0x400

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->fillPoint:I

    .line 121
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->scanBufferForNewlines()V

    .line 122
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jsoup/parser/CharacterReader;->lastIcSeq:Ljava/lang/String;

    .line 123
    return-void
.end method

.method private isEmptyNoBufferUp()Z
    .locals 2

    .line 278
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$consumeAttributeQuoted$5(ZC)Z
    .locals 1
    .param p0, "single"    # Z
    .param p1, "c"    # C

    .line 453
    if-eqz p1, :cond_1

    const/16 v0, 0x26

    if-eq p1, v0, :cond_1

    if-eqz p0, :cond_0

    const/16 v0, 0x27

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_0
    const/16 v0, 0x22

    if-eq p1, v0, :cond_1

    :goto_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method static synthetic lambda$consumeData$4(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 448
    const/16 v0, 0x26

    if-eq p0, v0, :cond_0

    const/16 v0, 0x3c

    if-eq p0, v0, :cond_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$consumeDigitSequence$8(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 510
    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$consumeRawData$6(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 458
    const/16 v0, 0x3c

    if-eq p0, v0, :cond_0

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$consumeTagName$7(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 465
    sparse-switch p0, :sswitch_data_0

    .line 475
    const/4 v0, 0x1

    return v0

    .line 473
    :sswitch_0
    const/4 v0, 0x0

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_0
        0xa -> :sswitch_0
        0xc -> :sswitch_0
        0xd -> :sswitch_0
        0x20 -> :sswitch_0
        0x2f -> :sswitch_0
        0x3e -> :sswitch_0
    .end sparse-switch
.end method

.method static synthetic lambda$consumeToAny$2([CC)Z
    .locals 4
    .param p0, "chars"    # [C
    .param p1, "c"    # C

    .line 436
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-char v3, p0, v2

    .line 437
    .local v3, "seek":C
    if-ne p1, v3, :cond_0

    return v1

    .line 436
    .end local v3    # "seek":C
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 438
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic lambda$consumeToAnySorted$3([CC)Z
    .locals 1
    .param p0, "chars"    # [C
    .param p1, "c"    # C

    .line 443
    invoke-static {p0, p1}, Ljava/util/Arrays;->binarySearch([CC)I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic lambda$static$0()[Ljava/lang/String;
    .locals 1

    .line 27
    const/16 v0, 0x200

    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method static synthetic lambda$static$1()[C
    .locals 1

    .line 42
    const/16 v0, 0x800

    new-array v0, v0, [C

    return-object v0
.end method

.method private lineNumIndex(I)I
    .locals 2
    .param p1, "pos"    # I

    .line 239
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->isTrackNewlines()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 240
    :cond_0
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;)I

    move-result v0

    .line 241
    .local v0, "i":I
    const/4 v1, -0x1

    if-ge v0, v1, :cond_1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/lit8 v0, v1, -0x2

    .line 242
    :cond_1
    return v0
.end method

.method static rangeEquals([CIILjava/lang/String;)Z
    .locals 5
    .param p0, "charBuf"    # [C
    .param p1, "start"    # I
    .param p2, "count"    # I
    .param p3, "cached"    # Ljava/lang/String;

    .line 674
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-ne p2, v0, :cond_2

    .line 675
    move v0, p1

    .line 676
    .local v0, "i":I
    const/4 v2, 0x0

    .line 677
    .local v2, "j":I
    :goto_0
    add-int/lit8 v3, p2, -0x1

    .end local p2    # "count":I
    .local v3, "count":I
    if-eqz p2, :cond_1

    .line 678
    add-int/lit8 p2, v0, 0x1

    .end local v0    # "i":I
    .local p2, "i":I
    aget-char v0, p0, v0

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "j":I
    .local v4, "j":I
    invoke-virtual {p3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-eq v0, v2, :cond_0

    .line 679
    return v1

    .line 678
    :cond_0
    move v0, p2

    move p2, v3

    move v2, v4

    goto :goto_0

    .line 681
    .end local v4    # "j":I
    .end local p2    # "i":I
    .restart local v0    # "i":I
    .restart local v2    # "j":I
    :cond_1
    const/4 p2, 0x1

    return p2

    .line 683
    .end local v0    # "i":I
    .end local v2    # "j":I
    .end local v3    # "count":I
    .local p2, "count":I
    :cond_2
    return v1
.end method

.method private scanBufferForNewlines()V
    .locals 4

    .line 249
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->isTrackNewlines()Z

    move-result v0

    if-nez v0, :cond_0

    .line 250
    return-void

    .line 252
    :cond_0
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 254
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->consumed:I

    invoke-direct {p0, v0}, Lorg/jsoup/parser/CharacterReader;->lineNumIndex(I)I

    move-result v0

    .line 255
    .local v0, "index":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    .line 256
    :cond_1
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 257
    .local v1, "linePos":I
    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->lineNumberOffset:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/jsoup/parser/CharacterReader;->lineNumberOffset:I

    .line 258
    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 259
    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    .end local v0    # "index":I
    .end local v1    # "linePos":I
    :cond_2
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    if-ge v0, v1, :cond_4

    .line 263
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    aget-char v1, v1, v0

    const/16 v2, 0xa

    if-ne v1, v2, :cond_3

    .line 264
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->consumed:I

    add-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 266
    .end local v0    # "i":I
    :cond_4
    return-void
.end method


# virtual methods
.method public advance()V
    .locals 1

    .line 315
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 316
    return-void
.end method

.method public close()V
    .locals 4

    .line 65
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->reader:Ljava/io/Reader;

    if-nez v0, :cond_0

    .line 66
    return-void

    .line 68
    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->reader:Ljava/io/Reader;

    invoke-virtual {v2}, Ljava/io/Reader;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    iput-object v1, p0, Lorg/jsoup/parser/CharacterReader;->reader:Ljava/io/Reader;

    .line 72
    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    invoke-static {v2, v0}, Ljava/util/Arrays;->fill([CC)V

    .line 73
    sget-object v0, Lorg/jsoup/parser/CharacterReader;->BufferPool:Lorg/jsoup/internal/SoftPool;

    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    invoke-virtual {v0, v2}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 74
    iput-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    .line 75
    sget-object v0, Lorg/jsoup/parser/CharacterReader;->StringPool:Lorg/jsoup/internal/SoftPool;

    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    goto :goto_0

    .line 71
    :catchall_0
    move-exception v2

    iput-object v1, p0, Lorg/jsoup/parser/CharacterReader;->reader:Ljava/io/Reader;

    .line 72
    iget-object v3, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    invoke-static {v3, v0}, Ljava/util/Arrays;->fill([CC)V

    .line 73
    sget-object v0, Lorg/jsoup/parser/CharacterReader;->BufferPool:Lorg/jsoup/internal/SoftPool;

    iget-object v3, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    invoke-virtual {v0, v3}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 74
    iput-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    .line 75
    sget-object v0, Lorg/jsoup/parser/CharacterReader;->StringPool:Lorg/jsoup/internal/SoftPool;

    iget-object v3, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    invoke-virtual {v0, v3}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 76
    iput-object v1, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    .line 77
    throw v2

    .line 69
    :catch_0
    move-exception v2

    .line 71
    iput-object v1, p0, Lorg/jsoup/parser/CharacterReader;->reader:Ljava/io/Reader;

    .line 72
    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    invoke-static {v2, v0}, Ljava/util/Arrays;->fill([CC)V

    .line 73
    sget-object v0, Lorg/jsoup/parser/CharacterReader;->BufferPool:Lorg/jsoup/internal/SoftPool;

    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    invoke-virtual {v0, v2}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 74
    iput-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    .line 75
    sget-object v0, Lorg/jsoup/parser/CharacterReader;->StringPool:Lorg/jsoup/internal/SoftPool;

    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/jsoup/internal/SoftPool;->release(Ljava/lang/Object;)V

    .line 76
    :goto_0
    iput-object v1, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    .line 77
    nop

    .line 78
    return-void
.end method

.method public columnNumber()I
    .locals 1

    .line 214
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->pos()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->columnNumber(I)I

    move-result v0

    return v0
.end method

.method columnNumber(I)I
    .locals 2
    .param p1, "pos"    # I

    .line 218
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->isTrackNewlines()Z

    move-result v0

    if-nez v0, :cond_0

    .line 219
    add-int/lit8 v0, p1, 0x1

    return v0

    .line 221
    :cond_0
    invoke-direct {p0, p1}, Lorg/jsoup/parser/CharacterReader;->lineNumIndex(I)I

    move-result v0

    .line 222
    .local v0, "i":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 223
    add-int/lit8 v1, p1, 0x1

    return v1

    .line 224
    :cond_1
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int v1, p1, v1

    add-int/lit8 v1, v1, 0x1

    return v1
.end method

.method public consume()C
    .locals 2

    .line 295
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 296
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->isEmptyNoBufferUp()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0xffff

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    aget-char v0, v0, v1

    .line 297
    .local v0, "val":C
    :goto_0
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 298
    return v0
.end method

.method consumeAttributeQuoted(Z)Ljava/lang/String;
    .locals 1
    .param p1, "single"    # Z

    .line 453
    new-instance v0, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda8;-><init>(Z)V

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method consumeData()Ljava/lang/String;
    .locals 1

    .line 448
    new-instance v0, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method consumeDigitSequence()Ljava/lang/String;
    .locals 1

    .line 510
    new-instance v0, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda9;-><init>()V

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method consumeHexSequence()Ljava/lang/String;
    .locals 1

    .line 506
    new-instance v0, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method consumeLetterSequence()Ljava/lang/String;
    .locals 1

    .line 487
    new-instance v0, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method consumeLetterThenDigitSequence()Ljava/lang/String;
    .locals 4

    .line 491
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 492
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 493
    .local v0, "start":I
    :goto_0
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    if-ge v1, v2, :cond_0

    .line 494
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    aget-char v1, v1, v2

    invoke-static {v1}, Lorg/jsoup/internal/StringUtil;->isAsciiLetter(C)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    goto :goto_0

    .line 497
    :cond_0
    :goto_1
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->isEmptyNoBufferUp()Z

    move-result v1

    if-nez v1, :cond_1

    .line 498
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    aget-char v1, v1, v2

    invoke-static {v1}, Lorg/jsoup/internal/StringUtil;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    goto :goto_1

    .line 502
    :cond_1
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    iget v3, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v3, v0

    invoke-static {v1, v2, v0, v3}, Lorg/jsoup/parser/CharacterReader;->cacheString([C[Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;
    .locals 1
    .param p1, "func"    # Lorg/jsoup/parser/CharacterReader$CharPredicate;

    .line 405
    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;I)Ljava/lang/String;
    .locals 7
    .param p1, "func"    # Lorg/jsoup/parser/CharacterReader$CharPredicate;
    .param p2, "maxLength"    # I

    .line 415
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 416
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 417
    .local v0, "pos":I
    move v1, v0

    .line 418
    .local v1, "start":I
    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    .line 419
    .local v2, "remaining":I
    iget-object v3, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    .line 421
    .local v3, "val":[C
    :goto_0
    if-ge v0, v2, :cond_1

    const/4 v4, -0x1

    if-eq p2, v4, :cond_0

    sub-int v4, v0, v1

    if-ge v4, p2, :cond_1

    :cond_0
    aget-char v4, v3, v0

    invoke-interface {p1, v4}, Lorg/jsoup/parser/CharacterReader$CharPredicate;->test(C)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 422
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 425
    :cond_1
    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 426
    if-le v0, v1, :cond_2

    iget-object v4, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget-object v5, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    sub-int v6, v0, v1

    invoke-static {v4, v5, v1, v6}, Lorg/jsoup/parser/CharacterReader;->cacheString([C[Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    const-string v4, ""

    :goto_1
    return-object v4
.end method

.method consumeRawData()Ljava/lang/String;
    .locals 1

    .line 458
    new-instance v0, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method consumeTagName()Ljava/lang/String;
    .locals 1

    .line 464
    new-instance v0, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public consumeTo(C)Ljava/lang/String;
    .locals 4
    .param p1, "c"    # C

    .line 364
    invoke-virtual {p0, p1}, Lorg/jsoup/parser/CharacterReader;->nextIndexOf(C)I

    move-result v0

    .line 365
    .local v0, "offset":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 366
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    iget v3, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    invoke-static {v1, v2, v3, v0}, Lorg/jsoup/parser/CharacterReader;->cacheString([C[Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v1

    .line 367
    .local v1, "consumed":Ljava/lang/String;
    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 368
    return-object v1

    .line 370
    .end local v1    # "consumed":Ljava/lang/String;
    :cond_0
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->consumeToEnd()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public consumeTo(Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "seq"    # Ljava/lang/String;

    .line 382
    invoke-virtual {p0, p1}, Lorg/jsoup/parser/CharacterReader;->nextIndexOf(Ljava/lang/CharSequence;)I

    move-result v0

    .line 383
    .local v0, "offset":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 384
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    iget v3, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    invoke-static {v1, v2, v3, v0}, Lorg/jsoup/parser/CharacterReader;->cacheString([C[Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v1

    .line 385
    .local v1, "consumed":Ljava/lang/String;
    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/2addr v2, v0

    iput v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 386
    return-object v1

    .line 387
    .end local v1    # "consumed":Ljava/lang/String;
    :cond_0
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v1, v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 389
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->consumeToEnd()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 393
    :cond_1
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    .line 394
    .local v1, "endPos":I
    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget-object v3, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    iget v4, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    iget v5, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int v5, v1, v5

    invoke-static {v2, v3, v4, v5}, Lorg/jsoup/parser/CharacterReader;->cacheString([C[Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    .line 395
    .local v2, "consumed":Ljava/lang/String;
    iput v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 396
    return-object v2
.end method

.method public varargs consumeToAny([C)Ljava/lang/String;
    .locals 1
    .param p1, "chars"    # [C

    .line 435
    new-instance v0, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda3;-><init>([C)V

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method varargs consumeToAnySorted([C)Ljava/lang/String;
    .locals 1
    .param p1, "chars"    # [C

    .line 443
    new-instance v0, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1}, Lorg/jsoup/parser/CharacterReader$$ExternalSyntheticLambda5;-><init>([C)V

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->consumeMatching(Lorg/jsoup/parser/CharacterReader$CharPredicate;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method consumeToEnd()Ljava/lang/String;
    .locals 5

    .line 480
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 481
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->stringCache:[Ljava/lang/String;

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    iget v3, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iget v4, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v3, v4

    invoke-static {v0, v1, v2, v3}, Lorg/jsoup/parser/CharacterReader;->cacheString([C[Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    .line 482
    .local v0, "data":Ljava/lang/String;
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iput v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 483
    return-object v0
.end method

.method containsIgnoreCase(Ljava/lang/String;)Z
    .locals 7
    .param p1, "seq"    # Ljava/lang/String;

    .line 611
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->lastIcSeq:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eqz v0, :cond_1

    .line 612
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->lastIcIndex:I

    if-ne v0, v3, :cond_0

    return v1

    .line 613
    :cond_0
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->lastIcIndex:I

    iget v4, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    if-lt v0, v4, :cond_1

    return v2

    .line 615
    :cond_1
    iput-object p1, p0, Lorg/jsoup/parser/CharacterReader;->lastIcSeq:Ljava/lang/String;

    .line 617
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 618
    .local v0, "loScan":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->nextIndexOf(Ljava/lang/CharSequence;)I

    move-result v4

    .line 619
    .local v4, "lo":I
    if-le v4, v3, :cond_2

    .line 620
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/2addr v1, v4

    iput v1, p0, Lorg/jsoup/parser/CharacterReader;->lastIcIndex:I

    return v2

    .line 623
    :cond_2
    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 624
    .local v5, "hiScan":Ljava/lang/String;
    invoke-virtual {p0, v5}, Lorg/jsoup/parser/CharacterReader;->nextIndexOf(Ljava/lang/CharSequence;)I

    move-result v6

    .line 625
    .local v6, "hi":I
    if-le v6, v3, :cond_3

    move v1, v2

    .line 626
    .local v1, "found":Z
    :cond_3
    if-eqz v1, :cond_4

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int v3, v2, v6

    :cond_4
    iput v3, p0, Lorg/jsoup/parser/CharacterReader;->lastIcIndex:I

    .line 627
    return v1
.end method

.method public current()C
    .locals 2

    .line 286
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 287
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->isEmptyNoBufferUp()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0xffff

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    aget-char v0, v0, v1

    :goto_0
    return v0
.end method

.method public isEmpty()Z
    .locals 2

    .line 273
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 274
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isTrackNewlines()Z
    .locals 1

    .line 182
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public lineNumber()I
    .locals 1

    .line 192
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->pos()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/jsoup/parser/CharacterReader;->lineNumber(I)I

    move-result v0

    return v0
.end method

.method lineNumber(I)I
    .locals 3
    .param p1, "pos"    # I

    .line 198
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->isTrackNewlines()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 199
    return v1

    .line 201
    :cond_0
    invoke-direct {p0, p1}, Lorg/jsoup/parser/CharacterReader;->lineNumIndex(I)I

    move-result v0

    .line 202
    .local v0, "i":I
    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    .line 203
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->lineNumberOffset:I

    return v1

    .line 204
    :cond_1
    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->lineNumberOffset:I

    add-int/2addr v2, v0

    add-int/2addr v2, v1

    return v2
.end method

.method mark()V
    .locals 2

    .line 127
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v0, v1

    const/16 v1, 0x400

    if-ge v0, v1, :cond_0

    .line 128
    const/4 v0, 0x0

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->fillPoint:I

    .line 130
    :cond_0
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 131
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufMark:I

    .line 132
    return-void
.end method

.method matchConsume(Ljava/lang/String;)Z
    .locals 2
    .param p1, "seq"    # Ljava/lang/String;

    .line 585
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 586
    invoke-virtual {p0, p1}, Lorg/jsoup/parser/CharacterReader;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 587
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 588
    const/4 v0, 0x1

    return v0

    .line 590
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method matchConsumeIgnoreCase(Ljava/lang/String;)Z
    .locals 2
    .param p1, "seq"    # Ljava/lang/String;

    .line 595
    invoke-virtual {p0, p1}, Lorg/jsoup/parser/CharacterReader;->matchesIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 596
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 597
    const/4 v0, 0x1

    return v0

    .line 599
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method matches(C)Z
    .locals 2
    .param p1, "c"    # C

    .line 514
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    aget-char v0, v0, v1

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method matches(Ljava/lang/String;)Z
    .locals 6
    .param p1, "seq"    # Ljava/lang/String;

    .line 518
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 519
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 520
    .local v0, "scanLength":I
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    .line 521
    return v2

    .line 523
    :cond_0
    const/4 v1, 0x0

    .local v1, "offset":I
    :goto_0
    if-ge v1, v0, :cond_2

    .line 524
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iget-object v4, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v5, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/2addr v5, v1

    aget-char v4, v4, v5

    if-eq v3, v4, :cond_1

    .line 525
    return v2

    .line 523
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 526
    .end local v1    # "offset":I
    :cond_2
    const/4 v1, 0x1

    return v1
.end method

.method varargs matchesAny([C)Z
    .locals 5
    .param p1, "seq"    # [C

    .line 553
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 554
    return v1

    .line 556
    :cond_0
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 557
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    aget-char v0, v0, v2

    .line 558
    .local v0, "c":C
    array-length v2, p1

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-char v4, p1, v3

    .line 559
    .local v4, "seek":C
    if-ne v4, v0, :cond_1

    .line 560
    const/4 v1, 0x1

    return v1

    .line 558
    .end local v4    # "seek":C
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 562
    :cond_2
    return v1
.end method

.method matchesAnySorted([C)Z
    .locals 2
    .param p1, "seq"    # [C

    .line 566
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 567
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    aget-char v0, v0, v1

    invoke-static {p1, v0}, Ljava/util/Arrays;->binarySearch([CC)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method matchesAsciiAlpha()Z
    .locals 2

    .line 575
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 576
    :cond_0
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    aget-char v0, v0, v1

    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->isAsciiLetter(C)Z

    move-result v0

    return v0
.end method

.method matchesDigit()Z
    .locals 2

    .line 580
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 581
    :cond_0
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    aget-char v0, v0, v1

    invoke-static {v0}, Lorg/jsoup/internal/StringUtil;->isDigit(C)Z

    move-result v0

    return v0
.end method

.method matchesIgnoreCase(Ljava/lang/String;)Z
    .locals 6
    .param p1, "seq"    # Ljava/lang/String;

    .line 530
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 531
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 532
    .local v0, "scanLength":I
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    .line 533
    return v2

    .line 535
    :cond_0
    const/4 v1, 0x0

    .local v1, "offset":I
    :goto_0
    if-ge v1, v0, :cond_3

    .line 536
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 537
    .local v3, "scan":C
    iget-object v4, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v5, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/2addr v5, v1

    aget-char v4, v4, v5

    .line 538
    .local v4, "target":C
    if-ne v3, v4, :cond_1

    goto :goto_1

    .line 540
    :cond_1
    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v3

    .line 541
    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    .line 542
    if-eq v3, v4, :cond_2

    return v2

    .line 535
    .end local v3    # "scan":C
    .end local v4    # "target":C
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 544
    .end local v1    # "offset":I
    :cond_3
    const/4 v1, 0x1

    return v1
.end method

.method nextIndexOf(C)I
    .locals 2
    .param p1, "c"    # C

    .line 325
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 326
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    if-ge v0, v1, :cond_1

    .line 327
    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    aget-char v1, v1, v0

    if-ne p1, v1, :cond_0

    .line 328
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int v1, v0, v1

    return v1

    .line 326
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 330
    .end local v0    # "i":I
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method nextIndexOf(Ljava/lang/CharSequence;)I
    .locals 7
    .param p1, "seq"    # Ljava/lang/CharSequence;

    .line 340
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->bufferUp()V

    .line 342
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    .line 343
    .local v0, "startChar":C
    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .local v1, "offset":I
    :goto_0
    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    if-ge v1, v2, :cond_3

    .line 345
    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    aget-char v2, v2, v1

    if-eq v0, v2, :cond_0

    .line 346
    :goto_1
    add-int/lit8 v1, v1, 0x1

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    aget-char v2, v2, v1

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 347
    :cond_0
    add-int/lit8 v2, v1, 0x1

    .line 348
    .local v2, "i":I
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    add-int/2addr v3, v2

    add-int/lit8 v3, v3, -0x1

    .line 349
    .local v3, "last":I
    iget v4, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    if-ge v1, v4, :cond_2

    iget v4, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    if-gt v3, v4, :cond_2

    .line 350
    const/4 v4, 0x1

    .local v4, "j":I
    :goto_2
    if-ge v2, v3, :cond_1

    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    iget-object v6, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    aget-char v6, v6, v2

    if-ne v5, v6, :cond_1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 351
    .end local v4    # "j":I
    :cond_1
    if-ne v2, v3, :cond_2

    .line 352
    iget v4, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int v4, v1, v4

    return v4

    .line 343
    .end local v2    # "i":I
    .end local v3    # "last":I
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 355
    .end local v1    # "offset":I
    :cond_3
    const/4 v1, -0x1

    return v1
.end method

.method public pos()I
    .locals 2

    .line 151
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->consumed:I

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    add-int/2addr v0, v1

    return v0
.end method

.method posLineCol()Ljava/lang/String;
    .locals 2

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->lineNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->columnNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method rangeEquals(IILjava/lang/String;)Z
    .locals 1
    .param p1, "start"    # I
    .param p2, "count"    # I
    .param p3, "cached"    # Ljava/lang/String;

    .line 688
    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    invoke-static {v0, p1, p2, p3}, Lorg/jsoup/parser/CharacterReader;->rangeEquals([CIILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method readFully()Z
    .locals 1

    .line 156
    iget-boolean v0, p0, Lorg/jsoup/parser/CharacterReader;->readFully:Z

    return v0
.end method

.method rewindToMark()V
    .locals 3

    .line 139
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufMark:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 142
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufMark:I

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 143
    invoke-virtual {p0}, Lorg/jsoup/parser/CharacterReader;->unmark()V

    .line 144
    return-void

    .line 140
    :cond_0
    new-instance v0, Ljava/io/UncheckedIOException;

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Mark invalid"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 632
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iget v1, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v0, v1

    if-gez v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 633
    :cond_0
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/jsoup/parser/CharacterReader;->charBuf:[C

    iget v2, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    iget v3, p0, Lorg/jsoup/parser/CharacterReader;->bufLength:I

    iget v4, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v3, v4

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method public trackNewlines(Z)V
    .locals 2
    .param p1, "track"    # Z

    .line 168
    if-eqz p1, :cond_0

    iget-object v0, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 169
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x19

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    .line 170
    invoke-direct {p0}, Lorg/jsoup/parser/CharacterReader;->scanBufferForNewlines()V

    goto :goto_0

    .line 172
    :cond_0
    if-nez p1, :cond_1

    .line 173
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/jsoup/parser/CharacterReader;->newlinePositions:Ljava/util/ArrayList;

    .line 174
    :cond_1
    :goto_0
    return-void
.end method

.method unconsume()V
    .locals 3

    .line 305
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    .line 308
    iget v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufPos:I

    .line 309
    return-void

    .line 306
    :cond_0
    new-instance v0, Ljava/io/UncheckedIOException;

    new-instance v1, Ljava/io/IOException;

    const-string v2, "WTF: No buffer left to unconsume."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method unmark()V
    .locals 1

    .line 135
    const/4 v0, -0x1

    iput v0, p0, Lorg/jsoup/parser/CharacterReader;->bufMark:I

    .line 136
    return-void
.end method
