.class public Lorg/mozilla/javascript/dtoa/DoubleFormatter;
.super Ljava/lang/Object;
.source "DoubleFormatter.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final BQ_MASK:I = 0x7ff

.field private static final C_MIN:J = 0x10000000000000L

.field static final C_TINY:J = 0x3L

.field static final E_MAX:I = 0x135

.field static final E_MIN:I = -0x143

.field static final H:I = 0x11

.field private static final MASK_63:J = 0x7fffffffffffffffL

.field static final P:I = 0x35

.field static final Q_MAX:I = 0x3cb

.field static final Q_MIN:I = -0x432

.field private static final T_MASK:J = 0xfffffffffffffL

.field private static final W:I = 0xb


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 25
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static rop(JJJ)J
    .locals 19
    .param p0, "g1"    # J
    .param p2, "g0"    # J
    .param p4, "cp"    # J

    .line 246
    move-wide/from16 v0, p0

    move-wide/from16 v2, p4

    invoke-static/range {p2 .. p5}, Lorg/mozilla/javascript/dtoa/Decimal$$ExternalSyntheticBackport0;->m(JJ)J

    move-result-wide v4

    .line 247
    .local v4, "x1":J
    mul-long v6, v0, v2

    .line 248
    .local v6, "y0":J
    invoke-static {v0, v1, v2, v3}, Lorg/mozilla/javascript/dtoa/Decimal$$ExternalSyntheticBackport0;->m(JJ)J

    move-result-wide v8

    .line 249
    .local v8, "y1":J
    const/4 v10, 0x1

    ushr-long v10, v6, v10

    add-long/2addr v10, v4

    .line 250
    .local v10, "z":J
    const/16 v12, 0x3f

    ushr-long v13, v10, v12

    add-long/2addr v13, v8

    .line 251
    .local v13, "vbp":J
    const-wide v15, 0x7fffffffffffffffL

    and-long v17, v10, v15

    add-long v17, v17, v15

    ushr-long v15, v17, v12

    or-long/2addr v15, v13

    return-wide v15
.end method

