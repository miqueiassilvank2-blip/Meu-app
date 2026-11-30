.class Lorg/mozilla/javascript/DToA;
.super Ljava/lang/Object;
.source "DToA.java"


# static fields
.field private static final Bias:I = 0x3ff

.field private static final Bletch:I = 0x10

.field private static final Bndry_mask:I = 0xfffff

.field private static final Exp_11:I = 0x3ff00000

.field private static final Exp_mask:I = 0x7ff00000

.field private static final Exp_mask_shifted:I = 0x7ff

.field private static final Exp_msk1:I = 0x100000

.field private static final Exp_msk1L:J = 0x10000000000000L

.field private static final Exp_shift:I = 0x14

.field private static final Exp_shift1:I = 0x14

.field private static final Exp_shiftL:I = 0x34

.field private static final Frac_mask:I = 0xfffff

.field private static final Frac_mask1:I = 0xfffff

.field private static final Frac_maskL:J = 0xfffffffffffffL

.field private static final Int_max:I = 0xe

.field private static final Log2P:I = 0x1

.field private static final P:I = 0x35

.field private static final Quick_max:I = 0xe

.field private static final Sign_bit:I = -0x80000000

.field private static final Ten_pmax:I = 0x16

.field private static final bigtens:[D

.field private static final n_bigtens:I = 0x5

.field private static final tens:[D


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 62
    const/16 v0, 0x17

    new-array v0, v0, [D

    fill-array-data v0, :array_0

    sput-object v0, Lorg/mozilla/javascript/DToA;->tens:[D

    .line 68
    const/4 v0, 0x5

    new-array v0, v0, [D

    fill-array-data v0, :array_1

    sput-object v0, Lorg/mozilla/javascript/DToA;->bigtens:[D

    return-void

    :array_0
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x4024000000000000L    # 10.0
        0x4059000000000000L    # 100.0
        0x408f400000000000L    # 1000.0
        0x40c3880000000000L    # 10000.0
        0x40f86a0000000000L    # 100000.0
        0x412e848000000000L    # 1000000.0
        0x416312d000000000L    # 1.0E7
        0x4197d78400000000L    # 1.0E8
        0x41cdcd6500000000L    # 1.0E9
        0x4202a05f20000000L    # 1.0E10
        0x42374876e8000000L    # 1.0E11
        0x426d1a94a2000000L    # 1.0E12
        0x42a2309ce5400000L    # 1.0E13
        0x42d6bcc41e900000L    # 1.0E14
        0x430c6bf526340000L    # 1.0E15
        0x4341c37937e08000L    # 1.0E16
        0x4376345785d8a000L    # 1.0E17
        0x43abc16d674ec800L    # 1.0E18
        0x43e158e460913d00L    # 1.0E19
        0x4415af1d78b58c40L    # 1.0E20
        0x444b1ae4d6e2ef50L    # 1.0E21
        0x4480f0cf064dd592L    # 1.0E22
    .end array-data

    :array_1
    .array-data 8
        0x4341c37937e08000L    # 1.0E16
        0x4693b8b5b5056e17L    # 1.0E32
        0x4d384f03e93ff9f5L    # 1.0E64
        0x5a827748f9301d32L    # 1.0E128
        0x75154fdd7f73bf3cL    # 1.0E256
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static BASEDIGIT(I)C
    .locals 1
    .param p0, "digit"    # I

    .line 33
    const/16 v0, 0xa

    if-lt p0, v0, :cond_0

    add-int/lit8 v0, p0, 0x57

    goto :goto_0

    :cond_0
    add-int/lit8 v0, p0, 0x30

    :goto_0
    int-to-char v0, v0

    return v0
.end method

.method static JS_dtobasestr(ID)Ljava/lang/String;
    .locals 34
    .param p0, "base"    # I
    .param p1, "d"    # D

    .line 185
    move/from16 v0, p0

    move-wide/from16 v1, p1

    const/4 v3, 0x2

    if-gt v3, v0, :cond_18

    const/16 v3, 0x24

    if-gt v0, v3, :cond_18

    .line 188
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 189
    const-string v3, "NaN"

    return-object v3

    .line 190
    :cond_0
    invoke-static {v1, v2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v3

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_2

    .line 191
    cmpl-double v3, v1, v4

    if-lez v3, :cond_1

    const-string v3, "Infinity"

    goto :goto_0

    :cond_1
    const-string v3, "-Infinity"

    :goto_0
    return-object v3

    .line 192
    :cond_2
    cmpl-double v3, v1, v4

    if-nez v3, :cond_3

    .line 194
    const-string v3, "0"

    return-object v3

    .line 198
    :cond_3
    cmpl-double v3, v1, v4

    if-ltz v3, :cond_4

    .line 199
    const/4 v3, 0x0

    move v5, v3

    move-wide v3, v1

    .local v3, "negative":Z
    goto :goto_1

    .line 201
    .end local v3    # "negative":Z
    :cond_4
    const/4 v3, 0x1

    .line 202
    .restart local v3    # "negative":Z
    neg-double v1, v1

    move v5, v3

    move-wide v3, v1

    .line 208
    .end local p1    # "d":D
    .local v3, "d":D
    .local v5, "negative":Z
    :goto_1
    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    .line 209
    .local v6, "dfloor":D
    double-to-long v8, v6

    .line 210
    .local v8, "lfloor":J
    long-to-double v1, v8

    cmpl-double v1, v1, v6

    const/4 v10, 0x1

    if-nez v1, :cond_6

    .line 212
    if-eqz v5, :cond_5

    neg-long v1, v8

    goto :goto_2

    :cond_5
    move-wide v1, v8

    :goto_2
    invoke-static {v1, v2, v0}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v1

    move-object v15, v1

    .local v1, "intDigits":Ljava/lang/String;
    goto :goto_5

    .line 215
    .end local v1    # "intDigits":Ljava/lang/String;
    :cond_6
    invoke-static {v6, v7}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v1

    .line 216
    .local v1, "floorBits":J
    const/16 v11, 0x34

    shr-long v11, v1, v11

    long-to-int v11, v11

    and-int/lit16 v11, v11, 0x7ff

    .line 218
    .local v11, "exp":I
    const-wide v12, 0xfffffffffffffL

    if-nez v11, :cond_7

    .line 219
    and-long/2addr v12, v1

    shl-long/2addr v12, v10

    .local v12, "mantissa":J
    goto :goto_3

    .line 221
    .end local v12    # "mantissa":J
    :cond_7
    and-long/2addr v12, v1

    const-wide/high16 v14, 0x10000000000000L

    or-long/2addr v12, v14

    .line 223
    .restart local v12    # "mantissa":J
    :goto_3
    if-eqz v5, :cond_8

    .line 224
    neg-long v12, v12

    .line 226
    :cond_8
    add-int/lit16 v11, v11, -0x433

    .line 227
    invoke-static {v12, v13}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v14

    .line 228
    .local v14, "x":Ljava/math/BigInteger;
    if-lez v11, :cond_9

    .line 229
    invoke-virtual {v14, v11}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v14

    goto :goto_4

    .line 230
    :cond_9
    if-gez v11, :cond_a

    .line 231
    neg-int v15, v11

    invoke-virtual {v14, v15}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object v14

    .line 233
    :cond_a
    :goto_4
    invoke-virtual {v14, v0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object v15

    .line 236
    .end local v1    # "floorBits":J
    .end local v11    # "exp":I
    .end local v12    # "mantissa":J
    .end local v14    # "x":Ljava/math/BigInteger;
    .local v15, "intDigits":Ljava/lang/String;
    :goto_5
    cmpl-double v1, v3, v6

    if-nez v1, :cond_b

    .line 238
    return-object v15

    .line 247
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object v11, v1

    .line 248
    .local v11, "buffer":Ljava/lang/StringBuilder;
    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 249
    sub-double v12, v3, v6

    .line 251
    .local v12, "df":D
    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v1

    .line 252
    .local v1, "dBits":J
    const/16 v14, 0x20

    move-object/from16 v17, v11

    .end local v11    # "buffer":Ljava/lang/StringBuilder;
    .local v17, "buffer":Ljava/lang/StringBuilder;
    shr-long v10, v1, v14

    long-to-int v10, v10

    .line 253
    .local v10, "word0":I
    long-to-int v11, v1

    .line 255
    .local v11, "word1":I
    move-wide/from16 p1, v1

    const/4 v14, 0x1

    .end local v1    # "dBits":J
    .local p1, "dBits":J
    new-array v1, v14, [I

    .line 256
    .local v1, "e":[I
    new-array v2, v14, [I

    .line 258
    .local v2, "bbits":[I
    invoke-static {v12, v13, v1, v2}, Lorg/mozilla/javascript/DToA;->d2b(D[I[I)Ljava/math/BigInteger;

    move-result-object v14

    .line 262
    .local v14, "b":Ljava/math/BigInteger;
    move-object/from16 v18, v1

    .end local v1    # "e":[I
    .local v18, "e":[I
    ushr-int/lit8 v1, v10, 0x14

    and-int/lit16 v1, v1, 0x7ff

    neg-int v1, v1

    .line 263
    .local v1, "s2":I
    if-nez v1, :cond_c

    const/4 v1, -0x1

    .line 264
    :cond_c
    add-int/lit16 v1, v1, 0x434

    .line 267
    const-wide/16 v19, 0x1

    invoke-static/range {v19 .. v20}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v21

    .line 268
    .local v21, "mlo":Ljava/math/BigInteger;
    move-object/from16 v22, v21

    .line 269
    .local v22, "mhi":Ljava/math/BigInteger;
    if-nez v11, :cond_d

    const v23, 0xfffff

    and-int v23, v10, v23

    if-nez v23, :cond_d

    const/high16 v23, 0x7fe00000

    and-int v23, v10, v23

    if-eqz v23, :cond_d

    .line 274
    add-int/lit8 v1, v1, 0x1

    .line 275
    const-wide/16 v23, 0x2

    invoke-static/range {v23 .. v24}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v22

    .line 278
    :cond_d
    const/16 v23, 0x0

    aget v24, v18, v23

    move-object/from16 v25, v2

    .end local v2    # "bbits":[I
    .local v25, "bbits":[I
    add-int v2, v24, v1

    invoke-virtual {v14, v2}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v2

    .line 279
    .end local v14    # "b":Ljava/math/BigInteger;
    .local v2, "b":Ljava/math/BigInteger;
    invoke-static/range {v19 .. v20}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v14

    .line 280
    .local v14, "s":Ljava/math/BigInteger;
    invoke-virtual {v14, v1}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v14

    .line 286
    move/from16 v19, v1

    move-object/from16 v20, v2

    .end local v1    # "s2":I
    .end local v2    # "b":Ljava/math/BigInteger;
    .local v19, "s2":I
    .local v20, "b":Ljava/math/BigInteger;
    int-to-long v1, v0

    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v1

    .line 288
    .local v1, "bigBase":Ljava/math/BigInteger;
    const/4 v2, 0x0

    move-object/from16 v32, v20

    move/from16 v20, v2

    move-object/from16 v2, v32

    move-wide/from16 v32, v3

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move-wide/from16 v21, v32

    .line 290
    .end local v22    # "mhi":Ljava/math/BigInteger;
    .restart local v2    # "b":Ljava/math/BigInteger;
    .local v3, "mlo":Ljava/math/BigInteger;
    .local v4, "mhi":Ljava/math/BigInteger;
    .local v20, "done":Z
    .local v21, "d":D
    :goto_6
    invoke-virtual {v2, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    .line 291
    invoke-virtual {v2, v14}, Ljava/math/BigInteger;->divideAndRemainder(Ljava/math/BigInteger;)[Ljava/math/BigInteger;

    move-result-object v24

    .line 292
    .local v24, "divResult":[Ljava/math/BigInteger;
    const/16 v16, 0x1

    aget-object v2, v24, v16

    .line 293
    aget-object v26, v24, v23

    move/from16 v27, v5

    .end local v5    # "negative":Z
    .local v27, "negative":Z
    invoke-virtual/range {v26 .. v26}, Ljava/math/BigInteger;->intValue()I

    move-result v5

    int-to-char v5, v5

    .line 294
    .local v5, "digit":I
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_e

    invoke-virtual {v3, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v26

    move-object/from16 v4, v26

    move-object/from16 v3, v26

    .end local v3    # "mlo":Ljava/math/BigInteger;
    .local v26, "mlo":Ljava/math/BigInteger;
    goto :goto_7

    .line 296
    .end local v26    # "mlo":Ljava/math/BigInteger;
    .restart local v3    # "mlo":Ljava/math/BigInteger;
    :cond_e
    invoke-virtual {v3, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v3

    .line 297
    invoke-virtual {v4, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    .line 301
    :goto_7
    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v26

    .line 303
    .local v26, "j":I
    move-object/from16 v28, v1

    .end local v1    # "bigBase":Ljava/math/BigInteger;
    .local v28, "bigBase":Ljava/math/BigInteger;
    invoke-virtual {v14, v4}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 304
    .local v1, "delta":Ljava/math/BigInteger;
    invoke-virtual {v1}, Ljava/math/BigInteger;->signum()I

    move-result v29

    if-gtz v29, :cond_f

    const/16 v29, 0x1

    goto :goto_8

    :cond_f
    invoke-virtual {v2, v1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v29

    .line 306
    .local v29, "j1":I
    :goto_8
    if-nez v29, :cond_11

    and-int/lit8 v30, v11, 0x1

    if-nez v30, :cond_11

    .line 307
    if-lez v26, :cond_10

    add-int/lit8 v5, v5, 0x1

    .line 308
    :cond_10
    const/16 v20, 0x1

    move-object/from16 v30, v1

    const/4 v1, 0x1

    goto :goto_b

    .line 309
    :cond_11
    if-ltz v26, :cond_14

    if-nez v26, :cond_12

    and-int/lit8 v30, v11, 0x1

    if-nez v30, :cond_12

    goto :goto_9

    .line 321
    :cond_12
    if-lez v29, :cond_13

    .line 322
    add-int/lit8 v5, v5, 0x1

    .line 323
    const/16 v20, 0x1

    move-object/from16 v30, v1

    const/4 v1, 0x1

    goto :goto_b

    .line 321
    :cond_13
    move-object/from16 v30, v1

    const/4 v1, 0x1

    goto :goto_b

    .line 310
    :cond_14
    :goto_9
    if-lez v29, :cond_16

    .line 313
    move-object/from16 v30, v1

    const/4 v1, 0x1

    .end local v1    # "delta":Ljava/math/BigInteger;
    .local v30, "delta":Ljava/math/BigInteger;
    invoke-virtual {v2, v1}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v2

    .line 314
    invoke-virtual {v2, v14}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v16

    .line 315
    .end local v29    # "j1":I
    .local v16, "j1":I
    if-lez v16, :cond_15

    .line 318
    add-int/lit8 v5, v5, 0x1

    move/from16 v29, v16

    goto :goto_a

    .line 315
    :cond_15
    move/from16 v29, v16

    goto :goto_a

    .line 310
    .end local v16    # "j1":I
    .end local v30    # "delta":Ljava/math/BigInteger;
    .restart local v1    # "delta":Ljava/math/BigInteger;
    .restart local v29    # "j1":I
    :cond_16
    move-object/from16 v30, v1

    const/4 v1, 0x1

    .line 320
    .end local v1    # "delta":Ljava/math/BigInteger;
    .restart local v30    # "delta":Ljava/math/BigInteger;
    :goto_a
    const/16 v16, 0x1

    move/from16 v20, v16

    .line 326
    :goto_b
    invoke-static {v5}, Lorg/mozilla/javascript/DToA;->BASEDIGIT(I)C

    move-result v1

    move-object/from16 v31, v2

    move-object/from16 v2, v17

    .end local v17    # "buffer":Ljava/lang/StringBuilder;
    .local v2, "buffer":Ljava/lang/StringBuilder;
    .local v31, "b":Ljava/math/BigInteger;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 327
    .end local v24    # "divResult":[Ljava/math/BigInteger;
    .end local v26    # "j":I
    .end local v29    # "j1":I
    .end local v30    # "delta":Ljava/math/BigInteger;
    if-eqz v20, :cond_17

    .line 329
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 327
    :cond_17
    move-object/from16 v17, v2

    move/from16 v5, v27

    move-object/from16 v1, v28

    move-object/from16 v2, v31

    goto/16 :goto_6

    .line 185
    .end local v2    # "buffer":Ljava/lang/StringBuilder;
    .end local v3    # "mlo":Ljava/math/BigInteger;
    .end local v4    # "mhi":Ljava/math/BigInteger;
    .end local v5    # "digit":I
    .end local v6    # "dfloor":D
    .end local v8    # "lfloor":J
    .end local v10    # "word0":I
    .end local v11    # "word1":I
    .end local v12    # "df":D
    .end local v14    # "s":Ljava/math/BigInteger;
    .end local v15    # "intDigits":Ljava/lang/String;
    .end local v18    # "e":[I
    .end local v19    # "s2":I
    .end local v20    # "done":Z
    .end local v21    # "d":D
    .end local v25    # "bbits":[I
    .end local v27    # "negative":Z
    .end local v28    # "bigBase":Ljava/math/BigInteger;
    .end local v31    # "b":Ljava/math/BigInteger;
    .local p1, "d":D
    :cond_18
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bad base: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static d2b(D[I[I)Ljava/math/BigInteger;
    .locals 14
    .param p0, "d"    # D
    .param p2, "e"    # [I
    .param p3, "bits"    # [I

    .line 146
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 147
    .local v0, "dBits":J
    const/16 v2, 0x20

    ushr-long v3, v0, v2

    long-to-int v3, v3

    .line 148
    .local v3, "d0":I
    long-to-int v4, v0

    .line 150
    .local v4, "d1":I
    const v5, 0xfffff

    and-int/2addr v5, v3

    .line 151
    .local v5, "z":I
    const v6, 0x7fffffff

    and-int/2addr v3, v6

    .line 153
    ushr-int/lit8 v6, v3, 0x14

    move v7, v6

    .local v7, "de":I
    if-eqz v6, :cond_0

    const/high16 v6, 0x100000

    or-int/2addr v5, v6

    .line 155
    :cond_0
    move v6, v4

    .local v6, "y":I
    const/4 v8, 0x1

    const/4 v9, 0x4

    const/4 v10, 0x0

    if-eqz v4, :cond_3

    .line 156
    const/16 v2, 0x8

    new-array v2, v2, [B

    .line 157
    .local v2, "dbl_bits":[B
    invoke-static {v6}, Lorg/mozilla/javascript/DToA;->lo0bits(I)I

    move-result v11

    .line 158
    .local v11, "k":I
    ushr-int/2addr v6, v11

    .line 159
    if-eqz v11, :cond_1

    .line 160
    rsub-int/lit8 v12, v11, 0x20

    shl-int v12, v5, v12

    or-int/2addr v12, v6

    invoke-static {v2, v9, v12}, Lorg/mozilla/javascript/DToA;->stuffBits([BII)V

    .line 161
    shr-int/2addr v5, v11

    goto :goto_0

    .line 162
    :cond_1
    invoke-static {v2, v9, v6}, Lorg/mozilla/javascript/DToA;->stuffBits([BII)V

    .line 163
    :goto_0
    invoke-static {v2, v10, v5}, Lorg/mozilla/javascript/DToA;->stuffBits([BII)V

    .line 164
    if-eqz v5, :cond_2

    const/4 v9, 0x2

    goto :goto_1

    :cond_2
    move v9, v8

    .local v9, "i":I
    :goto_1
    goto :goto_2

    .line 167
    .end local v2    # "dbl_bits":[B
    .end local v9    # "i":I
    .end local v11    # "k":I
    :cond_3
    new-array v9, v9, [B

    .line 168
    .local v9, "dbl_bits":[B
    invoke-static {v5}, Lorg/mozilla/javascript/DToA;->lo0bits(I)I

    move-result v11

    .line 169
    .restart local v11    # "k":I
    ushr-int/2addr v5, v11

    .line 170
    invoke-static {v9, v10, v5}, Lorg/mozilla/javascript/DToA;->stuffBits([BII)V

    .line 171
    add-int/2addr v11, v2

    .line 172
    const/4 v2, 0x1

    move-object v13, v9

    move v9, v2

    move-object v2, v13

    .line 174
    .restart local v2    # "dbl_bits":[B
    .local v9, "i":I
    :goto_2
    if-eqz v7, :cond_4

    .line 175
    add-int/lit16 v8, v7, -0x3ff

    add-int/lit8 v8, v8, -0x34

    add-int/2addr v8, v11

    aput v8, p2, v10

    .line 176
    rsub-int/lit8 v8, v11, 0x35

    aput v8, p3, v10

    goto :goto_3

    .line 178
    :cond_4
    add-int/lit16 v12, v7, -0x3ff

    add-int/lit8 v12, v12, -0x34

    add-int/2addr v12, v8

    add-int/2addr v12, v11

    aput v12, p2, v10

    .line 179
    mul-int/lit8 v8, v9, 0x20

    invoke-static {v5}, Lorg/mozilla/javascript/DToA;->hi0bits(I)I

    move-result v12

    sub-int/2addr v8, v12

    aput v8, p3, v10

    .line 181
    :goto_3
    new-instance v8, Ljava/math/BigInteger;

    invoke-direct {v8, v2}, Ljava/math/BigInteger;-><init>([B)V

    return-object v8
.end method

.method private static hi0bits(I)I
    .locals 2
    .param p0, "x"    # I

    .line 108
    const/4 v0, 0x0

    .line 110
    .local v0, "k":I
    const/high16 v1, -0x10000

    and-int/2addr v1, p0

    if-nez v1, :cond_0

    .line 111
    const/16 v0, 0x10

    .line 112
    shl-int/lit8 p0, p0, 0x10

    .line 114
    :cond_0
    const/high16 v1, -0x1000000

    and-int/2addr v1, p0

    if-nez v1, :cond_1

    .line 115
    add-int/lit8 v0, v0, 0x8

    .line 116
    shl-int/lit8 p0, p0, 0x8

    .line 118
    :cond_1
    const/high16 v1, -0x10000000

    and-int/2addr v1, p0

    if-nez v1, :cond_2

    .line 119
    add-int/lit8 v0, v0, 0x4

    .line 120
    shl-int/lit8 p0, p0, 0x4

    .line 122
    :cond_2
    const/high16 v1, -0x40000000    # -2.0f

    and-int/2addr v1, p0

    if-nez v1, :cond_3

    .line 123
    add-int/lit8 v0, v0, 0x2

    .line 124
    shl-int/lit8 p0, p0, 0x2

    .line 126
    :cond_3
    const/high16 v1, -0x80000000

    and-int/2addr v1, p0

    if-nez v1, :cond_4

    .line 127
    add-int/lit8 v0, v0, 0x1

    .line 128
    const/high16 v1, 0x40000000    # 2.0f

    and-int/2addr v1, p0

    if-nez v1, :cond_4

    const/16 v1, 0x20

    return v1

    .line 130
    :cond_4
    return v0
.end method

.method private static lo0bits(I)I
    .locals 3
    .param p0, "y"    # I

    .line 72
    move v0, p0

    .line 74
    .local v0, "x":I
    and-int/lit8 v1, v0, 0x7

    if-eqz v1, :cond_2

    .line 75
    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    return v1

    .line 76
    :cond_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    .line 77
    const/4 v1, 0x1

    return v1

    .line 79
    :cond_1
    const/4 v1, 0x2

    return v1

    .line 81
    :cond_2
    const/4 v1, 0x0

    .line 82
    .local v1, "k":I
    const v2, 0xffff

    and-int/2addr v2, v0

    if-nez v2, :cond_3

    .line 83
    const/16 v1, 0x10

    .line 84
    ushr-int/lit8 v0, v0, 0x10

    .line 86
    :cond_3
    and-int/lit16 v2, v0, 0xff

    if-nez v2, :cond_4

    .line 87
    add-int/lit8 v1, v1, 0x8

    .line 88
    ushr-int/lit8 v0, v0, 0x8

    .line 90
    :cond_4
    and-int/lit8 v2, v0, 0xf

    if-nez v2, :cond_5

    .line 91
    add-int/lit8 v1, v1, 0x4

    .line 92
    ushr-int/lit8 v0, v0, 0x4

    .line 94
    :cond_5
    and-int/lit8 v2, v0, 0x3

    if-nez v2, :cond_6

    .line 95
    add-int/lit8 v1, v1, 0x2

    .line 96
    ushr-int/lit8 v0, v0, 0x2

    .line 98
    :cond_6
    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_7

    .line 99
    add-int/lit8 v1, v1, 0x1

    .line 100
    ushr-int/lit8 v0, v0, 0x1

    .line 101
    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_7

    const/16 v2, 0x20

    return v2

    .line 103
    :cond_7
    return v1
.end method

.method private static stuffBits([BII)V
    .locals 2
    .param p0, "bits"    # [B
    .param p1, "offset"    # I
    .param p2, "val"    # I

    .line 134
    shr-int/lit8 v0, p2, 0x18

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 135
    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 136
    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 137
    add-int/lit8 v0, p1, 0x3

    int-to-byte v1, p2

    aput-byte v1, p0, v0

    .line 138
    return-void
.end method
