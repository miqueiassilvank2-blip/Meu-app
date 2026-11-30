.class public Lorg/mozilla/javascript/regexp/NativeRegExp;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeRegExp.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final ANCHOR_BOL:I = -0x2

.field private static final INDEX_LEN:I = 0x2

.field private static final Id_compile:I = 0x1

.field private static final Id_dotAll:I = 0x7

.field private static final Id_exec:I = 0x4

.field private static final Id_flags:I = 0x3

.field private static final Id_global:I = 0x4

.field private static final Id_ignoreCase:I = 0x5

.field private static final Id_lastIndex:I = 0x1

.field private static final Id_multiline:I = 0x6

.field private static final Id_prefix:I = 0x6

.field private static final Id_source:I = 0x2

.field private static final Id_sticky:I = 0x8

.field private static final Id_test:I = 0x5

.field private static final Id_toSource:I = 0x3

.field private static final Id_toString:I = 0x2

.field public static final JSREG_DOTALL:I = 0x8

.field public static final JSREG_FOLD:I = 0x2

.field public static final JSREG_GLOB:I = 0x1

.field public static final JSREG_MULTILINE:I = 0x4

.field public static final JSREG_STICKY:I = 0x10

.field public static final MATCH:I = 0x1

.field private static final MAX_INSTANCE_ID:I = 0x8

.field private static final MAX_PROTOTYPE_ID:I = 0x9

.field public static final PREFIX:I = 0x2

.field private static final REGEXP_TAG:Ljava/lang/Object;

.field private static final REOP_ALNUM:B = 0x9t

.field private static final REOP_ALT:B = 0x1ft

.field private static final REOP_ALTPREREQ:B = 0x35t

.field private static final REOP_ALTPREREQ2:B = 0x37t

.field private static final REOP_ALTPREREQi:B = 0x36t

.field private static final REOP_ASSERT:B = 0x29t

.field private static final REOP_ASSERTNOTTEST:B = 0x2ct

.field private static final REOP_ASSERTTEST:B = 0x2bt

.field private static final REOP_ASSERT_NOT:B = 0x2at

.field private static final REOP_BACKREF:B = 0xdt

.field private static final REOP_BOL:B = 0x2t

.field private static final REOP_CLASS:B = 0x16t

.field private static final REOP_DIGIT:B = 0x7t

.field private static final REOP_DOT:B = 0x6t

.field private static final REOP_EMPTY:B = 0x1t

.field private static final REOP_END:B = 0x39t

.field private static final REOP_ENDCHILD:B = 0x31t

.field private static final REOP_EOL:B = 0x3t

.field private static final REOP_FLAT:B = 0xet

.field private static final REOP_FLAT1:B = 0xft

.field private static final REOP_FLAT1i:B = 0x11t

.field private static final REOP_FLATi:B = 0x10t

.field private static final REOP_JUMP:B = 0x20t

.field private static final REOP_LPAREN:B = 0x1dt

.field private static final REOP_MINIMALOPT:B = 0x2ft

.field private static final REOP_MINIMALPLUS:B = 0x2et

.field private static final REOP_MINIMALQUANT:B = 0x30t

.field private static final REOP_MINIMALREPEAT:B = 0x34t

.field private static final REOP_MINIMALSTAR:B = 0x2dt

.field private static final REOP_NCLASS:B = 0x17t

.field private static final REOP_NONALNUM:B = 0xat

.field private static final REOP_NONDIGIT:B = 0x8t

.field private static final REOP_NONSPACE:B = 0xct

.field private static final REOP_OPT:B = 0x1ct

.field private static final REOP_PLUS:B = 0x1bt

.field private static final REOP_QUANT:B = 0x19t

.field private static final REOP_REPEAT:B = 0x33t

.field private static final REOP_RPAREN:B = 0x1et

.field private static final REOP_SIMPLE_END:B = 0x17t

.field private static final REOP_SIMPLE_START:B = 0x1t

.field private static final REOP_SPACE:B = 0xbt

.field private static final REOP_STAR:B = 0x1at

.field private static final REOP_UCFLAT1:B = 0x12t

.field private static final REOP_UCFLAT1i:B = 0x13t

.field private static final REOP_WBDRY:B = 0x4t

.field private static final REOP_WNONBDRY:B = 0x5t

.field private static final SymbolId_match:I = 0x7

.field private static final SymbolId_matchAll:I = 0x8

.field private static final SymbolId_search:I = 0x9

.field public static final TEST:I = 0x0

.field private static final debug:Z = false

.field private static final serialVersionUID:J = 0x44e828d6a0fb3a60L


# instance fields
.field lastIndex:Ljava/lang/Object;

.field private lastIndexAttr:I

.field private re:Lorg/mozilla/javascript/regexp/RECompiled;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    nop

    .line 40
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 226
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 2891
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Integer;

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    .line 2892
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    .line 226
    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RECompiled;)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "regexpCompiled"    # Lorg/mozilla/javascript/regexp/RECompiled;

    .line 145
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 2891
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Integer;

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    .line 2892
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    .line 146
    iput-object p2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    .line 147
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Integer;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 148
    sget-object v0, Lorg/mozilla/javascript/TopLevel$Builtins;->RegExp:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->setBuiltinProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)V

    .line 149
    return-void
.end method

.method private static addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V
    .locals 7
    .param p0, "cs"    # Lorg/mozilla/javascript/regexp/RECharSet;
    .param p1, "c1"    # C
    .param p2, "c2"    # C

    .line 1436
    div-int/lit8 v0, p1, 0x8

    .line 1437
    .local v0, "byteIndex1":I
    div-int/lit8 v1, p2, 0x8

    .line 1439
    .local v1, "byteIndex2":I
    iget v2, p0, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    if-ge p2, v2, :cond_2

    if-gt p1, p2, :cond_2

    .line 1443
    and-int/lit8 v2, p1, 0x7

    int-to-char p1, v2

    .line 1444
    and-int/lit8 v2, p2, 0x7

    int-to-char p2, v2

    .line 1446
    const/16 v2, 0xff

    if-ne v0, v1, :cond_0

    .line 1447
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v4, v3, v0

    sub-int v5, p2, p1

    rsub-int/lit8 v5, v5, 0x7

    shr-int/2addr v2, v5

    shl-int/2addr v2, p1

    int-to-byte v2, v2

    or-int/2addr v2, v4

    int-to-byte v2, v2

    aput-byte v2, v3, v0

    goto :goto_1

    .line 1449
    :cond_0
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v4, v3, v0

    shl-int v5, v2, p1

    int-to-byte v5, v5

    or-int/2addr v4, v5

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    .line 1450
    add-int/lit8 v3, v0, 0x1

    .local v3, "i":I
    :goto_0
    if-ge v3, v1, :cond_1

    iget-object v4, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    const/4 v5, -0x1

    aput-byte v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1451
    :cond_1
    iget-object v4, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v5, v4, v1

    rsub-int/lit8 v6, p2, 0x7

    shr-int/2addr v2, v6

    int-to-byte v2, v2

    or-int/2addr v2, v5

    int-to-byte v2, v2

    aput-byte v2, v4, v1

    .line 1453
    .end local v3    # "i":I
    :goto_1
    return-void

    .line 1440
    :cond_2
    const-string v2, "SyntaxError"

    const-string v3, "invalid range in character class"

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2
.end method

.method private static addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V
    .locals 5
    .param p0, "cs"    # Lorg/mozilla/javascript/regexp/RECharSet;
    .param p1, "c"    # C

    .line 1425
    div-int/lit8 v0, p1, 0x8

    .line 1426
    .local v0, "byteIndex":I
    iget v1, p0, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    if-ge p1, v1, :cond_0

    .line 1429
    iget-object v1, p0, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v2, v1, v0

    and-int/lit8 v3, p1, 0x7

    const/4 v4, 0x1

    shl-int v3, v4, v3

    int-to-byte v3, v3

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    .line 1430
    return-void

    .line 1427
    :cond_0
    const-string v1, "SyntaxError"

    const-string v2, "invalid range in character class"

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private static addIndex([BII)I
    .locals 2
    .param p0, "array"    # [B
    .param p1, "pc"    # I
    .param p2, "index"    # I

    .line 1168
    if-ltz p2, :cond_1

    .line 1169
    const v0, 0xffff

    if-gt p2, v0, :cond_0

    .line 1170
    shr-int/lit8 v0, p2, 0x8

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 1171
    add-int/lit8 v0, p1, 0x1

    int-to-byte v1, p2

    aput-byte v1, p0, v0

    .line 1172
    add-int/lit8 v0, p1, 0x2

    return v0

    .line 1169
    :cond_0
    const-string v0, "Too complex regexp"

    invoke-static {v0}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0

    .line 1168
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private appendFlags(Ljava/lang/StringBuilder;)V
    .locals 1
    .param p1, "buf"    # Ljava/lang/StringBuilder;

    .line 219
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/16 v0, 0x67

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 220
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_1

    const/16 v0, 0x69

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 221
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_2

    const/16 v0, 0x6d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 222
    :cond_2
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3

    const/16 v0, 0x73

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 223
    :cond_3
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_4

    const/16 v0, 0x79

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 224
    :cond_4
    return-void
.end method

.method private static backrefMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;ILjava/lang/String;I)Z
    .locals 9
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "parenIndex"    # I
    .param p2, "input"    # Ljava/lang/String;
    .param p3, "end"    # I

    .line 1403
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 1404
    :cond_0
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensIndex(I)I

    move-result v0

    .line 1405
    .local v0, "parenContent":I
    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v0, v2, :cond_1

    return v3

    .line 1407
    :cond_1
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensLength(I)I

    move-result v2

    .line 1408
    .local v2, "len":I
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v2

    if-le v4, p3, :cond_2

    return v1

    .line 1410
    :cond_2
    iget-object v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v4, v4, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_4

    .line 1411
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v2, :cond_5

    .line 1412
    add-int v5, v0, v4

    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1413
    .local v5, "c1":C
    iget v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v6, v4

    invoke-virtual {p2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 1414
    .local v6, "c2":C
    if-eq v5, v6, :cond_3

    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v7

    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v8

    if-eq v7, v8, :cond_3

    return v1

    .line 1411
    .end local v5    # "c1":C
    .end local v6    # "c2":C
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1416
    .end local v4    # "i":I
    :cond_4
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p2, v0, p2, v4, v2}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v4

    if-nez v4, :cond_5

    .line 1417
    return v1

    .line 1419
    :cond_5
    iget v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v1, v2

    iput v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1420
    return v3

    .line 1403
    .end local v0    # "parenContent":I
    .end local v2    # "len":I
    :cond_6
    :goto_1
    return v1
.end method