.method public static toDecimal(D)Lorg/mozilla/javascript/dtoa/Decimal;
    .locals 6
    .param p0, "v"    # D

    .line 106
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    .line 108
    .local v0, "bits":J
    const-wide v2, 0xfffffffffffffL

    and-long/2addr v2, v0

    .line 109
    .local v2, "t":J
    const/16 v4, 0x34

    ushr-long v4, v0, v4

    long-to-int v4, v4

    and-int/lit16 v4, v4, 0x7ff

    .line 110
    .local v4, "bq":I
    invoke-static {v0, v1, v2, v3, v4}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->toDecimalImpl(JJI)Lorg/mozilla/javascript/dtoa/Decimal;

    move-result-object v5

    return-object v5

    .line 106
    .end local v0    # "bits":J
    .end local v2    # "t":J
    .end local v4    # "bq":I
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private static toDecimalFull(IJIZ)Lorg/mozilla/javascript/dtoa/Decimal;
    .locals 37
    .param p0, "q"    # I
    .param p1, "c"    # J
    .param p3, "dk"    # I
    .param p4, "negative"    # Z

    .line 169
    move/from16 v0, p0

    move-wide/from16 v1, p1

    move/from16 v3, p4

    long-to-int v4, v1

    const/4 v5, 0x1

    and-int/2addr v4, v5

    .line 170
    .local v4, "out":I
    const/4 v6, 0x2

    shl-long v7, v1, v6

    .line 171
    .local v7, "cb":J
    const-wide/16 v9, 0x2

    add-long v11, v7, v9

    .line 179
    .local v11, "cbr":J
    const-wide/high16 v13, 0x10000000000000L

    cmp-long v13, v1, v13

    const-wide/16 v14, 0x1

    if-nez v13, :cond_1

    const/16 v13, -0x432

    if-ne v0, v13, :cond_0

    goto :goto_0

    .line 185
    :cond_0
    sub-long v9, v7, v14

    .line 186
    .local v9, "cbl":J
    invoke-static {v0}, Lorg/mozilla/javascript/dtoa/MathUtils;->flog10threeQuartersPow2(I)I

    move-result v13

    .local v13, "k":I
    goto :goto_1

    .line 181
    .end local v9    # "cbl":J
    .end local v13    # "k":I
    :cond_1
    :goto_0
    sub-long v9, v7, v9

    .line 182
    .restart local v9    # "cbl":J
    invoke-static {v0}, Lorg/mozilla/javascript/dtoa/MathUtils;->flog10pow2(I)I

    move-result v13

    .line 188
    .restart local v13    # "k":I
    :goto_1
    move/from16 v16, v5

    neg-int v5, v13

    invoke-static {v5}, Lorg/mozilla/javascript/dtoa/MathUtils;->flog2pow10(I)I

    move-result v5

    add-int/2addr v5, v0

    add-int/2addr v5, v6

    .line 191
    .local v5, "h":I
    invoke-static {v13}, Lorg/mozilla/javascript/dtoa/MathUtils;->g1(I)J

    move-result-wide v17

    .line 192
    .local v17, "g1":J
    invoke-static {v13}, Lorg/mozilla/javascript/dtoa/MathUtils;->g0(I)J

    move-result-wide v19

    .line 194
    .local v19, "g0":J
    shl-long v21, v7, v5

    invoke-static/range {v17 .. v22}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->rop(JJJ)J

    move-result-wide v23

    .line 195
    .local v23, "vb":J
    shl-long v21, v9, v5

    invoke-static/range {v17 .. v22}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->rop(JJJ)J

    move-result-wide v25

    .line 196
    .local v25, "vbl":J
    shl-long v21, v11, v5

    invoke-static/range {v17 .. v22}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->rop(JJJ)J

    move-result-wide v21

    .line 198
    .local v21, "vbr":J
    move/from16 v27, v6

    move-wide/from16 v28, v7

    .end local v7    # "cb":J
    .local v28, "cb":J
    shr-long v6, v23, v27

    .line 199
    .local v6, "s":J
    const-wide/16 v30, 0x64

    cmp-long v8, v6, v30

    const/16 v30, 0x0

    if-ltz v8, :cond_6

    .line 211
    move-wide/from16 v31, v14

    const-wide v14, 0x19999999999999a0L

    invoke-static {v6, v7, v14, v15}, Lorg/mozilla/javascript/dtoa/Decimal$$ExternalSyntheticBackport0;->m(JJ)J

    move-result-wide v14

    const-wide/16 v33, 0xa

    mul-long v14, v14, v33

    .line 212
    .local v14, "sp10":J
    add-long v33, v14, v33

    .line 213
    .local v33, "tp10":J
    int-to-long v0, v4

    add-long v0, v25, v0

    shl-long v35, v14, v27

    cmp-long v0, v0, v35

    if-gtz v0, :cond_2

    move/from16 v0, v16

    goto :goto_2

    :cond_2
    move/from16 v0, v30

    .line 214
    .local v0, "upin":Z
    :goto_2
    shl-long v1, v33, v27

    move-wide/from16 v35, v1

    int-to-long v1, v4

    add-long v1, v35, v1

    cmp-long v1, v1, v21

    if-gtz v1, :cond_3

    move/from16 v1, v16

    goto :goto_3

    :cond_3
    move/from16 v1, v30

    .line 215
    .local v1, "wpin":Z
    :goto_3
    if-eq v0, v1, :cond_5

    .line 216
    new-instance v2, Lorg/mozilla/javascript/dtoa/Decimal;

    move v8, v0

    move/from16 v35, v1

    if-eqz v0, :cond_4

    move-wide v0, v14

    goto :goto_4

    :cond_4
    move-wide/from16 v0, v33

    .end local v0    # "upin":Z
    .end local v1    # "wpin":Z
    .local v8, "upin":Z
    .local v35, "wpin":Z
    :goto_4
    invoke-direct {v2, v0, v1, v13, v3}, Lorg/mozilla/javascript/dtoa/Decimal;-><init>(JIZ)V

    return-object v2

    .line 215
    .end local v8    # "upin":Z
    .end local v35    # "wpin":Z
    .restart local v0    # "upin":Z
    .restart local v1    # "wpin":Z
    :cond_5
    move v8, v0

    move/from16 v35, v1

    .end local v0    # "upin":Z
    .end local v1    # "wpin":Z
    .restart local v8    # "upin":Z
    .restart local v35    # "wpin":Z
    goto :goto_5

    .line 199
    .end local v8    # "upin":Z
    .end local v14    # "sp10":J
    .end local v33    # "tp10":J
    .end local v35    # "wpin":Z
    :cond_6
    move-wide/from16 v31, v14

    .line 226
    :goto_5
    add-long v14, v6, v31

    .line 227
    .local v14, "t":J
    int-to-long v0, v4

    add-long v0, v25, v0

    shl-long v33, v6, v27

    cmp-long v0, v0, v33

    if-gtz v0, :cond_7

    move/from16 v0, v16

    goto :goto_6

    :cond_7
    move/from16 v0, v30

    .line 228
    .local v0, "uin":Z
    :goto_6
    shl-long v1, v14, v27

    move-wide/from16 v33, v1

    int-to-long v1, v4

    add-long v1, v33, v1

    cmp-long v1, v1, v21

    if-gtz v1, :cond_8

    move/from16 v30, v16

    :cond_8
    move/from16 v1, v30

    .line 229
    .local v1, "win":Z
    if-eq v0, v1, :cond_a

    .line 231
    new-instance v2, Lorg/mozilla/javascript/dtoa/Decimal;

    move v8, v0

    move/from16 v27, v1

    if-eqz v0, :cond_9

    move-wide v0, v6

    goto :goto_7

    :cond_9
    move-wide v0, v14

    .end local v0    # "uin":Z
    .end local v1    # "win":Z
    .local v8, "uin":Z
    .local v27, "win":Z
    :goto_7
    move/from16 v30, v4

    .end local v4    # "out":I
    .local v30, "out":I
    add-int v4, v13, p3

    invoke-direct {v2, v0, v1, v4, v3}, Lorg/mozilla/javascript/dtoa/Decimal;-><init>(JIZ)V

    return-object v2

    .line 237
    .end local v8    # "uin":Z
    .end local v27    # "win":Z
    .end local v30    # "out":I
    .restart local v0    # "uin":Z
    .restart local v1    # "win":Z
    .restart local v4    # "out":I
    :cond_a
    move v8, v0

    move/from16 v27, v1

    move/from16 v30, v4

    .end local v0    # "uin":Z
    .end local v1    # "win":Z
    .end local v4    # "out":I
    .restart local v8    # "uin":Z
    .restart local v27    # "win":Z
    .restart local v30    # "out":I
    add-long v0, v6, v14

    shl-long v0, v0, v16

    sub-long v0, v23, v0

    .line 238
    .local v0, "cmp":J
    new-instance v2, Lorg/mozilla/javascript/dtoa/Decimal;

    const-wide/16 v33, 0x0

    cmp-long v4, v0, v33

    if-ltz v4, :cond_c

    cmp-long v4, v0, v33

    if-nez v4, :cond_b

    and-long v31, v6, v31

    cmp-long v4, v31, v33

    if-nez v4, :cond_b

    goto :goto_8

    :cond_b
    move-wide/from16 v31, v0

    move-wide v0, v14

    goto :goto_9

    :cond_c
    :goto_8
    move-wide/from16 v31, v0

    move-wide v0, v6

    .end local v0    # "cmp":J
    .local v31, "cmp":J
    :goto_9
    add-int v4, v13, p3

    invoke-direct {v2, v0, v1, v4, v3}, Lorg/mozilla/javascript/dtoa/Decimal;-><init>(JIZ)V

    return-object v2
