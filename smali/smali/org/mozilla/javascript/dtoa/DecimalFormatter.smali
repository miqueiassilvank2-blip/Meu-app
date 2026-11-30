.class public Lorg/mozilla/javascript/dtoa/DecimalFormatter;
.super Ljava/lang/Object;
.source "DecimalFormatter.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final MAX_FIXED:D = 1.0E21


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 7
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fillZeroes(Ljava/lang/StringBuilder;I)V
    .locals 2
    .param p0, "b"    # Ljava/lang/StringBuilder;
    .param p1, "count"    # I

    .line 158
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p1, :cond_0

    .line 159
    const/16 v1, 0x30

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 158
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 161
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public static toExponential(DI)Ljava/lang/String;
    .locals 8
    .param p0, "v"    # D
    .param p2, "fractionDigits"    # I

    .line 16
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 18
    if-gez p2, :cond_0

    .line 21
    invoke-static {p0, p1}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->toDecimal(D)Lorg/mozilla/javascript/dtoa/Decimal;

    move-result-object v0

    sget-object v1, Lorg/mozilla/javascript/dtoa/Decimal$Mode;->TO_EXPONENTIAL:Lorg/mozilla/javascript/dtoa/Decimal$Mode;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/dtoa/Decimal;->toString(Lorg/mozilla/javascript/dtoa/Decimal$Mode;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 24
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Math;->signum(D)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    const/4 v1, 0x1

    if-gez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 25
    .local v0, "negative":Z
    :goto_0
    move-wide v2, p0

    .line 26
    .local v2, "val":D
    if-eqz v0, :cond_2

    .line 27
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    .line 29
    :cond_2
    new-instance v4, Ljava/math/BigDecimal;

    new-instance v5, Ljava/math/MathContext;

    add-int/lit8 v6, p2, 0x1

    sget-object v7, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-direct {v5, v6, v7}, Ljava/math/MathContext;-><init>(ILjava/math/RoundingMode;)V

    invoke-direct {v4, v2, v3, v5}, Ljava/math/BigDecimal;-><init>(DLjava/math/MathContext;)V

    .line 32
    .local v4, "bd":Ljava/math/BigDecimal;
    invoke-virtual {v4}, Ljava/math/BigDecimal;->scale()I

    move-result v5

    if-ltz v5, :cond_3

    .line 33
    invoke-virtual {v4}, Ljava/math/BigDecimal;->precision()I

    move-result v5

    invoke-virtual {v4}, Ljava/math/BigDecimal;->scale()I

    move-result v6

    sub-int/2addr v5, v6

    sub-int/2addr v5, v1

    .local v5, "exponent":I
    goto :goto_1

    .line 36
    .end local v5    # "exponent":I
    :cond_3
    invoke-virtual {v4}, Ljava/math/BigDecimal;->precision()I

    move-result v5

    invoke-virtual {v4}, Ljava/math/BigDecimal;->scale()I

    move-result v6

    neg-int v6, v6

    add-int/2addr v5, v6

    sub-int/2addr v5, v1

    .line 39
    .restart local v5    # "exponent":I
    :goto_1
    invoke-static {v4, v5, p2, v0}, Lorg/mozilla/javascript/dtoa/DecimalFormatter;->toExponentialString(Ljava/math/BigDecimal;IIZ)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 16
    .end local v0    # "negative":Z
    .end local v2    # "val":D
    .end local v4    # "bd":Ljava/math/BigDecimal;
    .end local v5    # "exponent":I
    :cond_4
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private static toExponentialString(Ljava/math/BigDecimal;IIZ)Ljava/lang/String;
    .locals 5
    .param p0, "d"    # Ljava/math/BigDecimal;
    .param p1, "exponent"    # I
    .param p2, "fractionDigits"    # I
    .param p3, "negative"    # Z

    .line 135
    invoke-virtual {p0}, Ljava/math/BigDecimal;->unscaledValue()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v0

    .line 136
    .local v0, "digits":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    .line 138
    .local v1, "numDigits":I
    new-instance v2, Ljava/lang/StringBuilder;

    add-int v3, v1, p2

    add-int/lit8 v3, v3, 0x7

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 140
    .local v2, "b":Ljava/lang/StringBuilder;
    if-eqz p3, :cond_0

    .line 141
    const/16 v3, 0x2d

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 143
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 144
    const/4 v3, 0x1

    if-gt v1, v3, :cond_1

    if-lt p2, v3, :cond_2

    .line 145
    :cond_1
    const/16 v4, 0x2e

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    add-int/lit8 v3, v1, -0x1

    sub-int v3, p2, v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/dtoa/DecimalFormatter;->fillZeroes(Ljava/lang/StringBuilder;I)V

    .line 149
    :cond_2
    const/16 v3, 0x65

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 150
    if-ltz p1, :cond_3

    .line 151
    const/16 v3, 0x2b

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 153
    :cond_3
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 154
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method public static toFixed(DI)Ljava/lang/String;
    .locals 5
    .param p0, "v"    # D
    .param p2, "fractionDigits"    # I

    .line 44
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 45
    if-ltz p2, :cond_4

    .line 46
    invoke-static {p0, p1}, Ljava/lang/Math;->signum(D)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 47
    .local v0, "negative":Z
    :goto_0
    move-wide v1, p0

    .line 48
    .local v1, "val":D
    if-eqz v0, :cond_1

    .line 49
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    .line 51
    :cond_1
    const-wide v3, 0x444b1ae4d6e2ef50L    # 1.0E21

    cmpl-double v3, v1, v3

    if-ltz v3, :cond_2

    .line 52
    invoke-static {p0, p1}, Lorg/mozilla/javascript/dtoa/DoubleFormatter;->toString(D)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 54
    :cond_2
    new-instance v3, Ljava/math/BigDecimal;

    sget-object v4, Ljava/math/MathContext;->UNLIMITED:Ljava/math/MathContext;

    invoke-direct {v3, v1, v2, v4}, Ljava/math/BigDecimal;-><init>(DLjava/math/MathContext;)V

    .line 55
    .local v3, "bd":Ljava/math/BigDecimal;
    invoke-virtual {v3}, Ljava/math/BigDecimal;->scale()I

    move-result v4

    if-le v4, p2, :cond_3

    .line 56
    sget-object v4, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-virtual {v3, p2, v4}, Ljava/math/BigDecimal;->setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object v3

    .line 58
    :cond_3
    invoke-static {v3, p2, v0}, Lorg/mozilla/javascript/dtoa/DecimalFormatter;->toFixedString(Ljava/math/BigDecimal;IZ)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 45
    .end local v0    # "negative":Z
    .end local v1    # "val":D
    .end local v3    # "bd":Ljava/math/BigDecimal;
    :cond_4
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 44
    :cond_5
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method private static toFixedString(Ljava/math/BigDecimal;IZ)Ljava/lang/String;
    .locals 6
    .param p0, "d"    # Ljava/math/BigDecimal;
    .param p1, "fractionDigits"    # I
    .param p2, "negative"    # Z

    .line 100
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result v0

    .line 103
    .local v0, "scale":I
    if-ltz v0, :cond_4

    .line 104
    invoke-virtual {p0}, Ljava/math/BigDecimal;->unscaledValue()Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v1

    .line 105
    .local v1, "digits":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 106
    .local v2, "numDigits":I
    if-nez v0, :cond_1

    if-nez p1, :cond_1

    .line 107
    if-eqz p2, :cond_0

    .line 108
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 110
    :cond_0
    return-object v1

    .line 114
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x3

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 115
    .local v3, "b":Ljava/lang/StringBuilder;
    if-eqz p2, :cond_2

    .line 116
    const/16 v4, 0x2d

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 118
    :cond_2
    if-lt v0, v2, :cond_3

    .line 120
    const-string v4, "0."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    sub-int v4, v0, v2

    invoke-static {v3, v4}, Lorg/mozilla/javascript/dtoa/DecimalFormatter;->fillZeroes(Ljava/lang/StringBuilder;I)V

    .line 122
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 125
    :cond_3
    const/4 v4, 0x0

    sub-int v5, v2, v0

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    const/16 v4, 0x2e

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 127
    sub-int v4, v2, v0

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    :goto_0
    sub-int v4, p1, v0

    invoke-static {v3, v4}, Lorg/mozilla/javascript/dtoa/DecimalFormatter;->fillZeroes(Ljava/lang/StringBuilder;I)V

    .line 130
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 103
    .end local v1    # "digits":Ljava/lang/String;
    .end local v2    # "numDigits":I
    .end local v3    # "b":Ljava/lang/StringBuilder;
    :cond_4
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1
.end method

.method public static toPrecision(DI)Ljava/lang/String;
    .locals 9
    .param p0, "v"    # D
    .param p2, "precision"    # I

    .line 63
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 64
    const/4 v0, 0x1

    if-lt p2, v0, :cond_6

    .line 65
    invoke-static {p0, p1}, Ljava/lang/Math;->signum(D)D

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmpg-double v1, v1, v3

    if-gez v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 67
    .local v1, "negative":Z
    :goto_0
    if-eqz v1, :cond_1

    .line 68
    neg-double v2, p0

    .local v2, "val":D
    goto :goto_1

    .line 70
    .end local v2    # "val":D
    :cond_1
    move-wide v2, p0

    .line 72
    .restart local v2    # "val":D
    :goto_1
    new-instance v4, Ljava/math/BigDecimal;

    new-instance v5, Ljava/math/MathContext;

    sget-object v6, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-direct {v5, p2, v6}, Ljava/math/MathContext;-><init>(ILjava/math/RoundingMode;)V

    invoke-direct {v4, v2, v3, v5}, Ljava/math/BigDecimal;-><init>(DLjava/math/MathContext;)V

    .line 74
    .local v4, "bd":Ljava/math/BigDecimal;
    invoke-virtual {v4}, Ljava/math/BigDecimal;->scale()I

    move-result v5

    .line 75
    .local v5, "scale":I
    invoke-virtual {v4}, Ljava/math/BigDecimal;->precision()I

    move-result v6

    .line 78
    .local v6, "numDigits":I
    if-ltz v5, :cond_3

    .line 79
    if-lt v5, v6, :cond_2

    .line 81
    move v7, p2

    .local v7, "fractionDigits":I
    goto :goto_2

    .line 84
    .end local v7    # "fractionDigits":I
    :cond_2
    sub-int v7, v6, v5

    sub-int v7, p2, v7

    .line 86
    .restart local v7    # "fractionDigits":I
    :goto_2
    sub-int v8, v6, v5

    sub-int/2addr v8, v0

    .local v8, "exponent":I
    goto :goto_3

    .line 89
    .end local v7    # "fractionDigits":I
    .end local v8    # "exponent":I
    :cond_3
    const/4 v7, 0x0

    .line 90
    .restart local v7    # "fractionDigits":I
    neg-int v8, v5

    add-int/2addr v8, v6

    sub-int/2addr v8, v0

    .line 93
    .restart local v8    # "exponent":I
    :goto_3
    const/4 v0, -0x6

    if-lt v8, v0, :cond_5

    if-lt v8, p2, :cond_4

    goto :goto_4

    .line 96
    :cond_4
    invoke-static {v4, v7, v1}, Lorg/mozilla/javascript/dtoa/DecimalFormatter;->toFixedString(Ljava/math/BigDecimal;IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 94
    :cond_5
    :goto_4
    add-int/lit8 v0, p2, -0x1

    invoke-static {v4, v8, v0, v1}, Lorg/mozilla/javascript/dtoa/DecimalFormatter;->toExponentialString(Ljava/math/BigDecimal;IIZ)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 64
    .end local v1    # "negative":Z
    .end local v2    # "val":D
    .end local v4    # "bd":Ljava/math/BigDecimal;
    .end local v5    # "scale":I
    .end local v6    # "numDigits":I
    .end local v7    # "fractionDigits":I
    .end local v8    # "exponent":I
    :cond_6
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 63
    :cond_7
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method