.method private static calculateBitmapSize(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RENode;[CII)Z
    .locals 16
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;
    .param p1, "target"    # Lorg/mozilla/javascript/regexp/RENode;
    .param p2, "src"    # [C
    .param p3, "index"    # I
    .param p4, "end"    # I

    .line 548
    move-object/from16 v0, p1

    move/from16 v1, p3

    move/from16 v2, p4

    const/4 v3, 0x0

    .line 553
    .local v3, "rangeStart":C
    const/4 v4, 0x0

    .line 554
    .local v4, "max":I
    const/4 v5, 0x0

    .line 556
    .local v5, "inRange":Z
    const/4 v6, 0x0

    iput v6, v0, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    .line 557
    const/4 v7, 0x1

    iput-boolean v7, v0, Lorg/mozilla/javascript/regexp/RENode;->sense:Z

    .line 559
    if-ne v1, v2, :cond_0

    return v7

    .line 561
    :cond_0
    aget-char v8, p2, v1

    const/16 v9, 0x5e

    if-ne v8, v9, :cond_1

    .line 562
    add-int/lit8 v1, v1, 0x1

    .line 563
    .end local p3    # "index":I
    .local v1, "index":I
    iput-boolean v6, v0, Lorg/mozilla/javascript/regexp/RENode;->sense:Z

    .line 566
    :cond_1
    :goto_0
    if-eq v1, v2, :cond_f

    .line 567
    const/4 v8, 0x0

    .line 568
    .local v8, "localMax":I
    const/4 v9, 0x2

    .line 569
    .local v9, "nDigits":I
    aget-char v10, p2, v1

    const/16 v11, 0x5c

    if-ne v10, v11, :cond_8

    .line 570
    add-int/lit8 v1, v1, 0x1

    .line 571
    add-int/lit8 v10, v1, 0x1

    .end local v1    # "index":I
    .local v10, "index":I
    aget-char v1, p2, v1

    .line 572
    .local v1, "c":C
    const/high16 v11, 0x10000

    sparse-switch v1, :sswitch_data_0

    .line 661
    move v8, v1

    .line 662
    move v1, v10

    goto/16 :goto_5

    .line 589
    :sswitch_0
    const/16 v8, 0xb

    .line 590
    move v1, v10

    goto/16 :goto_5

    .line 598
    :sswitch_1
    add-int/lit8 v9, v9, 0x2

    .line 601
    :sswitch_2
    const/4 v11, 0x0

    .line 602
    .local v11, "n":I
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_1
    if-ge v12, v9, :cond_3

    if-ge v10, v2, :cond_3

    .line 603
    add-int/lit8 v13, v10, 0x1

    .end local v10    # "index":I
    .local v13, "index":I
    aget-char v1, p2, v10

    .line 604
    invoke-static {v1, v11}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v11

    .line 605
    if-gez v11, :cond_2

    .line 608
    add-int/lit8 v10, v12, 0x1

    sub-int v10, v13, v10

    .line 609
    .end local v13    # "index":I
    .restart local v10    # "index":I
    const/16 v11, 0x5c

    .line 610
    goto :goto_2

    .line 602
    .end local v10    # "index":I
    .restart local v13    # "index":I
    :cond_2
    add-int/lit8 v12, v12, 0x1

    move v10, v13

    goto :goto_1

    .line 613
    .end local v13    # "index":I
    .restart local v10    # "index":I
    :cond_3
    :goto_2
    move v8, v11

    .line 614
    move v1, v10

    goto/16 :goto_5

    .line 586
    .end local v11    # "n":I
    .end local v12    # "i":I
    :sswitch_3
    const/16 v8, 0x9

    .line 587
    move v1, v10

    goto/16 :goto_5

    .line 583
    :sswitch_4
    const/16 v8, 0xd

    .line 584
    move v1, v10

    goto/16 :goto_5

    .line 580
    :sswitch_5
    const/16 v8, 0xa

    .line 581
    move v1, v10

    goto/16 :goto_5

    .line 577
    :sswitch_6
    const/16 v8, 0xc

    .line 578
    move v1, v10

    goto :goto_5

    .line 616
    :sswitch_7
    if-eqz v5, :cond_4

    .line 617
    iput v11, v0, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    .line 618
    return v7

    .line 620
    :cond_4
    const/16 v8, 0x39

    .line 621
    move v1, v10

    goto :goto_5

    .line 592
    :sswitch_8
    if-ge v10, v2, :cond_5

    aget-char v11, p2, v10

    invoke-static {v11}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isControlLetter(C)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 593
    add-int/lit8 v11, v10, 0x1

    .end local v10    # "index":I
    .local v11, "index":I
    aget-char v10, p2, v10

    and-int/lit8 v10, v10, 0x1f

    int-to-char v8, v10

    goto :goto_3

    .line 594
    .end local v11    # "index":I
    .restart local v10    # "index":I
    :cond_5
    add-int/lit8 v11, v10, -0x1

    .line 595
    .end local v10    # "index":I
    .restart local v11    # "index":I
    :goto_3
    const/16 v8, 0x5c

    .line 596
    move v1, v11

    goto :goto_5

    .line 574
    .end local v11    # "index":I
    .restart local v10    # "index":I
    :sswitch_9
    const/16 v8, 0x8

    .line 575
    move v1, v10

    goto :goto_5

    .line 627
    :sswitch_a
    iput v11, v0, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    .line 628
    return v7

    .line 644
    :sswitch_b
    add-int/lit8 v11, v1, -0x30

    .line 645
    .local v11, "n":I
    aget-char v1, p2, v10

    .line 646
    const/16 v12, 0x30

    if-gt v12, v1, :cond_7

    const/16 v13, 0x37

    if-gt v1, v13, :cond_7

    .line 647
    add-int/lit8 v10, v10, 0x1

    .line 648
    mul-int/lit8 v14, v11, 0x8

    add-int/lit8 v15, v1, -0x30

    add-int v11, v14, v15

    .line 649
    aget-char v1, p2, v10

    .line 650
    if-gt v12, v1, :cond_7

    if-gt v1, v13, :cond_7

    .line 651
    add-int/lit8 v10, v10, 0x1

    .line 652
    mul-int/lit8 v12, v11, 0x8

    add-int/lit8 v13, v1, -0x30

    add-int/2addr v12, v13

    .line 653
    .restart local v12    # "i":I
    const/16 v13, 0xff

    if-gt v12, v13, :cond_6

    move v11, v12

    goto :goto_4

    .line 654
    :cond_6
    add-int/lit8 v10, v10, -0x1

    .line 657
    .end local v12    # "i":I
    :cond_7
    :goto_4
    move v8, v11

    .line 658
    move v1, v10

    goto :goto_5

    .line 665
    .end local v10    # "index":I
    .end local v11    # "n":I
    .local v1, "index":I
    :cond_8
    add-int/lit8 v10, v1, 0x1

    .end local v1    # "index":I
    .restart local v10    # "index":I
    aget-char v8, p2, v1

    move v1, v10

    .line 667
    .end local v10    # "index":I
    .restart local v1    # "index":I
    :goto_5
    if-eqz v5, :cond_a

    .line 668
    if-le v3, v8, :cond_9

    .line 669
    const-string v7, "msg.bad.range"

    const-string v10, ""

    invoke-static {v7, v10}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 670
    return v6

    .line 672
    :cond_9
    const/4 v5, 0x0

    goto :goto_6

    .line 674
    :cond_a
    add-int/lit8 v10, v2, -0x1

    if-ge v1, v10, :cond_b

    .line 675
    aget-char v10, p2, v1

    const/16 v11, 0x2d

    if-ne v10, v11, :cond_b

    .line 676
    add-int/lit8 v1, v1, 0x1

    .line 677
    const/4 v5, 0x1

    .line 678
    int-to-char v3, v8

    .line 679
    goto/16 :goto_0

    .line 683
    :cond_b
    :goto_6
    move-object/from16 v10, p0

    iget v11, v10, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 v11, v11, 0x2

    if-eqz v11, :cond_d

    .line 684
    int-to-char v11, v8

    invoke-static {v11}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v11

    .line 685
    .local v11, "cu":C
    int-to-char v12, v8

    invoke-static {v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->downcase(C)C

    move-result v12

    .line 686
    .local v12, "cd":C
    if-lt v11, v12, :cond_c

    move v13, v11

    goto :goto_7

    :cond_c
    move v13, v12

    :goto_7
    move v8, v13

    .line 688
    .end local v11    # "cu":C
    .end local v12    # "cd":C
    :cond_d
    if-le v8, v4, :cond_e

    move v4, v8

    .line 689
    .end local v8    # "localMax":I
    :cond_e
    goto/16 :goto_0

    .line 690
    .end local v9    # "nDigits":I
    :cond_f
    move-object/from16 v10, p0

    add-int/lit8 v6, v4, 0x1

    iput v6, v0, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    .line 691
    return v7

    nop

    :sswitch_data_0
    .sparse-switch
        0x30 -> :sswitch_b
        0x31 -> :sswitch_b
        0x32 -> :sswitch_b
        0x33 -> :sswitch_b
        0x34 -> :sswitch_b
        0x35 -> :sswitch_b
        0x36 -> :sswitch_b
        0x37 -> :sswitch_b
        0x44 -> :sswitch_a
        0x53 -> :sswitch_a
        0x57 -> :sswitch_a
        0x62 -> :sswitch_9
        0x63 -> :sswitch_8
        0x64 -> :sswitch_7
        0x66 -> :sswitch_6
        0x6e -> :sswitch_5
        0x72 -> :sswitch_4
        0x73 -> :sswitch_a
        0x74 -> :sswitch_3
        0x75 -> :sswitch_1
        0x76 -> :sswitch_0
        0x77 -> :sswitch_a
        0x78 -> :sswitch_2
    .end sparse-switch
.end method

.method private static classMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;C)Z
    .locals 4
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "charSet"    # Lorg/mozilla/javascript/regexp/RECharSet;
    .param p2, "ch"    # C

    .line 1664
    iget-boolean v0, p1, Lorg/mozilla/javascript/regexp/RECharSet;->converted:Z

    if-nez v0, :cond_0

    .line 1665
    invoke-static {p0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->processCharSet(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;)V

    .line 1668
    :cond_0
    shr-int/lit8 v0, p2, 0x3

    .line 1669
    .local v0, "byteIndex":I
    iget v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    if-ge p2, v1, :cond_2

    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    aget-byte v1, v1, v0

    and-int/lit8 v3, p2, 0x7

    shl-int v3, v2, v3

    and-int/2addr v1, v3

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :cond_2
    :goto_0
    iget-boolean v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->sense:Z

    xor-int/2addr v1, v2

    return v1
.end method

.method static compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "str"    # Ljava/lang/String;
    .param p2, "global"    # Ljava/lang/String;
    .param p3, "flat"    # Z

    .line 292
    new-instance v0, Lorg/mozilla/javascript/regexp/RECompiled;

    invoke-direct {v0, p1}, Lorg/mozilla/javascript/regexp/RECompiled;-><init>(Ljava/lang/String;)V

    .line 293
    .local v0, "regexp":Lorg/mozilla/javascript/regexp/RECompiled;
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 294
    .local v1, "length":I
    const/4 v2, 0x0

    .line 295
    .local v2, "flags":I
    if-eqz p2, :cond_6

    .line 296
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 297
    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 298
    .local v4, "c":C
    const/4 v5, 0x0

    .line 299
    .local v5, "f":I
    const/16 v6, 0x67

    const-string v7, "msg.invalid.re.flag"

    if-ne v4, v6, :cond_0

    .line 300
    const/4 v5, 0x1

    goto :goto_1

    .line 301
    :cond_0
    const/16 v6, 0x69

    if-ne v4, v6, :cond_1

    .line 302
    const/4 v5, 0x2

    goto :goto_1

    .line 303
    :cond_1
    const/16 v6, 0x6d

    if-ne v4, v6, :cond_2

    .line 304
    const/4 v5, 0x4

    goto :goto_1

    .line 305
    :cond_2
    const/16 v6, 0x73

    if-ne v4, v6, :cond_3

    .line 306
    const/16 v5, 0x8

    goto :goto_1

    .line 307
    :cond_3
    const/16 v6, 0x79

    if-ne v4, v6, :cond_4

    .line 308
    const/16 v5, 0x10

    goto :goto_1

    .line 310
    :cond_4
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    :goto_1
    and-int v6, v2, v5

    if-eqz v6, :cond_5

    .line 313
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    :cond_5
    or-int/2addr v2, v5

    .line 296
    .end local v4    # "c":C
    .end local v5    # "f":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 318
    .end local v3    # "i":I
    :cond_6
    iput v2, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    .line 320
    new-instance v3, Lorg/mozilla/javascript/regexp/CompilerState;

    iget-object v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    invoke-direct {v3, p0, v4, v1, v2}, Lorg/mozilla/javascript/regexp/CompilerState;-><init>(Lorg/mozilla/javascript/Context;[CII)V

    .line 321
    .local v3, "state":Lorg/mozilla/javascript/regexp/CompilerState;
    const/4 v4, 0x0

    if-eqz p3, :cond_7

    if-lez v1, :cond_7

    .line 325
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v6, 0xe

    invoke-direct {v5, v6}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 326
    iget-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget-object v6, v3, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    aget-char v6, v6, v4

    iput-char v6, v5, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 327
    iget-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v1, v5, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 328
    iget-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v4, v5, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    .line 329
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v5, v5, 0x5

    iput v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_2

    .line 331
    :cond_7
    invoke-static {v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_8

    return-object v6

    .line 335
    :cond_8
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->maxBackReference:I

    iget v7, v3, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    if-le v5, v7, :cond_9

    .line 336
    new-instance v5, Lorg/mozilla/javascript/regexp/CompilerState;

    iget-object v7, v0, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    invoke-direct {v5, p0, v7, v1, v2}, Lorg/mozilla/javascript/regexp/CompilerState;-><init>(Lorg/mozilla/javascript/Context;[CII)V

    move-object v3, v5

    .line 337
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    iput v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->backReferenceLimit:I

    .line 338
    invoke-static {v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v5

    if-nez v5, :cond_9

    return-object v6

    .line 342
    :cond_9
    :goto_2
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    new-array v5, v5, [B

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    .line 343
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    if-eqz v5, :cond_a

    .line 344
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    new-array v5, v5, [Lorg/mozilla/javascript/regexp/RECharSet;

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->classList:[Lorg/mozilla/javascript/regexp/RECharSet;

    .line 345
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->classCount:I

    .line 347
    :cond_a
    iget-object v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {v3, v0, v4, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v5

    .line 348
    .local v5, "endPC":I
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    add-int/lit8 v8, v5, 0x1

    .end local v5    # "endPC":I
    .local v8, "endPC":I
    const/16 v9, 0x39

    aput-byte v9, v7, v5

    .line 358
    iget v5, v3, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    .line 361
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    aget-byte v4, v5, v4

    const/4 v5, -0x2

    sparse-switch v4, :sswitch_data_0

    goto :goto_3

    .line 379
    :sswitch_0
    iget-object v4, v3, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 380
    .local v4, "n":Lorg/mozilla/javascript/regexp/RENode;
    iget-object v6, v4, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v6, v6, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/4 v7, 0x2

    if-ne v6, v7, :cond_b

    iget-object v6, v4, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v6, v6, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v6, v7, :cond_b

    .line 381
    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    goto :goto_3

    .line 364
    .end local v4    # "n":Lorg/mozilla/javascript/regexp/RENode;
    :sswitch_1
    iget-object v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    invoke-static {v4, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v4

    int-to-char v4, v4

    iput v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 365
    goto :goto_3

    .line 368
    :sswitch_2
    iget-object v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    aget-byte v4, v4, v6

    and-int/lit16 v4, v4, 0xff

    int-to-char v4, v4

    iput v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 369
    goto :goto_3

    .line 372
    :sswitch_3
    iget-object v4, v0, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    invoke-static {v4, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v4

    .line 373
    .local v4, "k":I
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v5, v5, v4

    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 374
    goto :goto_3

    .line 376
    .end local v4    # "k":I
    :sswitch_4
    iput v5, v0, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 377
    nop

    .line 391
    :cond_b
    :goto_3
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_4
        0xe -> :sswitch_3
        0xf -> :sswitch_2
        0x10 -> :sswitch_3
        0x11 -> :sswitch_2
        0x12 -> :sswitch_1
        0x13 -> :sswitch_1
        0x1f -> :sswitch_0
    .end sparse-switch
.end method

.method private static doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V
    .locals 2
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;
    .param p1, "c"    # C

    .line 749
    new-instance v0, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 750
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-char p1, v0, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 751
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    const/4 v1, 0x1

    iput v1, v0, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 752
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    const/4 v1, -0x1

    iput v1, v0, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    .line 753
    iget v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 754
    return-void
.end method

.method private static downcase(C)C
    .locals 2
    .param p0, "ch"    # C

    .line 437
    const/16 v0, 0x80

    if-ge p0, v0, :cond_1

    .line 438
    const/16 v0, 0x41

    if-gt v0, p0, :cond_0

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_0

    .line 439
    add-int/lit8 v0, p0, 0x20

    int-to-char v0, v0

    return v0

    .line 441
    :cond_0
    return p0

    .line 443
    :cond_1
    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v1

    .line 444
    .local v1, "cl":C
    if-ge v1, v0, :cond_2

    move v0, p0

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    return v0
.end method

.method private static emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I
    .locals 8
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;
    .param p1, "re"    # Lorg/mozilla/javascript/regexp/RECompiled;
    .param p2, "pc"    # I
    .param p3, "t"    # Lorg/mozilla/javascript/regexp/RENode;

    .line 1184
    iget-object v0, p1, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    .line 1186
    .local v0, "program":[B
    :goto_0
    if-eqz p3, :cond_11

    .line 1187
    add-int/lit8 v1, p2, 0x1

    .end local p2    # "pc":I
    .local v1, "pc":I
    iget-byte v2, p3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    aput-byte v2, v0, p2

    .line 1188
    iget-byte p2, p3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/4 v2, -0x1

    const/4 v3, 0x1

    sparse-switch p2, :sswitch_data_0

    move p2, v1

    goto/16 :goto_b

    .line 1195
    :sswitch_0
    iget-byte p2, p3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/16 v2, 0x36

    if-ne p2, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 1196
    .local v3, "ignoreCase":Z
    :goto_1
    iget-char p2, p3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    if-eqz v3, :cond_1

    invoke-static {p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result p2

    :cond_1
    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    .line 1197
    add-int/lit8 v1, v1, 0x2

    .line 1198
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    if-eqz v3, :cond_2

    int-to-char p2, p2

    invoke-static {p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result p2

    :cond_2
    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    .line 1199
    add-int/lit8 v1, v1, 0x2

    goto :goto_2

    .line 1265
    .end local v3    # "ignoreCase":Z
    :sswitch_1
    move p2, v1

    .line 1266
    .local p2, "nextTermFixup":I
    add-int/lit8 v1, v1, 0x2

    .line 1267
    iget-object v2, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v1

    .line 1268
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "pc":I
    .local v2, "pc":I
    const/16 v3, 0x2c

    aput-byte v3, v0, v1

    .line 1269
    invoke-static {v0, p2, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1270
    move p2, v2

    goto/16 :goto_b

    .line 1258
    .end local v2    # "pc":I
    .end local p2    # "nextTermFixup":I
    .restart local v1    # "pc":I
    :sswitch_2
    move p2, v1

    .line 1259
    .restart local p2    # "nextTermFixup":I
    add-int/lit8 v1, v1, 0x2

    .line 1260
    iget-object v2, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v1

    .line 1261
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "pc":I
    .restart local v2    # "pc":I
    const/16 v3, 0x2b

    aput-byte v3, v0, v1

    .line 1262
    invoke-static {v0, p2, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1263
    move p2, v2

    goto/16 :goto_b

    .line 1202
    .end local v2    # "pc":I
    .end local p2    # "nextTermFixup":I
    .restart local v1    # "pc":I
    :goto_2
    :sswitch_3
    iget-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    .line 1203
    .local p2, "nextAlt":Lorg/mozilla/javascript/regexp/RENode;
    move v2, v1

    .line 1204
    .local v2, "nextAltFixup":I
    add-int/lit8 v1, v1, 0x2

    .line 1205
    iget-object v3, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, v1, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v1

    .line 1206
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "pc":I
    .local v3, "pc":I
    const/16 v4, 0x20

    aput-byte v4, v0, v1

    .line 1207
    move v1, v3

    .line 1208
    .local v1, "nextTermFixup":I
    add-int/lit8 v3, v3, 0x2

    .line 1209
    invoke-static {v0, v2, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1210
    invoke-static {p0, p1, v3, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result v3

    .line 1212
    add-int/lit8 v5, v3, 0x1

    .end local v3    # "pc":I
    .local v5, "pc":I
    aput-byte v4, v0, v3

    .line 1213
    move v2, v5

    .line 1214
    add-int/lit8 v5, v5, 0x2

    .line 1216
    invoke-static {v0, v1, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1217
    invoke-static {v0, v2, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1218
    move p2, v5

    goto/16 :goto_b

    .line 1249
    .end local v2    # "nextAltFixup":I
    .end local v5    # "pc":I
    .end local p2    # "nextAlt":Lorg/mozilla/javascript/regexp/RENode;
    .local v1, "pc":I
    :sswitch_4
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1250
    .end local v1    # "pc":I
    .local p2, "pc":I
    iget-object v1, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result p2

    .line 1251
    add-int/lit8 v1, p2, 0x1

    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    const/16 v2, 0x1e

    aput-byte v2, v0, p2

    .line 1252
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1253
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    goto/16 :goto_b

    .line 1272
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :sswitch_5
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->min:I

    if-nez p2, :cond_4

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->max:I

    if-ne p2, v2, :cond_4

    .line 1273
    add-int/lit8 p2, v1, -0x1

    iget-boolean v2, p3, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    if-eqz v2, :cond_3

    const/16 v2, 0x1a

    goto :goto_3

    :cond_3
    const/16 v2, 0x2d

    :goto_3
    aput-byte v2, v0, p2

    goto :goto_6

    .line 1274
    :cond_4
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->min:I

    if-nez p2, :cond_6

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->max:I

    if-ne p2, v3, :cond_6

    .line 1275
    add-int/lit8 p2, v1, -0x1

    iget-boolean v2, p3, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    if-eqz v2, :cond_5

    const/16 v2, 0x1c

    goto :goto_4

    :cond_5
    const/16 v2, 0x2f

    :goto_4
    aput-byte v2, v0, p2

    goto :goto_6

    .line 1276
    :cond_6
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->min:I

    if-ne p2, v3, :cond_8

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->max:I

    if-ne p2, v2, :cond_8

    .line 1277
    add-int/lit8 p2, v1, -0x1

    iget-boolean v2, p3, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    if-eqz v2, :cond_7

    const/16 v2, 0x1b

    goto :goto_5

    :cond_7
    const/16 v2, 0x2e

    :goto_5
    aput-byte v2, v0, p2

    goto :goto_6

    .line 1279
    :cond_8
    iget-boolean p2, p3, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    if-nez p2, :cond_9

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x30

    aput-byte v2, v0, p2

    .line 1280
    :cond_9
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->min:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1282
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget v1, p3, Lorg/mozilla/javascript/regexp/RENode;->max:I

    add-int/2addr v1, v3

    invoke-static {v0, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result v1

    .line 1284
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :goto_6
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->parenCount:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1285
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget v1, p3, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    invoke-static {v0, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1286
    move v1, p2

    .line 1287
    .local v1, "nextTermFixup":I
    add-int/lit8 p2, p2, 0x2

    .line 1288
    iget-object v2, p3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    invoke-static {p0, p1, p2, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->emitREBytecode(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RECompiled;ILorg/mozilla/javascript/regexp/RENode;)I

    move-result p2

    .line 1289
    add-int/lit8 v2, p2, 0x1

    .end local p2    # "pc":I
    .local v2, "pc":I
    const/16 v3, 0x31

    aput-byte v3, v0, p2

    .line 1290
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->resolveForwardJump([BII)V

    .line 1291
    move p2, v2

    goto/16 :goto_b

    .line 1293
    .end local v2    # "pc":I
    .local v1, "pc":I
    :sswitch_6
    iget-boolean p2, p3, Lorg/mozilla/javascript/regexp/RENode;->sense:Z

    if-nez p2, :cond_a

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x17

    aput-byte v2, v0, p2

    .line 1294
    :cond_a
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1295
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RECompiled;->classList:[Lorg/mozilla/javascript/regexp/RECharSet;

    iget v2, p3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    new-instance v3, Lorg/mozilla/javascript/regexp/RECharSet;

    iget v4, p3, Lorg/mozilla/javascript/regexp/RENode;->bmsize:I

    iget v5, p3, Lorg/mozilla/javascript/regexp/RENode;->startIndex:I

    iget v6, p3, Lorg/mozilla/javascript/regexp/RENode;->kidlen:I

    iget-boolean v7, p3, Lorg/mozilla/javascript/regexp/RENode;->sense:Z

    invoke-direct {v3, v4, v5, v6, v7}, Lorg/mozilla/javascript/regexp/RECharSet;-><init>(IIIZ)V

    aput-object v3, v1, v2

    .line 1299
    goto/16 :goto_b

    .line 1223
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :sswitch_7
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    const/16 v4, 0xe

    if-eq p2, v2, :cond_b

    .line 1224
    :goto_7
    iget-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    if-eqz p2, :cond_b

    iget-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte p2, p2, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne p2, v4, :cond_b

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    iget v5, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    add-int/2addr p2, v5

    iget-object v5, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iget v5, v5, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    if-ne p2, v5, :cond_b

    .line 1227
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    iget-object v5, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iget v5, v5, Lorg/mozilla/javascript/regexp/RENode;->length:I

    add-int/2addr p2, v5

    iput p2, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 1228
    iget-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iget-object p2, p2, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    iput-object p2, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    goto :goto_7

    .line 1231
    :cond_b
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    if-eq p2, v2, :cond_d

    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    if-le p2, v3, :cond_d

    .line 1232
    iget p2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_c

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x10

    aput-byte v2, v0, p2

    goto :goto_8

    .line 1233
    :cond_c
    add-int/lit8 p2, v1, -0x1

    aput-byte v4, v0, p2

    .line 1234
    :goto_8
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1235
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget v1, p3, Lorg/mozilla/javascript/regexp/RENode;->length:I

    invoke-static {v0, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    goto :goto_b

    .line 1237
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :cond_d
    iget-char p2, p3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    const/16 v2, 0x100

    if-ge p2, v2, :cond_f

    .line 1238
    iget p2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_e

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x11

    aput-byte v2, v0, p2

    goto :goto_9

    .line 1239
    :cond_e
    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0xf

    aput-byte v2, v0, p2

    .line 1240
    :goto_9
    add-int/lit8 p2, v1, 0x1

    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    iget-char v2, p3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    goto :goto_b

    .line 1242
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :cond_f
    iget p2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_10

    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x13

    aput-byte v2, v0, p2

    goto :goto_a

    .line 1243
    :cond_10
    add-int/lit8 p2, v1, -0x1

    const/16 v2, 0x12

    aput-byte v2, v0, p2

    .line 1244
    :goto_a
    iget-char p2, p3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1247
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    goto :goto_b

    .line 1255
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :sswitch_8
    iget p2, p3, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    invoke-static {v0, v1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    move-result p2

    .line 1256
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    goto :goto_b

    .line 1190
    .end local p2    # "pc":I
    .restart local v1    # "pc":I
    :sswitch_9
    add-int/lit8 v1, v1, -0x1

    .line 1191
    move p2, v1

    .line 1303
    .end local v1    # "pc":I
    .restart local p2    # "pc":I
    :goto_b
    iget-object p3, p3, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    goto/16 :goto_0

    .line 1305
    :cond_11
    return p2

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_9
        0xd -> :sswitch_8
        0xe -> :sswitch_7
        0x16 -> :sswitch_6
        0x19 -> :sswitch_5
        0x1d -> :sswitch_4
        0x1f -> :sswitch_3
        0x29 -> :sswitch_2
        0x2a -> :sswitch_1
        0x35 -> :sswitch_0
        0x36 -> :sswitch_0
        0x37 -> :sswitch_0
    .end sparse-switch
.end method

.method private static escapeRegExp(Ljava/lang/Object;)Ljava/lang/String;
    .locals 7
    .param p0, "src"    # Ljava/lang/Object;

    .line 233
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 235
    .local v0, "s":Ljava/lang/String;
    const/4 v1, 0x0

    .line 236
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .line 237
    .local v2, "start":I
    const/16 v3, 0x2f

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 238
    .local v4, "slash":I
    :goto_0
    const/4 v5, -0x1

    if-le v4, v5, :cond_3

    .line 239
    if-eq v4, v2, :cond_0

    add-int/lit8 v5, v4, -0x1

    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x5c

    if-eq v5, v6, :cond_2

    .line 240
    :cond_0
    if-nez v1, :cond_1

    .line 241
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, v5

    .line 243
    :cond_1
    invoke-virtual {v1, v0, v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 244
    const-string v5, "\\/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    add-int/lit8 v2, v4, 0x1

    .line 247
    :cond_2
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    goto :goto_0

    .line 249
    :cond_3
    if-eqz v1, :cond_4

    .line 250
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 251
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 253
    :cond_4
    return-object v0
.end method

.method private static executeREBytecode(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I)Z
    .locals 23
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p2, "input"    # Ljava/lang/String;
    .param p3, "end"    # I

    .line 1872
    move-object/from16 v0, p1

    move/from16 v5, p3

    const/4 v1, 0x0

    .line 1873
    .local v1, "pc":I
    iget-object v2, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v3, v2, Lorg/mozilla/javascript/regexp/RECompiled;->program:[B

    .line 1874
    .local v3, "program":[B
    const/16 v7, 0x39

    .line 1875
    .local v7, "continuationOp":I
    const/4 v8, 0x0

    .line 1876
    .local v8, "continuationPc":I
    const/4 v9, 0x0

    .line 1878
    .local v9, "result":Z
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "pc":I
    .local v4, "pc":I
    aget-byte v2, v3, v1

    .line 1884
    .local v2, "op":I
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-gez v1, :cond_2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1885
    const/4 v12, 0x0

    .line 1886
    .local v12, "anchor":Z
    :goto_0
    iget v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-gt v1, v5, :cond_1

    .line 1887
    const/4 v6, 0x1

    move-object/from16 v1, p2

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v6

    .line 1888
    .local v6, "match":I
    if-ltz v6, :cond_0

    .line 1889
    const/4 v12, 0x1

    .line 1890
    move v1, v6

    .line 1891
    .end local v4    # "pc":I
    .restart local v1    # "pc":I
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "pc":I
    .restart local v4    # "pc":I
    aget-byte v2, v3, v1

    .line 1892
    goto :goto_1

    .line 1894
    :cond_0
    iget v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/2addr v1, v11

    iput v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    .line 1895
    iget v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v1, v11

    iput v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1896
    .end local v6    # "match":I
    move/from16 v5, p3

    goto :goto_0

    .line 1897
    :cond_1
    :goto_1
    if-nez v12, :cond_2

    return v10

    .line 1900
    .end local v12    # "anchor":Z
    :cond_2
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getInstructionObserverThreshold()I

    move-result v1

    if-eqz v1, :cond_3

    move v1, v11

    goto :goto_2

    :cond_3
    move v1, v10

    :goto_2
    move v12, v1

    .line 1902
    .local v12, "instructionCounting":Z
    :goto_3
    if-eqz v12, :cond_4

    .line 1903
    const/4 v1, 0x5

    move-object/from16 v13, p0

    invoke-static {v13, v1}, Lorg/mozilla/javascript/ScriptRuntime;->addInstructionCount(Lorg/mozilla/javascript/Context;I)V

    goto :goto_4

    .line 1902
    :cond_4
    move-object/from16 v13, p0

    .line 1906
    :goto_4
    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 1907
    const/4 v6, 0x1

    move-object/from16 v1, p2

    move/from16 v5, p3

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v6

    .line 1908
    move v14, v2

    move-object v2, v3

    move v15, v4

    move v1, v5

    .end local v3    # "program":[B
    .end local v4    # "pc":I
    .local v2, "program":[B
    .restart local v6    # "match":I
    .local v14, "op":I
    .local v15, "pc":I
    if-ltz v6, :cond_5

    move v3, v11

    goto :goto_5

    :cond_5
    move v3, v10

    .line 1909
    .end local v9    # "result":Z
    .local v3, "result":Z
    :goto_5
    if-eqz v3, :cond_6

    move v4, v6

    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    goto :goto_6

    .end local v4    # "pc":I
    .restart local v15    # "pc":I
    :cond_6
    move v4, v15

    .line 1910
    .end local v6    # "match":I
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    :goto_6
    move-object v15, v2

    move v9, v3

    move/from16 v16, v11

    move v2, v14

    goto/16 :goto_11

    .line 1912
    .end local v14    # "op":I
    .local v2, "op":I
    .local v3, "program":[B
    .restart local v9    # "result":Z
    :cond_7
    move/from16 v1, p3

    move v14, v2

    move-object v2, v3

    move v15, v4

    .end local v3    # "program":[B
    .end local v4    # "pc":I
    .local v2, "program":[B
    .restart local v14    # "op":I
    .restart local v15    # "pc":I
    const/16 v3, 0x34

    const/16 v4, 0x2c

    const/4 v5, -0x1

    packed-switch v14, :pswitch_data_0

    .line 2303
    :pswitch_0
    const-string v1, "invalid bytecode"

    invoke-static {v1}, Lorg/mozilla/javascript/Kit;->codeBug(Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 2300
    :pswitch_1
    return v11

    .line 1917
    :pswitch_2
    invoke-static {v2, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v3

    int-to-char v3, v3

    .line 1918
    .local v3, "matchCh1":C
    add-int/lit8 v4, v15, 0x2

    .line 1919
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    invoke-static {v2, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v5

    int-to-char v5, v5

    .line 1920
    .local v5, "matchCh2":C
    add-int/lit8 v4, v4, 0x2

    .line 1922
    iget v6, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-ne v6, v1, :cond_8

    .line 1923
    const/4 v6, 0x0

    .line 1924
    .end local v9    # "result":Z
    .local v6, "result":Z
    move-object v15, v2

    move v9, v6

    move/from16 v16, v11

    move v2, v14

    goto/16 :goto_11

    .line 1926
    .end local v6    # "result":Z
    .restart local v9    # "result":Z
    :cond_8
    iget v6, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    move-object/from16 v15, p2

    invoke-virtual {v15, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 1927
    .local v6, "c":C
    move/from16 v16, v11

    const/16 v11, 0x37

    if-ne v14, v11, :cond_9

    .line 1928
    if-eq v6, v3, :cond_b

    iget-object v11, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v11, v11, Lorg/mozilla/javascript/regexp/RECompiled;->classList:[Lorg/mozilla/javascript/regexp/RECharSet;

    aget-object v11, v11, v5

    .line 1929
    invoke-static {v0, v11, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->classMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;C)Z

    move-result v11

    if-nez v11, :cond_b

    .line 1931
    const/4 v9, 0x0

    .line 1932
    move-object v15, v2

    move v2, v14

    goto/16 :goto_11

    .line 1935
    :cond_9
    const/16 v11, 0x36

    if-ne v14, v11, :cond_a

    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v6

    .line 1936
    :cond_a
    if-eq v6, v3, :cond_b

    if-eq v6, v5, :cond_b

    .line 1937
    const/4 v9, 0x0

    .line 1938
    move-object v15, v2

    move v2, v14

    goto/16 :goto_11

    .line 1946
    .end local v3    # "matchCh1":C
    .end local v5    # "matchCh2":C
    .end local v6    # "c":C
    :cond_b
    move-object v3, v2

    move/from16 v18, v7

    goto/16 :goto_12

    .line 2228
    .end local v4    # "pc":I
    .restart local v15    # "pc":I
    :pswitch_3
    move/from16 v16, v11

    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    move-result-object v11

    .line 2229
    .local v11, "state":Lorg/mozilla/javascript/regexp/REProgState;
    if-nez v9, :cond_f

    .line 2233
    iget v3, v11, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    if-eq v3, v5, :cond_d

    iget v3, v11, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    if-lez v3, :cond_c

    goto :goto_7

    .line 2255
    :cond_c
    iget v3, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2256
    .end local v8    # "continuationPc":I
    .local v3, "continuationPc":I
    iget v4, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2257
    .end local v7    # "continuationOp":I
    .local v4, "continuationOp":I
    move v8, v3

    move v7, v4

    move v4, v15

    move-object v15, v2

    move v2, v14

    goto/16 :goto_11

    .line 2234
    .end local v3    # "continuationPc":I
    .end local v4    # "continuationOp":I
    .restart local v7    # "continuationOp":I
    .restart local v8    # "continuationPc":I
    :cond_d
    :goto_7
    iget v1, v11, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    move-object v3, v2

    .end local v2    # "program":[B
    .local v3, "program":[B
    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    move-object v4, v3

    .end local v3    # "program":[B
    .local v4, "program":[B
    iget v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    move v6, v5

    iget v5, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    move/from16 v17, v6

    iget v6, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    move-object/from16 v18, v4

    .end local v4    # "program":[B
    .local v18, "program":[B
    const/4 v4, 0x0

    move-object/from16 v10, v18

    move/from16 v18, v7

    move/from16 v7, v17

    .end local v7    # "continuationOp":I
    .local v10, "program":[B
    .local v18, "continuationOp":I
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2242
    const/16 v1, 0x34

    .line 2243
    .end local v18    # "continuationOp":I
    .local v1, "continuationOp":I
    move v8, v15

    .line 2244
    invoke-static {v10, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 2245
    .local v2, "parenCount":I
    add-int/lit8 v4, v15, 0x2

    .line 2246
    .end local v15    # "pc":I
    .local v4, "pc":I
    invoke-static {v10, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v3

    .line 2247
    .local v3, "parenIndex":I
    add-int/lit8 v4, v4, 0x4

    .line 2248
    const/4 v5, 0x0

    .local v5, "k":I
    :goto_8
    if-ge v5, v2, :cond_e

    .line 2249
    add-int v6, v3, v5

    const/4 v15, 0x0

    invoke-virtual {v0, v6, v7, v15}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 2248
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 2251
    .end local v5    # "k":I
    :cond_e
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "pc":I
    .local v5, "pc":I
    aget-byte v4, v10, v4

    .line 2252
    .end local v14    # "op":I
    .local v4, "op":I
    move v7, v1

    move v2, v4

    move v4, v5

    move-object v3, v10

    move/from16 v11, v16

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 2259
    .end local v1    # "continuationOp":I
    .end local v3    # "parenIndex":I
    .end local v4    # "op":I
    .end local v5    # "pc":I
    .end local v10    # "program":[B
    .local v2, "program":[B
    .restart local v7    # "continuationOp":I
    .restart local v14    # "op":I
    .restart local v15    # "pc":I
    :cond_f
    move-object v10, v2

    move/from16 v18, v7

    move v7, v5

    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v10    # "program":[B
    .restart local v18    # "continuationOp":I
    iget v1, v11, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    if-nez v1, :cond_10

    iget v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->index:I

    if-ne v1, v2, :cond_10

    .line 2261
    const/4 v1, 0x0

    .line 2262
    .end local v9    # "result":Z
    .local v1, "result":Z
    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2263
    .end local v8    # "continuationPc":I
    .local v2, "continuationPc":I
    iget v3, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2264
    .end local v18    # "continuationOp":I
    .local v3, "continuationOp":I
    move v9, v1

    move v8, v2

    move v7, v3

    move v2, v14

    move v4, v15

    move-object v15, v10

    goto/16 :goto_11

    .line 2266
    .end local v1    # "result":Z
    .end local v2    # "continuationPc":I
    .end local v3    # "continuationOp":I
    .restart local v8    # "continuationPc":I
    .restart local v9    # "result":Z
    .restart local v18    # "continuationOp":I
    :cond_10
    iget v1, v11, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    .local v1, "new_min":I
    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    .line 2267
    .local v2, "new_max":I
    if-eqz v1, :cond_11

    add-int/lit8 v1, v1, -0x1

    .line 2268
    :cond_11
    if-eq v2, v7, :cond_12

    add-int/lit8 v2, v2, -0x1

    .line 2269
    :cond_12
    move v4, v3

    iget v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget v5, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    iget v6, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    move/from16 v19, v4

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2277
    if-eqz v1, :cond_14

    .line 2278
    const/16 v3, 0x34

    .line 2279
    .end local v18    # "continuationOp":I
    .restart local v3    # "continuationOp":I
    move v4, v15

    .line 2280
    .end local v8    # "continuationPc":I
    .local v4, "continuationPc":I
    invoke-static {v10, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v5

    .line 2281
    .local v5, "parenCount":I
    add-int/lit8 v6, v15, 0x2

    .line 2282
    .end local v15    # "pc":I
    .local v6, "pc":I
    invoke-static {v10, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v8

    .line 2283
    .local v8, "parenIndex":I
    add-int/lit8 v6, v6, 0x4

    .line 2284
    const/4 v15, 0x0

    .local v15, "k":I
    :goto_9
    if-ge v15, v5, :cond_13

    .line 2285
    move/from16 v19, v1

    .end local v1    # "new_min":I
    .local v19, "new_min":I
    add-int v1, v8, v15

    move/from16 v21, v2

    const/4 v2, 0x0

    .end local v2    # "new_max":I
    .local v21, "new_max":I
    invoke-virtual {v0, v1, v7, v2}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 2284
    add-int/lit8 v15, v15, 0x1

    move/from16 v1, v19

    move/from16 v2, v21

    goto :goto_9

    .end local v19    # "new_min":I
    .end local v21    # "new_max":I
    .restart local v1    # "new_min":I
    .restart local v2    # "new_max":I
    :cond_13
    move/from16 v19, v1

    move/from16 v21, v2

    .line 2287
    .end local v1    # "new_min":I
    .end local v2    # "new_max":I
    .end local v5    # "parenCount":I
    .end local v8    # "parenIndex":I
    .end local v15    # "k":I
    .restart local v19    # "new_min":I
    .restart local v21    # "new_max":I
    move v7, v3

    move v8, v4

    goto :goto_a

    .line 2288
    .end local v3    # "continuationOp":I
    .end local v4    # "continuationPc":I
    .end local v6    # "pc":I
    .end local v19    # "new_min":I
    .end local v21    # "new_max":I
    .restart local v1    # "new_min":I
    .restart local v2    # "new_max":I
    .local v8, "continuationPc":I
    .local v15, "pc":I
    .restart local v18    # "continuationOp":I
    :cond_14
    move/from16 v19, v1

    move/from16 v21, v2

    .end local v1    # "new_min":I
    .end local v2    # "new_max":I
    .restart local v19    # "new_min":I
    .restart local v21    # "new_max":I
    iget v1, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2289
    .end local v8    # "continuationPc":I
    .local v1, "continuationPc":I
    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2290
    .end local v18    # "continuationOp":I
    .local v2, "continuationOp":I
    const/16 v7, 0x34

    invoke-static {v0, v7, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2291
    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    .line 2292
    add-int/lit8 v4, v15, 0x4

    .line 2293
    .end local v15    # "pc":I
    .local v4, "pc":I
    invoke-static {v10, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v3

    add-int v6, v4, v3

    move v8, v1

    move v7, v2

    .line 2295
    .end local v1    # "continuationPc":I
    .end local v2    # "continuationOp":I
    .end local v4    # "pc":I
    .restart local v6    # "pc":I
    .restart local v7    # "continuationOp":I
    .restart local v8    # "continuationPc":I
    :goto_a
    add-int/lit8 v4, v6, 0x1

    .end local v6    # "pc":I
    .restart local v4    # "pc":I
    aget-byte v2, v10, v6

    .line 2296
    .end local v14    # "op":I
    .local v2, "op":I
    move-object v3, v10

    move/from16 v11, v16

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 1912
    .end local v4    # "pc":I
    .end local v10    # "program":[B
    .end local v11    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .end local v19    # "new_min":I
    .end local v21    # "new_max":I
    .local v2, "program":[B
    .restart local v14    # "op":I
    .restart local v15    # "pc":I
    :pswitch_4
    move-object v10, v2

    move/from16 v18, v7

    move/from16 v16, v11

    move v7, v5

    .line 2144
    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v10    # "program":[B
    .restart local v18    # "continuationOp":I
    :goto_b
    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    move-result-object v11

    .line 2145
    .restart local v11    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    if-nez v9, :cond_16

    .line 2147
    iget v1, v11, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    if-nez v1, :cond_15

    const/4 v9, 0x1

    .line 2148
    :cond_15
    iget v1, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2149
    .end local v8    # "continuationPc":I
    .restart local v1    # "continuationPc":I
    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2150
    .end local v18    # "continuationOp":I
    .local v2, "continuationOp":I
    add-int/lit8 v4, v15, 0x4

    .line 2151
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    invoke-static {v10, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v3

    add-int/2addr v4, v3

    .line 2152
    move v8, v1

    move v7, v2

    move-object v15, v10

    move v2, v14

    goto/16 :goto_11

    .line 2154
    .end local v1    # "continuationPc":I
    .end local v2    # "continuationOp":I
    .end local v4    # "pc":I
    .restart local v8    # "continuationPc":I
    .restart local v15    # "pc":I
    .restart local v18    # "continuationOp":I
    :cond_16
    iget v1, v11, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    if-nez v1, :cond_18

    iget v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->index:I

    if-eq v1, v2, :cond_17

    iget v1, v11, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    if-nez v1, :cond_18

    .line 2157
    :cond_17
    const/4 v1, 0x0

    .line 2158
    .end local v9    # "result":Z
    .local v1, "result":Z
    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2159
    .end local v8    # "continuationPc":I
    .local v2, "continuationPc":I
    iget v3, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2160
    .end local v18    # "continuationOp":I
    .restart local v3    # "continuationOp":I
    add-int/lit8 v4, v15, 0x4

    .line 2161
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    invoke-static {v10, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v5

    add-int/2addr v4, v5

    .line 2162
    move v9, v1

    move v8, v2

    move v7, v3

    move-object v15, v10

    move v2, v14

    goto/16 :goto_11

    .line 2164
    .end local v1    # "result":Z
    .end local v2    # "continuationPc":I
    .end local v3    # "continuationOp":I
    .end local v4    # "pc":I
    .restart local v8    # "continuationPc":I
    .restart local v9    # "result":Z
    .restart local v15    # "pc":I
    .restart local v18    # "continuationOp":I
    :cond_18
    iget v1, v11, Lorg/mozilla/javascript/regexp/REProgState;->min:I

    .local v1, "new_min":I
    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->max:I

    .line 2165
    .local v2, "new_max":I
    if-eqz v1, :cond_19

    add-int/lit8 v1, v1, -0x1

    :cond_19
    move/from16 v19, v1

    .line 2166
    .end local v1    # "new_min":I
    .restart local v19    # "new_min":I
    if-eq v2, v7, :cond_1a

    add-int/lit8 v2, v2, -0x1

    :cond_1a
    move/from16 v20, v2

    .line 2167
    .end local v2    # "new_max":I
    .local v20, "new_max":I
    if-nez v20, :cond_1b

    .line 2168
    const/4 v1, 0x1

    .line 2169
    .end local v9    # "result":Z
    .local v1, "result":Z
    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2170
    .end local v8    # "continuationPc":I
    .local v2, "continuationPc":I
    iget v3, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2171
    .end local v18    # "continuationOp":I
    .restart local v3    # "continuationOp":I
    add-int/lit8 v4, v15, 0x4

    .line 2172
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    invoke-static {v10, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v5

    add-int/2addr v4, v5

    .line 2173
    move v9, v1

    move v8, v2

    move v7, v3

    move-object v15, v10

    move v2, v14

    goto/16 :goto_11

    .line 2175
    .end local v1    # "result":Z
    .end local v2    # "continuationPc":I
    .end local v3    # "continuationOp":I
    .end local v4    # "pc":I
    .restart local v8    # "continuationPc":I
    .restart local v9    # "result":Z
    .restart local v15    # "pc":I
    .restart local v18    # "continuationOp":I
    :cond_1b
    add-int/lit8 v4, v15, 0x6

    .line 2176
    .local v4, "nextpc":I
    aget-byte v2, v10, v4

    .line 2177
    .local v2, "nextop":I
    iget v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2178
    .local v1, "startcp":I
    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 2179
    add-int/lit8 v4, v4, 0x1

    .line 2180
    nop

    .line 2181
    const/4 v6, 0x1

    move/from16 v5, p3

    move-object v3, v10

    move v10, v1

    move-object/from16 v1, p2

    .end local v1    # "startcp":I
    .local v3, "program":[B
    .local v10, "startcp":I
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v6

    .line 2184
    move/from16 v21, v2

    move-object v0, v3

    .end local v2    # "nextop":I
    .end local v3    # "program":[B
    .local v0, "program":[B
    .local v6, "match":I
    .local v21, "nextop":I
    if-gez v6, :cond_1d

    .line 2185
    if-nez v19, :cond_1c

    move/from16 v1, v16

    goto :goto_c

    :cond_1c
    const/4 v1, 0x0

    .line 2186
    .end local v9    # "result":Z
    .local v1, "result":Z
    :goto_c
    iget v2, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2187
    .end local v8    # "continuationPc":I
    .local v2, "continuationPc":I
    iget v3, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2188
    .end local v18    # "continuationOp":I
    .local v3, "continuationOp":I
    add-int/lit8 v5, v15, 0x4

    .line 2189
    .end local v15    # "pc":I
    .local v5, "pc":I
    invoke-static {v0, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v7

    add-int/2addr v5, v7

    .line 2190
    move-object v15, v0

    move v9, v1

    move v8, v2

    move v7, v3

    move v4, v5

    move v2, v14

    move-object/from16 v0, p1

    goto/16 :goto_11

    .line 2192
    .end local v1    # "result":Z
    .end local v2    # "continuationPc":I
    .end local v3    # "continuationOp":I
    .end local v5    # "pc":I
    .restart local v8    # "continuationPc":I
    .restart local v9    # "result":Z
    .restart local v15    # "pc":I
    .restart local v18    # "continuationOp":I
    :cond_1d
    const/4 v1, 0x1

    .line 2193
    .end local v9    # "result":Z
    .restart local v1    # "result":Z
    move v4, v6

    move/from16 v22, v1

    move v9, v4

    goto :goto_d

    .line 2178
    .end local v0    # "program":[B
    .end local v6    # "match":I
    .end local v21    # "nextop":I
    .local v1, "startcp":I
    .local v2, "nextop":I
    .restart local v9    # "result":Z
    .local v10, "program":[B
    :cond_1e
    move/from16 v21, v2

    move-object v0, v10

    move v10, v1

    .end local v1    # "startcp":I
    .end local v2    # "nextop":I
    .restart local v0    # "program":[B
    .local v10, "startcp":I
    .restart local v21    # "nextop":I
    move/from16 v22, v9

    move v9, v4

    .line 2195
    .end local v4    # "nextpc":I
    .local v9, "nextpc":I
    .local v22, "result":Z
    :goto_d
    const/16 v18, 0x33

    .line 2196
    move v8, v15

    .line 2197
    iget v5, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    iget v6, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    const/4 v4, 0x0

    move v3, v10

    move/from16 v1, v19

    move/from16 v2, v20

    move-object v10, v0

    move-object/from16 v0, p1

    .end local v0    # "program":[B
    .end local v19    # "new_min":I
    .end local v20    # "new_max":I
    .local v1, "new_min":I
    .local v2, "new_max":I
    .local v3, "startcp":I
    .local v10, "program":[B
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2205
    move v6, v2

    .end local v1    # "new_min":I
    .end local v2    # "new_max":I
    .local v6, "new_max":I
    .restart local v19    # "new_min":I
    if-nez v19, :cond_20

    .line 2206
    iget v4, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    iget v5, v11, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    const/16 v1, 0x33

    move-object/from16 v0, p1

    move v2, v15

    .end local v15    # "pc":I
    .local v2, "pc":I
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BIIII)V

    .line 2213
    .end local v2    # "pc":I
    .restart local v15    # "pc":I
    invoke-static {v10, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v1

    .line 2214
    .local v1, "parenCount":I
    add-int/lit8 v4, v15, 0x2

    invoke-static {v10, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 2215
    .local v2, "parenIndex":I
    const/4 v4, 0x0

    .local v4, "k":I
    :goto_e
    if-ge v4, v1, :cond_1f

    .line 2216
    add-int v5, v2, v4

    move/from16 v20, v1

    const/4 v1, 0x0

    .end local v1    # "parenCount":I
    .local v20, "parenCount":I
    invoke-virtual {v0, v5, v7, v1}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 2215
    add-int/lit8 v4, v4, 0x1

    move/from16 v1, v20

    goto :goto_e

    .end local v20    # "parenCount":I
    .restart local v1    # "parenCount":I
    :cond_1f
    move/from16 v20, v1

    .end local v1    # "parenCount":I
    .restart local v20    # "parenCount":I
    goto :goto_f

    .line 2205
    .end local v2    # "parenIndex":I
    .end local v4    # "k":I
    .end local v20    # "parenCount":I
    :cond_20
    move-object/from16 v0, p1

    .line 2219
    .end local v3    # "startcp":I
    .end local v6    # "new_max":I
    .end local v11    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    .end local v19    # "new_min":I
    :goto_f
    aget-byte v1, v10, v9

    const/16 v2, 0x31

    if-eq v1, v2, :cond_21

    .line 2221
    move v1, v9

    .line 2222
    .end local v15    # "pc":I
    .local v1, "pc":I
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "pc":I
    .local v4, "pc":I
    aget-byte v2, v10, v1

    .line 2224
    .end local v9    # "nextpc":I
    .end local v14    # "op":I
    .end local v21    # "nextop":I
    .local v2, "op":I
    move-object v3, v10

    move/from16 v11, v16

    move/from16 v7, v18

    move/from16 v9, v22

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 2219
    .end local v2    # "op":I
    .end local v4    # "pc":I
    .restart local v9    # "nextpc":I
    .restart local v14    # "op":I
    .restart local v15    # "pc":I
    .restart local v21    # "nextop":I
    :cond_21
    move/from16 v9, v22

    goto/16 :goto_b

    .line 2134
    .end local v10    # "program":[B
    .end local v18    # "continuationOp":I
    .end local v21    # "nextop":I
    .end local v22    # "result":Z
    .local v2, "program":[B
    .restart local v7    # "continuationOp":I
    .local v9, "result":Z
    :pswitch_5
    move-object v10, v2

    move/from16 v18, v7

    move/from16 v16, v11

    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v10    # "program":[B
    .restart local v18    # "continuationOp":I
    const/4 v9, 0x1

    .line 2136
    move v4, v8

    .line 2137
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    move/from16 v2, v18

    .line 2138
    .end local v14    # "op":I
    .local v2, "op":I
    move-object v3, v10

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 2043
    .end local v4    # "pc":I
    .end local v10    # "program":[B
    .end local v18    # "continuationOp":I
    .local v2, "program":[B
    .restart local v7    # "continuationOp":I
    .restart local v14    # "op":I
    .restart local v15    # "pc":I
    :pswitch_6
    move-object v10, v2

    move/from16 v18, v7

    move/from16 v16, v11

    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v10    # "program":[B
    .restart local v18    # "continuationOp":I
    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    move-result-object v1

    .line 2044
    .local v1, "state":Lorg/mozilla/javascript/regexp/REProgState;
    iget v2, v1, Lorg/mozilla/javascript/regexp/REProgState;->index:I

    iput v2, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2045
    iget-object v2, v1, Lorg/mozilla/javascript/regexp/REProgState;->backTrack:Lorg/mozilla/javascript/regexp/REBackTrackData;

    iput-object v2, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2046
    iget v2, v1, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    .line 2047
    .end local v8    # "continuationPc":I
    .local v2, "continuationPc":I
    iget v3, v1, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    .line 2048
    .end local v18    # "continuationOp":I
    .local v3, "continuationOp":I
    if-ne v14, v4, :cond_23

    .line 2049
    if-nez v9, :cond_22

    move/from16 v4, v16

    goto :goto_10

    :cond_22
    const/4 v4, 0x0

    :goto_10
    move v9, v4

    .line 2052
    .end local v1    # "state":Lorg/mozilla/javascript/regexp/REProgState;
    :cond_23
    move v8, v2

    move v7, v3

    move v2, v14

    move v4, v15

    move-object v15, v10

    goto/16 :goto_11

    .line 2017
    .end local v3    # "continuationOp":I
    .end local v10    # "program":[B
    .local v2, "program":[B
    .restart local v7    # "continuationOp":I
    .restart local v8    # "continuationPc":I
    :pswitch_7
    move-object v10, v2

    move/from16 v18, v7

    move/from16 v16, v11

    .line 2018
    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v10    # "program":[B
    .restart local v18    # "continuationOp":I
    invoke-static {v10, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v1

    add-int v7, v15, v1

    .line 2019
    .local v7, "nextpc":I
    add-int/lit8 v1, v15, 0x2

    .line 2020
    .end local v15    # "pc":I
    .local v1, "pc":I
    move v2, v4

    add-int/lit8 v4, v1, 0x1

    .end local v1    # "pc":I
    .restart local v4    # "pc":I
    aget-byte v1, v10, v1

    .line 2021
    .end local v14    # "op":I
    .local v1, "op":I
    invoke-static {v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 2022
    const/4 v6, 0x0

    move/from16 v5, p3

    move-object v3, v10

    move v10, v2

    move v2, v1

    move-object/from16 v1, p2

    .end local v1    # "op":I
    .end local v10    # "program":[B
    .local v2, "op":I
    .local v3, "program":[B
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v6

    .line 2023
    move v11, v2

    move-object v15, v3

    move v14, v4

    .end local v2    # "op":I
    .end local v3    # "program":[B
    .end local v4    # "pc":I
    .local v6, "match":I
    .local v11, "op":I
    .local v14, "pc":I
    .local v15, "program":[B
    if-ltz v6, :cond_25

    aget-byte v1, v15, v6

    if-ne v1, v10, :cond_25

    .line 2024
    const/4 v1, 0x0

    .line 2025
    .end local v9    # "result":Z
    .local v1, "result":Z
    move v9, v1

    move v2, v11

    move v4, v14

    move/from16 v7, v18

    goto :goto_11

    .line 2021
    .end local v6    # "match":I
    .end local v11    # "op":I
    .end local v14    # "pc":I
    .end local v15    # "program":[B
    .local v1, "op":I
    .restart local v4    # "pc":I
    .restart local v9    # "result":Z
    .restart local v10    # "program":[B
    :cond_24
    move v11, v1

    move v14, v4

    move-object v15, v10

    move v10, v2

    .line 2028
    .end local v1    # "op":I
    .end local v4    # "pc":I
    .end local v10    # "program":[B
    .restart local v11    # "op":I
    .restart local v14    # "pc":I
    .restart local v15    # "program":[B
    :cond_25
    iget v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget-object v4, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v6, v8

    move/from16 v5, v18

    .end local v8    # "continuationPc":I
    .end local v18    # "continuationOp":I
    .local v5, "continuationOp":I
    .local v6, "continuationPc":I
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2036
    .end local v5    # "continuationOp":I
    .end local v6    # "continuationPc":I
    .restart local v8    # "continuationPc":I
    .restart local v18    # "continuationOp":I
    invoke-static {v0, v10, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2038
    .end local v7    # "nextpc":I
    move v2, v11

    move v4, v14

    move-object v3, v15

    move/from16 v11, v16

    move/from16 v7, v18

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 1995
    .end local v11    # "op":I
    .end local v18    # "continuationOp":I
    .local v2, "program":[B
    .local v7, "continuationOp":I
    .local v14, "op":I
    .local v15, "pc":I
    :pswitch_8
    move-object v3, v2

    move/from16 v18, v7

    move/from16 v16, v11

    .line 1996
    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v3    # "program":[B
    .restart local v18    # "continuationOp":I
    invoke-static {v3, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v1

    add-int v7, v15, v1

    .line 1997
    .local v7, "nextpc":I
    add-int/lit8 v4, v15, 0x2

    .line 1998
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    move v1, v4

    .end local v4    # "pc":I
    .local v1, "pc":I
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "pc":I
    .restart local v4    # "pc":I
    aget-byte v2, v3, v1

    .line 1999
    .end local v14    # "op":I
    .local v2, "op":I
    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 2000
    const/4 v6, 0x0

    move-object/from16 v1, p2

    move/from16 v5, p3

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v6

    move v10, v2

    move-object v15, v3

    move v11, v4

    .end local v2    # "op":I
    .end local v3    # "program":[B
    .end local v4    # "pc":I
    .local v10, "op":I
    .local v11, "pc":I
    .local v15, "program":[B
    if-gez v6, :cond_29

    .line 2001
    const/4 v1, 0x0

    .line 2002
    .end local v9    # "result":Z
    .local v1, "result":Z
    move v9, v1

    move v2, v10

    move v4, v11

    move/from16 v7, v18

    .line 2310
    .end local v1    # "result":Z
    .end local v10    # "op":I
    .end local v11    # "pc":I
    .end local v18    # "continuationOp":I
    .restart local v2    # "op":I
    .restart local v4    # "pc":I
    .local v7, "continuationOp":I
    .restart local v9    # "result":Z
    :goto_11
    if-nez v9, :cond_27

    .line 2311
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2312
    .local v1, "backTrackData":Lorg/mozilla/javascript/regexp/REBackTrackData;
    if-eqz v1, :cond_26

    .line 2313
    iget-object v3, v1, Lorg/mozilla/javascript/regexp/REBackTrackData;->previous:Lorg/mozilla/javascript/regexp/REBackTrackData;

    iput-object v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2314
    iget-object v3, v1, Lorg/mozilla/javascript/regexp/REBackTrackData;->parens:[J

    iput-object v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    .line 2315
    iget v3, v1, Lorg/mozilla/javascript/regexp/REBackTrackData;->cp:I

    iput v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2316
    iget-object v3, v1, Lorg/mozilla/javascript/regexp/REBackTrackData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    iput-object v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 2317
    iget v7, v1, Lorg/mozilla/javascript/regexp/REBackTrackData;->continuationOp:I

    .line 2318
    iget v8, v1, Lorg/mozilla/javascript/regexp/REBackTrackData;->continuationPc:I

    .line 2319
    iget v4, v1, Lorg/mozilla/javascript/regexp/REBackTrackData;->pc:I

    .line 2320
    iget v2, v1, Lorg/mozilla/javascript/regexp/REBackTrackData;->op:I

    .line 2321
    move-object v3, v15

    move/from16 v11, v16

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 2323
    :cond_26
    const/16 v17, 0x0

    return v17

    .line 2326
    .end local v1    # "backTrackData":Lorg/mozilla/javascript/regexp/REBackTrackData;
    :cond_27
    add-int/lit8 v1, v4, 0x1

    .end local v4    # "pc":I
    .local v1, "pc":I
    aget-byte v2, v15, v4

    move v4, v1

    move-object v3, v15

    move/from16 v11, v16

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 1999
    .end local v1    # "pc":I
    .end local v15    # "program":[B
    .restart local v3    # "program":[B
    .restart local v4    # "pc":I
    .local v7, "nextpc":I
    .restart local v18    # "continuationOp":I
    :cond_28
    move v10, v2

    move-object v15, v3

    move v11, v4

    .line 2004
    .end local v2    # "op":I
    .end local v3    # "program":[B
    .end local v4    # "pc":I
    .restart local v10    # "op":I
    .restart local v11    # "pc":I
    .restart local v15    # "program":[B
    :cond_29
    iget v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget-object v4, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v6, v8

    move/from16 v5, v18

    .end local v8    # "continuationPc":I
    .end local v18    # "continuationOp":I
    .restart local v5    # "continuationOp":I
    .restart local v6    # "continuationPc":I
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2012
    .end local v5    # "continuationOp":I
    .end local v6    # "continuationPc":I
    .restart local v8    # "continuationPc":I
    .restart local v18    # "continuationOp":I
    const/16 v1, 0x2b

    invoke-static {v0, v1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2014
    .end local v7    # "nextpc":I
    move v2, v10

    move v4, v11

    move-object v3, v15

    move/from16 v11, v16

    move/from16 v7, v18

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 1969
    .end local v10    # "op":I
    .end local v11    # "pc":I
    .end local v18    # "continuationOp":I
    .local v2, "program":[B
    .local v7, "continuationOp":I
    .restart local v14    # "op":I
    .local v15, "pc":I
    :pswitch_9
    move-object v3, v2

    move/from16 v18, v7

    move/from16 v16, v11

    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v3    # "program":[B
    .restart local v18    # "continuationOp":I
    invoke-static {v3, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v1

    .line 1970
    .local v1, "offset":I
    add-int v4, v15, v1

    .line 1971
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    add-int/lit8 v2, v4, 0x1

    .end local v4    # "pc":I
    .local v2, "pc":I
    aget-byte v1, v3, v4

    .line 1973
    .end local v14    # "op":I
    .local v1, "op":I
    move v4, v2

    const/4 v10, 0x0

    move v2, v1

    goto/16 :goto_3

    .line 1912
    .end local v1    # "op":I
    .end local v3    # "program":[B
    .end local v18    # "continuationOp":I
    .local v2, "program":[B
    .restart local v7    # "continuationOp":I
    .restart local v14    # "op":I
    .restart local v15    # "pc":I
    :pswitch_a
    move-object v3, v2

    move/from16 v18, v7

    move/from16 v16, v11

    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v3    # "program":[B
    .restart local v18    # "continuationOp":I
    move v4, v15

    .line 1946
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    :goto_12
    invoke-static {v3, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v1

    add-int v7, v4, v1

    .line 1947
    .local v7, "nextpc":I
    add-int/lit8 v4, v4, 0x2

    .line 1948
    move v1, v4

    .end local v4    # "pc":I
    .local v1, "pc":I
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "pc":I
    .restart local v4    # "pc":I
    aget-byte v2, v3, v1

    .line 1949
    .end local v14    # "op":I
    .local v2, "op":I
    iget v10, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1950
    .local v10, "startcp":I
    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reopIsSimple(I)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 1951
    const/4 v6, 0x1

    move-object/from16 v1, p2

    move/from16 v5, p3

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I

    move-result v6

    .line 1952
    move-object v11, v3

    .end local v3    # "program":[B
    .local v6, "match":I
    .local v11, "program":[B
    if-gez v6, :cond_2a

    .line 1953
    add-int/lit8 v0, v7, 0x1

    .end local v7    # "nextpc":I
    .local v0, "nextpc":I
    aget-byte v2, v11, v7

    .line 1954
    move v4, v0

    .line 1955
    move-object/from16 v0, p1

    move-object v3, v11

    move/from16 v11, v16

    move/from16 v7, v18

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 1957
    .end local v0    # "nextpc":I
    .restart local v7    # "nextpc":I
    :cond_2a
    const/4 v0, 0x1

    .line 1958
    .end local v9    # "result":Z
    .local v0, "result":Z
    move v1, v6

    .line 1959
    .end local v4    # "pc":I
    .restart local v1    # "pc":I
    add-int/lit8 v3, v1, 0x1

    .end local v1    # "pc":I
    .local v3, "pc":I
    aget-byte v1, v11, v1

    move v14, v0

    move v6, v1

    move v9, v3

    .end local v2    # "op":I
    .local v1, "op":I
    goto :goto_13

    .line 1950
    .end local v0    # "result":Z
    .end local v1    # "op":I
    .end local v6    # "match":I
    .end local v11    # "program":[B
    .restart local v2    # "op":I
    .local v3, "program":[B
    .restart local v4    # "pc":I
    .restart local v9    # "result":Z
    :cond_2b
    move-object v11, v3

    .end local v3    # "program":[B
    .restart local v11    # "program":[B
    move v6, v2

    move v14, v9

    move v9, v4

    .line 1961
    .end local v2    # "op":I
    .end local v4    # "pc":I
    .local v6, "op":I
    .local v9, "pc":I
    .local v14, "result":Z
    :goto_13
    add-int/lit8 v2, v7, 0x1

    .end local v7    # "nextpc":I
    .local v2, "nextpc":I
    aget-byte v1, v11, v7

    .line 1962
    .local v1, "nextop":B
    move-object/from16 v0, p1

    move v5, v8

    move v3, v10

    move/from16 v4, v18

    .end local v8    # "continuationPc":I
    .end local v10    # "startcp":I
    .end local v18    # "continuationOp":I
    .local v3, "startcp":I
    .local v4, "continuationOp":I
    .local v5, "continuationPc":I
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BIIII)V

    .line 1965
    .end local v1    # "nextop":B
    .end local v2    # "nextpc":I
    .end local v3    # "startcp":I
    .end local v4    # "continuationOp":I
    .end local v5    # "continuationPc":I
    .restart local v8    # "continuationPc":I
    .restart local v18    # "continuationOp":I
    move v2, v6

    move v4, v9

    move-object v3, v11

    move v9, v14

    move/from16 v11, v16

    move/from16 v7, v18

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 1985
    .end local v6    # "op":I
    .end local v11    # "program":[B
    .end local v18    # "continuationOp":I
    .local v2, "program":[B
    .local v7, "continuationOp":I
    .local v9, "result":Z
    .local v14, "op":I
    .restart local v15    # "pc":I
    :pswitch_b
    move/from16 v18, v7

    move/from16 v16, v11

    move-object v11, v2

    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v11    # "program":[B
    .restart local v18    # "continuationOp":I
    invoke-static {v11, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v1

    .line 1986
    .local v1, "parenIndex":I
    add-int/lit8 v4, v15, 0x2

    .line 1987
    .end local v15    # "pc":I
    .local v4, "pc":I
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensIndex(I)I

    move-result v2

    .line 1988
    .local v2, "cap_index":I
    iget v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    sub-int/2addr v3, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 1989
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "pc":I
    .local v3, "pc":I
    aget-byte v2, v11, v4

    .line 1991
    .end local v1    # "parenIndex":I
    .end local v14    # "op":I
    .local v2, "op":I
    move v4, v3

    move-object v3, v11

    move/from16 v11, v16

    const/4 v10, 0x0

    goto/16 :goto_3

    .line 1977
    .end local v3    # "pc":I
    .end local v11    # "program":[B
    .end local v18    # "continuationOp":I
    .local v2, "program":[B
    .restart local v7    # "continuationOp":I
    .restart local v14    # "op":I
    .restart local v15    # "pc":I
    :pswitch_c
    move/from16 v18, v7

    move/from16 v16, v11

    move-object v11, v2

    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v11    # "program":[B
    .restart local v18    # "continuationOp":I
    invoke-static {v11, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v1

    .line 1978
    .restart local v1    # "parenIndex":I
    add-int/lit8 v4, v15, 0x2

    .line 1979
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    iget v2, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    const/4 v10, 0x0

    invoke-virtual {v0, v1, v2, v10}, Lorg/mozilla/javascript/regexp/REGlobalData;->setParens(III)V

    .line 1980
    add-int/lit8 v2, v4, 0x1

    .end local v4    # "pc":I
    .local v2, "pc":I
    aget-byte v1, v11, v4

    .line 1982
    .end local v14    # "op":I
    .local v1, "op":I
    move v4, v2

    move-object v3, v11

    move/from16 v11, v16

    move v2, v1

    goto/16 :goto_3

    .line 2064
    .end local v1    # "op":I
    .end local v11    # "program":[B
    .end local v18    # "continuationOp":I
    .local v2, "program":[B
    .restart local v7    # "continuationOp":I
    .restart local v14    # "op":I
    .restart local v15    # "pc":I
    :pswitch_d
    move/from16 v18, v7

    move/from16 v16, v11

    move-object v11, v2

    move v7, v3

    .end local v2    # "program":[B
    .end local v7    # "continuationOp":I
    .restart local v11    # "program":[B
    .restart local v18    # "continuationOp":I
    const/4 v1, 0x0

    .line 2065
    .local v1, "greedy":Z
    sparse-switch v14, :sswitch_data_0

    .line 2098
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 2081
    :sswitch_0
    const/4 v1, 0x1

    .line 2084
    :sswitch_1
    const/4 v2, 0x0

    .line 2085
    .local v2, "min":I
    const/4 v3, 0x1

    .line 2086
    .local v3, "max":I
    move v4, v15

    move v15, v1

    move v1, v2

    move v2, v3

    goto :goto_14

    .line 2074
    .end local v2    # "min":I
    .end local v3    # "max":I
    :sswitch_2
    const/4 v1, 0x1

    .line 2077
    :sswitch_3
    const/4 v2, 0x1

    .line 2078
    .restart local v2    # "min":I
    const/4 v3, -0x1

    .line 2079
    .restart local v3    # "max":I
    move v4, v15

    move v15, v1

    move v1, v2

    move v2, v3

    goto :goto_14

    .line 2067
    .end local v2    # "min":I
    .end local v3    # "max":I
    :sswitch_4
    const/4 v1, 0x1

    .line 2070
    :sswitch_5
    const/4 v2, 0x0

    .line 2071
    .restart local v2    # "min":I
    const/4 v3, -0x1

    .line 2072
    .restart local v3    # "max":I
    move v4, v15

    move v15, v1

    move v1, v2

    move v2, v3

    goto :goto_14

    .line 2088
    .end local v2    # "min":I
    .end local v3    # "max":I
    :sswitch_6
    const/4 v1, 0x1

    .line 2091
    :sswitch_7
    invoke-static {v11, v15}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v2

    .line 2092
    .restart local v2    # "min":I
    add-int/lit8 v4, v15, 0x2

    .line 2094
    .end local v15    # "pc":I
    .restart local v4    # "pc":I
    invoke-static {v11, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .line 2095
    .restart local v3    # "max":I
    add-int/lit8 v4, v4, 0x2

    .line 2096
    move v15, v1

    move v1, v2

    move v2, v3

    .line 2100
    .end local v3    # "max":I
    .local v1, "min":I
    .local v2, "max":I
    .local v15, "greedy":Z
    :goto_14
    iget v3, v0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    move v5, v4

    .end local v4    # "pc":I
    .local v5, "pc":I
    const/4 v4, 0x0

    move v6, v8

    move v8, v5

    move/from16 v5, v18

    .end local v18    # "continuationOp":I
    .local v5, "continuationOp":I
    .local v6, "continuationPc":I
    .local v8, "pc":I
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    .line 2108
    .end local v5    # "continuationOp":I
    .restart local v18    # "continuationOp":I
    if-eqz v15, :cond_2c

    .line 2109
    const/16 v3, 0x33

    invoke-static {v0, v3, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2110
    const/16 v3, 0x33

    .line 2111
    .end local v18    # "continuationOp":I
    .local v3, "continuationOp":I
    move v4, v8

    .line 2113
    .end local v6    # "continuationPc":I
    .local v4, "continuationPc":I
    add-int/lit8 v5, v8, 0x6

    move v7, v3

    .end local v8    # "pc":I
    .local v5, "pc":I
    goto :goto_15

    .line 2115
    .end local v3    # "continuationOp":I
    .end local v4    # "continuationPc":I
    .end local v5    # "pc":I
    .restart local v6    # "continuationPc":I
    .restart local v8    # "pc":I
    .restart local v18    # "continuationOp":I
    :cond_2c
    if-eqz v1, :cond_2d

    .line 2116
    const/16 v3, 0x34

    .line 2117
    .end local v18    # "continuationOp":I
    .restart local v3    # "continuationOp":I
    move v4, v8

    .line 2119
    .end local v6    # "continuationPc":I
    .restart local v4    # "continuationPc":I
    add-int/lit8 v5, v8, 0x6

    move v7, v3

    .end local v8    # "pc":I
    .restart local v5    # "pc":I
    goto :goto_15

    .line 2121
    .end local v3    # "continuationOp":I
    .end local v4    # "continuationPc":I
    .end local v5    # "pc":I
    .restart local v6    # "continuationPc":I
    .restart local v8    # "pc":I
    .restart local v18    # "continuationOp":I
    :cond_2d
    invoke-static {v0, v7, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V

    .line 2122
    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;

    .line 2123
    add-int/lit8 v4, v8, 0x4

    .line 2124
    .end local v8    # "pc":I
    .local v4, "pc":I
    invoke-static {v11, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getOffset([BI)I

    move-result v3

    add-int v5, v4, v3

    move v8, v6

    move/from16 v7, v18

    .line 2127
    .end local v4    # "pc":I
    .end local v6    # "continuationPc":I
    .end local v18    # "continuationOp":I
    .restart local v5    # "pc":I
    .restart local v7    # "continuationOp":I
    .local v8, "continuationPc":I
    :goto_15
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "pc":I
    .restart local v4    # "pc":I
    aget-byte v2, v11, v5

    .line 2129
    .end local v1    # "min":I
    .end local v14    # "op":I
    .end local v15    # "greedy":Z
    .local v2, "op":I
    move-object v3, v11

    move/from16 v11, v16

    goto/16 :goto_3

    nop

    :pswitch_data_0
    .packed-switch 0x19
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x19 -> :sswitch_6
        0x1a -> :sswitch_4
        0x1b -> :sswitch_2
        0x1c -> :sswitch_0
        0x2d -> :sswitch_5
        0x2e -> :sswitch_3
        0x2f -> :sswitch_1
        0x30 -> :sswitch_7
    .end sparse-switch
.end method

.method private static flatNIMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;IILjava/lang/String;I)Z
    .locals 7
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "matchChars"    # I
    .param p2, "length"    # I
    .param p3, "input"    # Ljava/lang/String;
    .param p4, "end"    # I

    .line 1363
    iget v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v0, p2

    const/4 v1, 0x0

    if-le v0, p4, :cond_0

    return v1

    .line 1364
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    .line 1365
    .local v0, "source":[C
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, p2, :cond_2

    .line 1366
    add-int v3, p1, v2

    aget-char v3, v0, v3

    .line 1367
    .local v3, "c1":C
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v2

    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1368
    .local v4, "c2":C
    if-eq v3, v4, :cond_1

    invoke-static {v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v5

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v6

    if-eq v5, v6, :cond_1

    .line 1369
    return v1

    .line 1365
    .end local v3    # "c1":C
    .end local v4    # "c2":C
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1372
    .end local v2    # "i":I
    :cond_2
    iget v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v1, p2

    iput v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1373
    const/4 v1, 0x1

    return v1
.end method

.method private static flatNMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;IILjava/lang/String;I)Z
    .locals 4
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "matchChars"    # I
    .param p2, "length"    # I
    .param p3, "input"    # Ljava/lang/String;
    .param p4, "end"    # I

    .line 1351
    iget v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v0, p2

    const/4 v1, 0x0

    if-le v0, p4, :cond_0

    return v1

    .line 1352
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-ge v0, p2, :cond_2

    .line 1353
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int v3, p1, v0

    aget-char v2, v2, v3

    iget v3, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v3, v0

    invoke-virtual {p3, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_1

    .line 1354
    return v1

    .line 1352
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1357
    .end local v0    # "i":I
    :cond_2
    iget v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v0, p2

    iput v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1358
    const/4 v0, 0x1

    return v0
.end method

.method private static getDecimalValue(CLorg/mozilla/javascript/regexp/CompilerState;Ljava/lang/String;)I
    .locals 6
    .param p0, "c"    # C
    .param p1, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;
    .param p2, "overflowMessageId"    # Ljava/lang/String;

    .line 757
    const/4 v0, 0x0

    .line 758
    .local v0, "overflow":Z
    iget v1, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 759
    .local v1, "start":I
    iget-object v2, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    .line 760
    .local v2, "src":[C
    add-int/lit8 v3, p0, -0x30

    .line 761
    .local v3, "value":I
    :goto_0
    iget v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v5, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-eq v4, v5, :cond_3

    .line 762
    iget v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char p0, v2, v4

    .line 763
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_0

    .line 764
    goto :goto_2

    .line 766
    :cond_0
    if-nez v0, :cond_2

    .line 767
    mul-int/lit8 v4, v3, 0xa

    add-int/lit8 v5, p0, -0x30

    add-int/2addr v4, v5

    .line 768
    .local v4, "v":I
    const v5, 0xffff

    if-ge v4, v5, :cond_1

    .line 769
    move v3, v4

    goto :goto_1

    .line 771
    :cond_1
    const/4 v0, 0x1

    .line 772
    const v3, 0xffff

    .line 761
    .end local v4    # "v":I
    :cond_2
    :goto_1
    iget v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    goto :goto_0

    .line 776
    :cond_3
    :goto_2
    if-eqz v0, :cond_4

    .line 777
    iget v4, p1, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v4, v1

    invoke-static {v2, v1, v4}, Ljava/lang/String;->valueOf([CII)Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 779
    :cond_4
    return v3
.end method

.method private static getImpl(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/regexp/RegExpImpl;
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;

    .line 229
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->getRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/regexp/RegExpImpl;

    return-object v0
.end method

.method private static getIndex([BI)I
    .locals 2
    .param p0, "array"    # [B
    .param p1, "pc"    # I

    .line 1176
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method private static getOffset([BI)I
    .locals 1
    .param p0, "array"    # [B
    .param p1, "pc"    # I

    .line 1164
    invoke-static {p0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v0

    return v0
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 120
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExpInstantiator;->withLanguageVersion(I)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v0

    .line 121
    .local v0, "proto":Lorg/mozilla/javascript/regexp/NativeRegExp;
    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, ""

    invoke-static {p0, v3, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v1

    iput-object v1, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    .line 122
    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->activatePrototypeMap(I)V

    .line 123
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 124
    invoke-static {p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 126
    new-instance v1, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;

    invoke-direct {v1}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;-><init>()V

    .line 129
    .local v1, "ctor":Lorg/mozilla/javascript/regexp/NativeRegExpCtor;
    const-string v2, "constructor"

    const/4 v3, 0x2

    invoke-virtual {v0, v2, v1, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 131
    invoke-static {v1, p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->setFunctionProtoAndParent(Lorg/mozilla/javascript/BaseFunction;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V

    .line 133
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->setImmunePrototypeProperty(Ljava/lang/Object;)V

    .line 135
    if-eqz p2, :cond_0

    .line 136
    invoke-virtual {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->sealObject()V

    .line 137
    invoke-virtual {v1}, Lorg/mozilla/javascript/regexp/NativeRegExpCtor;->sealObject()V

    .line 140
    :cond_0
    const-string v2, "RegExp"

    invoke-static {p1, v2, v1, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 142
    invoke-static {p0, p1, v1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->addSymbolSpecies(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdScriptableObject;)V

    .line 143
    return-void
.end method

.method private static isControlLetter(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 403
    const/16 v0, 0x61

    if-gt v0, p0, :cond_0

    const/16 v0, 0x7a

    if-le p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x41

    if-gt v0, p0, :cond_2

    const/16 v0, 0x5a

    if-gt p0, v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static isDigit(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 395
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

.method private static isLineTerm(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 407
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v0

    return v0
.end method

.method private static isREWhiteSpace(I)Z
    .locals 1
    .param p0, "c"    # I

    .line 411
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v0

    return v0
.end method

.method private static isWord(C)Z
    .locals 1
    .param p0, "c"    # C

    .line 399
    const/16 v0, 0x61

    if-gt v0, p0, :cond_0

    const/16 v0, 0x7a

    if-le p0, v0, :cond_3

    :cond_0
    const/16 v0, 0x41

    if-gt v0, p0, :cond_1

    const/16 v0, 0x5a

    if-le p0, v0, :cond_3

    :cond_1
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v0

    if-nez v0, :cond_3

    const/16 v0, 0x5f

    if-ne p0, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private js_SymbolMatchAll(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 2803
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->isObject(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2807
    array-length v3, v2

    const/4 v4, 0x0

    if-lez v3, :cond_0

    aget-object v3, v2, v4

    goto :goto_0

    :cond_0
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    :goto_0
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 2809
    .local v8, "s":Ljava/lang/String;
    invoke-static/range {p2 .. p2}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 2810
    .local v3, "topLevelScope":Lorg/mozilla/javascript/Scriptable;
    nop

    .line 2811
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v3, v5}, Lorg/mozilla/javascript/ScriptRuntime;->getExistingCtor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Function;

    move-result-object v11

    .line 2812
    .local v11, "defaultConstructor":Lorg/mozilla/javascript/Function;
    nop

    .line 2813
    invoke-static {v0, v1, v11}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->speciesConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Constructable;)Lorg/mozilla/javascript/Constructable;

    move-result-object v12

    .line 2815
    .local v12, "c":Lorg/mozilla/javascript/Constructable;
    const-string v5, "flags"

    invoke-static {v1, v5, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    .line 2817
    .local v13, "flags":Ljava/lang/String;
    filled-new-array {v1, v13}, [Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v6, p2

    invoke-interface {v12, v0, v6, v5}, Lorg/mozilla/javascript/Constructable;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 2819
    .local v7, "matcher":Lorg/mozilla/javascript/Scriptable;
    nop

    .line 2820
    const-string v5, "lastIndex"

    invoke-static {v1, v5, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toLength(Ljava/lang/Object;)J

    move-result-wide v14

    .line 2821
    .local v14, "lastIndex":J
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v7, v5, v9, v0}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectProp(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    .line 2822
    const/16 v5, 0x67

    invoke-virtual {v13, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v9, 0x1

    const/4 v10, -0x1

    if-eq v5, v10, :cond_1

    move v5, v9

    goto :goto_1

    :cond_1
    move v5, v4

    .line 2823
    .local v5, "global":Z
    :goto_1
    const/16 v4, 0x75

    invoke-virtual {v13, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ne v4, v10, :cond_3

    const/16 v4, 0x76

    invoke-virtual {v13, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-eq v4, v10, :cond_2

    goto :goto_2

    :cond_2
    const/4 v10, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    move v10, v9

    .line 2825
    .local v10, "fullUnicode":Z
    :goto_3
    move v9, v5

    .end local v5    # "global":Z
    .local v9, "global":Z
    new-instance v5, Lorg/mozilla/javascript/regexp/NativeRegExpStringIterator;

    invoke-direct/range {v5 .. v10}, Lorg/mozilla/javascript/regexp/NativeRegExpStringIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ZZ)V

    return-object v5

    .line 2804
    .end local v3    # "topLevelScope":Lorg/mozilla/javascript/Scriptable;
    .end local v7    # "matcher":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "s":Ljava/lang/String;
    .end local v9    # "global":Z
    .end local v10    # "fullUnicode":Z
    .end local v11    # "defaultConstructor":Lorg/mozilla/javascript/Function;
    .end local v12    # "c":Lorg/mozilla/javascript/Constructable;
    .end local v13    # "flags":Ljava/lang/String;
    .end local v14    # "lastIndex":J
    :cond_4
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "msg.arg.not.object"

    invoke-static {v4, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3
.end method

.method static js_exec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2797
    const-string v0, "exec"

    invoke-static {p2, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p0, p1, p3, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static matchRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECompiled;Ljava/lang/String;IIZ)Z
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p2, "re"    # Lorg/mozilla/javascript/regexp/RECompiled;
    .param p3, "input"    # Ljava/lang/String;
    .param p4, "start"    # I
    .param p5, "end"    # I
    .param p6, "multiline"    # Z

    .line 2338
    iget v0, p2, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2339
    iget v0, p2, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    new-array v0, v0, [J

    iput-object v0, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    goto :goto_0

    .line 2341
    :cond_0
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    .line 2344
    :goto_0
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2345
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 2347
    const/4 v0, 0x1

    const/4 v2, 0x0

    if-nez p6, :cond_2

    iget v3, p2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v2

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v0

    :goto_2
    iput-boolean v3, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->multiline:Z

    .line 2348
    iput-object p2, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    .line 2350
    iget-object v3, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v3, v3, Lorg/mozilla/javascript/regexp/RECompiled;->anchorCh:I

    .line 2355
    .local v3, "anchorCh":I
    move v4, p4

    .local v4, "i":I
    :goto_3
    if-gt v4, p5, :cond_b

    .line 2361
    if-ltz v3, :cond_6

    .line 2363
    :goto_4
    if-ne v4, p5, :cond_3

    .line 2364
    return v2

    .line 2366
    :cond_3
    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 2367
    .local v5, "matchCh":C
    if-eq v5, v3, :cond_6

    iget-object v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_4

    .line 2369
    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v6

    int-to-char v7, v3

    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v7

    if-ne v6, v7, :cond_4

    .line 2370
    goto :goto_5

    .line 2373
    :cond_4
    iget-object v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v6, v6, 0x10

    if-eqz v6, :cond_5

    .line 2374
    return v2

    .line 2377
    :cond_5
    nop

    .end local v5    # "matchCh":C
    add-int/lit8 v4, v4, 0x1

    .line 2378
    goto :goto_4

    .line 2380
    :cond_6
    :goto_5
    iput v4, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2381
    sub-int v5, v4, p4

    iput v5, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    .line 2382
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_6
    iget v6, p2, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    if-ge v5, v6, :cond_7

    .line 2383
    iget-object v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->parens:[J

    const-wide/16 v7, -0x1

    aput-wide v7, v6, v5

    .line 2382
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 2385
    .end local v5    # "j":I
    :cond_7
    invoke-static {p0, p1, p3, p5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeREBytecode(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I)Z

    move-result v5

    .line 2387
    .local v5, "result":Z
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 2388
    iput-object v1, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 2389
    if-eqz v5, :cond_8

    .line 2390
    return v0

    .line 2392
    :cond_8
    const/4 v6, -0x2

    if-ne v3, v6, :cond_9

    iget-boolean v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->multiline:Z

    if-nez v6, :cond_9

    .line 2393
    iput p5, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    .line 2394
    return v2

    .line 2397
    :cond_9
    iget-object v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v6, v6, 0x10

    if-eqz v6, :cond_a

    .line 2398
    return v2

    .line 2401
    :cond_a
    iget v6, p1, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/2addr v6, p4

    .line 2355
    .end local v4    # "i":I
    .end local v5    # "result":Z
    .local v6, "i":I
    add-int/lit8 v4, v6, 0x1

    .end local v6    # "i":I
    .restart local v4    # "i":I
    goto :goto_3

    .line 2403
    .end local v4    # "i":I
    :cond_b
    return v2
.end method

.method private static parseAlternative(Lorg/mozilla/javascript/regexp/CompilerState;)Z
    .locals 5
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;

    .line 524
    const/4 v0, 0x0

    .line 525
    .local v0, "headTerm":Lorg/mozilla/javascript/regexp/RENode;
    const/4 v1, 0x0

    .line 526
    .local v1, "tailTerm":Lorg/mozilla/javascript/regexp/RENode;
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    .line 528
    .local v2, "source":[C
    :cond_0
    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v4, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-eq v3, v4, :cond_4

    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v3, v2, v3

    const/16 v4, 0x7c

    if-eq v3, v4, :cond_4

    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    if-eqz v3, :cond_1

    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v3, v2, v3

    const/16 v4, 0x29

    if-ne v3, v4, :cond_1

    goto :goto_1

    .line 536
    :cond_1
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseTerm(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v3

    if-nez v3, :cond_2

    const/4 v3, 0x0

    return v3

    .line 537
    :cond_2
    if-nez v0, :cond_3

    .line 538
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 539
    move-object v1, v0

    goto :goto_0

    .line 540
    :cond_3
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v3, v1, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    .line 541
    :goto_0
    iget-object v3, v1, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    if-eqz v3, :cond_0

    iget-object v1, v1, Lorg/mozilla/javascript/regexp/RENode;->next:Lorg/mozilla/javascript/regexp/RENode;

    goto :goto_0

    .line 531
    :cond_4
    :goto_1
    const/4 v3, 0x1

    if-nez v0, :cond_5

    .line 532
    new-instance v4, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v4, v3}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v4, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    goto :goto_2

    .line 533
    :cond_5
    iput-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 534
    :goto_2
    return v3
.end method

.method private static parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z
    .locals 9
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;

    .line 469
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseAlternative(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 470
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    .line 471
    .local v0, "source":[C
    iget v2, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 472
    .local v2, "index":I
    array-length v3, v0

    const/4 v4, 0x1

    if-eq v2, v3, :cond_6

    aget-char v3, v0, v2

    const/16 v5, 0x7c

    if-ne v3, v5, :cond_6

    .line 474
    iget v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 475
    new-instance v3, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v5, 0x1f

    invoke-direct {v3, v5}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    .line 476
    .local v3, "result":Lorg/mozilla/javascript/regexp/RENode;
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v5, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    .line 477
    invoke-static {p0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v5

    if-nez v5, :cond_1

    return v1

    .line 478
    :cond_1
    iget-object v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    .line 479
    iput-object v3, p0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 484
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/16 v5, 0xe

    if-ne v1, v5, :cond_3

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v1, v5, :cond_3

    .line 485
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_2

    const/16 v1, 0x35

    goto :goto_0

    :cond_2
    const/16 v1, 0x36

    :goto_0
    iput-byte v1, v3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    .line 486
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-char v1, v1, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    iput-char v1, v3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 487
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-char v1, v1, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    iput v1, v3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    .line 490
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v1, v1, 0xd

    iput v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_1

    .line 491
    :cond_3
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    const/16 v6, 0x37

    const/16 v7, 0x100

    const/16 v8, 0x16

    if-ne v1, v8, :cond_4

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RENode;->index:I

    if-ge v1, v7, :cond_4

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v1, v5, :cond_4

    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_4

    .line 495
    iput-byte v6, v3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    .line 496
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-char v1, v1, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    iput-char v1, v3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 497
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RENode;->index:I

    iput v1, v3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    .line 500
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v1, v1, 0xd

    iput v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_1

    .line 501
    :cond_4
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v1, v5, :cond_5

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget-byte v1, v1, Lorg/mozilla/javascript/regexp/RENode;->op:B

    if-ne v1, v8, :cond_5

    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RENode;->index:I

    if-ge v1, v7, :cond_5

    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->flags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_5

    .line 505
    iput-byte v6, v3, Lorg/mozilla/javascript/regexp/RENode;->op:B

    .line 506
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    iget-char v1, v1, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    iput-char v1, v3, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 507
    iget-object v1, v3, Lorg/mozilla/javascript/regexp/RENode;->kid2:Lorg/mozilla/javascript/regexp/RENode;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RENode;->index:I

    iput v1, v3, Lorg/mozilla/javascript/regexp/RENode;->index:I

    .line 510
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v1, v1, 0xd

    iput v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_1

    .line 513
    :cond_5
    iget v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v1, v1, 0x9

    iput v1, p0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 516
    .end local v3    # "result":Lorg/mozilla/javascript/regexp/RENode;
    :cond_6
    :goto_1
    return v4
.end method

.method private static parseTerm(Lorg/mozilla/javascript/regexp/CompilerState;)Z
    .locals 21
    .param p0, "state"    # Lorg/mozilla/javascript/regexp/CompilerState;

    .line 783
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpbegin:[C

    .line 784
    .local v1, "src":[C
    iget v2, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v3, v2, 0x1

    iput v3, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v2

    .line 785
    .local v2, "c":C
    const/4 v3, 0x2

    .line 786
    .local v3, "nDigits":I
    iget v4, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    .line 791
    .local v4, "parenBaseCount":I
    const/16 v5, 0xc

    const/16 v6, 0x3f

    const/16 v7, 0xe

    const/4 v8, 0x6

    const/4 v9, 0x4

    const/4 v10, 0x2

    const/16 v12, 0x8

    const-string v13, ""

    const/4 v15, 0x1

    sparse-switch v2, :sswitch_data_0

    .line 1055
    move/from16 v18, v5

    const/16 v16, 0x0

    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v5, v7}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1056
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-char v2, v5, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 1057
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v15, v5, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 1058
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v7, v15

    iput v7, v5, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    .line 1059
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    const/16 v17, 0x3

    add-int/lit8 v5, v5, 0x3

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto/16 :goto_9

    .line 794
    :sswitch_0
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v5, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 795
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v15

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 796
    return v15

    .line 802
    :sswitch_1
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v8, v10, :cond_8

    .line 803
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v10, v8, 0x1

    iput v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v8

    .line 804
    const/16 v8, 0x37

    const/16 v10, 0x20

    const/16 v16, 0x0

    const-string v14, "msg.bad.backref"

    const/16 v17, 0x3

    const/16 v11, 0x30

    sparse-switch v2, :sswitch_data_1

    .line 965
    move/from16 v18, v5

    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v5, v7}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 966
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-char v2, v5, Lorg/mozilla/javascript/regexp/RENode;->chr:C

    .line 967
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v15, v5, Lorg/mozilla/javascript/regexp/RENode;->length:I

    .line 968
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v7, v15

    iput v7, v5, Lorg/mozilla/javascript/regexp/RENode;->flatIndex:I

    .line 969
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v5, v5, 0x3

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 970
    goto/16 :goto_9

    .line 956
    :sswitch_2
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v8, 0x9

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 957
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 958
    move/from16 v18, v5

    goto/16 :goto_9

    .line 902
    :sswitch_3
    const/16 v2, 0xb

    .line 903
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 904
    move/from16 v18, v5

    goto/16 :goto_9

    .line 918
    :sswitch_4
    add-int/lit8 v3, v3, 0x2

    .line 921
    :sswitch_5
    const/4 v7, 0x0

    .line 923
    .local v7, "n":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    if-ge v8, v3, :cond_1

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v9, v10, :cond_1

    .line 924
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v10, v9, 0x1

    iput v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v9

    .line 925
    invoke-static {v2, v7}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v7

    .line 926
    if-gez v7, :cond_0

    .line 929
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v10, v8, 0x2

    sub-int/2addr v9, v10

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 930
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v10, v9, 0x1

    iput v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v9

    .line 931
    goto :goto_1

    .line 923
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 934
    :cond_1
    :goto_1
    int-to-char v2, v7

    .line 936
    .end local v7    # "n":I
    .end local v8    # "i":I
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 937
    move/from16 v18, v5

    goto/16 :goto_9

    .line 898
    :sswitch_6
    const/16 v2, 0x9

    .line 899
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 900
    move/from16 v18, v5

    goto/16 :goto_9

    .line 948
    :sswitch_7
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v8, 0xb

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 949
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 950
    move/from16 v18, v5

    goto/16 :goto_9

    .line 894
    :sswitch_8
    const/16 v2, 0xd

    .line 895
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 896
    move/from16 v18, v5

    goto/16 :goto_9

    .line 890
    :sswitch_9
    const/16 v2, 0xa

    .line 891
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 892
    move/from16 v18, v5

    goto/16 :goto_9

    .line 886
    :sswitch_a
    const/16 v2, 0xc

    .line 887
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 888
    move/from16 v18, v5

    goto/16 :goto_9

    .line 940
    :sswitch_b
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    const/4 v8, 0x7

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 941
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 942
    move/from16 v18, v5

    goto/16 :goto_9

    .line 907
    :sswitch_c
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v7, v8, :cond_2

    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v7

    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isControlLetter(C)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 908
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v8, v7, 0x1

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v7

    and-int/lit8 v7, v7, 0x1f

    int-to-char v2, v7

    goto :goto_2

    .line 911
    :cond_2
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 912
    const/16 v2, 0x5c

    .line 914
    :goto_2
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 915
    move/from16 v18, v5

    goto/16 :goto_9

    .line 807
    :sswitch_d
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v5, v9}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 808
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v15

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 809
    return v15

    .line 960
    :sswitch_e
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v8, 0xa

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 961
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 962
    move/from16 v18, v5

    goto/16 :goto_9

    .line 952
    :sswitch_f
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v7, v5}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 953
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 954
    move/from16 v18, v5

    goto/16 :goto_9

    .line 944
    :sswitch_10
    new-instance v7, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v7, v12}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 945
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 946
    move/from16 v18, v5

    goto/16 :goto_9

    .line 811
    :sswitch_11
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/4 v6, 0x5

    invoke-direct {v5, v6}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 812
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v15

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 813
    return v15

    .line 846
    :sswitch_12
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v7, v15

    .line 847
    .local v7, "termStart":I
    const-string v9, "msg.overlarge.backref"

    invoke-static {v2, v0, v9}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getDecimalValue(CLorg/mozilla/javascript/regexp/CompilerState;Ljava/lang/String;)I

    move-result v9

    .line 848
    .local v9, "num":I
    move/from16 v18, v5

    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->backReferenceLimit:I

    if-le v9, v5, :cond_3

    .line 849
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cx:Lorg/mozilla/javascript/Context;

    invoke-static {v5, v14, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportWarning(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 854
    :cond_3
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->backReferenceLimit:I

    if-le v9, v5, :cond_6

    .line 855
    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 856
    const/16 v5, 0x38

    if-lt v2, v5, :cond_4

    .line 859
    const/16 v2, 0x5c

    .line 860
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 861
    goto/16 :goto_9

    .line 863
    :cond_4
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v5, v15

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 864
    add-int/lit8 v5, v2, -0x30

    .line 865
    .end local v9    # "num":I
    .local v5, "num":I
    :goto_3
    if-ge v5, v10, :cond_5

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v13, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v9, v13, :cond_5

    .line 866
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v9

    .line 867
    if-lt v2, v11, :cond_5

    if-gt v2, v8, :cond_5

    .line 868
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v9, v15

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 869
    mul-int/lit8 v9, v5, 0x8

    add-int/lit8 v13, v2, -0x30

    add-int v5, v9, v13

    goto :goto_3

    .line 872
    :cond_5
    int-to-char v2, v5

    .line 873
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 874
    goto/16 :goto_9

    .line 877
    .end local v5    # "num":I
    .restart local v9    # "num":I
    :cond_6
    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v8, 0xd

    invoke-direct {v5, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 878
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    add-int/lit8 v8, v9, -0x1

    iput v8, v5, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    .line 879
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v5, v5, 0x3

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 880
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->maxBackReference:I

    if-ge v5, v9, :cond_14

    .line 881
    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->maxBackReference:I

    goto/16 :goto_9

    .line 822
    .end local v7    # "termStart":I
    .end local v9    # "num":I
    :sswitch_13
    move/from16 v18, v5

    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cx:Lorg/mozilla/javascript/Context;

    invoke-static {v5, v14, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportWarning(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 824
    const/4 v5, 0x0

    .line 827
    .restart local v5    # "num":I
    :goto_4
    if-ge v5, v10, :cond_7

    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v7, v9, :cond_7

    .line 828
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v7

    .line 829
    if-lt v2, v11, :cond_7

    if-gt v2, v8, :cond_7

    .line 830
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 831
    mul-int/lit8 v7, v5, 0x8

    add-int/lit8 v9, v2, -0x30

    add-int v5, v7, v9

    goto :goto_4

    .line 834
    :cond_7
    int-to-char v2, v5

    .line 835
    invoke-static {v0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->doFlat(Lorg/mozilla/javascript/regexp/CompilerState;C)V

    .line 836
    goto/16 :goto_9

    .line 975
    .end local v5    # "num":I
    :cond_8
    const/16 v16, 0x0

    const-string v5, "msg.trail.backslash"

    invoke-static {v5, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 976
    return v16

    .line 1018
    :sswitch_14
    move/from16 v18, v5

    const/16 v16, 0x0

    const/16 v17, 0x3

    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v7, 0x16

    invoke-direct {v5, v7}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1019
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1020
    .local v5, "termStart":I
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v5, v7, Lorg/mozilla/javascript/regexp/RENode;->startIndex:I

    .line 1022
    :goto_5
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ne v7, v8, :cond_9

    .line 1023
    const-string v6, "msg.unterm.class"

    invoke-static {v6, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1024
    return v16

    .line 1026
    :cond_9
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v7

    const/16 v8, 0x5c

    if-ne v7, v8, :cond_a

    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    goto :goto_6

    .line 1028
    :cond_a
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v7, v1, v7

    const/16 v8, 0x5d

    if-ne v7, v8, :cond_c

    .line 1029
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v8, v5

    iput v8, v7, Lorg/mozilla/javascript/regexp/RENode;->kidlen:I

    .line 1030
    nop

    .line 1035
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    add-int/lit8 v9, v8, 0x1

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->classCount:I

    iput v8, v7, Lorg/mozilla/javascript/regexp/RENode;->index:I

    .line 1040
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/lit8 v9, v8, 0x1

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    invoke-static {v0, v7, v1, v5, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->calculateBitmapSize(Lorg/mozilla/javascript/regexp/CompilerState;Lorg/mozilla/javascript/regexp/RENode;[CII)Z

    move-result v7

    if-nez v7, :cond_b

    .line 1041
    return v16

    .line 1042
    :cond_b
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v7, v7, 0x3

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1043
    goto/16 :goto_9

    .line 1033
    :cond_c
    :goto_6
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v7, v15

    iput v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    goto :goto_5

    .line 1046
    .end local v5    # "termStart":I
    :sswitch_15
    move/from16 v18, v5

    const/16 v16, 0x0

    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v5, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1047
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v15

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1048
    goto/16 :goto_9

    .line 1052
    :sswitch_16
    const/16 v16, 0x0

    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    sub-int/2addr v5, v15

    aget-char v5, v1, v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    const-string v6, "msg.bad.quant"

    invoke-static {v6, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1053
    return v16

    .line 1015
    :sswitch_17
    const/16 v16, 0x0

    const-string v5, "msg.re.unmatched.right.paren"

    invoke-static {v5, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1016
    return v16

    .line 979
    :sswitch_18
    move/from16 v18, v5

    const/16 v16, 0x0

    const/4 v5, 0x0

    .line 980
    .local v5, "result":Lorg/mozilla/javascript/regexp/RENode;
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 981
    .restart local v7    # "termStart":I
    iget v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v11, v15

    iget v14, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    move/from16 v19, v8

    const/16 v8, 0x29

    if-ge v11, v14, :cond_f

    iget v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v11, v1, v11

    if-ne v11, v6, :cond_f

    iget v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v11, v15

    aget-char v11, v1, v11

    move v2, v11

    const/16 v14, 0x21

    move/from16 v20, v9

    const/16 v9, 0x3d

    if-eq v11, v9, :cond_d

    if-eq v2, v14, :cond_d

    const/16 v11, 0x3a

    if-ne v2, v11, :cond_f

    .line 984
    :cond_d
    iget v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v11, v10

    iput v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 985
    if-ne v2, v9, :cond_e

    .line 986
    new-instance v9, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v9, v8}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    move-object v5, v9

    .line 988
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v9, v9, 0x4

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_7

    .line 989
    :cond_e
    if-ne v2, v14, :cond_10

    .line 990
    new-instance v9, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v10, 0x2a

    invoke-direct {v9, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    move-object v5, v9

    .line 992
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v9, v9, 0x4

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    goto :goto_7

    .line 995
    :cond_f
    new-instance v9, Lorg/mozilla/javascript/regexp/RENode;

    const/16 v10, 0x1d

    invoke-direct {v9, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    move-object v5, v9

    .line 997
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v9, v9, 0x6

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 998
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    add-int/lit8 v10, v9, 0x1

    iput v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    iput v9, v5, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    .line 1000
    :cond_10
    :goto_7
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    add-int/2addr v9, v15

    iput v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    .line 1001
    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->parseDisjunction(Lorg/mozilla/javascript/regexp/CompilerState;)Z

    move-result v9

    if-nez v9, :cond_11

    return v16

    .line 1002
    :cond_11
    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-eq v9, v10, :cond_13

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v9, v1, v9

    if-eq v9, v8, :cond_12

    goto :goto_8

    .line 1006
    :cond_12
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v8, v15

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1007
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    sub-int/2addr v8, v15

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenNesting:I

    .line 1008
    if-eqz v5, :cond_14

    .line 1009
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v8, v5, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    .line 1010
    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    goto :goto_9

    .line 1003
    :cond_13
    :goto_8
    const-string v6, "msg.unterm.paren"

    invoke-static {v6, v13}, Lorg/mozilla/javascript/regexp/NativeRegExp;->reportError(Ljava/lang/String;Ljava/lang/String;)V

    .line 1004
    return v16

    .line 798
    .end local v5    # "result":Lorg/mozilla/javascript/regexp/RENode;
    .end local v7    # "termStart":I
    :sswitch_19
    const/16 v17, 0x3

    new-instance v5, Lorg/mozilla/javascript/regexp/RENode;

    move/from16 v6, v17

    invoke-direct {v5, v6}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 799
    iget v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v5, v15

    iput v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 800
    return v15

    .line 1063
    :cond_14
    :goto_9
    iget-object v5, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1064
    .local v5, "term":Lorg/mozilla/javascript/regexp/RENode;
    iget v7, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ne v7, v8, :cond_15

    .line 1065
    return v15

    .line 1067
    :cond_15
    const/4 v7, 0x0

    .line 1068
    .local v7, "hasQ":Z
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v8, v1, v8

    const/4 v9, -0x1

    const/16 v10, 0x19

    sparse-switch v8, :sswitch_data_2

    goto/16 :goto_b

    .line 1095
    :sswitch_1a
    const/4 v8, 0x0

    .line 1096
    .local v8, "min":I
    const/4 v9, -0x1

    .line 1097
    .local v9, "max":I
    iget v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1105
    .local v11, "leftCurl":I
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v15

    iput v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    array-length v13, v1

    if-ge v12, v13, :cond_19

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v12, v1, v12

    move v2, v12

    invoke-static {v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v12

    if-eqz v12, :cond_19

    .line 1106
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v15

    iput v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1107
    const-string v12, "msg.overlarge.min"

    invoke-static {v2, v0, v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getDecimalValue(CLorg/mozilla/javascript/regexp/CompilerState;Ljava/lang/String;)I

    move-result v8

    .line 1108
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    array-length v13, v1

    if-ge v12, v13, :cond_19

    .line 1109
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v12

    .line 1110
    const/16 v12, 0x2c

    if-ne v2, v12, :cond_17

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v15

    iput v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    array-length v13, v1

    if-ge v12, v13, :cond_17

    .line 1111
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v12

    .line 1112
    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v12

    if-eqz v12, :cond_18

    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v12, v15

    iput v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    array-length v13, v1

    if-ge v12, v13, :cond_18

    .line 1113
    const-string v12, "msg.overlarge.max"

    invoke-static {v2, v0, v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getDecimalValue(CLorg/mozilla/javascript/regexp/CompilerState;Ljava/lang/String;)I

    move-result v9

    .line 1114
    iget v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v2, v1, v12

    .line 1115
    if-gt v8, v9, :cond_16

    goto :goto_a

    .line 1116
    :cond_16
    nop

    .line 1119
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 1120
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v6, v10}, [Ljava/lang/Object;

    move-result-object v6

    .line 1117
    const-string v10, "msg.max.lt.min"

    invoke-static {v10, v6}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 1121
    .local v6, "msg":Ljava/lang/String;
    const-string v10, "SyntaxError"

    invoke-static {v10, v6}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v10

    throw v10

    .line 1125
    .end local v6    # "msg":Ljava/lang/String;
    :cond_17
    move v9, v8

    .line 1128
    :cond_18
    :goto_a
    const/16 v12, 0x7d

    if-ne v2, v12, :cond_19

    .line 1129
    new-instance v12, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v12, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v12, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1130
    iget-object v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v8, v10, Lorg/mozilla/javascript/regexp/RENode;->min:I

    .line 1131
    iget-object v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v9, v10, Lorg/mozilla/javascript/regexp/RENode;->max:I

    .line 1134
    iget v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/lit8 v10, v10, 0xc

    iput v10, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1135
    const/4 v7, 0x1

    .line 1139
    :cond_19
    if-nez v7, :cond_1a

    .line 1140
    iput v11, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    goto :goto_b

    .line 1086
    .end local v8    # "min":I
    .end local v9    # "max":I
    .end local v11    # "leftCurl":I
    :sswitch_1b
    new-instance v8, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v8, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1087
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    move/from16 v9, v16

    iput v9, v8, Lorg/mozilla/javascript/regexp/RENode;->min:I

    .line 1088
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v15, v8, Lorg/mozilla/javascript/regexp/RENode;->max:I

    .line 1090
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v8, v12

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1091
    const/4 v7, 0x1

    .line 1092
    goto :goto_b

    .line 1070
    :sswitch_1c
    new-instance v8, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v8, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1071
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v15, v8, Lorg/mozilla/javascript/regexp/RENode;->min:I

    .line 1072
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v9, v8, Lorg/mozilla/javascript/regexp/RENode;->max:I

    .line 1074
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v8, v12

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1075
    const/4 v7, 0x1

    .line 1076
    goto :goto_b

    .line 1078
    :sswitch_1d
    new-instance v8, Lorg/mozilla/javascript/regexp/RENode;

    invoke-direct {v8, v10}, Lorg/mozilla/javascript/regexp/RENode;-><init>(B)V

    iput-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    .line 1079
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    const/4 v10, 0x0

    iput v10, v8, Lorg/mozilla/javascript/regexp/RENode;->min:I

    .line 1080
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v9, v8, Lorg/mozilla/javascript/regexp/RENode;->max:I

    .line 1082
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    add-int/2addr v8, v12

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->progLength:I

    .line 1083
    const/4 v7, 0x1

    .line 1084
    nop

    .line 1145
    :cond_1a
    :goto_b
    if-nez v7, :cond_1b

    return v15

    .line 1147
    :cond_1b
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v8, v15

    iput v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1148
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-object v5, v8, Lorg/mozilla/javascript/regexp/RENode;->kid:Lorg/mozilla/javascript/regexp/RENode;

    .line 1149
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput v4, v8, Lorg/mozilla/javascript/regexp/RENode;->parenIndex:I

    .line 1150
    iget-object v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->parenCount:I

    sub-int/2addr v9, v4

    iput v9, v8, Lorg/mozilla/javascript/regexp/RENode;->parenCount:I

    .line 1151
    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    iget v9, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cpend:I

    if-ge v8, v9, :cond_1c

    iget v8, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    aget-char v8, v1, v8

    if-ne v8, v6, :cond_1c

    .line 1152
    iget v6, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    add-int/2addr v6, v15

    iput v6, v0, Lorg/mozilla/javascript/regexp/CompilerState;->cp:I

    .line 1153
    iget-object v6, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    const/4 v9, 0x0

    iput-boolean v9, v6, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    goto :goto_c

    .line 1154
    :cond_1c
    iget-object v6, v0, Lorg/mozilla/javascript/regexp/CompilerState;->result:Lorg/mozilla/javascript/regexp/RENode;

    iput-boolean v15, v6, Lorg/mozilla/javascript/regexp/RENode;->greedy:Z

    .line 1155
    :goto_c
    return v15

    :sswitch_data_0
    .sparse-switch
        0x24 -> :sswitch_19
        0x28 -> :sswitch_18
        0x29 -> :sswitch_17
        0x2a -> :sswitch_16
        0x2b -> :sswitch_16
        0x2e -> :sswitch_15
        0x3f -> :sswitch_16
        0x5b -> :sswitch_14
        0x5c -> :sswitch_1
        0x5e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x30 -> :sswitch_13
        0x31 -> :sswitch_12
        0x32 -> :sswitch_12
        0x33 -> :sswitch_12
        0x34 -> :sswitch_12
        0x35 -> :sswitch_12
        0x36 -> :sswitch_12
        0x37 -> :sswitch_12
        0x38 -> :sswitch_12
        0x39 -> :sswitch_12
        0x42 -> :sswitch_11
        0x44 -> :sswitch_10
        0x53 -> :sswitch_f
        0x57 -> :sswitch_e
        0x62 -> :sswitch_d
        0x63 -> :sswitch_c
        0x64 -> :sswitch_b
        0x66 -> :sswitch_a
        0x6e -> :sswitch_9
        0x72 -> :sswitch_8
        0x73 -> :sswitch_7
        0x74 -> :sswitch_6
        0x75 -> :sswitch_4
        0x76 -> :sswitch_3
        0x77 -> :sswitch_2
        0x78 -> :sswitch_5
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x2a -> :sswitch_1d
        0x2b -> :sswitch_1c
        0x3f -> :sswitch_1b
        0x7b -> :sswitch_1a
    .end sparse-switch
.end method

.method private static popProgState(Lorg/mozilla/javascript/regexp/REGlobalData;)Lorg/mozilla/javascript/regexp/REProgState;
    .locals 2
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;

    .line 1328
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 1329
    .local v0, "state":Lorg/mozilla/javascript/regexp/REProgState;
    iget-object v1, v0, Lorg/mozilla/javascript/regexp/REProgState;->previous:Lorg/mozilla/javascript/regexp/REProgState;

    iput-object v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 1330
    return-object v0
.end method

.method private static processCharSet(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;)V
    .locals 1
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "charSet"    # Lorg/mozilla/javascript/regexp/RECharSet;

    .line 1457
    monitor-enter p1

    .line 1458
    :try_start_0
    iget-boolean v0, p1, Lorg/mozilla/javascript/regexp/RECharSet;->converted:Z

    if-nez v0, :cond_0

    .line 1459
    invoke-static {p0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->processCharSetImpl(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;)V

    .line 1460
    const/4 v0, 0x1

    iput-boolean v0, p1, Lorg/mozilla/javascript/regexp/RECharSet;->converted:Z

    .line 1462
    :cond_0
    monitor-exit p1

    .line 1463
    return-void

    .line 1462
    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private static processCharSetImpl(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;)V
    .locals 13
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "charSet"    # Lorg/mozilla/javascript/regexp/RECharSet;

    .line 1466
    iget v0, p1, Lorg/mozilla/javascript/regexp/RECharSet;->startIndex:I

    .line 1467
    .local v0, "src":I
    iget v1, p1, Lorg/mozilla/javascript/regexp/RECharSet;->strlength:I

    add-int/2addr v1, v0

    .line 1469
    .local v1, "end":I
    const/4 v2, 0x0

    .line 1475
    .local v2, "rangeStart":C
    const/4 v3, 0x0

    .line 1477
    .local v3, "inRange":Z
    iget v4, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v4, v4, 0x7

    div-int/lit8 v4, v4, 0x8

    .line 1478
    .local v4, "byteLength":I
    new-array v5, v4, [B

    iput-object v5, p1, Lorg/mozilla/javascript/regexp/RECharSet;->bits:[B

    .line 1480
    if-ne v0, v1, :cond_0

    return-void

    .line 1482
    :cond_0
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v5, v5, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v5, v5, v0

    const/16 v6, 0x5e

    if-ne v5, v6, :cond_2

    .line 1483
    iget-boolean v5, p1, Lorg/mozilla/javascript/regexp/RECharSet;->sense:Z

    if-nez v5, :cond_1

    .line 1484
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1483
    :cond_1
    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5}, Ljava/lang/AssertionError;-><init>()V

    throw v5

    .line 1486
    :cond_2
    iget-boolean v5, p1, Lorg/mozilla/javascript/regexp/RECharSet;->sense:Z

    if-eqz v5, :cond_21

    .line 1489
    :cond_3
    :goto_0
    if-eq v0, v1, :cond_20

    .line 1490
    const/4 v5, 0x2

    .line 1491
    .local v5, "nDigits":I
    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v6, v6, v0

    const/16 v7, 0x5c

    const/16 v8, 0x2d

    if-ne v6, v7, :cond_17

    .line 1492
    add-int/lit8 v0, v0, 0x1

    .line 1493
    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int/lit8 v7, v0, 0x1

    .end local v0    # "src":I
    .local v7, "src":I
    aget-char v0, v6, v0

    .line 1494
    .local v0, "c":C
    const/16 v6, 0x30

    sparse-switch v0, :sswitch_data_0

    .line 1620
    move v6, v0

    .line 1621
    .local v6, "thisCh":C
    move v0, v7

    goto/16 :goto_8

    .line 1604
    .end local v6    # "thisCh":C
    :sswitch_0
    if-eqz v3, :cond_4

    .line 1605
    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1606
    const/4 v3, 0x0

    .line 1608
    :cond_4
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    .local v6, "i":I
    :goto_1
    if-ltz v6, :cond_6

    .line 1609
    int-to-char v8, v6

    invoke-static {v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v8

    if-eqz v8, :cond_5

    int-to-char v8, v6

    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1608
    :cond_5
    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    :cond_6
    move v0, v7

    goto :goto_0

    .line 1511
    .end local v6    # "i":I
    :sswitch_1
    const/16 v6, 0xb

    .line 1512
    .local v6, "thisCh":C
    move v0, v7

    goto/16 :goto_8

    .line 1522
    .end local v6    # "thisCh":C
    :sswitch_2
    add-int/lit8 v5, v5, 0x2

    .line 1525
    :sswitch_3
    const/4 v6, 0x0

    .line 1526
    .local v6, "n":I
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2
    if-ge v9, v5, :cond_8

    if-ge v7, v1, :cond_8

    .line 1527
    iget-object v10, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v10, v10, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int/lit8 v11, v7, 0x1

    .end local v7    # "src":I
    .local v11, "src":I
    aget-char v0, v10, v7

    .line 1528
    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->toASCIIHexDigit(I)I

    move-result v7

    .line 1529
    .local v7, "digit":I
    if-gez v7, :cond_7

    .line 1533
    add-int/lit8 v10, v9, 0x1

    sub-int v10, v11, v10

    .line 1534
    .end local v11    # "src":I
    .local v10, "src":I
    const/16 v6, 0x5c

    .line 1535
    move v7, v10

    goto :goto_3

    .line 1537
    .end local v10    # "src":I
    .restart local v11    # "src":I
    :cond_7
    shl-int/lit8 v10, v6, 0x4

    or-int v6, v10, v7

    .line 1526
    .end local v7    # "digit":I
    add-int/lit8 v9, v9, 0x1

    move v7, v11

    goto :goto_2

    .line 1539
    .end local v11    # "src":I
    .local v7, "src":I
    :cond_8
    :goto_3
    int-to-char v10, v6

    .line 1540
    .local v10, "thisCh":C
    move v0, v7

    move v6, v10

    goto/16 :goto_8

    .line 1508
    .end local v6    # "n":I
    .end local v9    # "i":I
    .end local v10    # "thisCh":C
    :sswitch_4
    const/16 v6, 0x9

    .line 1509
    .local v6, "thisCh":C
    move v0, v7

    goto/16 :goto_8

    .line 1588
    .end local v6    # "thisCh":C
    :sswitch_5
    if-eqz v3, :cond_9

    .line 1589
    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1590
    const/4 v3, 0x0

    .line 1592
    :cond_9
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    .local v6, "i":I
    :goto_4
    if-ltz v6, :cond_b

    .line 1593
    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isREWhiteSpace(I)Z

    move-result v8

    if-eqz v8, :cond_a

    int-to-char v8, v6

    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1592
    :cond_a
    add-int/lit8 v6, v6, -0x1

    goto :goto_4

    :cond_b
    move v0, v7

    goto/16 :goto_0

    .line 1505
    .end local v6    # "i":I
    :sswitch_6
    const/16 v6, 0xd

    .line 1506
    .local v6, "thisCh":C
    move v0, v7

    goto/16 :goto_8

    .line 1502
    .end local v6    # "thisCh":C
    :sswitch_7
    const/16 v6, 0xa

    .line 1503
    .restart local v6    # "thisCh":C
    move v0, v7

    goto/16 :goto_8

    .line 1499
    .end local v6    # "thisCh":C
    :sswitch_8
    const/16 v6, 0xc

    .line 1500
    .restart local v6    # "thisCh":C
    move v0, v7

    goto/16 :goto_8

    .line 1572
    .end local v6    # "thisCh":C
    :sswitch_9
    if-eqz v3, :cond_c

    .line 1573
    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1574
    const/4 v3, 0x0

    .line 1576
    :cond_c
    const/16 v8, 0x39

    invoke-static {p1, v6, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V

    .line 1577
    move v0, v7

    goto/16 :goto_0

    .line 1514
    :sswitch_a
    if-ge v7, v1, :cond_d

    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v6, v6, v7

    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isControlLetter(C)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 1515
    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int/lit8 v9, v7, 0x1

    .end local v7    # "src":I
    .local v9, "src":I
    aget-char v6, v6, v7

    and-int/lit8 v6, v6, 0x1f

    int-to-char v6, v6

    move v0, v9

    .restart local v6    # "thisCh":C
    goto/16 :goto_8

    .line 1517
    .end local v6    # "thisCh":C
    .end local v9    # "src":I
    .restart local v7    # "src":I
    :cond_d
    add-int/lit8 v7, v7, -0x1

    .line 1518
    const/16 v6, 0x5c

    .line 1520
    .restart local v6    # "thisCh":C
    move v0, v7

    goto/16 :goto_8

    .line 1496
    .end local v6    # "thisCh":C
    :sswitch_b
    const/16 v6, 0x8

    .line 1497
    .restart local v6    # "thisCh":C
    move v0, v7

    goto/16 :goto_8

    .line 1612
    .end local v6    # "thisCh":C
    :sswitch_c
    if-eqz v3, :cond_e

    .line 1613
    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1614
    const/4 v3, 0x0

    .line 1616
    :cond_e
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    .local v6, "i":I
    :goto_5
    if-ltz v6, :cond_10

    .line 1617
    int-to-char v8, v6

    invoke-static {v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v8

    if-nez v8, :cond_f

    int-to-char v8, v6

    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1616
    :cond_f
    add-int/lit8 v6, v6, -0x1

    goto :goto_5

    :cond_10
    move v0, v7

    goto/16 :goto_0

    .line 1596
    .end local v6    # "i":I
    :sswitch_d
    if-eqz v3, :cond_11

    .line 1597
    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1598
    const/4 v3, 0x0

    .line 1600
    :cond_11
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    .restart local v6    # "i":I
    :goto_6
    if-ltz v6, :cond_13

    .line 1601
    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isREWhiteSpace(I)Z

    move-result v8

    if-nez v8, :cond_12

    int-to-char v8, v6

    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1600
    :cond_12
    add-int/lit8 v6, v6, -0x1

    goto :goto_6

    :cond_13
    move v0, v7

    goto/16 :goto_0

    .line 1579
    .end local v6    # "i":I
    :sswitch_e
    if-eqz v3, :cond_14

    .line 1580
    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1581
    const/4 v3, 0x0

    .line 1583
    :cond_14
    const/4 v6, 0x0

    const/16 v8, 0x2f

    invoke-static {p1, v6, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V

    .line 1584
    iget v6, p1, Lorg/mozilla/javascript/regexp/RECharSet;->length:I

    add-int/lit8 v6, v6, -0x1

    int-to-char v6, v6

    const/16 v8, 0x3a

    invoke-static {p1, v8, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V

    .line 1586
    move v0, v7

    goto/16 :goto_0

    .line 1555
    :sswitch_f
    add-int/lit8 v9, v0, -0x30

    .line 1556
    .local v9, "n":I
    iget-object v10, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v10, v10, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v0, v10, v7

    .line 1557
    if-gt v6, v0, :cond_16

    const/16 v10, 0x37

    if-gt v0, v10, :cond_16

    .line 1558
    add-int/lit8 v7, v7, 0x1

    .line 1559
    mul-int/lit8 v11, v9, 0x8

    add-int/lit8 v12, v0, -0x30

    add-int v9, v11, v12

    .line 1560
    iget-object v11, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v11, v11, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v0, v11, v7

    .line 1561
    if-gt v6, v0, :cond_16

    if-gt v0, v10, :cond_16

    .line 1562
    add-int/lit8 v7, v7, 0x1

    .line 1563
    mul-int/lit8 v6, v9, 0x8

    add-int/lit8 v10, v0, -0x30

    add-int/2addr v6, v10

    .line 1564
    .restart local v6    # "i":I
    const/16 v10, 0xff

    if-gt v6, v10, :cond_15

    move v9, v6

    goto :goto_7

    .line 1565
    :cond_15
    add-int/lit8 v7, v7, -0x1

    .line 1568
    .end local v6    # "i":I
    :cond_16
    :goto_7
    int-to-char v6, v9

    .line 1569
    .local v6, "thisCh":C
    move v0, v7

    goto :goto_8

    .line 1624
    .end local v6    # "thisCh":C
    .end local v7    # "src":I
    .end local v9    # "n":I
    .local v0, "src":I
    :cond_17
    iget-object v6, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v6, v6, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    add-int/lit8 v7, v0, 0x1

    .end local v0    # "src":I
    .restart local v7    # "src":I
    aget-char v6, v6, v0

    move v0, v7

    .line 1626
    .end local v7    # "src":I
    .restart local v0    # "src":I
    .restart local v6    # "thisCh":C
    :goto_8
    if-eqz v3, :cond_1e

    .line 1627
    iget-object v7, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v7, v7, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v7, v7, 0x2

    if-eqz v7, :cond_1c

    .line 1628
    if-gt v2, v6, :cond_1b

    .line 1629
    move v7, v2

    .local v7, "c":C
    :goto_9
    if-gt v7, v6, :cond_1d

    .line 1630
    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1631
    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v8

    .line 1632
    .local v8, "uch":C
    invoke-static {v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->downcase(C)C

    move-result v9

    .line 1633
    .local v9, "dch":C
    if-eq v7, v8, :cond_18

    invoke-static {p1, v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1634
    :cond_18
    if-eq v7, v9, :cond_19

    invoke-static {p1, v9}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1635
    :cond_19
    add-int/lit8 v10, v7, 0x1

    int-to-char v7, v10

    if-nez v7, :cond_1a

    goto :goto_a

    .line 1636
    .end local v8    # "uch":C
    .end local v9    # "dch":C
    :cond_1a
    goto :goto_9

    .line 1628
    .end local v7    # "c":C
    :cond_1b
    new-instance v7, Ljava/lang/AssertionError;

    invoke-direct {v7}, Ljava/lang/AssertionError;-><init>()V

    throw v7

    .line 1638
    :cond_1c
    invoke-static {p1, v2, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterRangeToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;CC)V

    .line 1640
    :cond_1d
    :goto_a
    const/4 v3, 0x0

    goto/16 :goto_0

    .line 1642
    :cond_1e
    iget-object v7, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v7, v7, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v7, v7, 0x2

    if-eqz v7, :cond_1f

    .line 1643
    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v7

    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1644
    invoke-static {v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->downcase(C)C

    move-result v7

    invoke-static {p1, v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    goto :goto_b

    .line 1646
    :cond_1f
    invoke-static {p1, v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addCharacterToCharSet(Lorg/mozilla/javascript/regexp/RECharSet;C)V

    .line 1648
    :goto_b
    add-int/lit8 v7, v1, -0x1

    if-ge v0, v7, :cond_3

    .line 1649
    iget-object v7, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v7, v7, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    aget-char v7, v7, v0

    if-ne v7, v8, :cond_3

    .line 1650
    add-int/lit8 v0, v0, 0x1

    .line 1651
    const/4 v3, 0x1

    .line 1652
    move v2, v6

    goto/16 :goto_0

    .line 1657
    .end local v5    # "nDigits":I
    .end local v6    # "thisCh":C
    :cond_20
    return-void

    .line 1486
    :cond_21
    new-instance v5, Ljava/lang/AssertionError;

    invoke-direct {v5}, Ljava/lang/AssertionError;-><init>()V

    throw v5

    :sswitch_data_0
    .sparse-switch
        0x30 -> :sswitch_f
        0x31 -> :sswitch_f
        0x32 -> :sswitch_f
        0x33 -> :sswitch_f
        0x34 -> :sswitch_f
        0x35 -> :sswitch_f
        0x36 -> :sswitch_f
        0x37 -> :sswitch_f
        0x44 -> :sswitch_e
        0x53 -> :sswitch_d
        0x57 -> :sswitch_c
        0x62 -> :sswitch_b
        0x63 -> :sswitch_a
        0x64 -> :sswitch_9
        0x66 -> :sswitch_8
        0x6e -> :sswitch_7
        0x72 -> :sswitch_6
        0x73 -> :sswitch_5
        0x74 -> :sswitch_4
        0x75 -> :sswitch_2
        0x76 -> :sswitch_1
        0x77 -> :sswitch_0
        0x78 -> :sswitch_3
    .end sparse-switch
.end method

.method private static pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BI)V
    .locals 8
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "op"    # B
    .param p2, "pc"    # I

    .line 1334
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 1335
    .local v0, "state":Lorg/mozilla/javascript/regexp/REProgState;
    new-instance v1, Lorg/mozilla/javascript/regexp/REBackTrackData;

    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    iget v6, v0, Lorg/mozilla/javascript/regexp/REProgState;->continuationOp:I

    iget v7, v0, Lorg/mozilla/javascript/regexp/REProgState;->continuationPc:I

    move-object v2, p0

    move v3, p1

    move v4, p2

    .end local p0    # "gData":Lorg/mozilla/javascript/regexp/REGlobalData;
    .end local p1    # "op":B
    .end local p2    # "pc":I
    .local v2, "gData":Lorg/mozilla/javascript/regexp/REGlobalData;
    .local v3, "op":B
    .local v4, "pc":I
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/javascript/regexp/REBackTrackData;-><init>(Lorg/mozilla/javascript/regexp/REGlobalData;IIIII)V

    iput-object v1, v2, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 1338
    return-void
.end method

.method private static pushBackTrackState(Lorg/mozilla/javascript/regexp/REGlobalData;BIIII)V
    .locals 7
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "op"    # B
    .param p2, "pc"    # I
    .param p3, "cp"    # I
    .param p4, "continuationOp"    # I
    .param p5, "continuationPc"    # I

    .line 1342
    new-instance v0, Lorg/mozilla/javascript/regexp/REBackTrackData;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .end local p0    # "gData":Lorg/mozilla/javascript/regexp/REGlobalData;
    .end local p1    # "op":B
    .end local p2    # "pc":I
    .end local p3    # "cp":I
    .end local p4    # "continuationOp":I
    .end local p5    # "continuationPc":I
    .local v1, "gData":Lorg/mozilla/javascript/regexp/REGlobalData;
    .local v2, "op":B
    .local v3, "pc":I
    .local v4, "cp":I
    .local v5, "continuationOp":I
    .local v6, "continuationPc":I
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/REBackTrackData;-><init>(Lorg/mozilla/javascript/regexp/REGlobalData;IIIII)V

    iput-object v0, v1, Lorg/mozilla/javascript/regexp/REGlobalData;->backTrackStackTop:Lorg/mozilla/javascript/regexp/REBackTrackData;

    .line 1344
    return-void
.end method

.method private static pushProgState(Lorg/mozilla/javascript/regexp/REGlobalData;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V
    .locals 8
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "min"    # I
    .param p2, "max"    # I
    .param p3, "cp"    # I
    .param p4, "backTrackLastToSave"    # Lorg/mozilla/javascript/regexp/REBackTrackData;
    .param p5, "continuationOp"    # I
    .param p6, "continuationPc"    # I

    .line 1316
    new-instance v0, Lorg/mozilla/javascript/regexp/REProgState;

    iget-object v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    .end local p1    # "min":I
    .end local p2    # "max":I
    .end local p3    # "cp":I
    .end local p4    # "backTrackLastToSave":Lorg/mozilla/javascript/regexp/REBackTrackData;
    .end local p5    # "continuationOp":I
    .end local p6    # "continuationPc":I
    .local v2, "min":I
    .local v3, "max":I
    .local v4, "cp":I
    .local v5, "backTrackLastToSave":Lorg/mozilla/javascript/regexp/REBackTrackData;
    .local v6, "continuationOp":I
    .local v7, "continuationPc":I
    invoke-direct/range {v0 .. v7}, Lorg/mozilla/javascript/regexp/REProgState;-><init>(Lorg/mozilla/javascript/regexp/REProgState;IIILorg/mozilla/javascript/regexp/REBackTrackData;II)V

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->stateStackTop:Lorg/mozilla/javascript/regexp/REProgState;

    .line 1325
    return-void
.end method

.method private static realThis(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/regexp/NativeRegExp;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "functionName"    # Ljava/lang/String;

    .line 2833
    const-class v0, Lorg/mozilla/javascript/regexp/NativeRegExp;

    invoke-static {p0, v0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/regexp/NativeRegExp;

    return-object v0
.end method

.method private static realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 2829
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->getFunctionName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v0

    return-object v0
.end method

.method private static reopIsSimple(I)Z
    .locals 2
    .param p0, "op"    # I

    .line 1676
    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    const/16 v1, 0x17

    if-gt p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static reportError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "messageId"    # Ljava/lang/String;
    .param p1, "arg"    # Ljava/lang/String;

    .line 2537
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2538
    .local v0, "msg":Ljava/lang/String;
    const-string v1, "SyntaxError"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private static reportWarning(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "messageId"    # Ljava/lang/String;
    .param p2, "arg"    # Ljava/lang/String;

    .line 2530
    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2531
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2532
    .local v0, "msg":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/Context;->reportWarning(Ljava/lang/String;)V

    .line 2534
    .end local v0    # "msg":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method private static resolveForwardJump([BII)V
    .locals 1
    .param p0, "array"    # [B
    .param p1, "from"    # I
    .param p2, "pc"    # I

    .line 1159
    if-gt p1, p2, :cond_0

    .line 1160
    sub-int v0, p2, p1

    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->addIndex([BII)I

    .line 1161
    return-void

    .line 1159
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private setLastIndex(Ljava/lang/Object;)V
    .locals 2
    .param p1, "value"    # Ljava/lang/Object;

    .line 2662
    iget v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    .line 2665
    iput-object p1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    .line 2666
    return-void

    .line 2663
    :cond_0
    const-string v0, "lastIndex"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.modify.readonly"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static simpleMatch(Lorg/mozilla/javascript/regexp/REGlobalData;Ljava/lang/String;I[BIIZ)I
    .locals 7
    .param p0, "gData"    # Lorg/mozilla/javascript/regexp/REGlobalData;
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "op"    # I
    .param p3, "program"    # [B
    .param p4, "pc"    # I
    .param p5, "end"    # I
    .param p6, "updatecp"    # Z

    .line 1693
    const/4 v0, 0x0

    .line 1697
    .local v0, "result":Z
    iget v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1699
    .local v1, "startcp":I
    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch p2, :pswitch_data_0

    .line 1860
    :pswitch_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1846
    :pswitch_1
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 1847
    .local v2, "index":I
    add-int/lit8 p4, p4, 0x2

    .line 1848
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_10

    .line 1849
    iget-object v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v4, v4, Lorg/mozilla/javascript/regexp/RECompiled;->classList:[Lorg/mozilla/javascript/regexp/RECharSet;

    aget-object v4, v4, v2

    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1850
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 1849
    invoke-static {p0, v4, v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->classMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECharSet;C)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 1851
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1852
    const/4 v0, 0x1

    .line 1853
    goto/16 :goto_5

    .line 1831
    .end local v2    # "index":I
    :pswitch_2
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    int-to-char v2, v2

    .line 1832
    .local v2, "matchCh":C
    add-int/lit8 p4, p4, 0x2

    .line 1833
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_10

    .line 1834
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1835
    .local v4, "c":C
    if-eq v2, v4, :cond_0

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v5

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v6

    if-ne v5, v6, :cond_1

    .line 1836
    :cond_0
    const/4 v0, 0x1

    .line 1837
    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v5, v3

    iput v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1839
    .end local v4    # "c":C
    :cond_1
    goto/16 :goto_5

    .line 1821
    .end local v2    # "matchCh":C
    :pswitch_3
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    int-to-char v2, v2

    .line 1822
    .restart local v2    # "matchCh":C
    add-int/lit8 p4, p4, 0x2

    .line 1823
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_10

    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v2, :cond_10

    .line 1824
    const/4 v0, 0x1

    .line 1825
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1809
    .end local v2    # "matchCh":C
    :pswitch_4
    add-int/lit8 v2, p4, 0x1

    .end local p4    # "pc":I
    .local v2, "pc":I
    aget-byte p4, p3, p4

    and-int/lit16 p4, p4, 0xff

    int-to-char p4, p4

    .line 1810
    .local p4, "matchCh":C
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_4

    .line 1811
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 1812
    .restart local v4    # "c":C
    if-eq p4, v4, :cond_2

    invoke-static {p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v5

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->upcase(C)C

    move-result v6

    if-ne v5, v6, :cond_3

    .line 1813
    :cond_2
    const/4 v0, 0x1

    .line 1814
    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v5, v3

    iput v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1816
    .end local v4    # "c":C
    :cond_3
    move p4, v2

    goto/16 :goto_5

    .line 1810
    :cond_4
    move p4, v2

    goto/16 :goto_5

    .line 1800
    .end local v2    # "pc":I
    .local p4, "pc":I
    :pswitch_5
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 1801
    .local v2, "offset":I
    add-int/lit8 p4, p4, 0x2

    .line 1802
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v3

    .line 1803
    .local v3, "length":I
    add-int/lit8 p4, p4, 0x2

    .line 1804
    invoke-static {p0, v2, v3, p1, p5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->flatNIMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;IILjava/lang/String;I)Z

    move-result v0

    .line 1806
    goto/16 :goto_5

    .line 1791
    .end local v2    # "offset":I
    .end local v3    # "length":I
    :pswitch_6
    add-int/lit8 v2, p4, 0x1

    .end local p4    # "pc":I
    .local v2, "pc":I
    aget-byte p4, p3, p4

    and-int/lit16 p4, p4, 0xff

    int-to-char p4, p4

    .line 1792
    .local p4, "matchCh":C
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v4, p5, :cond_5

    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, p4, :cond_5

    .line 1793
    const/4 v0, 0x1

    .line 1794
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v4, v3

    iput v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    move p4, v2

    goto/16 :goto_5

    .line 1862
    .end local p4    # "matchCh":C
    :cond_5
    move p4, v2

    goto/16 :goto_5

    .line 1782
    .end local v2    # "pc":I
    .local p4, "pc":I
    :pswitch_7
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 1783
    .local v2, "offset":I
    add-int/lit8 p4, p4, 0x2

    .line 1784
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v3

    .line 1785
    .restart local v3    # "length":I
    add-int/lit8 p4, p4, 0x2

    .line 1786
    invoke-static {p0, v2, v3, p1, p5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->flatNMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;IILjava/lang/String;I)Z

    move-result v0

    .line 1788
    goto/16 :goto_5

    .line 1775
    .end local v2    # "offset":I
    .end local v3    # "length":I
    :pswitch_8
    invoke-static {p3, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getIndex([BI)I

    move-result v2

    .line 1776
    .local v2, "parenIndex":I
    add-int/lit8 p4, p4, 0x2

    .line 1777
    invoke-static {p0, v2, p1, p5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->backrefMatcher(Lorg/mozilla/javascript/regexp/REGlobalData;ILjava/lang/String;I)Z

    move-result v0

    .line 1779
    goto/16 :goto_5

    .line 1768
    .end local v2    # "parenIndex":I
    :pswitch_9
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isREWhiteSpace(I)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1769
    const/4 v0, 0x1

    .line 1770
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1762
    :pswitch_a
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isREWhiteSpace(I)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1763
    const/4 v0, 0x1

    .line 1764
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1756
    :pswitch_b
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1757
    const/4 v0, 0x1

    .line 1758
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1750
    :pswitch_c
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1751
    const/4 v0, 0x1

    .line 1752
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1744
    :pswitch_d
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1745
    const/4 v0, 0x1

    .line 1746
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1738
    :pswitch_e
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1739
    const/4 v0, 0x1

    .line 1740
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1730
    :pswitch_f
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_10

    iget-object v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->regexp:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x8

    if-nez v2, :cond_6

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1732
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isLineTerm(C)Z

    move-result v2

    if-nez v2, :cond_10

    .line 1733
    :cond_6
    const/4 v0, 0x1

    .line 1734
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    goto/16 :goto_5

    .line 1725
    :pswitch_10
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eqz v4, :cond_8

    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    sub-int/2addr v4, v3

    .line 1726
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v4

    if-nez v4, :cond_7

    goto :goto_0

    :cond_7
    move v4, v2

    goto :goto_1

    :cond_8
    :goto_0
    move v4, v3

    :goto_1
    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-ge v5, p5, :cond_9

    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1727
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v5

    if-eqz v5, :cond_9

    move v2, v3

    goto :goto_2

    :cond_9
    nop

    :goto_2
    xor-int v0, v4, v2

    .line 1728
    goto :goto_5

    .line 1720
    :pswitch_11
    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eqz v4, :cond_b

    iget v4, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    sub-int/2addr v4, v3

    .line 1721
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v4

    if-nez v4, :cond_a

    goto :goto_3

    :cond_a
    move v4, v2

    goto :goto_4

    :cond_b
    :goto_3
    move v4, v3

    :goto_4
    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-ge v5, p5, :cond_c

    iget v5, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1722
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isWord(C)Z

    move-result v5

    if-nez v5, :cond_d

    :cond_c
    move v2, v3

    :cond_d
    xor-int v0, v4, v2

    .line 1723
    goto :goto_5

    .line 1712
    :pswitch_12
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eq v2, p5, :cond_e

    .line 1713
    iget-boolean v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->multiline:Z

    if-eqz v2, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isLineTerm(C)Z

    move-result v2

    if-nez v2, :cond_e

    .line 1714
    goto :goto_5

    .line 1717
    :cond_e
    const/4 v0, 0x1

    .line 1718
    goto :goto_5

    .line 1704
    :pswitch_13
    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    if-eqz v2, :cond_f

    .line 1705
    iget-boolean v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->multiline:Z

    if-eqz v2, :cond_10

    iget v2, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    sub-int/2addr v2, v3

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isLineTerm(C)Z

    move-result v2

    if-nez v2, :cond_f

    .line 1706
    goto :goto_5

    .line 1709
    :cond_f
    const/4 v0, 0x1

    .line 1710
    goto :goto_5

    .line 1701
    :pswitch_14
    const/4 v0, 0x1

    .line 1702
    nop

    .line 1862
    :cond_10
    :goto_5
    if-eqz v0, :cond_12

    .line 1863
    if-nez p6, :cond_11

    iput v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1864
    :cond_11
    return p4

    .line 1866
    :cond_12
    iput v1, p0, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 1867
    const/4 v2, -0x1

    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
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
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private static toASCIIHexDigit(I)I
    .locals 2
    .param p0, "c"    # I

    .line 451
    const/16 v0, 0x30

    const/4 v1, -0x1

    if-ge p0, v0, :cond_0

    return v1

    .line 452
    :cond_0
    const/16 v0, 0x39

    if-gt p0, v0, :cond_1

    .line 453
    add-int/lit8 v0, p0, -0x30

    return v0

    .line 455
    :cond_1
    or-int/lit8 p0, p0, 0x20

    .line 456
    const/16 v0, 0x61

    if-gt v0, p0, :cond_2

    const/16 v0, 0x66

    if-gt p0, v0, :cond_2

    .line 457
    add-int/lit8 v0, p0, -0x61

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 459
    :cond_2
    return v1
.end method

.method private static upcase(C)C
    .locals 2
    .param p0, "ch"    # C

    .line 426
    const/16 v0, 0x80

    if-ge p0, v0, :cond_1

    .line 427
    const/16 v0, 0x61

    if-gt v0, p0, :cond_0

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_0

    .line 428
    add-int/lit8 v0, p0, -0x20

    int-to-char v0, v0

    return v0

    .line 430
    :cond_0
    return p0

    .line 432
    :cond_1
    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    .line 433
    .local v1, "cu":C
    if-ge v1, v0, :cond_2

    move v0, p0

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    return v0
.end method


# virtual methods
.method compile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 5
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 168
    array-length v0, p3

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lt v0, v2, :cond_1

    aget-object v0, p3, v1

    instance-of v0, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v0, :cond_1

    array-length v0, p3

    if-eq v0, v2, :cond_0

    aget-object v0, p3, v2

    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v3, :cond_1

    .line 172
    :cond_0
    aget-object v0, p3, v1

    check-cast v0, Lorg/mozilla/javascript/regexp/NativeRegExp;

    iget-object v0, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    goto :goto_4

    .line 175
    :cond_1
    array-length v0, p3

    if-eqz v0, :cond_4

    aget-object v0, p3, v1

    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v3, :cond_2

    goto :goto_0

    .line 177
    :cond_2
    aget-object v0, p3, v1

    instance-of v0, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v0, :cond_3

    .line 178
    new-instance v0, Ljava/lang/String;

    aget-object v3, p3, v1

    check-cast v3, Lorg/mozilla/javascript/regexp/NativeRegExp;

    iget-object v3, v3, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v3, v3, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    invoke-direct {v0, v3}, Ljava/lang/String;-><init>([C)V

    .local v0, "pattern":Ljava/lang/String;
    goto :goto_1

    .line 180
    .end local v0    # "pattern":Ljava/lang/String;
    :cond_3
    aget-object v0, p3, v1

    invoke-static {v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->escapeRegExp(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "pattern":Ljava/lang/String;
    goto :goto_1

    .line 176
    .end local v0    # "pattern":Ljava/lang/String;
    :cond_4
    :goto_0
    const-string v0, ""

    .line 184
    .restart local v0    # "pattern":Ljava/lang/String;
    :goto_1
    array-length v3, p3

    if-le v3, v2, :cond_5

    aget-object v3, p3, v2

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v3, v4, :cond_5

    .line 185
    aget-object v2, p3, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 186
    :cond_5
    const/4 v2, 0x0

    :goto_2
    nop

    .line 190
    .local v2, "flags":Ljava/lang/String;
    array-length v3, p3

    if-lez v3, :cond_7

    aget-object v3, p3, v1

    instance-of v3, v3, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v3, :cond_7

    if-eqz v2, :cond_7

    .line 193
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v3

    const/16 v4, 0xc8

    if-lt v3, v4, :cond_6

    goto :goto_3

    .line 194
    :cond_6
    const-string v3, "msg.bad.regexp.compile"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 197
    :cond_7
    :goto_3
    invoke-static {p1, v0, v2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    .line 199
    .end local v0    # "pattern":Ljava/lang/String;
    .end local v2    # "flags":Ljava/lang/String;
    :goto_4
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Integer;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 200
    return-object p0
.end method

.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 2746
    sget-object v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2747
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, p5

    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    .end local p1    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .local v1, "args":[Ljava/lang/Object;
    .local p2, "f":Lorg/mozilla/javascript/IdFunctionObject;
    .local p3, "cx":Lorg/mozilla/javascript/Context;
    .local p4, "scope":Lorg/mozilla/javascript/Scriptable;
    .local p5, "thisObj":Lorg/mozilla/javascript/Scriptable;
    return-object v0

    .line 2749
    .end local v1    # "args":[Ljava/lang/Object;
    .restart local p1    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .local p2, "cx":Lorg/mozilla/javascript/Context;
    .local p3, "scope":Lorg/mozilla/javascript/Scriptable;
    .local p4, "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local p5, "args":[Ljava/lang/Object;
    :cond_0
    move-object v1, p5

    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    .end local p1    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local v1    # "args":[Ljava/lang/Object;
    .local p2, "f":Lorg/mozilla/javascript/IdFunctionObject;
    .local p3, "cx":Lorg/mozilla/javascript/Context;
    .local p4, "scope":Lorg/mozilla/javascript/Scriptable;
    .local p5, "thisObj":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {p2}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 2750
    .local v0, "id":I
    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    .line 2793
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2789
    :pswitch_0
    nop

    .line 2790
    invoke-static {p5, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v3

    invoke-virtual {v3, p3, p4, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Scriptable;

    .line 2791
    .local v2, "scriptable":Lorg/mozilla/javascript/Scriptable;
    if-nez v2, :cond_1

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_0

    :cond_1
    const-string v3, "index"

    invoke-interface {v2, v3, v2}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v3

    :goto_0
    return-object v3

    .line 2786
    .end local v2    # "scriptable":Lorg/mozilla/javascript/Scriptable;
    :pswitch_1
    invoke-direct {p0, p3, p4, p5, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->js_SymbolMatchAll(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 2783
    :pswitch_2
    invoke-static {p5, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v3

    invoke-virtual {v3, p3, p4, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 2780
    :pswitch_3
    invoke-static {p5, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, p3, p4, v1, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 2775
    :pswitch_4
    invoke-static {p5, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, p3, p4, v1, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    .line 2776
    .local v2, "x":Ljava/lang/Object;
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_2
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_1
    return-object v3

    .line 2771
    .end local v2    # "x":Ljava/lang/Object;
    :pswitch_5
    invoke-static {p3, p4, p5, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->js_exec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 2768
    :pswitch_6
    invoke-static {p5, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 2756
    :pswitch_7
    if-eq p5, p4, :cond_5

    instance-of v2, p5, Lorg/mozilla/javascript/NativeObject;

    if-eqz v2, :cond_5

    .line 2757
    const-string/jumbo v2, "source"

    invoke-interface {p5, v2, p5}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    .line 2759
    .local v2, "sourceObj":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/regexp/NativeRegExp;->NOT_FOUND:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string/jumbo v4, "undefined"

    if-eqz v3, :cond_3

    move-object v3, v4

    goto :goto_2

    :cond_3
    invoke-static {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->escapeRegExp(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 2760
    .local v3, "source":Ljava/lang/String;
    :goto_2
    const-string v5, "flags"

    invoke-interface {p5, v5, p5}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    .line 2761
    .local v5, "flagsObj":Ljava/lang/Object;
    sget-object v6, Lorg/mozilla/javascript/regexp/NativeRegExp;->NOT_FOUND:Ljava/lang/Object;

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2763
    .local v4, "flags":Ljava/lang/String;
    :goto_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 2765
    .end local v2    # "sourceObj":Ljava/lang/Object;
    .end local v3    # "source":Ljava/lang/String;
    .end local v4    # "flags":Ljava/lang/String;
    .end local v5    # "flagsObj":Ljava/lang/Object;
    :cond_5
    invoke-static {p5, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    invoke-virtual {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 2752
    :pswitch_8
    invoke-static {p5, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    invoke-virtual {v2, p3, p4, v1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compile(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method execSub(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 13
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scopeObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "matchType"    # I

    .line 257
    move-object/from16 v0, p3

    invoke-static {p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getImpl(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/regexp/RegExpImpl;

    move-result-object v4

    .line 259
    .local v4, "reImpl":Lorg/mozilla/javascript/regexp/RegExpImpl;
    array-length v1, v0

    const/4 v8, 0x0

    if-nez v1, :cond_1

    .line 260
    iget-object v1, v4, Lorg/mozilla/javascript/regexp/RegExpImpl;->input:Ljava/lang/String;

    .line 261
    .local v1, "str":Ljava/lang/String;
    if-nez v1, :cond_0

    .line 262
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    goto :goto_0

    .line 261
    :cond_0
    move-object v5, v1

    goto :goto_0

    .line 265
    .end local v1    # "str":Ljava/lang/String;
    :cond_1
    aget-object v1, v0, v8

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    .line 268
    .local v5, "str":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-nez v1, :cond_3

    iget-object v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v1, v1, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v8

    :cond_3
    :goto_1
    move v9, v2

    .line 269
    .local v9, "globalOrSticky":Z
    const-wide/16 v1, 0x0

    .line 270
    .local v1, "d":D
    if-eqz v9, :cond_6

    .line 271
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v1

    .line 273
    const-wide/16 v6, 0x0

    cmpg-double v3, v1, v6

    if-ltz v3, :cond_5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    int-to-double v6, v3

    cmpg-double v3, v6, v1

    if-gez v3, :cond_4

    goto :goto_2

    :cond_4
    move-wide v10, v1

    goto :goto_3

    .line 274
    :cond_5
    :goto_2
    sget-object v3, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Integer;

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 275
    const/4 v3, 0x0

    return-object v3

    .line 270
    :cond_6
    move-wide v10, v1

    .line 279
    .end local v1    # "d":D
    .local v10, "d":D
    :goto_3
    double-to-int v1, v10

    filled-new-array {v1}, [I

    move-result-object v6

    .line 280
    .local v6, "indexp":[I
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move/from16 v7, p4

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v12

    .line 281
    .local v12, "rval":Ljava/lang/Object;
    if-eqz v9, :cond_9

    .line 282
    if-eqz v12, :cond_8

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v12, v2, :cond_7

    goto :goto_4

    .line 285
    :cond_7
    aget v2, v6, v8

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    goto :goto_5

    .line 283
    :cond_8
    :goto_4
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Integer;

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 288
    :cond_9
    :goto_5
    return-object v12
.end method

.method executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;
    .locals 19
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "res"    # Lorg/mozilla/javascript/regexp/RegExpImpl;
    .param p4, "str"    # Ljava/lang/String;
    .param p5, "indexp"    # [I
    .param p6, "matchType"    # I

    .line 2411
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v9, p6

    new-instance v3, Lorg/mozilla/javascript/regexp/REGlobalData;

    invoke-direct {v3}, Lorg/mozilla/javascript/regexp/REGlobalData;-><init>()V

    .line 2413
    .local v3, "gData":Lorg/mozilla/javascript/regexp/REGlobalData;
    const/4 v10, 0x0

    aget v2, p5, v10

    .line 2414
    .local v2, "start":I
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->length()I

    move-result v7

    .line 2415
    .local v7, "end":I
    if-le v2, v7, :cond_0

    move v2, v7

    :cond_0
    move v6, v2

    .line 2419
    .end local v2    # "start":I
    .local v6, "start":I
    iget-object v4, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-boolean v8, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->multiline:Z

    move-object/from16 v2, p1

    move-object/from16 v5, p4

    invoke-static/range {v2 .. v8}, Lorg/mozilla/javascript/regexp/NativeRegExp;->matchRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/REGlobalData;Lorg/mozilla/javascript/regexp/RECompiled;Ljava/lang/String;IIZ)Z

    move-result v4

    .line 2420
    .local v4, "matches":Z
    const/4 v2, 0x0

    if-nez v4, :cond_2

    .line 2421
    const/4 v8, 0x2

    if-eq v9, v8, :cond_1

    return-object v2

    .line 2422
    :cond_1
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v2

    .line 2424
    :cond_2
    iget v8, v3, Lorg/mozilla/javascript/regexp/REGlobalData;->cp:I

    .line 2425
    .local v8, "index":I
    aput v8, p5, v10

    move v11, v8

    .line 2426
    .local v11, "ep":I
    iget v12, v3, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/2addr v12, v6

    sub-int v12, v11, v12

    .line 2427
    .local v12, "matchlen":I
    sub-int/2addr v8, v12

    .line 2431
    if-nez v9, :cond_3

    .line 2436
    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 2437
    .local v13, "result":Ljava/lang/Object;
    const/4 v14, 0x0

    move/from16 v17, v4

    move-object v15, v13

    move-object v2, v14

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    .local v14, "obj":Lorg/mozilla/javascript/Scriptable;
    goto :goto_0

    .line 2445
    .end local v13    # "result":Ljava/lang/Object;
    .end local v14    # "obj":Lorg/mozilla/javascript/Scriptable;
    :cond_3
    move-object/from16 v13, p1

    move-object/from16 v14, p2

    invoke-virtual {v13, v14, v10}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v15

    .line 2446
    .local v15, "result":Ljava/lang/Object;
    move-object v2, v15

    check-cast v2, Lorg/mozilla/javascript/Scriptable;

    .line 2448
    .local v2, "obj":Lorg/mozilla/javascript/Scriptable;
    add-int v10, v8, v12

    invoke-virtual {v5, v8, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 2449
    .local v10, "matchstr":Ljava/lang/String;
    move/from16 v17, v4

    const/4 v4, 0x0

    .end local v4    # "matches":Z
    .local v17, "matches":Z
    invoke-interface {v2, v4, v2, v10}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2452
    .end local v10    # "matchstr":Ljava/lang/String;
    :goto_0
    iget-object v4, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v4, v4, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    if-nez v4, :cond_4

    .line 2453
    const/4 v4, 0x0

    iput-object v4, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    .line 2454
    new-instance v4, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v4}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    iput-object v4, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastParen:Lorg/mozilla/javascript/regexp/SubString;

    move/from16 v16, v7

    goto :goto_4

    .line 2456
    :cond_4
    const/4 v4, 0x0

    .line 2458
    .local v4, "parsub":Lorg/mozilla/javascript/regexp/SubString;
    iget-object v10, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v10, v10, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    new-array v10, v10, [Lorg/mozilla/javascript/regexp/SubString;

    iput-object v10, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    .line 2459
    const/4 v10, 0x0

    .local v10, "num":I
    :goto_1
    move/from16 v16, v7

    .end local v7    # "end":I
    .local v16, "end":I
    iget-object v7, v0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v7, v7, Lorg/mozilla/javascript/regexp/RECompiled;->parenCount:I

    if-ge v10, v7, :cond_8

    .line 2460
    invoke-virtual {v3, v10}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensIndex(I)I

    move-result v7

    .line 2461
    .local v7, "cap_index":I
    const/4 v0, -0x1

    if-eq v7, v0, :cond_6

    .line 2462
    invoke-virtual {v3, v10}, Lorg/mozilla/javascript/regexp/REGlobalData;->parensLength(I)I

    move-result v0

    .line 2463
    .local v0, "cap_length":I
    new-instance v9, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v9, v5, v7, v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;II)V

    .line 2464
    .end local v4    # "parsub":Lorg/mozilla/javascript/regexp/SubString;
    .local v9, "parsub":Lorg/mozilla/javascript/regexp/SubString;
    iget-object v4, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    aput-object v9, v4, v10

    .line 2465
    if-eqz p6, :cond_5

    add-int/lit8 v4, v10, 0x1

    move/from16 v18, v0

    .end local v0    # "cap_length":I
    .local v18, "cap_length":I
    invoke-virtual {v9}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v4, v2, v0}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_2

    .end local v18    # "cap_length":I
    .restart local v0    # "cap_length":I
    :cond_5
    move/from16 v18, v0

    .line 2466
    .end local v0    # "cap_length":I
    :goto_2
    move-object v4, v9

    goto :goto_3

    .line 2467
    .end local v9    # "parsub":Lorg/mozilla/javascript/regexp/SubString;
    .restart local v4    # "parsub":Lorg/mozilla/javascript/regexp/SubString;
    :cond_6
    if-eqz p6, :cond_7

    add-int/lit8 v0, v10, 0x1

    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-interface {v2, v0, v2, v9}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2459
    .end local v7    # "cap_index":I
    :cond_7
    :goto_3
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move/from16 v9, p6

    move/from16 v7, v16

    goto :goto_1

    .line 2470
    :cond_8
    iput-object v4, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastParen:Lorg/mozilla/javascript/regexp/SubString;

    .line 2473
    .end local v4    # "parsub":Lorg/mozilla/javascript/regexp/SubString;
    .end local v10    # "num":I
    :goto_4
    if-eqz p6, :cond_9

    .line 2478
    iget v0, v3, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v4, "index"

    invoke-interface {v2, v4, v2, v0}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2479
    const-string v0, "input"

    invoke-interface {v2, v0, v2, v5}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2482
    :cond_9
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    if-nez v0, :cond_a

    .line 2483
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    iput-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 2484
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    iput-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 2485
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    iput-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 2487
    :cond_a
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    .line 2488
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iput v8, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 2489
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iput v12, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 2491
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    .line 2492
    invoke-virtual {v13}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v4, 0x78

    if-ne v0, v4, :cond_b

    .line 2506
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iput v6, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 2507
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v4, v3, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    iput v4, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    goto :goto_5

    .line 2514
    :cond_b
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    const/4 v4, 0x0

    iput v4, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 2515
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v4, v3, Lorg/mozilla/javascript/regexp/REGlobalData;->skipped:I

    add-int/2addr v4, v6

    iput v4, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 2518
    :goto_5
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    iput-object v5, v0, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    .line 2519
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    iput v11, v0, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 2520
    iget-object v0, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    sub-int v7, v16, v11

    iput v7, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 2522
    return-object v15
.end method

.method protected findInstanceIdInfo(Ljava/lang/String;)I
    .locals 3
    .param p1, "s"    # Ljava/lang/String;

    .line 2559
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "lastIndex"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "ignoreCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "flags"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_3
    const-string/jumbo v0, "sticky"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_4
    const-string/jumbo v0, "source"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_5
    const-string v0, "multiline"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_6
    const-string v0, "global"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_7
    const-string v0, "dotAll"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 2585
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 2582
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x8

    .line 2583
    .restart local v0    # "id":I
    goto :goto_2

    .line 2579
    .end local v0    # "id":I
    :pswitch_1
    const/4 v0, 0x7

    .line 2580
    .restart local v0    # "id":I
    goto :goto_2

    .line 2576
    .end local v0    # "id":I
    :pswitch_2
    const/4 v0, 0x6

    .line 2577
    .restart local v0    # "id":I
    goto :goto_2

    .line 2573
    .end local v0    # "id":I
    :pswitch_3
    const/4 v0, 0x5

    .line 2574
    .restart local v0    # "id":I
    goto :goto_2

    .line 2570
    .end local v0    # "id":I
    :pswitch_4
    const/4 v0, 0x4

    .line 2571
    .restart local v0    # "id":I
    goto :goto_2

    .line 2567
    .end local v0    # "id":I
    :pswitch_5
    const/4 v0, 0x3

    .line 2568
    .restart local v0    # "id":I
    goto :goto_2

    .line 2564
    .end local v0    # "id":I
    :pswitch_6
    const/4 v0, 0x2

    .line 2565
    .restart local v0    # "id":I
    goto :goto_2

    .line 2561
    .end local v0    # "id":I
    :pswitch_7
    const/4 v0, 0x1

    .line 2562
    .restart local v0    # "id":I
    nop

    .line 2589
    :goto_2
    if-nez v0, :cond_1

    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->findInstanceIdInfo(Ljava/lang/String;)I

    move-result v1

    return v1

    .line 2592
    :cond_1
    packed-switch v0, :pswitch_data_1

    .line 2606
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    .line 2603
    :pswitch_8
    const/4 v1, 0x7

    .line 2604
    .local v1, "attr":I
    goto :goto_3

    .line 2594
    .end local v1    # "attr":I
    :pswitch_9
    iget v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    .line 2595
    .restart local v1    # "attr":I
    nop

    .line 2608
    :goto_3
    invoke-static {v1, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->instanceIdInfo(II)I

    move-result v2

    return v2

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4f097468 -> :sswitch_7
        -0x4a16fc5d -> :sswitch_6
        -0x47e5bf53 -> :sswitch_5
        -0x356f97e5 -> :sswitch_4
        -0x352ece17 -> :sswitch_3
        0x5cfee87 -> :sswitch_2
        0x3474b422 -> :sswitch_1
        0x76c7d3dc -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
    .end packed-switch
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 2853
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "compile"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string/jumbo v0, "test"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "exec"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_3
    const-string v0, "prefix"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_4
    const-string/jumbo v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_5
    const-string/jumbo v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 2873
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 2870
    .end local v0    # "id":I
    :pswitch_0
    const/4 v0, 0x6

    .line 2871
    .restart local v0    # "id":I
    goto :goto_2

    .line 2867
    .end local v0    # "id":I
    :pswitch_1
    const/4 v0, 0x5

    .line 2868
    .restart local v0    # "id":I
    goto :goto_2

    .line 2864
    .end local v0    # "id":I
    :pswitch_2
    const/4 v0, 0x4

    .line 2865
    .restart local v0    # "id":I
    goto :goto_2

    .line 2861
    .end local v0    # "id":I
    :pswitch_3
    const/4 v0, 0x3

    .line 2862
    .restart local v0    # "id":I
    goto :goto_2

    .line 2858
    .end local v0    # "id":I
    :pswitch_4
    const/4 v0, 0x2

    .line 2859
    .restart local v0    # "id":I
    goto :goto_2

    .line 2855
    .end local v0    # "id":I
    :pswitch_5
    const/4 v0, 0x1

    .line 2856
    .restart local v0    # "id":I
    nop

    .line 2876
    :goto_2
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x6a2ea58a -> :sswitch_5
        -0x69e9ad94 -> :sswitch_4
        -0x3a6b4d6e -> :sswitch_3
        0x2fb891 -> :sswitch_2
        0x364492 -> :sswitch_1
        0x38a75a33 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected findPrototypeId(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "k"    # Lorg/mozilla/javascript/Symbol;

    .line 2838
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->MATCH:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2839
    const/4 v0, 0x7

    return v0

    .line 2841
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->MATCH_ALL:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2842
    const/16 v0, 0x8

    return v0

    .line 2844
    :cond_1
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->SEARCH:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2845
    const/16 v0, 0x9

    return v0

    .line 2847
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 153
    const-string v0, "RegExp"

    return-object v0
.end method

.method getFlags()I
    .locals 1

    .line 2526
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v0, v0, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    return v0
.end method

.method protected getInstanceIdName(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .line 2613
    packed-switch p1, :pswitch_data_0

    .line 2631
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2629
    :pswitch_0
    const-string/jumbo v0, "sticky"

    return-object v0

    .line 2627
    :pswitch_1
    const-string v0, "dotAll"

    return-object v0

    .line 2625
    :pswitch_2
    const-string v0, "multiline"

    return-object v0

    .line 2623
    :pswitch_3
    const-string v0, "ignoreCase"

    return-object v0

    .line 2621
    :pswitch_4
    const-string v0, "global"

    return-object v0

    .line 2619
    :pswitch_5
    const-string v0, "flags"

    return-object v0

    .line 2617
    :pswitch_6
    const-string/jumbo v0, "source"

    return-object v0

    .line 2615
    :pswitch_7
    const-string v0, "lastIndex"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected getInstanceIdValue(I)Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I

    .line 2636
    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    .line 2658
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdValue(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 2656
    :pswitch_0
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x10

    if-eqz v2, :cond_0

    move v0, v1

    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2654
    :pswitch_1
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_1

    move v0, v1

    :cond_1
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2652
    :pswitch_2
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_2

    move v0, v1

    :cond_2
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2650
    :pswitch_3
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_3

    move v0, v1

    :cond_3
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2648
    :pswitch_4
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->flags:I

    and-int/2addr v2, v1

    if-eqz v2, :cond_4

    move v0, v1

    :cond_4
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 2643
    :pswitch_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2644
    .local v0, "buf":Ljava/lang/StringBuilder;
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->appendFlags(Ljava/lang/StringBuilder;)V

    .line 2645
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 2640
    .end local v0    # "buf":Ljava/lang/StringBuilder;
    :pswitch_6
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v1, v1, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0

    .line 2638
    :pswitch_7
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected getMaxInstanceId()I
    .locals 1

    .line 2553
    const/16 v0, 0x8

    return v0
.end method

.method public getTypeOf()Ljava/lang/String;
    .locals 1

    .line 164
    const-string v0, "object"

    return-object v0
.end method

.method protected initPrototypeId(I)V
    .locals 13
    .param p1, "id"    # I

    .line 2697
    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 2698
    sget-object v2, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    sget-object v4, Lorg/mozilla/javascript/SymbolKey;->MATCH:Lorg/mozilla/javascript/SymbolKey;

    const-string v5, "[Symbol.match]"

    const/4 v6, 0x1

    move-object v1, p0

    move v3, p1

    .end local p1    # "id":I
    .local v3, "id":I
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 2699
    move v9, v3

    .end local v3    # "id":I
    .local v9, "id":I
    return-void

    .line 2701
    .end local v9    # "id":I
    .restart local p1    # "id":I
    :cond_0
    move v9, p1

    .end local p1    # "id":I
    .restart local v9    # "id":I
    const/16 p1, 0x8

    if-ne v9, p1, :cond_1

    .line 2702
    sget-object v8, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    sget-object v10, Lorg/mozilla/javascript/SymbolKey;->MATCH_ALL:Lorg/mozilla/javascript/SymbolKey;

    const-string v11, "[Symbol.matchAll]"

    const/4 v12, 0x1

    move-object v7, p0

    invoke-virtual/range {v7 .. v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 2703
    return-void

    .line 2705
    :cond_1
    const/16 p1, 0x9

    if-ne v9, p1, :cond_2

    .line 2706
    sget-object v8, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    sget-object v10, Lorg/mozilla/javascript/SymbolKey;->SEARCH:Lorg/mozilla/javascript/SymbolKey;

    const-string v11, "[Symbol.search]"

    const/4 v12, 0x1

    move-object v7, p0

    invoke-virtual/range {v7 .. v12}, Lorg/mozilla/javascript/regexp/NativeRegExp;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 2707
    return-void

    .line 2712
    :cond_2
    move-object v7, p0

    packed-switch v9, :pswitch_data_0

    .line 2738
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2734
    :pswitch_0
    const/4 p1, 0x1

    .line 2735
    .local p1, "arity":I
    const-string v0, "prefix"

    .line 2736
    .local v0, "s":Ljava/lang/String;
    goto :goto_0

    .line 2730
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_1
    const/4 p1, 0x1

    .line 2731
    .restart local p1    # "arity":I
    const-string/jumbo v0, "test"

    .line 2732
    .restart local v0    # "s":Ljava/lang/String;
    goto :goto_0

    .line 2726
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_2
    const/4 p1, 0x1

    .line 2727
    .restart local p1    # "arity":I
    const-string v0, "exec"

    .line 2728
    .restart local v0    # "s":Ljava/lang/String;
    goto :goto_0

    .line 2722
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_3
    const/4 p1, 0x0

    .line 2723
    .restart local p1    # "arity":I
    const-string/jumbo v0, "toSource"

    .line 2724
    .restart local v0    # "s":Ljava/lang/String;
    goto :goto_0

    .line 2718
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_4
    const/4 p1, 0x0

    .line 2719
    .restart local p1    # "arity":I
    const-string/jumbo v0, "toString"

    .line 2720
    .restart local v0    # "s":Ljava/lang/String;
    goto :goto_0

    .line 2714
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_5
    const/4 p1, 0x2

    .line 2715
    .restart local p1    # "arity":I
    const-string v0, "compile"

    .line 2716
    .restart local v0    # "s":Ljava/lang/String;
    nop

    .line 2740
    :goto_0
    sget-object v1, Lorg/mozilla/javascript/regexp/NativeRegExp;->REGEXP_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v1, v9, v0, p1}, Lorg/mozilla/javascript/regexp/NativeRegExp;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 2741
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected setInstanceIdAttributes(II)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "attr"    # I

    .line 2688
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 2689
    iput p2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndexAttr:I

    .line 2690
    return-void

    .line 2692
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->setInstanceIdAttributes(II)V

    .line 2693
    return-void
.end method

.method protected setInstanceIdValue(ILjava/lang/Object;)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 2670
    packed-switch p1, :pswitch_data_0

    .line 2683
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->setInstanceIdValue(ILjava/lang/Object;)V

    .line 2684
    return-void

    .line 2681
    :pswitch_0
    return-void

    .line 2672
    :pswitch_1
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->setLastIndex(Ljava/lang/Object;)V

    .line 2673
    return-void

    :pswitch_data_0
    .packed-switch 0x1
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

.method public toString()Ljava/lang/String;
    .locals 3

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 206
    .local v0, "buf":Ljava/lang/StringBuilder;
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 207
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    array-length v2, v2

    if-eqz v2, :cond_0

    .line 208
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/NativeRegExp;->re:Lorg/mozilla/javascript/regexp/RECompiled;

    iget-object v2, v2, Lorg/mozilla/javascript/regexp/RECompiled;->source:[C

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 211
    :cond_0
    const-string v2, "(?:)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 214
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->appendFlags(Ljava/lang/StringBuilder;)V

    .line 215
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