.end method

.method private static toDecimalImpl(JJI)Lorg/mozilla/javascript/dtoa/Decimal;
    .locals 10
    .param p0, "bits"    # J
    .param p2, "t"    # J
    .param p4, "bq"    # I

    .line 124
    const/16 v0, 0x7ff

    if-ge p4, v0, :cond_5

    .line 125
    const/4 v0, 0x0

    .line 126
    .local v0, "negative":Z
    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-gez v3, :cond_0

    .line 127
    const/4 v0, 0x1

    .line 129
    :cond_0
    const/4 v3, 0x0

    if-eqz p4, :cond_2

    .line 131
    rsub-int v1, p4, 0x433

    .line 132
    .local v1, "mq":I
    const-wide/high16 v4, 0x10000000000000L

    or-long/2addr v4, p2

    .line 134
    .local v4, "c":J
    if-lez v1, :cond_1

    const/16 v2, 0x35

    if-ge v1, v2, :cond_1

    .line 135
    shr-long v6, v4, v1

    .line 136
    .local v6, "f":J
    shl-long v8, v6, v1

    cmp-long v2, v8, v4

    if-nez v2, :cond_1

    .line 137
    new-instance v2, Lorg/mozilla/javascript/dtoa/Decimal;

    invoke-direct {v2, v6, v7, v3, v0}, Lorg/mozilla/javascript/dtoa/Decimal;-><init>(JIZ)V

    return-object v2

    .line 140
    .end local v6    # "f":J
    :cond_1
    neg-int v2, v1

    invoke-static {v2, v4, v5, v3, v0}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->toDecimalFull(IJIZ)Lorg/mozilla/javascript/dtoa/Decimal;

    move-result-object v2

    return-object v2

    .line 142
    .end local v1    # "mq":I
    .end local v4    # "c":J
    :cond_2
    cmp-long v4, p2, v1

    if-eqz v4, :cond_4

    .line 144
    const-wide/16 v1, 0x3

    cmp-long v1, p2, v1

    const/16 v2, -0x432

    if-gez v1, :cond_3

    .line 145
    const-wide/16 v3, 0xa

    mul-long/2addr v3, p2

    const/4 v1, -0x1

    invoke-static {v2, v3, v4, v1, v0}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->toDecimalFull(IJIZ)Lorg/mozilla/javascript/dtoa/Decimal;

    move-result-object v1

    goto :goto_0

    .line 146
    :cond_3
    invoke-static {v2, p2, p3, v3, v0}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->toDecimalFull(IJIZ)Lorg/mozilla/javascript/dtoa/Decimal;

    move-result-object v1

    .line 144
    :goto_0
    return-object v1

    .line 148
    :cond_4
    new-instance v4, Lorg/mozilla/javascript/dtoa/Decimal;

    const/4 v5, 0x1

    invoke-direct {v4, v1, v2, v5, v3}, Lorg/mozilla/javascript/dtoa/Decimal;-><init>(JIZ)V

    return-object v4

    .line 124
    .end local v0    # "negative":Z
    :cond_5
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public static toString(D)Ljava/lang/String;
    .locals 8
    .param p0, "v"    # D

    .line 85
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    .line 86
    .local v0, "bits":J
    const-wide v2, 0xfffffffffffffL

    and-long/2addr v2, v0

    .line 87
    .local v2, "t":J
    const/16 v4, 0x34

    ushr-long v4, v0, v4

    long-to-int v4, v4

    const/16 v5, 0x7ff

    and-int/2addr v4, v5

    .line 88
    .local v4, "bq":I
    const-wide/16 v6, 0x0

    if-ge v4, v5, :cond_1

    .line 89
    if-nez v4, :cond_0

    cmp-long v5, v2, v6

    if-nez v5, :cond_0

    .line 90
    const-string v5, "0"

    return-object v5

    .line 92
    :cond_0
    invoke-static {v0, v1, v2, v3, v4}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->toDecimalImpl(JJI)Lorg/mozilla/javascript/dtoa/Decimal;

    move-result-object v5

    invoke-virtual {v5}, Lorg/mozilla/javascript/dtoa/Decimal;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 94
    :cond_1
    cmp-long v5, v2, v6

    if-eqz v5, :cond_2

    .line 95
    const-string v5, "NaN"

    return-object v5

    .line 97
    :cond_2
    cmp-long v5, v0, v6

    if-lez v5, :cond_3

    const-string v5, "Infinity"

    goto :goto_0

    :cond_3
    const-string v5, "-Infinity"

    :goto_0
    return-object v5
.end method
