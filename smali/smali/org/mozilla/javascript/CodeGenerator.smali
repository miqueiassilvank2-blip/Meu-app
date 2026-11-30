.class Lorg/mozilla/javascript/CodeGenerator;
.super Lorg/mozilla/javascript/Icode;
.source "CodeGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;
    }
.end annotation


# static fields
.field private static final ECF_TAIL:I = 0x1

.field private static final MIN_FIXUP_TABLE_SIZE:I = 0x28

.field private static final MIN_LABEL_TABLE_SIZE:I = 0x20


# instance fields
.field private final bigInts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/math/BigInteger;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

.field private doubleTableTop:I

.field private exceptionTableTop:I

.field private fixupTable:[J

.field private fixupTableTop:I

.field private iCodeTop:I

.field private itsData:Lorg/mozilla/javascript/InterpreterData;

.field private itsInFunctionFlag:Z

.field private itsInTryFlag:Z

.field private labelTable:[I

.field private labelTableTop:I

.field private lineNumber:I

.field private final literalIds:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private localTop:I

.field private scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

.field private stackDepth:I

.field private final strings:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Lorg/mozilla/javascript/Icode;-><init>()V

    .line 40
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Ljava/util/HashMap;

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Ljava/util/HashMap;

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Ljava/util/ArrayList;

    return-void
.end method

.method private addBackwardGoto(II)V
    .locals 2
    .param p1, "gotoOp"    # I
    .param p2, "jumpPC"    # I

    .line 1584
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1586
    .local v0, "fromPC":I
    if-le v0, p2, :cond_0

    .line 1587
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 1588
    invoke-direct {p0, v0, p2}, Lorg/mozilla/javascript/CodeGenerator;->resolveGoto(II)V

    .line 1589
    return-void

    .line 1586
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private addBigInt(Ljava/math/BigInteger;)V
    .locals 3
    .param p1, "n"    # Ljava/math/BigInteger;

    .line 1750
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Ljava/util/HashMap;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1751
    .local v0, "index":I
    if-ne v0, v1, :cond_0

    .line 1752
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v0

    .line 1753
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1755
    :cond_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 1756
    rsub-int/lit8 v1, v0, -0x4a

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1757
    :cond_1
    const/16 v1, 0xff

    if-gt v0, v1, :cond_2

    .line 1758
    const/16 v1, -0x4e

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1759
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    goto :goto_0

    .line 1760
    :cond_2
    const v1, 0xffff

    if-gt v0, v1, :cond_3

    .line 1761
    const/16 v1, -0x4f

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1762
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_0

    .line 1764
    :cond_3
    const/16 v1, -0x50

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1765
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addInt(I)V

    .line 1767
    :goto_0
    const/16 v1, 0x59

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1768
    return-void
.end method

.method private addExceptionHandler(IIIZII)V
    .locals 4
    .param p1, "icodeStart"    # I
    .param p2, "icodeEnd"    # I
    .param p3, "handlerStart"    # I
    .param p4, "isFinally"    # Z
    .param p5, "exceptionObjectLocal"    # I
    .param p6, "scopeLocal"    # I

    .line 1793
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    .line 1794
    .local v0, "top":I
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 1795
    .local v1, "table":[I
    if-nez v1, :cond_1

    .line 1796
    if-eqz v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1797
    :cond_0
    const/16 v2, 0xc

    new-array v1, v2, [I

    .line 1798
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    goto :goto_0

    .line 1799
    :cond_1
    array-length v2, v1

    if-ne v2, v0, :cond_2

    .line 1800
    array-length v2, v1

    mul-int/lit8 v2, v2, 0x2

    new-array v1, v2, [I

    .line 1801
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1802
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 1804
    :cond_2
    :goto_0
    add-int/lit8 v2, v0, 0x0

    aput p1, v1, v2

    .line 1805
    add-int/lit8 v2, v0, 0x1

    aput p2, v1, v2

    .line 1806
    add-int/lit8 v2, v0, 0x2

    aput p3, v1, v2

    .line 1807
    add-int/lit8 v2, v0, 0x3

    aput p4, v1, v2

    .line 1808
    add-int/lit8 v2, v0, 0x4

    aput p5, v1, v2

    .line 1809
    add-int/lit8 v2, v0, 0x5

    aput p6, v1, v2

    .line 1811
    add-int/lit8 v2, v0, 0x6

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    .line 1812
    return-void
.end method

.method private addGoto(Lorg/mozilla/javascript/Node;I)V
    .locals 9
    .param p1, "target"    # Lorg/mozilla/javascript/Node;
    .param p2, "gotoOp"    # I

    .line 1544
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->getTargetLabel(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 1545
    .local v0, "label":I
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTableTop:I

    if-lt v0, v1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1546
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    aget v1, v1, v0

    .line 1548
    .local v1, "targetPC":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    .line 1549
    invoke-direct {p0, p2, v1}, Lorg/mozilla/javascript/CodeGenerator;->addBackwardGoto(II)V

    goto :goto_1

    .line 1551
    :cond_1
    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1552
    .local v2, "gotoPC":I
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 1553
    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTableTop:I

    .line 1554
    .local v3, "top":I
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    if-eqz v4, :cond_2

    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    array-length v4, v4

    if-ne v3, v4, :cond_4

    .line 1555
    :cond_2
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    if-nez v4, :cond_3

    .line 1556
    const/16 v4, 0x28

    new-array v4, v4, [J

    iput-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    goto :goto_0

    .line 1558
    :cond_3
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    array-length v4, v4

    mul-int/lit8 v4, v4, 0x2

    new-array v4, v4, [J

    .line 1559
    .local v4, "tmp":[J
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    const/4 v6, 0x0

    invoke-static {v5, v6, v4, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1560
    iput-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    .line 1563
    .end local v4    # "tmp":[J
    :cond_4
    :goto_0
    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTableTop:I

    .line 1564
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    int-to-long v5, v0

    const/16 v7, 0x20

    shl-long/2addr v5, v7

    int-to-long v7, v2

    or-long/2addr v5, v7

    aput-wide v5, v4, v3

    .line 1566
    .end local v2    # "gotoPC":I
    .end local v3    # "top":I
    :goto_1
    return-void
.end method

.method private addGotoOp(I)V
    .locals 4
    .param p1, "gotoOp"    # I

    .line 1676
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1677
    .local v0, "array":[B
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1678
    .local v1, "top":I
    add-int/lit8 v2, v1, 0x3

    array-length v3, v0

    if-le v2, v3, :cond_0

    .line 1679
    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->increaseICodeCapacity(I)[B

    move-result-object v0

    .line 1681
    :cond_0
    int-to-byte v2, p1

    aput-byte v2, v0, v1

    .line 1683
    add-int/lit8 v2, v1, 0x1

    add-int/lit8 v2, v2, 0x2

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1684
    return-void
.end method

.method private addIcode(I)V
    .locals 1
    .param p1, "icode"    # I

    .line 1620
    invoke-static {p1}, Lorg/mozilla/javascript/Icode;->validIcode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1622
    and-int/lit16 v0, p1, 0xff

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1623
    return-void

    .line 1620
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private addIndexOp(II)V
    .locals 1
    .param p1, "op"    # I
    .param p2, "index"    # I

    .line 1721
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexPrefix(I)V

    .line 1722
    invoke-static {p1}, Lorg/mozilla/javascript/Icode;->validIcode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1723
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1725
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1727
    :goto_0
    return-void
.end method

.method private addIndexPrefix(I)V
    .locals 1
    .param p1, "index"    # I

    .line 1771
    if-gez p1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1772
    :cond_0
    const/4 v0, 0x6

    if-ge p1, v0, :cond_1

    .line 1773
    rsub-int/lit8 v0, p1, -0x27

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1774
    :cond_1
    const/16 v0, 0xff

    if-gt p1, v0, :cond_2

    .line 1775
    const/16 v0, -0x2d

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1776
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    goto :goto_0

    .line 1777
    :cond_2
    const v0, 0xffff

    if-gt p1, v0, :cond_3

    .line 1778
    const/16 v0, -0x2e

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1779
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_0

    .line 1781
    :cond_3
    const/16 v0, -0x2f

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1782
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addInt(I)V

    .line 1784
    :goto_0
    return-void
.end method

.method private addInt(I)V
    .locals 4
    .param p1, "i"    # I

    .line 1649
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1650
    .local v0, "array":[B
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1651
    .local v1, "top":I
    add-int/lit8 v2, v1, 0x4

    array-length v3, v0

    if-le v2, v3, :cond_0

    .line 1652
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->increaseICodeCapacity(I)[B

    move-result-object v0

    .line 1654
    :cond_0
    ushr-int/lit8 v2, p1, 0x18

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 1655
    add-int/lit8 v2, v1, 0x1

    ushr-int/lit8 v3, p1, 0x10

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 1656
    add-int/lit8 v2, v1, 0x2

    ushr-int/lit8 v3, p1, 0x8

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 1657
    add-int/lit8 v2, v1, 0x3

    int-to-byte v3, p1

    aput-byte v3, v0, v2

    .line 1658
    add-int/lit8 v2, v1, 0x4

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1659
    return-void
.end method

.method private addStringOp(ILjava/lang/String;)V
    .locals 1
    .param p1, "op"    # I
    .param p2, "str"    # Ljava/lang/String;

    .line 1712
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addStringPrefix(Ljava/lang/String;)V

    .line 1713
    invoke-static {p1}, Lorg/mozilla/javascript/Icode;->validIcode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1714
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1716
    :cond_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1718
    :goto_0
    return-void
.end method

.method private addStringPrefix(Ljava/lang/String;)V
    .locals 3
    .param p1, "str"    # Ljava/lang/String;

    .line 1730
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Ljava/util/HashMap;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1731
    .local v0, "index":I
    if-ne v0, v1, :cond_0

    .line 1732
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v0

    .line 1733
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1735
    :cond_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 1736
    rsub-int/lit8 v1, v0, -0x30

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1737
    :cond_1
    const/16 v1, 0xff

    if-gt v0, v1, :cond_2

    .line 1738
    const/16 v1, -0x34

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1739
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    goto :goto_0

    .line 1740
    :cond_2
    const v1, 0xffff

    if-gt v0, v1, :cond_3

    .line 1741
    const/16 v1, -0x35

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1742
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_0

    .line 1744
    :cond_3
    const/16 v1, -0x36

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1745
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addInt(I)V

    .line 1747
    :goto_0
    return-void
.end method

.method private addToken(I)V
    .locals 1
    .param p1, "token"    # I

    .line 1615
    invoke-static {p1}, Lorg/mozilla/javascript/Icode;->validTokenCode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1616
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1617
    return-void

    .line 1615
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private addUint16(I)V
    .locals 4
    .param p1, "value"    # I

    .line 1637
    const/high16 v0, -0x10000

    and-int/2addr v0, p1

    if-nez v0, :cond_1

    .line 1638
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1639
    .local v0, "array":[B
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1640
    .local v1, "top":I
    add-int/lit8 v2, v1, 0x2

    array-length v3, v0

    if-le v2, v3, :cond_0

    .line 1641
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->increaseICodeCapacity(I)[B

    move-result-object v0

    .line 1643
    :cond_0
    ushr-int/lit8 v2, p1, 0x8

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 1644
    add-int/lit8 v2, v1, 0x1

    int-to-byte v3, p1

    aput-byte v3, v0, v2

    .line 1645
    add-int/lit8 v2, v1, 0x2

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1646
    return-void

    .line 1637
    .end local v0    # "array":[B
    .end local v1    # "top":I
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private addUint8(I)V
    .locals 3
    .param p1, "value"    # I

    .line 1626
    and-int/lit16 v0, p1, -0x100

    if-nez v0, :cond_1

    .line 1627
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1628
    .local v0, "array":[B
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1629
    .local v1, "top":I
    array-length v2, v0

    if-ne v1, v2, :cond_0

    .line 1630
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->increaseICodeCapacity(I)[B

    move-result-object v0

    .line 1632
    :cond_0
    int-to-byte v2, p1

    aput-byte v2, v0, v1

    .line 1633
    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1634
    return-void

    .line 1626
    .end local v0    # "array":[B
    .end local v1    # "top":I
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private addVarOp(II)V
    .locals 1
    .param p1, "op"    # I
    .param p2, "varIndex"    # I

    .line 1687
    const/16 v0, 0x80

    sparse-switch p1, :sswitch_data_0

    .line 1708
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 1689
    :sswitch_0
    if-ge p2, v0, :cond_0

    .line 1690
    const/16 v0, -0x44

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1691
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1692
    return-void

    .line 1694
    :cond_0
    const/16 v0, -0x43

    invoke-direct {p0, v0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1695
    return-void

    .line 1698
    :sswitch_1
    if-ge p2, v0, :cond_2

    .line 1699
    const/16 v0, 0x3c

    if-ne p1, v0, :cond_1

    const/16 v0, -0x37

    goto :goto_0

    :cond_1
    const/16 v0, -0x38

    :goto_0
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1700
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1701
    return-void

    .line 1705
    :cond_2
    :sswitch_2
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1706
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7 -> :sswitch_2
        0x3c -> :sswitch_1
        0x3d -> :sswitch_1
        0xaa -> :sswitch_0
    .end sparse-switch
.end method

.method private allocLocal()I
    .locals 3

    .line 1841
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    .line 1842
    .local v0, "localSlot":I
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    .line 1843
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsMaxLocals:I

    if-le v1, v2, :cond_0

    .line 1844
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    iput v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsMaxLocals:I

    .line 1846
    :cond_0
    return v0
.end method

.method private static badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/Node;

    .line 271
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private completeOptionalCallJump()Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;
    .locals 3

    .line 1252
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1253
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1254
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1255
    .local v1, "putArgsAndDoCallLabel":I
    const/16 v2, -0x54

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 1256
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1259
    const/4 v0, -0x4

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1260
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1261
    const/16 v0, 0x2c

    const-string/jumbo v2, "undefined"

    invoke-direct {p0, v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1262
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1263
    .local v0, "afterLabel":I
    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 1265
    new-instance v2, Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;

    invoke-direct {v2, v1, v0}, Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;-><init>(II)V

    return-object v2
.end method

.method private finishGetElemGeneration(Lorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "child"    # Lorg/mozilla/javascript/Node;

    .line 1180
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1181
    const/16 v0, 0x27

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1182
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1183
    return-void
.end method

.method private fixLabelGotos()V
    .locals 7

    .line 1569
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTableTop:I

    if-ge v0, v1, :cond_1

    .line 1570
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTable:[J

    aget-wide v2, v1, v0

    .line 1571
    .local v2, "fixup":J
    const/16 v1, 0x20

    shr-long v4, v2, v1

    long-to-int v1, v4

    .line 1572
    .local v1, "label":I
    long-to-int v4, v2

    .line 1573
    .local v4, "jumpSource":I
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    aget v5, v5, v1

    .line 1574
    .local v5, "pc":I
    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    .line 1578
    invoke-direct {p0, v4, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveGoto(II)V

    .line 1569
    .end local v1    # "label":I
    .end local v2    # "fixup":J
    .end local v4    # "jumpSource":I
    .end local v5    # "pc":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1576
    .restart local v1    # "label":I
    .restart local v2    # "fixup":J
    .restart local v4    # "jumpSource":I
    .restart local v5    # "pc":I
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 1580
    .end local v0    # "i":I
    .end local v1    # "label":I
    .end local v2    # "fixup":J
    .end local v4    # "jumpSource":I
    .end local v5    # "pc":I
    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->fixupTableTop:I

    .line 1581
    return-void
.end method

.method private generateCallFunAndThis(Lorg/mozilla/javascript/Node;Z)Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;
    .locals 6
    .param p1, "left"    # Lorg/mozilla/javascript/Node;
    .param p2, "isOptionalChainingCall"    # Z

    .line 1188
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 1189
    .local v0, "type":I
    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    .line 1235
    invoke-direct {p0, p1, v1}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1237
    if-eqz p2, :cond_4

    .line 1238
    const/16 v1, -0x16

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1239
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1240
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->completeOptionalCallJump()Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;

    move-result-object v1

    return-object v1

    .line 1192
    :sswitch_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 1194
    .local v1, "name":Ljava/lang/String;
    const/4 v2, 0x2

    if-eqz p2, :cond_0

    .line 1195
    const/16 v3, -0x13

    invoke-direct {p0, v3, v1}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1196
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1197
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->completeOptionalCallJump()Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;

    move-result-object v2

    return-object v2

    .line 1199
    :cond_0
    const/16 v3, -0xf

    invoke-direct {p0, v3, v1}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1200
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1202
    goto :goto_0

    .line 1207
    .end local v1    # "name":Ljava/lang/String;
    :sswitch_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1208
    .local v3, "target":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v3, v1}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1209
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1210
    .local v4, "id":Lorg/mozilla/javascript/Node;
    const/16 v5, 0x21

    if-ne v0, v5, :cond_2

    .line 1211
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 1213
    .local v1, "property":Ljava/lang/String;
    if-eqz p2, :cond_1

    .line 1214
    const/16 v5, -0x14

    invoke-direct {p0, v5, v1}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1215
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1216
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->completeOptionalCallJump()Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;

    move-result-object v2

    return-object v2

    .line 1218
    :cond_1
    const/16 v5, -0x10

    invoke-direct {p0, v5, v1}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1219
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1221
    .end local v1    # "property":Ljava/lang/String;
    goto :goto_0

    .line 1222
    :cond_2
    invoke-direct {p0, v4, v1}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1224
    if-eqz p2, :cond_3

    .line 1225
    const/16 v1, -0x15

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1226
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->completeOptionalCallJump()Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;

    move-result-object v1

    return-object v1

    .line 1228
    :cond_3
    const/16 v1, -0x11

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1231
    goto :goto_0

    .line 1242
    .end local v3    # "target":Lorg/mozilla/javascript/Node;
    .end local v4    # "id":Lorg/mozilla/javascript/Node;
    :cond_4
    const/16 v1, -0x12

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1243
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1247
    :goto_0
    const/4 v1, 0x0

    return-object v1

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_1
        0x27 -> :sswitch_1
        0x2c -> :sswitch_0
    .end sparse-switch
.end method

.method private generateFunctionICode()V
    .locals 4

    .line 101
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsInFunctionFlag:Z

    .line 103
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 105
    .local v1, "theFunction":Lorg/mozilla/javascript/ast/FunctionNode;
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v3

    iput v3, v2, Lorg/mozilla/javascript/InterpreterData;->itsFunctionType:I

    .line 106
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v3

    iput-boolean v3, v2, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    .line 107
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 108
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lorg/mozilla/javascript/InterpreterData;->itsName:Ljava/lang/String;

    .line 110
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->isGenerator()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 111
    const/16 v2, -0x45

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 112
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getBaseLineno()I

    move-result v2

    const v3, 0xffff

    and-int/2addr v2, v3

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 114
    :cond_1
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->isInStrictMode()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 115
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-boolean v0, v2, Lorg/mozilla/javascript/InterpreterData;->isStrict:Z

    .line 117
    :cond_2
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->isES6Generator()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 118
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-boolean v0, v2, Lorg/mozilla/javascript/InterpreterData;->isES6Generator:Z

    .line 121
    :cond_3
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->generateICodeFromTree(Lorg/mozilla/javascript/Node;)V

    .line 122
    return-void
.end method

.method private generateICodeFromTree(Lorg/mozilla/javascript/Node;)V
    .locals 7
    .param p1, "tree"    # Lorg/mozilla/javascript/Node;

    .line 125
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->generateNestedFunctions()V

    .line 127
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->generateRegExpLiterals()V

    .line 129
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->generateTemplateLiterals()V

    .line 131
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 132
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->fixLabelGotos()V

    .line 134
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsFunctionType:I

    if-nez v1, :cond_0

    .line 135
    const/16 v1, 0x46

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 138
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    array-length v1, v1

    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    if-eq v1, v2, :cond_1

    .line 141
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    new-array v1, v1, [B

    .line 142
    .local v1, "tmp":[B
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    invoke-static {v2, v0, v1, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 143
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 145
    .end local v1    # "tmp":[B
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 146
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    goto :goto_1

    .line 148
    :cond_2
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    iput-object v3, v1, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    .line 149
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->strings:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 150
    .local v3, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 151
    .local v4, "str":Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 152
    .local v5, "index":I
    iget-object v6, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v6, v6, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    aget-object v6, v6, v5

    if-eqz v6, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 153
    :cond_3
    iget-object v6, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v6, v6, Lorg/mozilla/javascript/InterpreterData;->itsStringTable:[Ljava/lang/String;

    aput-object v4, v6, v5

    .line 154
    .end local v3    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v4    # "str":Ljava/lang/String;
    .end local v5    # "index":I
    goto :goto_0

    .line 156
    :cond_4
    :goto_1
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    if-nez v1, :cond_5

    .line 157
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    goto :goto_2

    .line 158
    :cond_5
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    array-length v1, v1

    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    if-eq v1, v3, :cond_6

    .line 159
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    new-array v1, v1, [D

    .line 160
    .local v1, "tmp":[D
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    iget v4, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    invoke-static {v3, v0, v1, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 161
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v3, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    .line 163
    .end local v1    # "tmp":[D
    :cond_6
    :goto_2
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    if-nez v1, :cond_7

    .line 164
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    goto :goto_4

    .line 166
    :cond_7
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    new-array v2, v2, [Ljava/math/BigInteger;

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    .line 167
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->bigInts:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 168
    .local v2, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/math/BigInteger;Ljava/lang/Integer;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/math/BigInteger;

    .line 169
    .local v3, "bigInt":Ljava/math/BigInteger;
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 170
    .local v4, "index":I
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v5, v5, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    aget-object v5, v5, v4

    if-eqz v5, :cond_8

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 171
    :cond_8
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v5, v5, Lorg/mozilla/javascript/InterpreterData;->itsBigIntTable:[Ljava/math/BigInteger;

    aput-object v3, v5, v4

    .line 172
    .end local v2    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/math/BigInteger;Ljava/lang/Integer;>;"
    .end local v3    # "bigInt":Ljava/math/BigInteger;
    .end local v4    # "index":I
    goto :goto_3

    .line 174
    :cond_9
    :goto_4
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    if-eqz v1, :cond_a

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    array-length v1, v1

    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    if-eq v1, v2, :cond_a

    .line 175
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    new-array v1, v1, [I

    .line 176
    .local v1, "tmp":[I
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    iget v3, p0, Lorg/mozilla/javascript/CodeGenerator;->exceptionTableTop:I

    invoke-static {v2, v0, v1, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 177
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsExceptionTable:[I

    .line 180
    .end local v1    # "tmp":[I
    :cond_a
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarCount()I

    move-result v2

    iput v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsMaxVars:I

    .line 183
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsMaxVars:I

    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsMaxLocals:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsMaxStack:I

    add-int/2addr v2, v3

    iput v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsMaxFrameArray:I

    .line 185
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarNames()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->argNames:[Ljava/lang/String;

    .line 186
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarConst()[Z

    move-result-object v2

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->argIsConst:[Z

    .line 187
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamCount()I

    move-result v2

    iput v2, v1, Lorg/mozilla/javascript/InterpreterData;->argCount:I

    .line 188
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->hasRestParameter()Z

    move-result v2

    iput-boolean v2, v1, Lorg/mozilla/javascript/InterpreterData;->argsHasRest:Z

    .line 189
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getDefaultParams()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_b

    const/4 v0, 0x1

    :cond_b
    iput-boolean v0, v1, Lorg/mozilla/javascript/InterpreterData;->argsHasDefaults:Z

    .line 191
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getRawSourceStart()I

    move-result v1

    iput v1, v0, Lorg/mozilla/javascript/InterpreterData;->rawSourceStart:I

    .line 192
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getRawSourceEnd()I

    move-result v1

    iput v1, v0, Lorg/mozilla/javascript/InterpreterData;->rawSourceEnd:I

    .line 194
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_c

    .line 195
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/InterpreterData;->literalIds:[Ljava/lang/Object;

    .line 199
    :cond_c
    return-void
.end method

.method private generateNestedFunctions()V
    .locals 8

    .line 202
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v0

    .line 203
    .local v0, "functionCount":I
    if-nez v0, :cond_0

    return-void

    .line 205
    :cond_0
    new-array v1, v0, [Lorg/mozilla/javascript/InterpreterData;

    .line 206
    .local v1, "array":[Lorg/mozilla/javascript/InterpreterData;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v0, :cond_2

    .line 207
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v3

    .line 208
    .local v3, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    new-instance v4, Lorg/mozilla/javascript/CodeGenerator;

    invoke-direct {v4}, Lorg/mozilla/javascript/CodeGenerator;-><init>()V

    .line 209
    .local v4, "gen":Lorg/mozilla/javascript/CodeGenerator;
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    iput-object v5, v4, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 210
    iput-object v3, v4, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 211
    new-instance v5, Lorg/mozilla/javascript/InterpreterData;

    iget-object v6, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    invoke-direct {v5, v6}, Lorg/mozilla/javascript/InterpreterData;-><init>(Lorg/mozilla/javascript/InterpreterData;)V

    iput-object v5, v4, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    .line 212
    invoke-direct {v4}, Lorg/mozilla/javascript/CodeGenerator;->generateFunctionICode()V

    .line 213
    iget-object v5, v4, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    aput-object v5, v1, v2

    .line 215
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/FunctionNode;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 216
    .local v5, "fnParent":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v6, v5, Lorg/mozilla/javascript/ast/AstRoot;

    if-nez v6, :cond_1

    instance-of v6, v5, Lorg/mozilla/javascript/ast/Scope;

    if-nez v6, :cond_1

    instance-of v6, v5, Lorg/mozilla/javascript/ast/Block;

    if-nez v6, :cond_1

    .line 219
    iget-object v6, v4, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    const/4 v7, 0x1

    iput-boolean v7, v6, Lorg/mozilla/javascript/InterpreterData;->declaredAsFunctionExpression:Z

    .line 206
    .end local v3    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local v4    # "gen":Lorg/mozilla/javascript/CodeGenerator;
    .end local v5    # "fnParent":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 222
    .end local v2    # "i":I
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsNestedFunctions:[Lorg/mozilla/javascript/InterpreterData;

    .line 223
    return-void
.end method

.method private generateRegExpLiterals()V
    .locals 8

    .line 226
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpCount()I

    move-result v0

    .line 227
    .local v0, "N":I
    if-nez v0, :cond_0

    return-void

    .line 229
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v1

    .line 230
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->checkRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v2

    .line 231
    .local v2, "rep":Lorg/mozilla/javascript/RegExpProxy;
    new-array v3, v0, [Ljava/lang/Object;

    .line 232
    .local v3, "array":[Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-eq v4, v0, :cond_1

    .line 233
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v5, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpString(I)Ljava/lang/String;

    move-result-object v5

    .line 234
    .local v5, "string":Ljava/lang/String;
    iget-object v6, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v6, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpFlags(I)Ljava/lang/String;

    move-result-object v6

    .line 235
    .local v6, "flags":Ljava/lang/String;
    invoke-interface {v2, v1, v5, v6}, Lorg/mozilla/javascript/RegExpProxy;->compileRegExp(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    aput-object v7, v3, v4

    .line 232
    .end local v5    # "string":Ljava/lang/String;
    .end local v6    # "flags":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 237
    .end local v4    # "i":I
    :cond_1
    iget-object v4, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v3, v4, Lorg/mozilla/javascript/InterpreterData;->itsRegExpLiterals:[Ljava/lang/Object;

    .line 238
    return-void
.end method

.method private generateTemplateLiterals()V
    .locals 10

    .line 241
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralCount()I

    move-result v0

    .line 242
    .local v0, "N":I
    if-nez v0, :cond_0

    return-void

    .line 244
    :cond_0
    new-array v1, v0, [Ljava/lang/Object;

    .line 245
    .local v1, "array":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v0, :cond_2

    .line 246
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralStrings(I)Ljava/util/List;

    move-result-object v3

    .line 247
    .local v3, "strings":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/TemplateCharacters;>;"
    const/4 v4, 0x0

    .line 248
    .local v4, "j":I
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    .line 249
    .local v5, "values":[Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/ast/TemplateCharacters;

    .line 250
    .local v7, "s":Lorg/mozilla/javascript/ast/TemplateCharacters;
    add-int/lit8 v8, v4, 0x1

    .end local v4    # "j":I
    .local v8, "j":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getValue()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v5, v4

    .line 251
    add-int/lit8 v4, v8, 0x1

    .end local v8    # "j":I
    .restart local v4    # "j":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getRawValue()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v5, v8

    .line 252
    .end local v7    # "s":Lorg/mozilla/javascript/ast/TemplateCharacters;
    goto :goto_1

    .line 253
    :cond_1
    aput-object v5, v1, v2

    .line 245
    .end local v3    # "strings":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/TemplateCharacters;>;"
    .end local v4    # "j":I
    .end local v5    # "values":[Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 255
    .end local v2    # "i":I
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsTemplateLiterals:[Ljava/lang/Object;

    .line 256
    return-void
.end method

.method private getDoubleIndex(D)I
    .locals 4
    .param p1, "num"    # D

    .line 1662
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    .line 1663
    .local v0, "index":I
    if-nez v0, :cond_0

    .line 1664
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    const/16 v2, 0x40

    new-array v2, v2, [D

    iput-object v2, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    goto :goto_0

    .line 1665
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    array-length v1, v1

    if-ne v1, v0, :cond_1

    .line 1666
    mul-int/lit8 v1, v0, 0x2

    new-array v1, v1, [D

    .line 1667
    .local v1, "na":[D
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1668
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v1, v2, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    .line 1670
    .end local v1    # "na":[D
    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsDoubleTable:[D

    aput-wide p1, v1, v0

    .line 1671
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/mozilla/javascript/CodeGenerator;->doubleTableTop:I

    .line 1672
    return v0
.end method

.method private static getLocalBlockRef(Lorg/mozilla/javascript/Node;)I
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/Node;

    .line 1508
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/Node;

    .line 1509
    .local v0, "localBlock":Lorg/mozilla/javascript/Node;
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v1

    return v1
.end method

.method private getTargetLabel(Lorg/mozilla/javascript/Node;)I
    .locals 5
    .param p1, "target"    # Lorg/mozilla/javascript/Node;

    .line 1513
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->labelId()I

    move-result v0

    .line 1514
    .local v0, "label":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1515
    return v0

    .line 1517
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTableTop:I

    .line 1518
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    if-eqz v2, :cond_1

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    array-length v2, v2

    if-ne v0, v2, :cond_3

    .line 1519
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    if-nez v2, :cond_2

    .line 1520
    const/16 v2, 0x20

    new-array v2, v2, [I

    iput-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    goto :goto_0

    .line 1522
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [I

    .line 1523
    .local v2, "tmp":[I
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1524
    iput-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    .line 1527
    .end local v2    # "tmp":[I
    :cond_3
    :goto_0
    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTableTop:I

    .line 1528
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    aput v1, v2, v0

    .line 1530
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->labelId(I)V

    .line 1531
    return v0
.end method

.method private increaseICodeCapacity(I)[B
    .locals 5
    .param p1, "extraSize"    # I

    .line 1815
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v0, v0, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    array-length v0, v0

    .line 1816
    .local v0, "capacity":I
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1817
    .local v1, "top":I
    add-int v2, v1, p1

    if-le v2, v0, :cond_1

    .line 1818
    mul-int/lit8 v0, v0, 0x2

    .line 1819
    add-int v2, v1, p1

    if-le v2, v0, :cond_0

    .line 1820
    add-int v0, v1, p1

    .line 1822
    :cond_0
    new-array v2, v0, [B

    .line 1823
    .local v2, "array":[B
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v3, v3, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1824
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput-object v2, v3, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1825
    return-object v2

    .line 1817
    .end local v2    # "array":[B
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2
.end method

.method static synthetic lambda$visitObjectLiteral$0(Ljava/lang/Object;)Z
    .locals 1
    .param p0, "id"    # Ljava/lang/Object;

    .line 1419
    instance-of v0, p0, Lorg/mozilla/javascript/Node;

    return v0
.end method

.method private markTargetLabel(Lorg/mozilla/javascript/Node;)V
    .locals 3
    .param p1, "target"    # Lorg/mozilla/javascript/Node;

    .line 1535
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/CodeGenerator;->getTargetLabel(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 1536
    .local v0, "label":I
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    aget v1, v1, v0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 1538
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1540
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    iget v2, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    aput v2, v1, v0

    .line 1541
    return-void
.end method

.method private releaseLocal(I)V
    .locals 1
    .param p1, "localSlot"    # I

    .line 1850
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    .line 1851
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->localTop:I

    if-eq p1, v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1852
    :cond_0
    return-void
.end method

.method private resolveForwardGoto(I)V
    .locals 2
    .param p1, "fromPC"    # I

    .line 1593
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    add-int/lit8 v1, p1, 0x3

    if-lt v0, v1, :cond_0

    .line 1594
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/CodeGenerator;->resolveGoto(II)V

    .line 1595
    return-void

    .line 1593
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private resolveGoto(II)V
    .locals 5
    .param p1, "fromPC"    # I
    .param p2, "jumpPC"    # I

    .line 1598
    sub-int v0, p2, p1

    .line 1600
    .local v0, "offset":I
    if-ltz v0, :cond_1

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1601
    :cond_1
    :goto_0
    add-int/lit8 v1, p1, 0x1

    .line 1602
    .local v1, "offsetSite":I
    int-to-short v2, v0

    if-eq v0, v2, :cond_3

    .line 1603
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->longJumps:Ljava/util/Map;

    if-nez v2, :cond_2

    .line 1604
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v2, Lorg/mozilla/javascript/InterpreterData;->longJumps:Ljava/util/Map;

    .line 1606
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->longJumps:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1607
    const/4 v0, 0x0

    .line 1609
    :cond_3
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-object v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsICode:[B

    .line 1610
    .local v2, "array":[B
    shr-int/lit8 v3, v0, 0x8

    int-to-byte v3, v3

    aput-byte v3, v2, v1

    .line 1611
    add-int/lit8 v3, v1, 0x1

    int-to-byte v4, v0

    aput-byte v4, v2, v3

    .line 1612
    return-void
.end method

.method private stackChange(I)V
    .locals 2
    .param p1, "change"    # I

    .line 1829
    if-gtz p1, :cond_0

    .line 1830
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    goto :goto_0

    .line 1832
    :cond_0
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    add-int/2addr v0, p1

    .line 1833
    .local v0, "newDepth":I
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v1, v1, Lorg/mozilla/javascript/InterpreterData;->itsMaxStack:I

    if-le v0, v1, :cond_1

    .line 1834
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput v0, v1, Lorg/mozilla/javascript/InterpreterData;->itsMaxStack:I

    .line 1836
    :cond_1
    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    .line 1838
    .end local v0    # "newDepth":I
    :goto_0
    return-void
.end method

.method private updateLineNumber(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/Node;

    .line 259
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v0

    .line 260
    .local v0, "lineno":I
    iget v1, p0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    if-eq v0, v1, :cond_1

    if-ltz v0, :cond_1

    .line 261
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v1, v1, Lorg/mozilla/javascript/InterpreterData;->firstLinePC:I

    if-gez v1, :cond_0

    .line 262
    iget-object v1, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput v0, v1, Lorg/mozilla/javascript/InterpreterData;->firstLinePC:I

    .line 264
    :cond_0
    iput v0, p0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    .line 265
    const/16 v1, -0x1f

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 266
    const v1, 0xffff

    and-int/2addr v1, v0

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 268
    :cond_1
    return-void
.end method

.method private visitArrayComprehension(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 1
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "initStmt"    # Lorg/mozilla/javascript/Node;
    .param p3, "expr"    # Lorg/mozilla/javascript/Node;

    .line 1503
    iget v0, p0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    invoke-direct {p0, p2, v0}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 1504
    const/4 v0, 0x0

    invoke-direct {p0, p3, v0}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1505
    return-void
.end method

.method private visitArrayLiteral(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 1452
    const/4 v0, 0x0

    .line 1453
    .local v0, "count":I
    move-object v1, p2

    .local v1, "n":Lorg/mozilla/javascript/Node;
    :goto_0
    if-eqz v1, :cond_0

    .line 1454
    add-int/lit8 v0, v0, 0x1

    .line 1453
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_0

    .line 1456
    .end local v1    # "n":Lorg/mozilla/javascript/Node;
    :cond_0
    const/16 v1, -0x23

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1457
    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1458
    :goto_1
    if-eqz p2, :cond_1

    .line 1459
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->visitLiteralValue(Lorg/mozilla/javascript/Node;)V

    .line 1460
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object p2

    goto :goto_1

    .line 1462
    :cond_1
    const/16 v1, 0xb

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 1463
    .local v1, "skipIndexes":[I
    if-nez v1, :cond_2

    .line 1464
    const/16 v2, 0x47

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    goto :goto_2

    .line 1466
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 1467
    .local v2, "index":I
    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1468
    const/16 v3, -0x26

    invoke-direct {p0, v3, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1470
    .end local v2    # "index":I
    :goto_2
    const/4 v2, -0x1

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1471
    return-void
.end method

.method private visitExpression(Lorg/mozilla/javascript/Node;I)V
    .locals 17
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "contextFlags"    # I

    .line 555
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    .line 556
    .local v2, "type":I
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 557
    .local v3, "child":Lorg/mozilla/javascript/Node;
    iget v4, v0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    .line 558
    .local v4, "savedStackDepth":I
    const/16 v5, 0x3c

    const/16 v7, -0x39

    const/4 v8, 0x7

    const/4 v9, 0x4

    const-string/jumbo v11, "undefined"

    const/4 v13, 0x2

    const/4 v15, 0x5

    const v16, 0xffff

    const/4 v6, -0x4

    const/4 v12, -0x1

    const/4 v14, 0x1

    const/4 v10, 0x0

    packed-switch v2, :pswitch_data_0

    .line 1172
    :pswitch_0
    invoke-static {v1}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 1154
    :pswitch_1
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1155
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1157
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1158
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1159
    iget v5, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1160
    .local v5, "end":I
    const/16 v7, -0x54

    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 1161
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1163
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1164
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1165
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1167
    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 1168
    goto/16 :goto_12

    .line 1149
    .end local v5    # "end":I
    :pswitch_2
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->visitTemplateLiteral(Lorg/mozilla/javascript/Node;)V

    .line 1150
    goto/16 :goto_12

    .line 1138
    :pswitch_3
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 1139
    .local v5, "enterWith":Lorg/mozilla/javascript/Node;
    invoke-virtual {v5}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 1140
    .local v6, "with":Lorg/mozilla/javascript/Node;
    invoke-virtual {v5}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v7

    invoke-direct {v0, v7, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1141
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1142
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1143
    invoke-virtual {v6}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v7

    invoke-direct {v0, v7, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1144
    const/4 v7, 0x3

    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1145
    goto/16 :goto_12

    .line 1054
    .end local v5    # "enterWith":Lorg/mozilla/javascript/Node;
    .end local v6    # "with":Lorg/mozilla/javascript/Node;
    :pswitch_4
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v5

    invoke-direct {v0, v1, v3, v5}, Lorg/mozilla/javascript/CodeGenerator;->visitArrayComprehension(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1055
    goto/16 :goto_12

    .line 1011
    :pswitch_5
    iget-object v5, v0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v5, v5, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v5, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1012
    :cond_0
    iget-object v5, v0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v5

    .line 1013
    .local v5, "index":I
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1014
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1015
    const/16 v6, 0xaa

    invoke-direct {v0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 1017
    .end local v5    # "index":I
    goto/16 :goto_12

    .line 922
    :pswitch_6
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    .line 923
    .local v5, "name":Ljava/lang/String;
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 924
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 925
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 926
    const/16 v6, -0x42

    invoke-direct {v0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 927
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 929
    .end local v5    # "name":Ljava/lang/String;
    goto/16 :goto_12

    .line 1103
    :pswitch_7
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 1104
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1105
    const/16 v5, -0x3c

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1106
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1107
    iget v5, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1108
    .local v5, "queryPC":I
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v6

    invoke-direct {v0, v6, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1109
    const/16 v6, -0x3d

    invoke-direct {v0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addBackwardGoto(II)V

    .line 1111
    .end local v5    # "queryPC":I
    goto/16 :goto_12

    .line 601
    :pswitch_8
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 602
    goto/16 :goto_12

    .line 933
    :pswitch_9
    const/4 v6, -0x1

    .line 936
    .local v6, "index":I
    iget-boolean v7, v0, Lorg/mozilla/javascript/CodeGenerator;->itsInFunctionFlag:Z

    if-eqz v7, :cond_1

    iget-object v7, v0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v7, v7, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-nez v7, :cond_1

    .line 937
    iget-object v7, v0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v7, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v6

    .line 938
    :cond_1
    if-ne v6, v12, :cond_2

    .line 939
    const/16 v5, -0xe

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v5, v7}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 940
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    goto :goto_0

    .line 942
    :cond_2
    invoke-direct {v0, v5, v6}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 943
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 944
    const/16 v5, 0x20

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 947
    .end local v6    # "index":I
    :goto_0
    goto/16 :goto_12

    .line 561
    :pswitch_a
    invoke-virtual {v1, v14}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v5

    .line 562
    .local v5, "fnIndex":I
    iget-object v6, v0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v6

    .line 564
    .local v6, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v7

    if-eq v7, v13, :cond_4

    .line 565
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v7

    if-ne v7, v9, :cond_3

    goto :goto_1

    .line 566
    :cond_3
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v7

    throw v7

    .line 568
    :cond_4
    :goto_1
    const/16 v7, -0x17

    invoke-direct {v0, v7, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 569
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/FunctionNode;->isMethodDefinition()Z

    move-result v7

    if-eqz v7, :cond_5

    .line 570
    const/16 v7, -0x25

    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 572
    :cond_5
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 574
    .end local v5    # "fnIndex":I
    .end local v6    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    goto/16 :goto_12

    .line 958
    :pswitch_b
    invoke-direct {v0, v1, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitIncDec(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 959
    goto/16 :goto_12

    .line 668
    :pswitch_c
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 669
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 670
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 671
    iget v5, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 672
    .local v5, "afterSecondJumpStart":I
    const/16 v7, 0x76

    if-ne v2, v7, :cond_6

    goto :goto_2

    :cond_6
    const/4 v8, 0x6

    .line 673
    .local v8, "jump":I
    :goto_2
    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 674
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 675
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 676
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 677
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 679
    and-int/lit8 v6, p2, 0x1

    invoke-direct {v0, v3, v6}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 680
    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 682
    .end local v5    # "afterSecondJumpStart":I
    .end local v8    # "jump":I
    goto/16 :goto_12

    .line 686
    :pswitch_d
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 687
    .local v5, "ifThen":Lorg/mozilla/javascript/Node;
    invoke-virtual {v5}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 688
    .local v6, "ifElse":Lorg/mozilla/javascript/Node;
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 689
    iget v7, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 690
    .local v7, "elseJumpStart":I
    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 691
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 693
    and-int/lit8 v8, p2, 0x1

    invoke-direct {v0, v5, v8}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 694
    iget v8, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 695
    .local v8, "afterElseJumpStart":I
    invoke-direct {v0, v15}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 696
    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 697
    iput v4, v0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    .line 699
    and-int/lit8 v9, p2, 0x1

    invoke-direct {v0, v6, v9}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 700
    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 702
    .end local v5    # "ifThen":Lorg/mozilla/javascript/Node;
    .end local v6    # "ifElse":Lorg/mozilla/javascript/Node;
    .end local v7    # "elseJumpStart":I
    .end local v8    # "afterElseJumpStart":I
    goto/16 :goto_12

    .line 586
    :pswitch_e
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 587
    .local v5, "lastChild":Lorg/mozilla/javascript/Node;
    :goto_3
    if-eq v3, v5, :cond_7

    .line 588
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 589
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 590
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 591
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    goto :goto_3

    .line 594
    :cond_7
    and-int/lit8 v6, p2, 0x1

    invoke-direct {v0, v3, v6}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 596
    .end local v5    # "lastChild":Lorg/mozilla/javascript/Node;
    goto/16 :goto_12

    .line 1036
    :pswitch_f
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getBigInt()Ljava/math/BigInteger;

    move-result-object v5

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addBigInt(Ljava/math/BigInteger;)V

    .line 1037
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1038
    goto/16 :goto_12

    .line 1087
    :pswitch_10
    const/16 v5, 0x10

    invoke-virtual {v1, v5, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v5

    .line 1089
    .local v5, "memberTypeFlags":I
    const/4 v6, 0x0

    .line 1091
    .local v6, "childCount":I
    :cond_8
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1092
    add-int/2addr v6, v14

    .line 1093
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1094
    if-nez v3, :cond_8

    .line 1095
    invoke-direct {v0, v2, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1096
    rsub-int/lit8 v7, v6, 0x1

    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1098
    .end local v5    # "memberTypeFlags":I
    .end local v6    # "childCount":I
    goto/16 :goto_12

    .line 1116
    :pswitch_11
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1117
    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1118
    goto/16 :goto_12

    .line 1122
    :pswitch_12
    if-eqz v3, :cond_9

    .line 1123
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    goto :goto_4

    .line 1125
    :cond_9
    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1126
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1128
    :goto_4
    const/16 v5, 0x4e

    if-ne v2, v5, :cond_a

    .line 1129
    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    goto :goto_5

    .line 1131
    :cond_a
    const/16 v5, -0x49

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1133
    :goto_5
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v5

    and-int v5, v5, v16

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 1134
    goto/16 :goto_12

    .line 1058
    :pswitch_13
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1059
    const/16 v5, 0x1e

    invoke-virtual {v1, v5, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v5

    const/16 v7, 0x11

    if-ne v5, v14, :cond_b

    .line 1061
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1062
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1063
    iget v5, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1064
    .local v5, "putUndefinedLabel":I
    const/16 v8, -0x53

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 1065
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1068
    invoke-virtual {v1, v7}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-direct {v0, v2, v7}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1069
    iget v7, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 1070
    .local v7, "afterLabel":I
    invoke-direct {v0, v15}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 1073
    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 1074
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1075
    const/16 v6, 0x2c

    invoke-direct {v0, v6, v11}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1076
    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 1077
    .end local v5    # "putUndefinedLabel":I
    .end local v7    # "afterLabel":I
    goto/16 :goto_12

    .line 1078
    :cond_b
    invoke-virtual {v1, v7}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {v0, v2, v5}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1080
    goto/16 :goto_12

    .line 894
    :pswitch_14
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 895
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 896
    const/16 v5, 0x9c

    if-ne v2, v5, :cond_c

    .line 897
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 898
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 899
    const/16 v5, 0x49

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 901
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 903
    :cond_c
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 904
    const/16 v5, 0x4a

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 905
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 906
    goto/16 :goto_12

    .line 826
    :pswitch_15
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 827
    const/16 v5, 0x1e

    invoke-virtual {v1, v5, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v5

    if-ne v5, v14, :cond_d

    .line 829
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 830
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 833
    iget v5, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 834
    .local v5, "afterLabel":I
    const/16 v8, -0x53

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 835
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 838
    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 840
    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 841
    .end local v5    # "afterLabel":I
    goto/16 :goto_12

    .line 842
    :cond_d
    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 844
    goto/16 :goto_12

    .line 1050
    :pswitch_16
    invoke-direct {v0, v1, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitLiteral(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1051
    goto/16 :goto_12

    .line 1031
    :pswitch_17
    invoke-static {v1}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v5

    invoke-direct {v0, v2, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1032
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1033
    goto/16 :goto_12

    .line 1001
    :pswitch_18
    iget-object v5, v0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v5, v5, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v5, :cond_e

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1002
    :cond_e
    iget-object v5, v0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v5

    .line 1003
    .local v5, "index":I
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1004
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1005
    const/16 v6, 0x3d

    invoke-direct {v0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 1007
    .end local v5    # "index":I
    goto/16 :goto_12

    .line 992
    :pswitch_19
    iget-object v6, v0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v6, v6, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v6, :cond_f

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 993
    :cond_f
    iget-object v6, v0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v6, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v6

    .line 994
    .local v6, "index":I
    invoke-direct {v0, v5, v6}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 995
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 997
    .end local v6    # "index":I
    goto/16 :goto_12

    .line 578
    :pswitch_1a
    invoke-static {v1}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v5

    .line 579
    .local v5, "localIndex":I
    const/16 v6, 0x3b

    invoke-direct {v0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 580
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 582
    .end local v5    # "localIndex":I
    goto/16 :goto_12

    .line 1042
    :pswitch_1b
    invoke-virtual {v1, v9}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v5

    .line 1043
    .local v5, "index":I
    const/16 v6, 0x35

    invoke-direct {v0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1044
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1046
    .end local v5    # "index":I
    goto/16 :goto_12

    .line 1025
    :pswitch_1c
    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1026
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1027
    goto/16 :goto_12

    .line 963
    :pswitch_1d
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v5

    .line 964
    .local v5, "num":D
    double-to-int v7, v5

    .line 965
    .local v7, "inum":I
    int-to-double v8, v7

    cmpl-double v8, v8, v5

    if-nez v8, :cond_13

    .line 966
    if-nez v7, :cond_10

    .line 967
    const/16 v8, -0x3a

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 969
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    div-double/2addr v8, v5

    const-wide/16 v10, 0x0

    cmpg-double v8, v8, v10

    if-gez v8, :cond_14

    .line 970
    const/16 v8, 0x1d

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    goto :goto_6

    .line 972
    :cond_10
    if-ne v7, v14, :cond_11

    .line 973
    const/16 v8, -0x3b

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_6

    .line 974
    :cond_11
    int-to-short v8, v7

    if-ne v8, v7, :cond_12

    .line 975
    const/16 v8, -0x20

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 977
    and-int v8, v7, v16

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_6

    .line 979
    :cond_12
    const/16 v8, -0x21

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 980
    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->addInt(I)V

    goto :goto_6

    .line 983
    :cond_13
    invoke-direct {v0, v5, v6}, Lorg/mozilla/javascript/CodeGenerator;->getDoubleIndex(D)I

    move-result v8

    .line 984
    .local v8, "index":I
    const/16 v9, 0x2d

    invoke-direct {v0, v9, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 986
    .end local v8    # "index":I
    :cond_14
    :goto_6
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 988
    .end local v5    # "num":D
    .end local v7    # "inum":I
    goto/16 :goto_12

    .line 952
    :pswitch_1e
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v2, v5}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 953
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 954
    goto/16 :goto_12

    .line 872
    :pswitch_1f
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 873
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 874
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 875
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 876
    const/16 v5, 0x9a

    const/4 v6, -0x2

    if-ne v2, v5, :cond_15

    .line 877
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 878
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 879
    const/16 v5, 0x27

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 880
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 882
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 884
    :cond_15
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 885
    nop

    .line 886
    const/16 v5, 0x1f

    invoke-virtual {v1, v5, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v5

    if-ne v5, v14, :cond_16

    .line 887
    const/16 v5, 0x2a

    goto :goto_7

    .line 888
    :cond_16
    const/16 v5, 0x29

    .line 885
    :goto_7
    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 889
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 890
    goto/16 :goto_12

    .line 752
    :pswitch_20
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 753
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 754
    const/16 v5, 0x1e

    invoke-virtual {v1, v5, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v5

    if-ne v5, v14, :cond_17

    .line 755
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 756
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 757
    iget v5, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 758
    .local v5, "putUndefinedLabel":I
    const/16 v8, -0x53

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 759
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 762
    invoke-direct {v0, v3}, Lorg/mozilla/javascript/CodeGenerator;->finishGetElemGeneration(Lorg/mozilla/javascript/Node;)V

    .line 763
    iget v7, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 764
    .local v7, "afterLabel":I
    invoke-direct {v0, v15}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 767
    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 768
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 769
    const/16 v6, 0x2c

    invoke-direct {v0, v6, v11}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 770
    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 771
    .end local v5    # "putUndefinedLabel":I
    .end local v7    # "afterLabel":I
    goto/16 :goto_12

    :cond_17
    const/16 v5, 0x1f

    invoke-virtual {v1, v5, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v5

    if-ne v5, v14, :cond_18

    .line 772
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 773
    const/16 v5, 0x28

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 774
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    goto/16 :goto_12

    .line 776
    :cond_18
    invoke-direct {v0, v3}, Lorg/mozilla/javascript/CodeGenerator;->finishGetElemGeneration(Lorg/mozilla/javascript/Node;)V

    .line 778
    goto/16 :goto_12

    .line 849
    :pswitch_21
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 850
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 851
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    .line 852
    .local v5, "property":Ljava/lang/String;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 853
    const/16 v6, 0x99

    if-ne v2, v6, :cond_19

    .line 854
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 855
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 856
    const/16 v6, 0x21

    invoke-direct {v0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 858
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 860
    :cond_19
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 861
    nop

    .line 862
    const/16 v6, 0x1f

    invoke-virtual {v1, v6, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v6

    if-ne v6, v14, :cond_1a

    .line 863
    const/16 v6, 0x26

    goto :goto_8

    .line 864
    :cond_1a
    const/16 v6, 0x25

    .line 861
    :goto_8
    invoke-direct {v0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 866
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 868
    .end local v5    # "property":Ljava/lang/String;
    goto/16 :goto_12

    .line 706
    :pswitch_22
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 707
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 708
    const/16 v5, 0x1e

    invoke-virtual {v1, v5, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v5

    if-ne v5, v14, :cond_1b

    .line 710
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 711
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 712
    iget v5, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 713
    .local v5, "putUndefinedLabel":I
    const/16 v8, -0x53

    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 714
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 717
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v2, v7}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 718
    iget v7, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 719
    .restart local v7    # "afterLabel":I
    invoke-direct {v0, v15}, Lorg/mozilla/javascript/CodeGenerator;->addGotoOp(I)V

    .line 722
    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 723
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 724
    const/16 v6, 0x2c

    invoke-direct {v0, v6, v11}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 725
    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 726
    .end local v5    # "putUndefinedLabel":I
    .end local v7    # "afterLabel":I
    goto/16 :goto_12

    :cond_1b
    const/16 v5, 0x1f

    invoke-virtual {v1, v5, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v5

    if-ne v5, v14, :cond_1d

    .line 727
    nop

    .line 728
    const/16 v6, 0x21

    if-ne v2, v6, :cond_1c

    const/16 v5, 0x23

    goto :goto_9

    :cond_1c
    const/16 v5, 0x24

    .line 729
    :goto_9
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v6

    .line 727
    invoke-direct {v0, v5, v6}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    goto/16 :goto_12

    .line 731
    :cond_1d
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v2, v5}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 733
    goto/16 :goto_12

    .line 736
    :pswitch_23
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    const/16 v6, 0x36

    if-ne v5, v6, :cond_1e

    move v5, v14

    goto :goto_a

    :cond_1e
    move v5, v10

    .line 737
    .local v5, "isName":Z
    :goto_a
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 738
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 739
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 740
    const/16 v6, 0x1f

    invoke-virtual {v1, v6, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v7

    if-ne v7, v14, :cond_1f

    .line 741
    const/16 v6, -0x56

    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_b

    .line 742
    :cond_1f
    if-eqz v5, :cond_20

    .line 744
    invoke-direct {v0, v10}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_b

    .line 746
    :cond_20
    const/16 v6, 0x1f

    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 748
    :goto_b
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 749
    goto/16 :goto_12

    .line 608
    .end local v5    # "isName":Z
    :pswitch_24
    nop

    .line 609
    const/16 v5, 0x1e

    invoke-virtual {v1, v5, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v6

    if-ne v6, v14, :cond_21

    move v6, v14

    goto :goto_c

    :cond_21
    move v6, v10

    .line 610
    .local v6, "isOptionalChainingCall":Z
    :goto_c
    const/4 v7, 0x0

    .line 611
    .local v7, "completeOptionalCallJump":Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;
    if-ne v2, v5, :cond_22

    .line 612
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    goto :goto_d

    .line 614
    :cond_22
    nop

    .line 615
    invoke-direct {v0, v3, v6}, Lorg/mozilla/javascript/CodeGenerator;->generateCallFunAndThis(Lorg/mozilla/javascript/Node;Z)Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;

    move-result-object v7

    .line 616
    if-eqz v7, :cond_23

    .line 617
    invoke-static {v7}, Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;->-$$Nest$fgetputArgsAndDoCallLabel(Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;)I

    move-result v5

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 620
    :cond_23
    :goto_d
    const/4 v5, 0x0

    .line 621
    .local v5, "argCount":I
    :goto_e
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v8

    move-object v3, v8

    if-eqz v8, :cond_24

    .line 622
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 623
    add-int/lit8 v5, v5, 0x1

    goto :goto_e

    .line 625
    :cond_24
    const/16 v8, 0xa

    invoke-virtual {v1, v8, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v8

    .line 626
    .local v8, "callType":I
    const/16 v9, 0x4c

    if-eq v2, v9, :cond_26

    if-eqz v8, :cond_26

    .line 628
    const/16 v9, -0x19

    invoke-direct {v0, v9, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 629
    invoke-direct {v0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 630
    const/16 v9, 0x1e

    if-ne v2, v9, :cond_25

    goto :goto_f

    :cond_25
    move v14, v10

    :goto_f
    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 631
    iget v9, v0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    and-int v9, v9, v16

    invoke-direct {v0, v9}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_10

    .line 632
    :cond_26
    const/16 v9, 0x1f

    invoke-virtual {v1, v9, v10}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v9

    if-ne v9, v14, :cond_27

    .line 633
    const/16 v9, -0x55

    invoke-direct {v0, v9, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    goto :goto_10

    .line 638
    :cond_27
    const/16 v9, 0x2b

    if-ne v2, v9, :cond_28

    and-int/lit8 v9, p2, 0x1

    if-eqz v9, :cond_28

    iget-object v9, v0, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 640
    invoke-virtual {v9}, Lorg/mozilla/javascript/CompilerEnvirons;->isGenerateDebugInfo()Z

    move-result v9

    if-nez v9, :cond_28

    iget-boolean v9, v0, Lorg/mozilla/javascript/CodeGenerator;->itsInTryFlag:Z

    if-nez v9, :cond_28

    .line 642
    const/16 v2, -0x3e

    .line 644
    :cond_28
    invoke-direct {v0, v2, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 647
    :goto_10
    const/16 v9, 0x1e

    if-ne v2, v9, :cond_29

    .line 649
    neg-int v9, v5

    invoke-direct {v0, v9}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    goto :goto_11

    .line 653
    :cond_29
    rsub-int/lit8 v9, v5, -0x1

    invoke-direct {v0, v9}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 655
    :goto_11
    iget-object v9, v0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget v9, v9, Lorg/mozilla/javascript/InterpreterData;->itsMaxCalleeArgs:I

    if-le v5, v9, :cond_2a

    .line 656
    iget-object v9, v0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iput v5, v9, Lorg/mozilla/javascript/InterpreterData;->itsMaxCalleeArgs:I

    .line 659
    :cond_2a
    if-eqz v7, :cond_2b

    .line 660
    invoke-static {v7}, Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;->-$$Nest$fgetafterLabel(Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;)I

    move-result v9

    invoke-direct {v0, v9}, Lorg/mozilla/javascript/CodeGenerator;->resolveForwardGoto(I)V

    .line 663
    .end local v5    # "argCount":I
    .end local v6    # "isOptionalChainingCall":Z
    .end local v7    # "completeOptionalCallJump":Lorg/mozilla/javascript/CodeGenerator$CompleteOptionalCallJump;
    .end local v8    # "callType":I
    :cond_2b
    goto :goto_12

    .line 815
    :pswitch_25
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 816
    const/16 v5, 0x8b

    if-ne v2, v5, :cond_2c

    .line 817
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 818
    invoke-direct {v0, v7}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_12

    .line 820
    :cond_2c
    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 822
    goto :goto_12

    .line 802
    :pswitch_26
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 803
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 804
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 805
    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 806
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 807
    goto :goto_12

    .line 911
    :pswitch_27
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    .line 912
    .local v5, "name":Ljava/lang/String;
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 913
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 914
    invoke-direct {v0, v3, v10}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 915
    invoke-direct {v0, v2, v5}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 916
    invoke-direct {v0, v12}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 918
    .end local v5    # "name":Ljava/lang/String;
    nop

    .line 1174
    :goto_12
    add-int/lit8 v5, v4, 0x1

    iget v6, v0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    if-eq v5, v6, :cond_2d

    .line 1175
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1177
    :cond_2d
    return-void

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_27
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_25
        :pswitch_22
        :pswitch_22
        :pswitch_0
        :pswitch_0
        :pswitch_21
        :pswitch_0
        :pswitch_20
        :pswitch_0
        :pswitch_1f
        :pswitch_0
        :pswitch_24
        :pswitch_1e
        :pswitch_1d
        :pswitch_1e
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
        :pswitch_26
        :pswitch_26
        :pswitch_1b
        :pswitch_1e
        :pswitch_0
        :pswitch_0
        :pswitch_26
        :pswitch_26
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_17
        :pswitch_17
        :pswitch_1c
        :pswitch_0
        :pswitch_16
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_15
        :pswitch_24
        :pswitch_13
        :pswitch_12
        :pswitch_1c
        :pswitch_27
        :pswitch_26
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_f
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_e
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_d
        :pswitch_0
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_25
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_9
        :pswitch_8
        :pswitch_21
        :pswitch_1f
        :pswitch_0
        :pswitch_14
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_12
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private visitIncDec(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 1269
    const/16 v0, 0xd

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v0

    .line 1270
    .local v0, "incrDecrMask":I
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    .line 1272
    .local v1, "childType":I
    const/16 v2, 0x1f

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    .line 1273
    invoke-direct {p0, p1, p2, v1, v0}, Lorg/mozilla/javascript/CodeGenerator;->visitSuperIncDec(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)V

    .line 1274
    return-void

    .line 1277
    :cond_0
    sparse-switch v1, :sswitch_data_0

    .line 1325
    invoke-static {p1}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1317
    :sswitch_0
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1318
    .local v2, "ref":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1319
    const/16 v3, -0xb

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1320
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1321
    goto :goto_0

    .line 1280
    .end local v2    # "ref":Lorg/mozilla/javascript/Node;
    :sswitch_1
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    iget-boolean v2, v2, Lorg/mozilla/javascript/InterpreterData;->itsNeedsActivation:Z

    if-eqz v2, :cond_1

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1281
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v2, p2}, Lorg/mozilla/javascript/ast/ScriptNode;->getIndexForNameNode(Lorg/mozilla/javascript/Node;)I

    move-result v2

    .line 1282
    .local v2, "i":I
    const/4 v3, -0x7

    invoke-direct {p0, v3, v2}, Lorg/mozilla/javascript/CodeGenerator;->addVarOp(II)V

    .line 1283
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1284
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1285
    goto :goto_0

    .line 1289
    .end local v2    # "i":I
    :sswitch_2
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v2

    .line 1290
    .local v2, "name":Ljava/lang/String;
    const/4 v3, -0x8

    invoke-direct {p0, v3, v2}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1291
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1292
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1293
    goto :goto_0

    .line 1306
    .end local v2    # "name":Ljava/lang/String;
    :sswitch_3
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1307
    .local v2, "object":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1308
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1309
    .local v4, "index":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1310
    const/16 v3, -0xa

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1311
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1312
    const/4 v3, -0x1

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1313
    goto :goto_0

    .line 1297
    .end local v2    # "object":Lorg/mozilla/javascript/Node;
    .end local v4    # "index":Lorg/mozilla/javascript/Node;
    :sswitch_4
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1298
    .restart local v2    # "object":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1299
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    .line 1300
    .local v3, "property":Ljava/lang/String;
    const/16 v4, -0x9

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1301
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1302
    nop

    .line 1328
    .end local v2    # "object":Lorg/mozilla/javascript/Node;
    .end local v3    # "property":Ljava/lang/String;
    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_4
        0x27 -> :sswitch_3
        0x2c -> :sswitch_2
        0x3c -> :sswitch_1
        0x49 -> :sswitch_0
    .end sparse-switch
.end method

.method private visitLiteral(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 1404
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 1405
    .local v0, "type":I
    const/16 v1, 0x47

    if-ne v0, v1, :cond_0

    .line 1406
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/CodeGenerator;->visitArrayLiteral(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    goto :goto_0

    .line 1407
    :cond_0
    const/16 v1, 0x48

    if-ne v0, v1, :cond_1

    .line 1408
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/CodeGenerator;->visitObjectLiteral(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1412
    :goto_0
    return-void

    .line 1410
    :cond_1
    invoke-static {p1}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private visitLiteralValue(Lorg/mozilla/javascript/Node;)V
    .locals 4
    .param p1, "child"    # Lorg/mozilla/javascript/Node;

    .line 1474
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 1475
    .local v0, "childType":I
    const/16 v1, 0xa5

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 1476
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1477
    const/16 v1, -0x40

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1478
    :cond_0
    const/16 v1, 0xa6

    if-ne v0, v1, :cond_1

    .line 1479
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1480
    const/16 v1, -0x41

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1481
    :cond_1
    const/16 v1, 0xb1

    const/16 v3, -0x24

    if-ne v0, v1, :cond_2

    .line 1482
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1483
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_0

    .line 1485
    :cond_2
    invoke-direct {p0, p1, v2}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1486
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1488
    :goto_0
    const/4 v1, -0x1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1489
    return-void
.end method

.method private visitObjectLiteral(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 9
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 1415
    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 1416
    .local v0, "propertyIds":[Ljava/lang/Object;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    array-length v2, v0

    .line 1417
    .local v2, "count":I
    :goto_0
    const/4 v3, 0x1

    if-eqz v0, :cond_1

    .line 1419
    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lorg/mozilla/javascript/CodeGenerator$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lorg/mozilla/javascript/CodeGenerator$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v4, v3

    goto :goto_1

    :cond_1
    move v4, v1

    .line 1421
    .local v4, "hasAnyComputedProperty":Z
    :goto_1
    iget-object v5, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 1422
    .local v5, "nextLiteralIndex":I
    iget-object v6, p0, Lorg/mozilla/javascript/CodeGenerator;->literalIds:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1424
    const/16 v6, -0x22

    invoke-direct {p0, v6, v5}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1425
    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move v3, v1

    :goto_2
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 1426
    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1428
    const/4 v3, 0x0

    .line 1429
    .local v3, "i":I
    :goto_3
    if-eqz p2, :cond_5

    .line 1431
    if-nez v0, :cond_3

    const/4 v6, 0x0

    goto :goto_4

    :cond_3
    aget-object v6, v0, v3

    .line 1432
    .local v6, "propertyId":Ljava/lang/Object;
    :goto_4
    instance-of v7, v6, Lorg/mozilla/javascript/Node;

    if-eqz v7, :cond_4

    .line 1434
    move-object v7, v6

    check-cast v7, Lorg/mozilla/javascript/Node;

    .line 1435
    .local v7, "computedPropertyNode":Lorg/mozilla/javascript/Node;
    iget-object v8, v7, Lorg/mozilla/javascript/Node;->first:Lorg/mozilla/javascript/Node;

    invoke-direct {p0, v8, v1}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1436
    const/16 v8, -0x52

    invoke-direct {p0, v8}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1437
    const/4 v8, -0x1

    invoke-direct {p0, v8}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1441
    .end local v7    # "computedPropertyNode":Lorg/mozilla/javascript/Node;
    :cond_4
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/CodeGenerator;->visitLiteralValue(Lorg/mozilla/javascript/Node;)V

    .line 1442
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object p2

    .line 1443
    nop

    .end local v6    # "propertyId":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    .line 1444
    goto :goto_3

    .line 1446
    :cond_5
    const/16 v1, 0x48

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1448
    const/4 v1, -0x3

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1449
    return-void
.end method

.method private visitStatement(Lorg/mozilla/javascript/Node;I)V
    .locals 16
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "initialStackDepth"    # I

    .line 275
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    invoke-virtual {v7}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v9

    .line 276
    .local v9, "type":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 277
    .local v1, "child":Lorg/mozilla/javascript/Node;
    const/16 v10, -0x3f

    const/4 v2, -0x4

    const/4 v3, -0x5

    const/4 v4, 0x3

    const/4 v5, 0x2

    const v6, 0xffff

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, -0x1

    sparse-switch v9, :sswitch_data_0

    .line 546
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .local v2, "child":Lorg/mozilla/javascript/Node;
    invoke-static {v7}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 348
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .restart local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_0
    const/16 v2, -0x47

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 349
    move-object v2, v1

    goto/16 :goto_a

    .line 335
    :sswitch_1
    invoke-direct {v0}, Lorg/mozilla/javascript/CodeGenerator;->allocLocal()I

    move-result v2

    .line 336
    .local v2, "local":I
    invoke-virtual {v7, v5, v2}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 337
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 338
    :goto_0
    if-eqz v1, :cond_0

    .line 339
    invoke-direct {v0, v1, v8}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 340
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_0

    .line 342
    :cond_0
    invoke-direct {v0, v10, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 343
    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->releaseLocal(I)V

    .line 345
    .end local v2    # "local":I
    goto/16 :goto_b

    .line 400
    :sswitch_2
    move-object v2, v7

    check-cast v2, Lorg/mozilla/javascript/ast/Jump;

    iget-object v2, v2, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 401
    .local v2, "target":Lorg/mozilla/javascript/Node;
    const/16 v3, -0x1c

    invoke-direct {v0, v2, v3}, Lorg/mozilla/javascript/CodeGenerator;->addGoto(Lorg/mozilla/javascript/Node;I)V

    .line 403
    .end local v2    # "target":Lorg/mozilla/javascript/Node;
    move-object v2, v1

    goto/16 :goto_a

    .line 422
    :sswitch_3
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 423
    invoke-direct {v0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 424
    const/16 v4, 0x93

    if-ne v9, v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 425
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 426
    move-object v2, v1

    goto/16 :goto_a

    .line 378
    :sswitch_4
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->markTargetLabel(Lorg/mozilla/javascript/Node;)V

    .line 379
    move-object v2, v1

    goto/16 :goto_a

    .line 408
    :sswitch_5
    invoke-direct {v0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 409
    invoke-static {v7}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v2

    .line 410
    .local v2, "finallyRegister":I
    const/16 v3, -0x1d

    invoke-direct {v0, v3, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 411
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 412
    :goto_2
    if-eqz v1, :cond_2

    .line 413
    invoke-direct {v0, v1, v8}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 414
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_2

    .line 416
    :cond_2
    const/16 v3, -0x1e

    invoke-direct {v0, v3, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 418
    .end local v2    # "finallyRegister":I
    goto/16 :goto_b

    .line 314
    :sswitch_6
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 317
    :goto_3
    :sswitch_7
    if-eqz v1, :cond_11

    .line 318
    invoke-direct {v0, v1, v8}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 319
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_3

    .line 352
    :sswitch_8
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 356
    invoke-direct {v0, v1, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 357
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/Jump;

    .line 358
    .local v3, "caseNode":Lorg/mozilla/javascript/ast/Jump;
    :goto_4
    if-eqz v3, :cond_4

    .line 360
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Jump;->getType()I

    move-result v4

    const/16 v5, 0x80

    if-ne v4, v5, :cond_3

    .line 361
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Jump;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 362
    .local v4, "test":Lorg/mozilla/javascript/Node;
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 363
    invoke-direct {v0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 364
    invoke-direct {v0, v4, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 365
    const/16 v5, 0x33

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 366
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 369
    iget-object v5, v3, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    const/4 v6, -0x6

    invoke-direct {v0, v5, v6}, Lorg/mozilla/javascript/CodeGenerator;->addGoto(Lorg/mozilla/javascript/Node;I)V

    .line 370
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 359
    .end local v4    # "test":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Jump;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    move-object v3, v4

    check-cast v3, Lorg/mozilla/javascript/ast/Jump;

    goto :goto_4

    .line 360
    :cond_3
    invoke-static {v3}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 372
    .end local v3    # "caseNode":Lorg/mozilla/javascript/ast/Jump;
    :cond_4
    invoke-direct {v0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 373
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 375
    move-object v2, v1

    goto/16 :goto_a

    .line 280
    :sswitch_9
    invoke-virtual {v7, v11}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v2

    .line 281
    .local v2, "fnIndex":I
    iget-object v5, v0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v5, v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v5

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v5

    .line 288
    .local v5, "fnType":I
    if-ne v5, v4, :cond_5

    .line 289
    const/16 v4, -0x18

    invoke-direct {v0, v4, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    goto :goto_5

    .line 291
    :cond_5
    if-ne v5, v11, :cond_7

    .line 300
    :goto_5
    iget-boolean v4, v0, Lorg/mozilla/javascript/CodeGenerator;->itsInFunctionFlag:Z

    if-nez v4, :cond_6

    .line 301
    const/16 v4, -0x17

    invoke-direct {v0, v4, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 302
    invoke-direct {v0, v11}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 303
    invoke-direct {v0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 304
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 307
    .end local v2    # "fnIndex":I
    .end local v5    # "fnType":I
    :cond_6
    move-object v2, v1

    goto/16 :goto_a

    .line 292
    .restart local v2    # "fnIndex":I
    .restart local v5    # "fnType":I
    :cond_7
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 430
    .end local v2    # "fnIndex":I
    .end local v5    # "fnType":I
    :sswitch_a
    move-object v12, v7

    check-cast v12, Lorg/mozilla/javascript/ast/Jump;

    .line 431
    .local v12, "tryNode":Lorg/mozilla/javascript/ast/Jump;
    invoke-static {v12}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v5

    .line 432
    .local v5, "exceptionObjectLocal":I
    invoke-direct {v0}, Lorg/mozilla/javascript/CodeGenerator;->allocLocal()I

    move-result v6

    .line 434
    .local v6, "scopeLocal":I
    const/16 v2, -0xd

    invoke-direct {v0, v2, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 436
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .local v2, "child":Lorg/mozilla/javascript/Node;
    iget v1, v0, Lorg/mozilla/javascript/CodeGenerator;->iCodeTop:I

    .line 437
    .local v1, "tryStart":I
    iget-boolean v13, v0, Lorg/mozilla/javascript/CodeGenerator;->itsInTryFlag:Z

    .line 438
    .local v13, "savedFlag":Z
    iput-boolean v11, v0, Lorg/mozilla/javascript/CodeGenerator;->itsInTryFlag:Z

    move-object v11, v2

    .line 439
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .local v11, "child":Lorg/mozilla/javascript/Node;
    :goto_6
    if-eqz v11, :cond_8

    .line 440
    invoke-direct {v0, v11, v8}, Lorg/mozilla/javascript/CodeGenerator;->visitStatement(Lorg/mozilla/javascript/Node;I)V

    .line 441
    invoke-virtual {v11}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v11

    goto :goto_6

    .line 443
    :cond_8
    iput-boolean v13, v0, Lorg/mozilla/javascript/CodeGenerator;->itsInTryFlag:Z

    .line 445
    iget-object v14, v12, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 446
    .local v14, "catchTarget":Lorg/mozilla/javascript/Node;
    if-eqz v14, :cond_9

    .line 447
    iget-object v2, v0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    invoke-direct {v0, v14}, Lorg/mozilla/javascript/CodeGenerator;->getTargetLabel(Lorg/mozilla/javascript/Node;)I

    move-result v3

    aget v2, v2, v3

    .line 448
    .local v2, "catchStartPC":I
    const/4 v4, 0x0

    move v3, v2

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/CodeGenerator;->addExceptionHandler(IIIZII)V

    .line 456
    .end local v2    # "catchStartPC":I
    :cond_9
    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/Jump;->getFinally()Lorg/mozilla/javascript/Node;

    move-result-object v15

    .line 457
    .local v15, "finallyTarget":Lorg/mozilla/javascript/Node;
    if-eqz v15, :cond_a

    .line 458
    iget-object v2, v0, Lorg/mozilla/javascript/CodeGenerator;->labelTable:[I

    invoke-direct {v0, v15}, Lorg/mozilla/javascript/CodeGenerator;->getTargetLabel(Lorg/mozilla/javascript/Node;)I

    move-result v3

    aget v2, v2, v3

    .line 459
    .local v2, "finallyStartPC":I
    const/4 v4, 0x1

    move v3, v2

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/CodeGenerator;->addExceptionHandler(IIIZII)V

    .line 468
    .end local v2    # "finallyStartPC":I
    :cond_a
    invoke-direct {v0, v10, v6}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 469
    invoke-direct {v0, v6}, Lorg/mozilla/javascript/CodeGenerator;->releaseLocal(I)V

    .line 471
    .end local v1    # "tryStart":I
    .end local v5    # "exceptionObjectLocal":I
    .end local v6    # "scopeLocal":I
    .end local v12    # "tryNode":Lorg/mozilla/javascript/ast/Jump;
    .end local v13    # "savedFlag":Z
    .end local v14    # "catchTarget":Lorg/mozilla/javascript/Node;
    .end local v15    # "finallyTarget":Lorg/mozilla/javascript/Node;
    move-object v1, v11

    goto/16 :goto_b

    .line 529
    .end local v11    # "child":Lorg/mozilla/javascript/Node;
    .local v1, "child":Lorg/mozilla/javascript/Node;
    :sswitch_b
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .local v2, "child":Lorg/mozilla/javascript/Node;
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 530
    const/16 v1, 0x46

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 531
    goto/16 :goto_a

    .line 537
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .restart local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_c
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    invoke-direct {v0, v2, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 538
    invoke-static {v7}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v1

    invoke-direct {v0, v9, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 539
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 540
    goto/16 :goto_a

    .line 475
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .restart local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_d
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    invoke-static {v7}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v1

    .line 476
    .local v1, "localIndex":I
    const/16 v3, 0xe

    invoke-virtual {v7, v3}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v3

    .line 477
    .local v3, "scopeIndex":I
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    const/16 v5, 0x2c

    if-ne v4, v5, :cond_b

    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v4

    goto :goto_7

    :cond_b
    const-string v4, ""

    .line 478
    .local v4, "name":Ljava/lang/String;
    :goto_7
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 479
    invoke-direct {v0, v2, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 480
    invoke-direct {v0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addStringPrefix(Ljava/lang/String;)V

    .line 481
    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIndexPrefix(I)V

    .line 482
    const/16 v5, 0x3e

    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 483
    if-eqz v3, :cond_c

    goto :goto_8

    :cond_c
    move v11, v12

    :goto_8
    invoke-direct {v0, v11}, Lorg/mozilla/javascript/CodeGenerator;->addUint8(I)V

    .line 484
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 486
    .end local v1    # "localIndex":I
    .end local v3    # "scopeIndex":I
    .end local v4    # "name":Ljava/lang/String;
    move-object v1, v2

    goto/16 :goto_b

    .line 497
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .local v1, "child":Lorg/mozilla/javascript/Node;
    :sswitch_e
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 498
    const/16 v1, 0x38

    invoke-static {v7}, Lorg/mozilla/javascript/CodeGenerator;->getLocalBlockRef(Lorg/mozilla/javascript/Node;)I

    move-result v3

    invoke-direct {v0, v1, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 499
    goto/16 :goto_a

    .line 489
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .restart local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_f
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 490
    invoke-direct {v0, v2, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 491
    const/16 v1, 0x37

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 492
    iget v1, v0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    and-int/2addr v1, v6

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 493
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 494
    goto/16 :goto_a

    .line 384
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .restart local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_10
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    move-object v1, v7

    check-cast v1, Lorg/mozilla/javascript/ast/Jump;

    iget-object v1, v1, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 385
    .local v1, "target":Lorg/mozilla/javascript/Node;
    invoke-direct {v0, v2, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 386
    invoke-direct {v0, v1, v9}, Lorg/mozilla/javascript/CodeGenerator;->addGoto(Lorg/mozilla/javascript/Node;I)V

    .line 387
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 389
    .end local v1    # "target":Lorg/mozilla/javascript/Node;
    goto/16 :goto_a

    .line 393
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .local v1, "child":Lorg/mozilla/javascript/Node;
    :sswitch_11
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    move-object v1, v7

    check-cast v1, Lorg/mozilla/javascript/ast/Jump;

    iget-object v1, v1, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 394
    .local v1, "target":Lorg/mozilla/javascript/Node;
    invoke-direct {v0, v1, v9}, Lorg/mozilla/javascript/CodeGenerator;->addGoto(Lorg/mozilla/javascript/Node;I)V

    .line 396
    .end local v1    # "target":Lorg/mozilla/javascript/Node;
    goto :goto_a

    .line 502
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .local v1, "child":Lorg/mozilla/javascript/Node;
    :sswitch_12
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    invoke-direct/range {p0 .. p1}, Lorg/mozilla/javascript/CodeGenerator;->updateLineNumber(Lorg/mozilla/javascript/Node;)V

    .line 503
    const/16 v1, 0x14

    invoke-virtual {v7, v1, v12}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v1

    if-eqz v1, :cond_f

    .line 504
    if-eqz v2, :cond_e

    iget-object v1, v0, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 505
    invoke-virtual {v1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v3, 0xc8

    if-ge v1, v3, :cond_d

    goto :goto_9

    .line 511
    :cond_d
    invoke-direct {v0, v2, v11}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 512
    const/16 v1, -0x48

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 513
    iget v1, v0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    and-int/2addr v1, v6

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    .line 514
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    goto :goto_a

    .line 508
    :cond_e
    :goto_9
    const/16 v1, -0x46

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 509
    iget v1, v0, Lorg/mozilla/javascript/CodeGenerator;->lineNumber:I

    and-int/2addr v1, v6

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addUint16(I)V

    goto :goto_a

    .line 518
    :cond_f
    if-nez v2, :cond_10

    .line 519
    const/16 v1, -0x1b

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    goto :goto_a

    .line 521
    :cond_10
    invoke-direct {v0, v2, v11}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 522
    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 523
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 526
    goto :goto_a

    .line 330
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .restart local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_13
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    invoke-direct {v0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 331
    goto :goto_a

    .line 324
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .restart local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_14
    move-object v2, v1

    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    invoke-direct {v0, v2, v12}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 325
    invoke-direct {v0, v5}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 326
    invoke-direct {v0, v13}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 327
    goto :goto_a

    .line 543
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .restart local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_15
    move-object v2, v1

    .line 549
    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    .restart local v2    # "child":Lorg/mozilla/javascript/Node;
    :goto_a
    move-object v1, v2

    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    .restart local v1    # "child":Lorg/mozilla/javascript/Node;
    :cond_11
    :goto_b
    iget v2, v0, Lorg/mozilla/javascript/CodeGenerator;->stackDepth:I

    if-ne v2, v8, :cond_12

    .line 552
    return-void

    .line 550
    :cond_12
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    :sswitch_data_0
    .sparse-switch
        -0x45 -> :sswitch_15
        0x2 -> :sswitch_14
        0x3 -> :sswitch_13
        0x4 -> :sswitch_12
        0x5 -> :sswitch_11
        0x6 -> :sswitch_10
        0x7 -> :sswitch_10
        0x37 -> :sswitch_f
        0x38 -> :sswitch_e
        0x3e -> :sswitch_d
        0x3f -> :sswitch_c
        0x40 -> :sswitch_c
        0x41 -> :sswitch_c
        0x42 -> :sswitch_c
        0x46 -> :sswitch_b
        0x5a -> :sswitch_a
        0x7a -> :sswitch_9
        0x7f -> :sswitch_8
        0x88 -> :sswitch_6
        0x8a -> :sswitch_5
        0x8d -> :sswitch_6
        0x8f -> :sswitch_6
        0x90 -> :sswitch_6
        0x91 -> :sswitch_4
        0x92 -> :sswitch_6
        0x93 -> :sswitch_3
        0x94 -> :sswitch_3
        0x95 -> :sswitch_2
        0x96 -> :sswitch_7
        0x9b -> :sswitch_1
        0xae -> :sswitch_0
    .end sparse-switch
.end method

.method private visitSuperIncDec(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)V
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "child"    # Lorg/mozilla/javascript/Node;
    .param p3, "childType"    # I
    .param p4, "incrDecrMask"    # I

    .line 1333
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1336
    .local v0, "object":Lorg/mozilla/javascript/Node;
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1337
    const/4 v2, -0x1

    sparse-switch p3, :sswitch_data_0

    .line 1352
    invoke-static {p1}, Lorg/mozilla/javascript/CodeGenerator;->badTree(Lorg/mozilla/javascript/Node;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1344
    :sswitch_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1345
    .local v3, "index":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v3, v1}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1346
    const/16 v4, 0x28

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1347
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1348
    goto :goto_0

    .line 1339
    .end local v3    # "index":Lorg/mozilla/javascript/Node;
    :sswitch_1
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x23

    invoke-direct {p0, v4, v3}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1340
    nop

    .line 1357
    :goto_0
    and-int/lit8 v3, p4, 0x2

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    .line 1358
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1359
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1363
    :cond_0
    const/16 v3, 0x4f

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1364
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1365
    const/4 v3, -0x3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1368
    const/16 v3, -0x3b

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1369
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1370
    and-int/lit8 v3, p4, 0x1

    if-nez v3, :cond_1

    .line 1371
    const/16 v3, 0x15

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    goto :goto_1

    .line 1373
    :cond_1
    const/16 v3, 0x16

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1375
    :goto_1
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1378
    sparse-switch p3, :sswitch_data_1

    goto :goto_2

    .line 1387
    :sswitch_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1388
    .restart local v3    # "index":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v3, v1}, Lorg/mozilla/javascript/CodeGenerator;->visitExpression(Lorg/mozilla/javascript/Node;I)V

    .line 1390
    const/16 v1, 0x2a

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addToken(I)V

    .line 1391
    const/4 v1, -0x2

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1392
    goto :goto_2

    .line 1380
    .end local v3    # "index":Lorg/mozilla/javascript/Node;
    :sswitch_3
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x26

    invoke-direct {p0, v3, v1}, Lorg/mozilla/javascript/CodeGenerator;->addStringOp(ILjava/lang/String;)V

    .line 1382
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1383
    nop

    .line 1397
    :goto_2
    and-int/lit8 v1, p4, 0x2

    if-eqz v1, :cond_2

    .line 1398
    const/4 v1, -0x4

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->addIcode(I)V

    .line 1399
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1401
    :cond_2
    return-void

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_1
        0x27 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x21 -> :sswitch_3
        0x27 -> :sswitch_2
    .end sparse-switch
.end method

.method private visitTemplateLiteral(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/Node;

    .line 1492
    const/16 v0, 0x1b

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->getExistingIntProp(I)I

    move-result v0

    .line 1493
    .local v0, "index":I
    const/16 v1, -0x51

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/CodeGenerator;->addIndexOp(II)V

    .line 1494
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/CodeGenerator;->stackChange(I)V

    .line 1495
    return-void
.end method


# virtual methods
.method public compile(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)Lorg/mozilla/javascript/InterpreterData;
    .locals 4
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p3, "rawSource"    # Ljava/lang/String;
    .param p4, "returnFunction"    # Z

    .line 64
    iput-object p1, p0, Lorg/mozilla/javascript/CodeGenerator;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 71
    new-instance v0, Lorg/mozilla/javascript/NodeTransformer;

    invoke-direct {v0}, Lorg/mozilla/javascript/NodeTransformer;-><init>()V

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/javascript/NodeTransformer;->transform(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/CompilerEnvirons;)V

    .line 78
    if-eqz p4, :cond_0

    .line 79
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    goto :goto_0

    .line 81
    :cond_0
    iput-object p2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 84
    :goto_0
    new-instance v0, Lorg/mozilla/javascript/InterpreterData;

    .line 86
    invoke-virtual {p1}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    iget-object v2, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 87
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->getSourceName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 89
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ScriptNode;->isInStrictMode()Z

    move-result v3

    invoke-direct {v0, v1, v2, p3, v3}, Lorg/mozilla/javascript/InterpreterData;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    iput-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    .line 90
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/mozilla/javascript/InterpreterData;->topLevel:Z

    .line 92
    if-eqz p4, :cond_1

    .line 93
    invoke-direct {p0}, Lorg/mozilla/javascript/CodeGenerator;->generateFunctionICode()V

    goto :goto_1

    .line 95
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/CodeGenerator;->generateICodeFromTree(Lorg/mozilla/javascript/Node;)V

    .line 97
    :goto_1
    iget-object v0, p0, Lorg/mozilla/javascript/CodeGenerator;->itsData:Lorg/mozilla/javascript/InterpreterData;

    return-object v0
.end method
