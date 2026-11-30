.class Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;
.super Ljava/lang/Object;
.source "EcmaScriptTokenStream.java"


# static fields
.field private static final BYTE_ORDER_MARK:C = '\ufeff'

.field private static final EOF_CHAR:I = -0x1

.field private static final NUMERIC_SEPARATOR:C = '_'

.field private static final REPORT_NUMBER_FORMAT_ERROR:I = -0x2


# instance fields
.field private cursor:I

.field private dirtyLine:Z

.field private lineEndChar:I

.field lineno:I

.field private sourceCursor:I

.field private final sourceString:Ljava/lang/String;

.field private final strictMode:Z

.field private stringBuffer:[C

.field private stringBufferTop:I

.field tokenBeg:I

.field tokenEnd:I

.field private final ungetBuffer:[I

.field private ungetCursor:I


# direct methods
.method constructor <init>(Ljava/lang/String;IZ)V
    .locals 1
    .param p1, "sourceString"    # Ljava/lang/String;
    .param p2, "lineno"    # I
    .param p3, "strictMode"    # Z

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 961
    const/16 v0, 0x80

    new-array v0, v0, [C

    iput-object v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBuffer:[C

    .line 965
    const/4 v0, 0x3

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetBuffer:[I

    .line 968
    const/4 v0, -0x1

    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineEndChar:I

    .line 43
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->sourceString:Ljava/lang/String;

    .line 44
    const/4 v0, 0x0

    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->sourceCursor:I

    .line 45
    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    .line 47
    iput p2, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineno:I

    .line 48
    iput-boolean p3, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->strictMode:Z

    .line 49
    return-void
.end method

.method private addToString(I)V
    .locals 4
    .param p1, "c"    # I

    .line 842
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    .line 843
    .local v0, "n":I
    iget-object v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBuffer:[C

    array-length v1, v1

    if-ne v0, v1, :cond_0

    .line 844
    iget-object v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBuffer:[C

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [C

    .line 845
    .local v1, "tmp":[C
    iget-object v2, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBuffer:[C

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 846
    iput-object v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBuffer:[C

    .line 848
    .end local v1    # "tmp":[C
    :cond_0
    iget-object v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBuffer:[C

    int-to-char v2, p1

    aput-char v2, v1, v0

    .line 849
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    .line 850
    return-void
.end method

.method private getChar()I
    .locals 2

    .line 878
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getChar(Z)I
    .locals 1
    .param p1, "skipFormattingChars"    # Z

    .line 882
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getChar(ZZ)I
    .locals 5
    .param p1, "skipFormattingChars"    # Z
    .param p2, "ignoreLineEnd"    # Z

    .line 886
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCursor:I

    if-eqz v0, :cond_0

    .line 887
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    .line 888
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCursor:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCursor:I

    aget v0, v0, v1

    return v0

    .line 892
    :cond_0
    :goto_0
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->sourceCursor:I

    iget-object v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->sourceString:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, -0x1

    if-ne v0, v1, :cond_1

    .line 893
    return v2

    .line 895
    :cond_1
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    .line 896
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->sourceString:Ljava/lang/String;

    iget v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->sourceCursor:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->sourceCursor:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 898
    .local v0, "c":I
    const/16 v1, 0xd

    const/16 v3, 0xa

    if-nez p2, :cond_3

    iget v4, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineEndChar:I

    if-ltz v4, :cond_3

    .line 899
    iget v4, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineEndChar:I

    if-ne v4, v1, :cond_2

    if-ne v0, v3, :cond_2

    .line 900
    iput v3, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineEndChar:I

    .line 901
    goto :goto_0

    .line 903
    :cond_2
    iput v2, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineEndChar:I

    .line 904
    iget v2, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineno:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineno:I

    .line 907
    :cond_3
    const/16 v2, 0x7f

    if-gt v0, v2, :cond_5

    .line 908
    if-eq v0, v3, :cond_4

    if-ne v0, v1, :cond_8

    .line 909
    :cond_4
    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineEndChar:I

    .line 910
    const/16 v0, 0xa

    goto :goto_1

    .line 913
    :cond_5
    const v1, 0xfeff

    if-ne v0, v1, :cond_6

    .line 914
    return v0

    .line 916
    :cond_6
    if-eqz p1, :cond_7

    invoke-static {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isJSFormatChar(I)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 917
    goto :goto_0

    .line 919
    :cond_7
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 920
    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineEndChar:I

    .line 921
    const/16 v0, 0xa

    .line 924
    :cond_8
    :goto_1
    return v0
.end method

.method private getCharIgnoreLineEnd()I
    .locals 1

    .line 929
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getCharIgnoreLineEnd(Z)I
    .locals 1
    .param p1, "skipFormattingChars"    # Z

    .line 933
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar(ZZ)I

    move-result v0

    return v0
.end method

.method private getStringFromBuffer()Ljava/lang/String;
    .locals 4

    .line 837
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 838
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBuffer:[C

    const/4 v2, 0x0

    iget v3, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method private static isAlpha(I)Z
    .locals 3
    .param p0, "c"    # I

    .line 738
    const/16 v0, 0x5a

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt p0, v0, :cond_1

    .line 739
    const/16 v0, 0x41

    if-gt v0, p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 741
    :cond_1
    const/16 v0, 0x61

    if-gt v0, p0, :cond_2

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1
.end method

.method private static isDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 760
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isDigit(II)Z
    .locals 1
    .param p0, "base"    # I
    .param p1, "c"    # I

    .line 745
    const/16 v0, 0xa

    if-ne p0, v0, :cond_0

    invoke-static {p1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDigit(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    const/16 v0, 0x10

    if-ne p0, v0, :cond_1

    .line 746
    invoke-static {p1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isHexDigit(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    const/16 v0, 0x8

    if-ne p0, v0, :cond_2

    .line 747
    invoke-static {p1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isOctalDigit(I)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    const/4 v0, 0x2

    if-ne p0, v0, :cond_4

    .line 748
    invoke-static {p1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDualDigit(I)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    .line 745
    :goto_0
    return v0
.end method

.method private static isDualDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 752
    const/16 v0, 0x30

    if-eq v0, p0, :cond_1

    const/16 v0, 0x31

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static isHexDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 764
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x39

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x61

    if-gt v0, p0, :cond_1

    const/16 v0, 0x66

    if-le p0, v0, :cond_2

    :cond_1
    const/16 v0, 0x41

    if-gt v0, p0, :cond_3

    const/16 v0, 0x46

    if-gt p0, v0, :cond_3

    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isJSFormatChar(I)Z
    .locals 2
    .param p0, "c"    # I

    .line 781
    const/16 v0, 0x7f

    if-le p0, v0, :cond_0

    int-to-char v0, p0

    invoke-static {v0}, Ljava/lang/Character;->getType(C)I

    move-result v0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isJSSpace(I)Z
    .locals 4
    .param p0, "c"    # I

    .line 772
    const/16 v0, 0x7f

    const/4 v1, 0x0

    const/16 v2, 0xc

    const/4 v3, 0x1

    if-gt p0, v0, :cond_2

    .line 773
    const/16 v0, 0x20

    if-eq p0, v0, :cond_0

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    if-eq p0, v2, :cond_0

    const/16 v0, 0xb

    if-ne p0, v0, :cond_1

    :cond_0
    move v1, v3

    :cond_1
    return v1

    .line 775
    :cond_2
    const/16 v0, 0xa0

    if-eq p0, v0, :cond_3

    const v0, 0xfeff

    if-eq p0, v0, :cond_3

    int-to-char v0, p0

    .line 777
    invoke-static {v0}, Ljava/lang/Character;->getType(C)I

    move-result v0

    if-ne v0, v2, :cond_4

    :cond_3
    move v1, v3

    .line 775
    :cond_4
    return v1
.end method

.method private static isOctalDigit(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 756
    const/16 v0, 0x30

    if-gt v0, p0, :cond_0

    const/16 v0, 0x37

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private matchChar(I)Z
    .locals 2
    .param p1, "test"    # I

    .line 862
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getCharIgnoreLineEnd()I

    move-result v0

    .line 863
    .local v0, "c":I
    if-ne v0, p1, :cond_0

    .line 864
    iget v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 865
    const/4 v1, 0x1

    return v1

    .line 867
    :cond_0
    invoke-direct {p0, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 868
    const/4 v1, 0x0

    return v1
.end method

.method private peekChar()I
    .locals 1

    .line 872
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v0

    .line 873
    .local v0, "c":I
    invoke-direct {p0, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetChar(I)V

    .line 874
    return v0
.end method

.method private readDigits(II)I
    .locals 4
    .param p1, "base"    # I
    .param p2, "firstC"    # I

    .line 697
    invoke-static {p1, p2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDigit(II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 698
    invoke-direct {p0, p2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 700
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v0

    .line 701
    .local v0, "c":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 702
    return v1

    .line 706
    :cond_0
    :goto_0
    const/16 v2, 0x5f

    if-ne v0, v2, :cond_4

    .line 709
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v0

    .line 712
    const/16 v3, 0xa

    if-eq v0, v3, :cond_3

    if-ne v0, v1, :cond_1

    goto :goto_1

    .line 716
    :cond_1
    invoke-static {p1, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDigit(II)Z

    move-result v3

    if-nez v3, :cond_2

    .line 718
    invoke-direct {p0, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetChar(I)V

    .line 719
    return v2

    .line 721
    :cond_2
    invoke-direct {p0, v2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    goto :goto_0

    .line 713
    :cond_3
    :goto_1
    const/4 v1, -0x2

    return v1

    .line 722
    :cond_4
    invoke-static {p1, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDigit(II)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 723
    invoke-direct {p0, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 724
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v0

    .line 725
    if-ne v0, v1, :cond_0

    .line 726
    return v1

    .line 729
    :cond_5
    return v0

    .line 733
    .end local v0    # "c":I
    :cond_6
    return p2
.end method

.method private skipLine()V
    .locals 3

    .line 945
    nop

    :goto_0
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v0

    move v1, v0

    .local v1, "c":I
    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    const/16 v0, 0xa

    if-eq v1, v0, :cond_0

    goto :goto_0

    .line 946
    :cond_0
    invoke-direct {p0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetChar(I)V

    .line 947
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 948
    return-void
.end method

.method private stringToKeyword(Ljava/lang/String;)Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 52
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->strictMode:Z

    invoke-static {p1, v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringToKeywordForES(Ljava/lang/String;Z)Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    move-result-object v0

    return-object v0
.end method

.method private static stringToKeywordForES(Ljava/lang/String;Z)Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "isStrict"    # Z

    .line 57
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "default"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "function"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "instanceof"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "debugger"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "interface"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x28

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "yield"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "while"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1b

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "throw"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "super"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x24

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "false"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "const"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "class"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "catch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "break"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "await"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x25

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "with"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "void"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "true"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "this"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "enum"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x26

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "else"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "case"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "var"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "try"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "new"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "let"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "for"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "in"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "if"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "do"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_1f
    const-string v0, "private"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2a

    goto/16 :goto_1

    :sswitch_20
    const-string v0, "continue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto/16 :goto_1

    :sswitch_21
    const-string v0, "protected"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2b

    goto/16 :goto_1

    :sswitch_22
    const-string v0, "package"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x29

    goto/16 :goto_1

    :sswitch_23
    const-string v0, "finally"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_24
    const-string v0, "typeof"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_25
    const-string v0, "switch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto :goto_1

    :sswitch_26
    const-string v0, "static"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2d

    goto :goto_1

    :sswitch_27
    const-string v0, "implements"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x27

    goto :goto_1

    :sswitch_28
    const-string v0, "return"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto :goto_1

    :sswitch_29
    const-string v0, "public"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    goto :goto_1

    :sswitch_2a
    const-string v0, "import"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto :goto_1

    :sswitch_2b
    const-string v0, "export"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto :goto_1

    :sswitch_2c
    const-string v0, "extends"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x23

    goto :goto_1

    :sswitch_2d
    const-string v0, "delete"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    goto :goto_2

    .line 139
    :pswitch_0
    if-eqz p1, :cond_1

    .line 140
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->RESERVED:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 131
    :pswitch_1
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->RESERVED:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 125
    :pswitch_2
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->LET:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 123
    :pswitch_3
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->TRUE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 121
    :pswitch_4
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->NULL:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 119
    :pswitch_5
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->FALSE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 117
    :pswitch_6
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->YIELD:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 115
    :pswitch_7
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->WITH:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 113
    :pswitch_8
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->WHILE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 111
    :pswitch_9
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->VOID:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 109
    :pswitch_a
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->VAR:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 107
    :pswitch_b
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->TYPEOF:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 105
    :pswitch_c
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->TRY:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 103
    :pswitch_d
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->THROW:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 101
    :pswitch_e
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->THIS:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 99
    :pswitch_f
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->SWITCH:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 97
    :pswitch_10
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->RETURN:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 95
    :pswitch_11
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->NEW:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 93
    :pswitch_12
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->INSTANCEOF:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 91
    :pswitch_13
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->IN:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 89
    :pswitch_14
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->IMPORT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 87
    :pswitch_15
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->IF:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 85
    :pswitch_16
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->FUNCTION:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 83
    :pswitch_17
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->FOR:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 81
    :pswitch_18
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->FINALLY:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 79
    :pswitch_19
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->EXPORT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 77
    :pswitch_1a
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ELSE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 75
    :pswitch_1b
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->DO:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 73
    :pswitch_1c
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->DELPROP:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 71
    :pswitch_1d
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->DEFAULT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 69
    :pswitch_1e
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->DEBUGGER:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 67
    :pswitch_1f
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->CONTINUE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 65
    :pswitch_20
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->CONST:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 63
    :pswitch_21
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->CATCH:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 61
    :pswitch_22
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->CASE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 59
    :pswitch_23
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->BREAK:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    .line 144
    :cond_1
    :goto_2
    sget-object v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->EOF:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x4f997a55 -> :sswitch_2d
        -0x4dd2db67 -> :sswitch_2c
        -0x4cd6ec4c -> :sswitch_2b
        -0x469e8c5b -> :sswitch_2a
        -0x3a424d97 -> :sswitch_29
        -0x37b1c2d0 -> :sswitch_28
        -0x368fa850 -> :sswitch_27
        -0x35323192 -> :sswitch_26
        -0x350448cc -> :sswitch_25
        -0x3330496f -> :sswitch_24
        -0x32dbb67d -> :sswitch_23
        -0x301acbba -> :sswitch_22
        -0x24459452 -> :sswitch_21
        -0x21ced359 -> :sswitch_20
        -0x12beda7d -> :sswitch_1f
        0xc8b -> :sswitch_1e
        0xd1d -> :sswitch_1d
        0xd25 -> :sswitch_1c
        0x18cc9 -> :sswitch_1b
        0x1a21b -> :sswitch_1a
        0x1a9a0 -> :sswitch_19
        0x1c1bb -> :sswitch_18
        0x1c727 -> :sswitch_17
        0x2e7b30 -> :sswitch_16
        0x2f8d39 -> :sswitch_15
        0x2f9501 -> :sswitch_14
        0x33c587 -> :sswitch_13
        0x364e9e -> :sswitch_12
        0x36758e -> :sswitch_11
        0x375194 -> :sswitch_10
        0x37b0c6 -> :sswitch_f
        0x58e7956 -> :sswitch_e
        0x59a58ff -> :sswitch_d
        0x5a0eebb -> :sswitch_c
        0x5a5a978 -> :sswitch_b
        0x5a73763 -> :sswitch_a
        0x5cb1923 -> :sswitch_9
        0x68b6f7b -> :sswitch_8
        0x693a6e6 -> :sswitch_7
        0x6bdcb31 -> :sswitch_6
        0x6da5f8d -> :sswitch_5
        0x1df56d39 -> :sswitch_4
        0x20a6f421 -> :sswitch_3
        0x35c3d12c -> :sswitch_2
        0x524f73d8 -> :sswitch_1
        0x5c13d641 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private ungetChar(I)V
    .locals 3
    .param p1, "c"    # I

    .line 854
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCursor:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCursor:I

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    .line 855
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 857
    :cond_0
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCursor:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCursor:I

    aput p1, v0, v1

    .line 858
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    .line 859
    return-void
.end method

.method private ungetCharIgnoreLineEnd(I)V
    .locals 3
    .param p1, "c"    # I

    .line 937
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetBuffer:[I

    iget v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCursor:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCursor:I

    aput p1, v0, v1

    .line 938
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    .line 939
    return-void
.end method


# virtual methods
.method final getToken()Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/schabi/newpipe/extractor/exceptions/ParsingException;
        }
    .end annotation

    .line 154
    move-object/from16 v0, p0

    :cond_0
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 155
    .local v1, "c":I
    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    .line 156
    iget v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    sub-int/2addr v2, v3

    iput v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenBeg:I

    .line 157
    iget v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 158
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->EOF:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 159
    :cond_1
    const/16 v4, 0xa

    const/4 v5, 0x0

    if-ne v1, v4, :cond_2

    .line 160
    iput-boolean v5, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->dirtyLine:Z

    .line 161
    iget v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    sub-int/2addr v2, v3

    iput v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenBeg:I

    .line 162
    iget v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 163
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->EOL:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 164
    :cond_2
    invoke-static {v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isJSSpace(I)Z

    move-result v6

    if-nez v6, :cond_0

    .line 165
    const/16 v6, 0x2d

    if-eq v1, v6, :cond_3

    .line 166
    iput-boolean v3, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->dirtyLine:Z

    .line 173
    :cond_3
    iget v7, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    sub-int/2addr v7, v3

    iput v7, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenBeg:I

    .line 174
    iget v7, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v7, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 179
    const/4 v7, 0x0

    .line 180
    .local v7, "isUnicodeEscapeStart":Z
    const/16 v8, 0x75

    const/16 v9, 0x5c

    if-ne v1, v9, :cond_5

    .line 181
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 182
    if-ne v1, v8, :cond_4

    .line 183
    const/4 v10, 0x1

    .line 184
    .local v10, "identifierStart":Z
    const/4 v7, 0x1

    .line 185
    iput v5, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    goto :goto_0

    .line 187
    .end local v10    # "identifierStart":Z
    :cond_4
    const/4 v10, 0x0

    .line 188
    .restart local v10    # "identifierStart":Z
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetChar(I)V

    .line 189
    const/16 v1, 0x5c

    goto :goto_0

    .line 192
    .end local v10    # "identifierStart":Z
    :cond_5
    int-to-char v10, v1

    invoke-static {v10}, Ljava/lang/Character;->isJavaIdentifierStart(C)Z

    move-result v10

    .line 193
    .restart local v10    # "identifierStart":Z
    if-eqz v10, :cond_6

    .line 194
    iput v5, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    .line 195
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 199
    :cond_6
    :goto_0
    const-string v11, "illegal character: \'%c\'"

    const/4 v12, 0x4

    if-eqz v10, :cond_10

    .line 200
    move v3, v7

    .line 202
    .local v3, "containsEscape":Z
    :goto_1
    if-eqz v7, :cond_a

    .line 209
    const/4 v4, 0x0

    .line 210
    .local v4, "escapeVal":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    if-eq v5, v12, :cond_8

    .line 211
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 212
    invoke-static {v1, v4}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v4

    .line 214
    if-gez v4, :cond_7

    .line 215
    goto :goto_3

    .line 210
    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 218
    .end local v5    # "i":I
    :cond_8
    :goto_3
    if-ltz v4, :cond_9

    .line 221
    invoke-direct {v0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 222
    const/4 v7, 0x0

    .line 223
    .end local v4    # "escapeVal":I
    goto :goto_1

    .line 219
    .restart local v4    # "escapeVal":I
    :cond_9
    new-instance v2, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    const-string v5, "invalid unicode escape"

    invoke-direct {v2, v5}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 224
    .end local v4    # "escapeVal":I
    :cond_a
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 225
    if-ne v1, v9, :cond_c

    .line 226
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 227
    if-ne v1, v8, :cond_b

    .line 228
    const/4 v7, 0x1

    .line 229
    const/4 v3, 0x1

    goto :goto_1

    .line 231
    :cond_b
    new-instance v2, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    .line 232
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v11, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 235
    :cond_c
    if-eq v1, v2, :cond_e

    const v4, 0xfeff

    if-eq v1, v4, :cond_e

    int-to-char v4, v1

    .line 237
    invoke-static {v4}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v4

    if-nez v4, :cond_d

    .line 238
    goto :goto_4

    .line 240
    :cond_d
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    goto :goto_1

    .line 244
    :cond_e
    :goto_4
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetChar(I)V

    .line 246
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getStringFromBuffer()Ljava/lang/String;

    move-result-object v2

    .line 247
    .local v2, "str":Ljava/lang/String;
    if-nez v3, :cond_f

    .line 252
    invoke-direct {v0, v2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringToKeyword(Ljava/lang/String;)Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    move-result-object v4

    .line 253
    .local v4, "result":Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    sget-object v5, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->EOF:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    if-eq v4, v5, :cond_f

    .line 254
    return-object v4

    .line 257
    .end local v4    # "result":Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    :cond_f
    sget-object v4, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->NAME:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v4

    .line 261
    .end local v2    # "str":Ljava/lang/String;
    .end local v3    # "containsEscape":Z
    :cond_10
    invoke-static {v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDigit(I)Z

    move-result v13

    const/16 v15, 0x78

    const/16 v16, 0x2

    const/16 v14, 0x2e

    move/from16 v17, v12

    const/16 v12, 0x30

    if-nez v13, :cond_45

    if-ne v1, v14, :cond_11

    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->peekChar()I

    move-result v13

    invoke-static {v13}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDigit(I)Z

    move-result v13

    if-eqz v13, :cond_11

    goto/16 :goto_e

    .line 350
    :cond_11
    const/16 v13, 0x22

    const/16 v14, 0x60

    if-eq v1, v13, :cond_38

    const/16 v13, 0x27

    if-eq v1, v13, :cond_38

    if-ne v1, v14, :cond_12

    goto/16 :goto_7

    .line 488
    :cond_12
    const/16 v4, 0x3e

    const/16 v5, 0x2a

    const/16 v8, 0x3d

    sparse-switch v1, :sswitch_data_0

    .line 687
    new-instance v2, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v11, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 657
    :sswitch_0
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->BITNOT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 498
    :sswitch_1
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->RC:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 513
    :sswitch_2
    const/16 v2, 0x7c

    invoke-direct {v0, v2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 514
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->OR:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 515
    :cond_13
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 516
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_BITOR:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 518
    :cond_14
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->BITOR:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 496
    :sswitch_3
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->LC:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 522
    :sswitch_4
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 523
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_BITXOR:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 525
    :cond_15
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->BITXOR:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 494
    :sswitch_5
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->RB:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 492
    :sswitch_6
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->LB:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 506
    :sswitch_7
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->HOOK:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 582
    :sswitch_8
    invoke-direct {v0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 583
    invoke-direct {v0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 584
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 585
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_URSH:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 587
    :cond_16
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->URSH:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 589
    :cond_17
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_18

    .line 590
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_RSH:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 592
    :cond_18
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->RSH:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 594
    :cond_19
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 595
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->GE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 597
    :cond_1a
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->GT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 537
    :sswitch_9
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 538
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 539
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->SHEQ:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 541
    :cond_1b
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->EQ:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 542
    :cond_1c
    invoke-direct {v0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 543
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ARROW:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 545
    :cond_1d
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 559
    :sswitch_a
    const/16 v2, 0x21

    invoke-direct {v0, v2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 560
    invoke-direct {v0, v6}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 561
    invoke-direct {v0, v6}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 562
    iget v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x4

    iput v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenBeg:I

    .line 563
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->skipLine()V

    .line 564
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->COMMENT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 566
    :cond_1e
    invoke-direct {v0, v6}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 568
    :cond_1f
    const/16 v2, 0x21

    invoke-direct {v0, v2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 570
    :cond_20
    const/16 v2, 0x3c

    invoke-direct {v0, v2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 571
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 572
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_LSH:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 574
    :cond_21
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->LSH:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 576
    :cond_22
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 577
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->LE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 579
    :cond_23
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->LT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 490
    :sswitch_b
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->SEMI:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 508
    :sswitch_c
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->COLON:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 614
    :sswitch_d
    const/16 v4, 0x2f

    invoke-direct {v0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v6

    if-eqz v6, :cond_24

    .line 615
    iget v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    add-int/lit8 v2, v2, -0x2

    iput v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenBeg:I

    .line 616
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->skipLine()V

    .line 617
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->COMMENT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 620
    :cond_24
    invoke-direct {v0, v5}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v6

    if-eqz v6, :cond_29

    .line 621
    const/4 v6, 0x0

    .line 622
    .local v6, "lookForSlash":Z
    iget v8, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    add-int/lit8 v8, v8, -0x2

    iput v8, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenBeg:I

    .line 623
    invoke-direct {v0, v5}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v8

    if-eqz v8, :cond_25

    .line 624
    const/4 v6, 0x1

    .line 627
    :cond_25
    :goto_5
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 628
    if-eq v1, v2, :cond_28

    .line 631
    if-ne v1, v5, :cond_26

    .line 632
    const/4 v6, 0x1

    goto :goto_5

    .line 633
    :cond_26
    if-ne v1, v4, :cond_27

    .line 634
    if-eqz v6, :cond_25

    .line 635
    iget v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 636
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->COMMENT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 639
    :cond_27
    const/4 v6, 0x0

    .line 640
    iget v8, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v8, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    goto :goto_5

    .line 629
    :cond_28
    iget v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    sub-int/2addr v2, v3

    iput v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 630
    new-instance v2, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    const-string v3, "unterminated comment"

    invoke-direct {v2, v3}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 645
    .end local v6    # "lookForSlash":Z
    :cond_29
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 646
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_DIV:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 648
    :cond_2a
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->DIV:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 510
    :sswitch_e
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->DOT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 669
    :sswitch_f
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->SUB:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    .line 670
    .local v2, "t":Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v5

    if-eqz v5, :cond_2b

    .line 671
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_SUB:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    goto :goto_6

    .line 672
    :cond_2b
    invoke-direct {v0, v6}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 673
    iget-boolean v5, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->dirtyLine:Z

    if-nez v5, :cond_2c

    .line 676
    invoke-direct {v0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 677
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->skipLine()V

    .line 678
    sget-object v3, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->COMMENT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v3

    .line 681
    :cond_2c
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->DEC:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    .line 683
    :cond_2d
    :goto_6
    iput-boolean v3, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->dirtyLine:Z

    .line 684
    return-object v2

    .line 504
    .end local v2    # "t":Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    :sswitch_10
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->COMMA:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 660
    :sswitch_11
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 661
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_ADD:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 662
    :cond_2e
    const/16 v2, 0x2b

    invoke-direct {v0, v2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 663
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->INC:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 665
    :cond_2f
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ADD:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 600
    :sswitch_12
    invoke-direct {v0, v5}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 601
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 602
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_EXP:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 604
    :cond_30
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->EXP:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 607
    :cond_31
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 608
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_MUL:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 610
    :cond_32
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->MUL:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 502
    :sswitch_13
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->RP:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 500
    :sswitch_14
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->LP:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 528
    :sswitch_15
    const/16 v2, 0x26

    invoke-direct {v0, v2}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_33

    .line 529
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->AND:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 530
    :cond_33
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_34

    .line 531
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_BITAND:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 533
    :cond_34
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->BITAND:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 651
    :sswitch_16
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_35

    .line 652
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_MOD:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 654
    :cond_35
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->MOD:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 549
    :sswitch_17
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 550
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->matchChar(I)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 551
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->SHNE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 553
    :cond_36
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->NE:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 555
    :cond_37
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->NOT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v2

    .line 357
    :cond_38
    :goto_7
    move v3, v1

    .line 358
    .local v3, "quoteChar":I
    iput v5, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    .line 360
    invoke-direct {v0, v5}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getCharIgnoreLineEnd(Z)I

    move-result v1

    .line 362
    :goto_8
    if-eq v1, v3, :cond_43

    .line 363
    const/4 v6, 0x0

    .line 364
    .local v6, "unterminated":Z
    if-ne v1, v2, :cond_39

    .line 365
    const/4 v6, 0x1

    goto :goto_9

    .line 366
    :cond_39
    if-ne v1, v4, :cond_3a

    .line 367
    iget v11, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineEndChar:I

    sparse-switch v11, :sswitch_data_1

    goto :goto_9

    .line 375
    :sswitch_18
    iget v1, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->lineEndChar:I

    .line 376
    goto :goto_9

    .line 370
    :sswitch_19
    const/4 v6, 0x1

    .line 371
    nop

    .line 382
    :cond_3a
    :goto_9
    if-nez v6, :cond_42

    .line 386
    if-ne v1, v9, :cond_40

    .line 390
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 391
    sparse-switch v1, :sswitch_data_2

    .line 462
    move/from16 v8, v17

    if-gt v12, v1, :cond_41

    const/16 v2, 0x38

    if-ge v1, v2, :cond_41

    .line 463
    add-int/lit8 v11, v1, -0x30

    .line 464
    .local v11, "val":I
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 465
    if-gt v12, v1, :cond_3f

    if-ge v1, v2, :cond_3f

    .line 466
    mul-int/lit8 v13, v11, 0x8

    add-int/2addr v13, v1

    add-int/lit8 v11, v13, -0x30

    .line 467
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 468
    if-gt v12, v1, :cond_3f

    if-ge v1, v2, :cond_3f

    const/16 v2, 0x1f

    if-gt v11, v2, :cond_3f

    .line 471
    mul-int/lit8 v2, v11, 0x8

    add-int/2addr v2, v1

    add-int/lit8 v11, v2, -0x30

    .line 472
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    goto/16 :goto_b

    .line 437
    .end local v11    # "val":I
    :sswitch_1a
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 438
    invoke-static {v1, v5}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v11

    .line 439
    .local v11, "escapeVal":I
    if-gez v11, :cond_3b

    .line 440
    invoke-direct {v0, v15}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 441
    goto :goto_8

    .line 443
    :cond_3b
    move v13, v1

    .line 444
    .local v13, "c1":I
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 445
    invoke-static {v1, v11}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v11

    .line 446
    if-gez v11, :cond_3c

    .line 447
    invoke-direct {v0, v15}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 448
    invoke-direct {v0, v13}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 449
    goto :goto_8

    .line 452
    :cond_3c
    move v1, v11

    .line 453
    move/from16 v8, v17

    goto/16 :goto_c

    .line 411
    .end local v11    # "escapeVal":I
    .end local v13    # "c1":I
    :sswitch_1b
    const/16 v1, 0xb

    .line 412
    move/from16 v8, v17

    goto :goto_c

    .line 418
    :sswitch_1c
    iget v11, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    .line 419
    .local v11, "escapeStart":I
    invoke-direct {v0, v8}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 420
    const/4 v13, 0x0

    .line 421
    .local v13, "escapeVal":I
    const/16 v16, 0x0

    move/from16 v2, v16

    .local v2, "i":I
    :goto_a
    move/from16 v8, v17

    if-eq v2, v8, :cond_3e

    .line 422
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 423
    invoke-static {v1, v13}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v13

    .line 424
    if-gez v13, :cond_3d

    .line 425
    move/from16 v17, v8

    const/4 v2, -0x1

    const/16 v8, 0x75

    goto/16 :goto_8

    .line 427
    :cond_3d
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 421
    add-int/lit8 v2, v2, 0x1

    move/from16 v17, v8

    const/16 v8, 0x75

    goto :goto_a

    .line 431
    .end local v2    # "i":I
    :cond_3e
    iput v11, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    .line 432
    move v1, v13

    .line 433
    goto :goto_c

    .line 405
    .end local v11    # "escapeStart":I
    .end local v13    # "escapeVal":I
    :sswitch_1d
    move/from16 v8, v17

    const/16 v1, 0x9

    .line 406
    goto :goto_c

    .line 402
    :sswitch_1e
    move/from16 v8, v17

    const/16 v1, 0xd

    .line 403
    goto :goto_c

    .line 399
    :sswitch_1f
    move/from16 v8, v17

    const/16 v1, 0xa

    .line 400
    goto :goto_c

    .line 396
    :sswitch_20
    move/from16 v8, v17

    const/16 v1, 0xc

    .line 397
    goto :goto_c

    .line 393
    :sswitch_21
    move/from16 v8, v17

    const/16 v1, 0x8

    .line 394
    goto :goto_c

    .line 458
    :sswitch_22
    move/from16 v8, v17

    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 459
    const/4 v2, -0x1

    const/16 v8, 0x75

    goto/16 :goto_8

    .line 475
    .local v11, "val":I
    :cond_3f
    :goto_b
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetChar(I)V

    .line 476
    move v1, v11

    goto :goto_c

    .line 386
    .end local v11    # "val":I
    :cond_40
    move/from16 v8, v17

    .line 480
    :cond_41
    :goto_c
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 481
    invoke-direct {v0, v5}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar(Z)I

    move-result v1

    .line 482
    .end local v6    # "unterminated":Z
    move/from16 v17, v8

    const/4 v2, -0x1

    const/16 v8, 0x75

    goto/16 :goto_8

    .line 383
    .restart local v6    # "unterminated":Z
    :cond_42
    new-instance v2, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    const-string v4, "unterminated string literal"

    invoke-direct {v2, v4}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 484
    .end local v6    # "unterminated":Z
    :cond_43
    iget v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v2, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 485
    if-ne v3, v14, :cond_44

    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->TEMPLATE_LITERAL:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    goto :goto_d

    :cond_44
    sget-object v2, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->STRING:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    :goto_d
    return-object v2

    .line 262
    .end local v3    # "quoteChar":I
    :cond_45
    :goto_e
    iput v5, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    .line 263
    const/16 v2, 0xa

    .line 264
    .local v2, "base":I
    const/4 v3, 0x0

    .line 266
    .local v3, "isOldOctal":Z
    if-ne v1, v12, :cond_4d

    .line 267
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 268
    if-eq v1, v15, :cond_4c

    const/16 v5, 0x58

    if-ne v1, v5, :cond_46

    goto :goto_11

    .line 271
    :cond_46
    const/16 v5, 0x6f

    if-eq v1, v5, :cond_4b

    const/16 v5, 0x4f

    if-ne v1, v5, :cond_47

    goto :goto_10

    .line 274
    :cond_47
    const/16 v5, 0x62

    if-eq v1, v5, :cond_4a

    const/16 v5, 0x42

    if-ne v1, v5, :cond_48

    goto :goto_f

    .line 277
    :cond_48
    invoke-static {v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDigit(I)Z

    move-result v5

    if-eqz v5, :cond_49

    .line 278
    const/16 v2, 0x8

    .line 279
    const/4 v3, 0x1

    goto :goto_12

    .line 281
    :cond_49
    invoke-direct {v0, v12}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    goto :goto_12

    .line 275
    :cond_4a
    :goto_f
    const/4 v2, 0x2

    .line 276
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    goto :goto_12

    .line 272
    :cond_4b
    :goto_10
    const/16 v2, 0x8

    .line 273
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    goto :goto_12

    .line 269
    :cond_4c
    :goto_11
    const/16 v2, 0x10

    .line 270
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 285
    :cond_4d
    :goto_12
    iget v5, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    .line 286
    .local v5, "emptyDetector":I
    const/4 v8, -0x2

    const-string v9, "number format error"

    if-eq v2, v4, :cond_52

    const/16 v11, 0x10

    if-eq v2, v11, :cond_52

    const/16 v11, 0x8

    if-ne v2, v11, :cond_4e

    if-eqz v3, :cond_52

    :cond_4e
    move/from16 v11, v16

    if-ne v2, v11, :cond_4f

    goto :goto_14

    .line 292
    :cond_4f
    :goto_13
    invoke-static {v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDigit(I)Z

    move-result v11

    if-eqz v11, :cond_53

    .line 294
    const/16 v11, 0x38

    if-lt v1, v11, :cond_51

    .line 301
    const/16 v2, 0xa

    .line 303
    invoke-direct {v0, v2, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->readDigits(II)I

    move-result v1

    .line 304
    if-eq v1, v8, :cond_50

    goto :goto_15

    .line 305
    :cond_50
    new-instance v4, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    invoke-direct {v4, v9}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 309
    :cond_51
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 310
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    goto :goto_13

    .line 287
    :cond_52
    :goto_14
    invoke-direct {v0, v2, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->readDigits(II)I

    move-result v1

    .line 288
    if-eq v1, v8, :cond_60

    .line 313
    :cond_53
    :goto_15
    iget v11, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    if-ne v11, v5, :cond_55

    if-ne v2, v4, :cond_54

    goto :goto_16

    .line 314
    :cond_54
    new-instance v4, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    invoke-direct {v4, v9}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 317
    :cond_55
    :goto_16
    const/16 v11, 0x6e

    if-ne v1, v11, :cond_56

    .line 318
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    goto :goto_18

    .line 319
    :cond_56
    if-ne v2, v4, :cond_5f

    if-eq v1, v14, :cond_57

    const/16 v4, 0x65

    if-eq v1, v4, :cond_57

    const/16 v4, 0x45

    if-ne v1, v4, :cond_5f

    .line 320
    :cond_57
    if-ne v1, v14, :cond_59

    .line 321
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 322
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 323
    invoke-direct {v0, v2, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->readDigits(II)I

    move-result v1

    .line 324
    if-eq v1, v8, :cond_58

    goto :goto_17

    .line 325
    :cond_58
    new-instance v4, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    invoke-direct {v4, v9}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 328
    :cond_59
    :goto_17
    const/16 v4, 0x65

    if-eq v1, v4, :cond_5a

    const/16 v4, 0x45

    if-ne v1, v4, :cond_5f

    .line 329
    :cond_5a
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 330
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 331
    const/16 v4, 0x2b

    if-eq v1, v4, :cond_5b

    if-ne v1, v6, :cond_5c

    .line 332
    :cond_5b
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 333
    invoke-direct {v0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v1

    .line 335
    :cond_5c
    invoke-static {v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isDigit(I)Z

    move-result v4

    if-eqz v4, :cond_5e

    .line 338
    invoke-direct {v0, v2, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->readDigits(II)I

    move-result v1

    .line 339
    if-eq v1, v8, :cond_5d

    goto :goto_18

    .line 340
    :cond_5d
    new-instance v4, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    invoke-direct {v4, v9}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 336
    :cond_5e
    new-instance v4, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    const-string v6, "missing exponent"

    invoke-direct {v4, v6}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 344
    :cond_5f
    :goto_18
    invoke-direct {v0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetChar(I)V

    .line 345
    iget v4, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    iput v4, v0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 346
    sget-object v4, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->NUMBER:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    return-object v4

    .line 289
    :cond_60
    new-instance v4, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    invoke-direct {v4, v9}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v4

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_17
        0x25 -> :sswitch_16
        0x26 -> :sswitch_15
        0x28 -> :sswitch_14
        0x29 -> :sswitch_13
        0x2a -> :sswitch_12
        0x2b -> :sswitch_11
        0x2c -> :sswitch_10
        0x2d -> :sswitch_f
        0x2e -> :sswitch_e
        0x2f -> :sswitch_d
        0x3a -> :sswitch_c
        0x3b -> :sswitch_b
        0x3c -> :sswitch_a
        0x3d -> :sswitch_9
        0x3e -> :sswitch_8
        0x3f -> :sswitch_7
        0x5b -> :sswitch_6
        0x5d -> :sswitch_5
        0x5e -> :sswitch_4
        0x7b -> :sswitch_3
        0x7c -> :sswitch_2
        0x7d -> :sswitch_1
        0x7e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0xa -> :sswitch_19
        0xd -> :sswitch_19
        0x2028 -> :sswitch_18
        0x2029 -> :sswitch_18
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0xa -> :sswitch_22
        0x62 -> :sswitch_21
        0x66 -> :sswitch_20
        0x6e -> :sswitch_1f
        0x72 -> :sswitch_1e
        0x74 -> :sswitch_1d
        0x75 -> :sswitch_1c
        0x76 -> :sswitch_1b
        0x78 -> :sswitch_1a
    .end sparse-switch
.end method

.method public nextToken()Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/schabi/newpipe/extractor/exceptions/ParsingException;
        }
    .end annotation

    .line 951
    invoke-virtual {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getToken()Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    move-result-object v0

    .line 952
    .local v0, "tt":Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    :goto_0
    sget-object v1, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->EOL:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    if-eq v0, v1, :cond_1

    sget-object v1, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->COMMENT:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    if-ne v0, v1, :cond_0

    goto :goto_1

    .line 955
    :cond_0
    return-object v0

    .line 953
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getToken()Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    move-result-object v0

    goto :goto_0
.end method

.method readRegExp(Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;)V
    .locals 7
    .param p1, "startToken"    # Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/schabi/newpipe/extractor/exceptions/ParsingException;
        }
    .end annotation

    .line 786
    iget v0, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenBeg:I

    .line 787
    .local v0, "start":I
    const/4 v1, 0x0

    iput v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    .line 788
    sget-object v1, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->ASSIGN_DIV:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    const-string v2, "msg.unterminated.re.lit"

    if-ne p1, v1, :cond_0

    .line 790
    const/16 v1, 0x3d

    invoke-direct {p0, v1}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    goto :goto_0

    .line 792
    :cond_0
    sget-object v1, Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;->DIV:Lorg/schabi/newpipe/extractor/utils/jsextractor/Token;

    if-eq p1, v1, :cond_1

    .line 793
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 795
    :cond_1
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->peekChar()I

    move-result v1

    const/16 v3, 0x2a

    if-eq v1, v3, :cond_b

    .line 801
    :goto_0
    const/4 v1, 0x0

    .line 803
    .local v1, "inCharSet":Z
    :goto_1
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v3

    move v4, v3

    .local v4, "c":I
    const/16 v5, 0x2f

    const/4 v6, -0x1

    if-ne v3, v5, :cond_5

    if-eqz v1, :cond_2

    goto :goto_3

    .line 822
    :cond_2
    :goto_2
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getCharIgnoreLineEnd()I

    move-result v4

    .line 823
    const-string v2, "gimysu"

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-eq v2, v6, :cond_3

    .line 824
    invoke-direct {p0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    goto :goto_2

    .line 825
    :cond_3
    invoke-static {v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->isAlpha(I)Z

    move-result v2

    if-nez v2, :cond_4

    .line 828
    invoke-direct {p0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->ungetCharIgnoreLineEnd(I)V

    .line 829
    nop

    .line 833
    iget v2, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->stringBufferTop:I

    add-int/2addr v2, v0

    add-int/lit8 v2, v2, 0x2

    iput v2, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 834
    return-void

    .line 826
    :cond_4
    new-instance v2, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    const-string v3, "msg.invalid.re.flag"

    invoke-direct {v2, v3}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 804
    :cond_5
    :goto_3
    const/16 v3, 0xa

    if-eq v4, v3, :cond_a

    if-eq v4, v6, :cond_a

    .line 807
    const/16 v5, 0x5c

    if-ne v4, v5, :cond_7

    .line 808
    invoke-direct {p0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    .line 809
    invoke-direct {p0}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->getChar()I

    move-result v4

    .line 810
    if-eq v4, v3, :cond_6

    if-eq v4, v6, :cond_6

    goto :goto_4

    .line 811
    :cond_6
    new-instance v3, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    invoke-direct {v3, v2}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 813
    :cond_7
    const/16 v3, 0x5b

    if-ne v4, v3, :cond_8

    .line 814
    const/4 v1, 0x1

    goto :goto_4

    .line 815
    :cond_8
    const/16 v3, 0x5d

    if-ne v4, v3, :cond_9

    .line 816
    const/4 v1, 0x0

    .line 818
    :cond_9
    :goto_4
    invoke-direct {p0, v4}, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->addToString(I)V

    goto :goto_1

    .line 805
    :cond_a
    new-instance v3, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    invoke-direct {v3, v2}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 796
    .end local v1    # "inCharSet":Z
    .end local v4    # "c":I
    :cond_b
    iget v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->cursor:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/schabi/newpipe/extractor/utils/jsextractor/EcmaScriptTokenStream;->tokenEnd:I

    .line 797
    new-instance v1, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;

    invoke-direct {v1, v2}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
