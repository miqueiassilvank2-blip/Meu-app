.class public Lorg/mozilla/javascript/dtoa/Decimal;
.super Ljava/lang/Object;
.source "Decimal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/dtoa/Decimal$Mode;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final MASK_28:I = 0xfffffff

.field public static final MAX_CHARS:I = 0x20


# instance fields
.field private final buf:[C

.field private final digits:J

.field private final exponent:I

.field private length:I

.field private final negative:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 11
    return-void
.end method

.method constructor <init>(JIZ)V
    .locals 1
    .param p1, "d"    # J
    .param p3, "e"    # I
    .param p4, "n"    # Z

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const/16 v0, 0x20

    new-array v0, v0, [C

    iput-object v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->buf:[C

    .line 43
    iput-wide p1, p0, Lorg/mozilla/javascript/dtoa/Decimal;->digits:J

    .line 44
    iput p3, p0, Lorg/mozilla/javascript/dtoa/Decimal;->exponent:I

    .line 45
    iput-boolean p4, p0, Lorg/mozilla/javascript/dtoa/Decimal;->negative:Z

    .line 46
    return-void
.end method

.method private append(C)V
    .locals 3
    .param p1, "ch"    # C

    .line 295
    iget-object v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->buf:[C

    iget v1, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    aput-char p1, v0, v1

    .line 296
    return-void
.end method

.method private append8Digits(I)V
    .locals 4
    .param p1, "m"    # I

    .line 245
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/dtoa/Decimal;->y(I)I

    move-result v0

    .line 246
    .local v0, "y":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    .line 247
    mul-int/lit8 v2, v0, 0xa

    .line 248
    .local v2, "t":I
    ushr-int/lit8 v3, v2, 0x1c

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 249
    const v3, 0xfffffff

    and-int v0, v2, v3

    .line 246
    .end local v2    # "t":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 251
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method private appendDigit(I)V
    .locals 3
    .param p1, "d"    # I

    .line 299
    iget-object v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->buf:[C

    iget v1, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    add-int/lit8 v2, p1, 0x30

    int-to-char v2, v2

    aput-char v2, v0, v1

    .line 300
    return-void
.end method

.method private exponent(I)V
    .locals 3
    .param p1, "e"    # I

    .line 254
    const/16 v0, -0x3e7

    if-lt p1, v0, :cond_3

    const/16 v0, 0x3e7

    if-gt p1, v0, :cond_3

    .line 255
    const/16 v0, 0x65

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/dtoa/Decimal;->append(C)V

    .line 256
    if-gez p1, :cond_0

    .line 257
    const/16 v0, 0x2d

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/dtoa/Decimal;->append(C)V

    .line 258
    neg-int p1, p1

    goto :goto_0

    .line 260
    :cond_0
    const/16 v0, 0x2b

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/dtoa/Decimal;->append(C)V

    .line 262
    :goto_0
    const/16 v0, 0xa

    if-ge p1, v0, :cond_1

    .line 263
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 264
    return-void

    .line 267
    :cond_1
    const/16 v1, 0x64

    if-lt p1, v1, :cond_2

    .line 272
    mul-int/lit16 v1, p1, 0x51f

    ushr-int/lit8 v1, v1, 0x11

    .line 273
    .local v1, "d":I
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 274
    mul-int/lit8 v2, v1, 0x64

    sub-int/2addr p1, v2

    .line 280
    .end local v1    # "d":I
    :cond_2
    mul-int/lit8 v1, p1, 0x67

    ushr-int/lit8 v0, v1, 0xa

    .line 281
    .local v0, "d":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 282
    mul-int/lit8 v1, v0, 0xa

    sub-int v1, p1, v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 283
    return-void

    .line 254
    .end local v0    # "d":I
    :cond_3
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private lowDigits(I)V
    .locals 0
    .param p1, "l"    # I

    .line 234
    if-eqz p1, :cond_0

    .line 235
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/dtoa/Decimal;->append8Digits(I)V

    .line 237
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/dtoa/Decimal;->trimZeroes()V

    .line 238
    return-void
.end method

.method private makeString()Ljava/lang/String;
    .locals 4

    .line 303
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/javascript/dtoa/Decimal;->buf:[C

    const/4 v2, 0x0

    iget v3, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method private toExponential(IIII)Ljava/lang/String;
    .locals 1
    .param p1, "h"    # I
    .param p2, "m"    # I
    .param p3, "l"    # I
    .param p4, "e"    # I

    .line 213
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 214
    const/16 v0, 0x2e

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/dtoa/Decimal;->append(C)V

    .line 215
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/dtoa/Decimal;->append8Digits(I)V

    .line 216
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/dtoa/Decimal;->lowDigits(I)V

    .line 217
    add-int/lit8 v0, p4, -0x1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/dtoa/Decimal;->exponent(I)V

    .line 218
    invoke-direct {p0}, Lorg/mozilla/javascript/dtoa/Decimal;->makeString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private toFixed(IIII)Ljava/lang/String;
    .locals 6
    .param p1, "h"    # I
    .param p2, "m"    # I
    .param p3, "l"    # I
    .param p4, "e"    # I

    .line 131
    const/16 v0, 0x8

    if-gt p4, v0, :cond_2

    .line 137
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 138
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/dtoa/Decimal;->y(I)I

    move-result v1

    .line 140
    .local v1, "y":I
    const/4 v2, 0x1

    .line 141
    .local v2, "i":I
    :goto_0
    const v3, 0xfffffff

    if-ge v2, p4, :cond_0

    .line 142
    mul-int/lit8 v4, v1, 0xa

    .line 143
    .local v4, "t":I
    ushr-int/lit8 v5, v4, 0x1c

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 144
    and-int v1, v4, v3

    .line 141
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 146
    .end local v4    # "t":I
    :cond_0
    const/16 v4, 0x2e

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/dtoa/Decimal;->append(C)V

    .line 147
    :goto_1
    if-gt v2, v0, :cond_1

    .line 148
    mul-int/lit8 v4, v1, 0xa

    .line 149
    .restart local v4    # "t":I
    ushr-int/lit8 v5, v4, 0x1c

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 150
    and-int v1, v4, v3

    .line 147
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 152
    .end local v4    # "t":I
    :cond_1
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/dtoa/Decimal;->lowDigits(I)V

    .line 153
    invoke-direct {p0}, Lorg/mozilla/javascript/dtoa/Decimal;->makeString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 131
    .end local v1    # "y":I
    .end local v2    # "i":I
    :cond_2
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private toFixedBigger(IIII)Ljava/lang/String;
    .locals 6
    .param p1, "h"    # I
    .param p2, "m"    # I
    .param p3, "l"    # I
    .param p4, "e"    # I

    .line 157
    const/16 v0, 0x8

    if-le p4, v0, :cond_2

    const/16 v0, 0x10

    if-gt p4, v0, :cond_2

    .line 163
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 164
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/dtoa/Decimal;->append8Digits(I)V

    .line 165
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/dtoa/Decimal;->y(I)I

    move-result v1

    .line 167
    .local v1, "y":I
    const/16 v2, 0x9

    .line 168
    .local v2, "i":I
    :goto_0
    const v3, 0xfffffff

    if-ge v2, p4, :cond_0

    .line 169
    mul-int/lit8 v4, v1, 0xa

    .line 170
    .local v4, "t":I
    ushr-int/lit8 v5, v4, 0x1c

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 171
    and-int v1, v4, v3

    .line 168
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 173
    .end local v4    # "t":I
    :cond_0
    const/16 v4, 0x2e

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/dtoa/Decimal;->append(C)V

    .line 174
    :goto_1
    if-gt v2, v0, :cond_1

    .line 175
    mul-int/lit8 v4, v1, 0xa

    .line 176
    .restart local v4    # "t":I
    ushr-int/lit8 v5, v4, 0x1c

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 177
    and-int v1, v4, v3

    .line 174
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 179
    .end local v4    # "t":I
    :cond_1
    invoke-direct {p0}, Lorg/mozilla/javascript/dtoa/Decimal;->trimZeroes()V

    .line 180
    invoke-direct {p0}, Lorg/mozilla/javascript/dtoa/Decimal;->makeString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 157
    .end local v1    # "y":I
    .end local v2    # "i":I
    :cond_2
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private toFixedBiggest(IIII)Ljava/lang/String;
    .locals 2
    .param p1, "h"    # I
    .param p2, "m"    # I
    .param p3, "l"    # I
    .param p4, "e"    # I

    .line 184
    const/16 v0, 0x10

    if-le p4, v0, :cond_1

    .line 188
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 189
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/dtoa/Decimal;->append8Digits(I)V

    .line 190
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/dtoa/Decimal;->append8Digits(I)V

    .line 191
    const/16 v0, 0x11

    .local v0, "i":I
    :goto_0
    if-ge v0, p4, :cond_0

    .line 192
    const/16 v1, 0x30

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/dtoa/Decimal;->append(C)V

    .line 191
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 194
    .end local v0    # "i":I
    :cond_0
    invoke-direct {p0}, Lorg/mozilla/javascript/dtoa/Decimal;->makeString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 184
    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private toFixedSmall(IIII)Ljava/lang/String;
    .locals 2
    .param p1, "h"    # I
    .param p2, "m"    # I
    .param p3, "l"    # I
    .param p4, "e"    # I

    .line 198
    if-gtz p4, :cond_1

    .line 200
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 201
    const/16 v1, 0x2e

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/dtoa/Decimal;->append(C)V

    .line 202
    :goto_0
    if-gez p4, :cond_0

    .line 203
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 202
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 205
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/dtoa/Decimal;->appendDigit(I)V

    .line 206
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/dtoa/Decimal;->append8Digits(I)V

    .line 207
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/dtoa/Decimal;->lowDigits(I)V

    .line 208
    invoke-direct {p0}, Lorg/mozilla/javascript/dtoa/Decimal;->makeString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 198
    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private trimZeroes()V
    .locals 2

    .line 286
    nop

    :goto_0
    iget v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->buf:[C

    iget v1, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    add-int/lit8 v1, v1, -0x1

    aget-char v0, v0, v1

    const/16 v1, 0x30

    if-ne v0, v1, :cond_0

    .line 287
    iget v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    goto :goto_0

    .line 289
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->buf:[C

    iget v1, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    add-int/lit8 v1, v1, -0x1

    aget-char v0, v0, v1

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_1

    .line 290
    iget v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    .line 292
    :cond_1
    return-void
.end method

.method private y(I)I
    .locals 4
    .param p1, "a"    # I

    .line 230
    add-int/lit8 v0, p1, 0x1

    int-to-long v0, v0

    const/16 v2, 0x1c

    shl-long/2addr v0, v2

    const-wide v2, 0x2af31dc4611873cL    # 9.53972865917246E-296

    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/dtoa/Decimal$$ExternalSyntheticBackport0;->m(JJ)J

    move-result-wide v0

    const/16 v2, 0x14

    ushr-long/2addr v0, v2

    long-to-int v0, v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 54
    sget-object v0, Lorg/mozilla/javascript/dtoa/Decimal$Mode;->DEFAULT:Lorg/mozilla/javascript/dtoa/Decimal$Mode;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/dtoa/Decimal;->toString(Lorg/mozilla/javascript/dtoa/Decimal$Mode;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method toString(Lorg/mozilla/javascript/dtoa/Decimal$Mode;)Ljava/lang/String;
    .locals 12
    .param p1, "mode"    # Lorg/mozilla/javascript/dtoa/Decimal$Mode;

    .line 58
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->length:I

    .line 66
    iget-wide v0, p0, Lorg/mozilla/javascript/dtoa/Decimal;->digits:J

    invoke-static {v0, v1}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v0

    rsub-int/lit8 v0, v0, 0x40

    invoke-static {v0}, Lorg/mozilla/javascript/dtoa/MathUtils;->flog10pow2(I)I

    move-result v0

    .line 67
    .local v0, "len":I
    iget-wide v1, p0, Lorg/mozilla/javascript/dtoa/Decimal;->digits:J

    invoke-static {v0}, Lorg/mozilla/javascript/dtoa/MathUtils;->pow10(I)J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    .line 68
    add-int/lit8 v0, v0, 0x1

    .line 77
    :cond_0
    iget-wide v1, p0, Lorg/mozilla/javascript/dtoa/Decimal;->digits:J

    rsub-int/lit8 v3, v0, 0x11

    invoke-static {v3}, Lorg/mozilla/javascript/dtoa/MathUtils;->pow10(I)J

    move-result-wide v3

    mul-long/2addr v1, v3

    .line 78
    .local v1, "f":J
    iget v3, p0, Lorg/mozilla/javascript/dtoa/Decimal;->exponent:I

    add-int/2addr v3, v0

    .line 104
    .local v3, "e":I
    const-wide v4, 0x2af31dc4611873cL    # 9.53972865917246E-296

    invoke-static {v1, v2, v4, v5}, Lorg/mozilla/javascript/dtoa/Decimal$$ExternalSyntheticBackport0;->m(JJ)J

    move-result-wide v4

    const/16 v6, 0x14

    ushr-long/2addr v4, v6

    .line 105
    .local v4, "hm":J
    const-wide/32 v6, 0x5f5e100

    mul-long v8, v4, v6

    sub-long v8, v1, v8

    long-to-int v8, v8

    .line 106
    .local v8, "l":I
    const-wide/32 v9, 0x55e63b89

    mul-long/2addr v9, v4

    const/16 v11, 0x39

    ushr-long/2addr v9, v11

    long-to-int v9, v9

    .line 107
    .local v9, "h":I
    int-to-long v10, v9

    mul-long/2addr v10, v6

    sub-long v6, v4, v10

    long-to-int v6, v6

    .line 109
    .local v6, "m":I
    iget-boolean v7, p0, Lorg/mozilla/javascript/dtoa/Decimal;->negative:Z

    if-eqz v7, :cond_1

    .line 110
    const/16 v7, 0x2d

    invoke-direct {p0, v7}, Lorg/mozilla/javascript/dtoa/Decimal;->append(C)V

    .line 113
    :cond_1
    sget-object v7, Lorg/mozilla/javascript/dtoa/Decimal$Mode;->DEFAULT:Lorg/mozilla/javascript/dtoa/Decimal$Mode;

    if-ne p1, v7, :cond_5

    .line 114
    const/16 v7, 0x8

    if-lez v3, :cond_2

    if-gt v3, v7, :cond_2

    .line 115
    invoke-direct {p0, v9, v6, v8, v3}, Lorg/mozilla/javascript/dtoa/Decimal;->toFixed(IIII)Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 117
    :cond_2
    const/16 v10, 0x10

    if-ge v7, v3, :cond_3

    if-gt v3, v10, :cond_3

    .line 118
    invoke-direct {p0, v9, v6, v8, v3}, Lorg/mozilla/javascript/dtoa/Decimal;->toFixedBigger(IIII)Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 120
    :cond_3
    if-ge v10, v3, :cond_4

    const/16 v7, 0x15

    if-gt v3, v7, :cond_4

    .line 121
    invoke-direct {p0, v9, v6, v8, v3}, Lorg/mozilla/javascript/dtoa/Decimal;->toFixedBiggest(IIII)Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 123
    :cond_4
    const/4 v7, -0x6

    if-ge v7, v3, :cond_5

    if-gtz v3, :cond_5

    .line 124
    invoke-direct {p0, v9, v6, v8, v3}, Lorg/mozilla/javascript/dtoa/Decimal;->toFixedSmall(IIII)Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 127
    :cond_5
    invoke-direct {p0, v9, v6, v8, v3}, Lorg/mozilla/javascript/dtoa/Decimal;->toExponential(IIII)Ljava/lang/String;

    move-result-object v7

    return-object v7
.end method
