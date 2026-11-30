.class public Lorg/mozilla/javascript/NativeGlobal;
.super Ljava/lang/Object;
.source "NativeGlobal.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Lorg/mozilla/javascript/IdFunctionCall;


# static fields
.field private static final FTAG:Ljava/lang/Object;

.field private static final INVALID_UTF8:I = 0x7fffffff

.field private static final Id_decodeURI:I = 0x1

.field private static final Id_decodeURIComponent:I = 0x2

.field private static final Id_encodeURI:I = 0x3

.field private static final Id_encodeURIComponent:I = 0x4

.field private static final Id_escape:I = 0x5

.field private static final Id_eval:I = 0x6

.field private static final Id_isFinite:I = 0x7

.field private static final Id_isNaN:I = 0x8

.field private static final Id_isXMLName:I = 0x9

.field private static final Id_new_AggregateError:I = 0xf

.field private static final Id_new_CommonError:I = 0xe

.field private static final Id_parseFloat:I = 0xa

.field private static final Id_parseInt:I = 0xb

.field private static final Id_unescape:I = 0xc

.field private static final Id_uneval:I = 0xd

.field private static final LAST_SCOPE_FUNCTION_ID:I = 0xd

.field private static final URI_DECODE_RESERVED:Ljava/lang/String; = ";/?:@&=+$,#"

.field static final serialVersionUID:J = 0x546211ef26c230caL


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 757
    const-string v0, "Global"

    sput-object v0, Lorg/mozilla/javascript/NativeGlobal;->FTAG:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static constructError(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/EcmaError;
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "error"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 513
    invoke-static {p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    return-object v0
.end method

.method public static constructError(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;IILjava/lang/String;)Lorg/mozilla/javascript/EcmaError;
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "error"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "sourceName"    # Ljava/lang/String;
    .param p5, "lineNumber"    # I
    .param p6, "columnNumber"    # I
    .param p7, "lineSource"    # Ljava/lang/String;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 530
    move-object v0, p1

    move-object v1, p2

    move-object v2, p4

    move v3, p5

    move v5, p6

    move-object v4, p7

    .end local p1    # "error":Ljava/lang/String;
    .end local p2    # "message":Ljava/lang/String;
    .end local p4    # "sourceName":Ljava/lang/String;
    .end local p5    # "lineNumber":I
    .end local p6    # "columnNumber":I
    .end local p7    # "lineSource":Ljava/lang/String;
    .local v0, "error":Ljava/lang/String;
    .local v1, "message":Ljava/lang/String;
    .local v2, "sourceName":Ljava/lang/String;
    .local v3, "lineNumber":I
    .local v4, "lineSource":Ljava/lang/String;
    .local v5, "columnNumber":I
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EcmaError;

    move-result-object p1

    return-object p1
.end method

.method private static decode(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 16
    .param p0, "str"    # Ljava/lang/String;
    .param p1, "fullUri"    # Z

    .line 616
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 617
    .local v1, "buf":[C
    const/4 v2, 0x0

    .line 619
    .local v2, "bufTop":I
    const/4 v3, 0x0

    .local v3, "k":I
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    .local v4, "length":I
    :goto_0
    const/4 v5, 0x0

    if-eq v3, v4, :cond_18

    .line 620
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 621
    .local v6, "C":C
    const/16 v7, 0x25

    if-eq v6, v7, :cond_1

    .line 622
    if-eqz v1, :cond_0

    .line 623
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "bufTop":I
    .local v5, "bufTop":I
    aput-char v6, v1, v2

    move v2, v5

    .line 625
    .end local v5    # "bufTop":I
    .restart local v2    # "bufTop":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_7

    .line 627
    :cond_1
    if-nez v1, :cond_2

    .line 630
    new-array v1, v4, [C

    .line 631
    invoke-virtual {v0, v5, v3, v1, v5}, Ljava/lang/String;->getChars(II[CI)V

    .line 632
    move v2, v3

    .line 634
    :cond_2
    move v5, v3

    .line 635
    .local v5, "start":I
    add-int/lit8 v8, v3, 0x3

    if-gt v8, v4, :cond_17

    .line 636
    add-int/lit8 v8, v3, 0x1

    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    add-int/lit8 v9, v3, 0x2

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v8, v9}, Lorg/mozilla/javascript/NativeGlobal;->unHex(CC)I

    move-result v8

    .line 637
    .local v8, "B":I
    if-ltz v8, :cond_16

    .line 638
    add-int/lit8 v3, v3, 0x3

    .line 639
    and-int/lit16 v9, v8, 0x80

    if-nez v9, :cond_3

    .line 640
    int-to-char v6, v8

    goto/16 :goto_5

    .line 645
    :cond_3
    and-int/lit16 v9, v8, 0xc0

    const/16 v10, 0x80

    if-eq v9, v10, :cond_15

    .line 648
    and-int/lit8 v9, v8, 0x20

    if-nez v9, :cond_4

    .line 649
    const/4 v9, 0x1

    .line 650
    .local v9, "utf8Tail":I
    and-int/lit8 v11, v8, 0x1f

    .line 651
    .local v11, "ucs4Char":I
    const/16 v12, 0x80

    .local v12, "minUcs4Char":I
    goto :goto_1

    .line 652
    .end local v9    # "utf8Tail":I
    .end local v11    # "ucs4Char":I
    .end local v12    # "minUcs4Char":I
    :cond_4
    and-int/lit8 v9, v8, 0x10

    if-nez v9, :cond_5

    .line 653
    const/4 v9, 0x2

    .line 654
    .restart local v9    # "utf8Tail":I
    and-int/lit8 v11, v8, 0xf

    .line 655
    .restart local v11    # "ucs4Char":I
    const/16 v12, 0x800

    .restart local v12    # "minUcs4Char":I
    goto :goto_1

    .line 656
    .end local v9    # "utf8Tail":I
    .end local v11    # "ucs4Char":I
    .end local v12    # "minUcs4Char":I
    :cond_5
    and-int/lit8 v9, v8, 0x8

    if-nez v9, :cond_6

    .line 657
    const/4 v9, 0x3

    .line 658
    .restart local v9    # "utf8Tail":I
    and-int/lit8 v11, v8, 0x7

    .line 659
    .restart local v11    # "ucs4Char":I
    const/high16 v12, 0x10000

    .restart local v12    # "minUcs4Char":I
    goto :goto_1

    .line 660
    .end local v9    # "utf8Tail":I
    .end local v11    # "ucs4Char":I
    .end local v12    # "minUcs4Char":I
    :cond_6
    and-int/lit8 v9, v8, 0x4

    if-nez v9, :cond_7

    .line 661
    const/4 v9, 0x4

    .line 662
    .restart local v9    # "utf8Tail":I
    and-int/lit8 v11, v8, 0x3

    .line 663
    .restart local v11    # "ucs4Char":I
    const/high16 v12, 0x200000

    .restart local v12    # "minUcs4Char":I
    goto :goto_1

    .line 664
    .end local v9    # "utf8Tail":I
    .end local v11    # "ucs4Char":I
    .end local v12    # "minUcs4Char":I
    :cond_7
    and-int/lit8 v9, v8, 0x2

    if-nez v9, :cond_14

    .line 665
    const/4 v9, 0x5

    .line 666
    .restart local v9    # "utf8Tail":I
    and-int/lit8 v11, v8, 0x1

    .line 667
    .restart local v11    # "ucs4Char":I
    const/high16 v12, 0x4000000

    .line 672
    .restart local v12    # "minUcs4Char":I
    :goto_1
    mul-int/lit8 v13, v9, 0x3

    add-int/2addr v13, v3

    if-gt v13, v4, :cond_13

    .line 673
    const/4 v13, 0x0

    .local v13, "j":I
    :goto_2
    if-eq v13, v9, :cond_a

    .line 674
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-ne v14, v7, :cond_9

    .line 675
    add-int/lit8 v14, v3, 0x1

    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    add-int/lit8 v15, v3, 0x2

    invoke-virtual {v0, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    invoke-static {v14, v15}, Lorg/mozilla/javascript/NativeGlobal;->unHex(CC)I

    move-result v8

    .line 676
    if-ltz v8, :cond_8

    and-int/lit16 v14, v8, 0xc0

    if-ne v14, v10, :cond_8

    .line 677
    shl-int/lit8 v14, v11, 0x6

    and-int/lit8 v15, v8, 0x3f

    or-int v11, v14, v15

    .line 678
    add-int/lit8 v3, v3, 0x3

    .line 673
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 676
    :cond_8
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 674
    :cond_9
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 681
    .end local v13    # "j":I
    :cond_a
    const v7, 0xd800

    if-lt v11, v12, :cond_d

    if-lt v11, v7, :cond_b

    const v10, 0xdfff

    if-gt v11, v10, :cond_b

    goto :goto_3

    .line 683
    :cond_b
    const v10, 0xfffe

    if-eq v11, v10, :cond_c

    const v10, 0xffff

    if-ne v11, v10, :cond_e

    .line 684
    :cond_c
    const v11, 0xfffd

    goto :goto_4

    .line 682
    :cond_d
    :goto_3
    const v11, 0x7fffffff

    .line 686
    :cond_e
    :goto_4
    const/high16 v10, 0x10000

    if-lt v11, v10, :cond_10

    .line 687
    sub-int/2addr v11, v10

    .line 688
    const v10, 0xfffff

    if-gt v11, v10, :cond_f

    .line 691
    ushr-int/lit8 v10, v11, 0xa

    add-int/2addr v10, v7

    int-to-char v7, v10

    .line 692
    .local v7, "H":C
    and-int/lit16 v10, v11, 0x3ff

    const v13, 0xdc00

    add-int/2addr v10, v13

    int-to-char v6, v10

    .line 693
    add-int/lit8 v10, v2, 0x1

    .end local v2    # "bufTop":I
    .local v10, "bufTop":I
    aput-char v7, v1, v2

    .line 694
    .end local v7    # "H":C
    move v2, v10

    goto :goto_5

    .line 689
    .end local v10    # "bufTop":I
    .restart local v2    # "bufTop":I
    :cond_f
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 695
    :cond_10
    int-to-char v6, v11

    .line 698
    .end local v9    # "utf8Tail":I
    .end local v11    # "ucs4Char":I
    .end local v12    # "minUcs4Char":I
    :goto_5
    if-eqz p1, :cond_12

    const-string v7, ";/?:@&=+$,#"

    invoke-virtual {v7, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_12

    .line 699
    move v7, v5

    .local v7, "x":I
    :goto_6
    if-eq v7, v3, :cond_11

    .line 700
    add-int/lit8 v9, v2, 0x1

    .end local v2    # "bufTop":I
    .local v9, "bufTop":I
    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v10

    aput-char v10, v1, v2

    .line 699
    add-int/lit8 v7, v7, 0x1

    move v2, v9

    goto :goto_6

    .end local v7    # "x":I
    .end local v9    # "bufTop":I
    .restart local v2    # "bufTop":I
    :cond_11
    goto :goto_7

    .line 703
    :cond_12
    add-int/lit8 v7, v2, 0x1

    .end local v2    # "bufTop":I
    .local v7, "bufTop":I
    aput-char v6, v1, v2

    move v2, v7

    .line 706
    .end local v5    # "start":I
    .end local v6    # "C":C
    .end local v7    # "bufTop":I
    .end local v8    # "B":I
    .restart local v2    # "bufTop":I
    :goto_7
    goto/16 :goto_0

    .line 672
    .restart local v5    # "start":I
    .restart local v6    # "C":C
    .restart local v8    # "B":I
    .local v9, "utf8Tail":I
    .restart local v11    # "ucs4Char":I
    .restart local v12    # "minUcs4Char":I
    :cond_13
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 670
    .end local v9    # "utf8Tail":I
    .end local v11    # "ucs4Char":I
    .end local v12    # "minUcs4Char":I
    :cond_14
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 647
    :cond_15
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 637
    :cond_16
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 635
    .end local v8    # "B":I
    :cond_17
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 707
    .end local v3    # "k":I
    .end local v4    # "length":I
    .end local v5    # "start":I
    .end local v6    # "C":C
    :cond_18
    if-nez v1, :cond_19

    move-object v3, v0

    goto :goto_8

    :cond_19
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1, v5, v2}, Ljava/lang/String;-><init>([CII)V

    :goto_8
    return-object v3
.end method

.method private static encode(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 10
    .param p0, "str"    # Ljava/lang/String;
    .param p1, "fullUri"    # Z

    .line 544
    const/4 v0, 0x0

    .line 545
    .local v0, "utf8buf":[B
    const/4 v1, 0x0

    .line 547
    .local v1, "sb":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .local v2, "k":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    .local v3, "length":I
    :goto_0
    if-eq v2, v3, :cond_9

    .line 548
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 549
    .local v4, "C":C
    invoke-static {v4, p1}, Lorg/mozilla/javascript/NativeGlobal;->encodeUnescaped(CZ)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 550
    if-eqz v1, :cond_8

    .line 551
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_5

    .line 554
    :cond_0
    if-nez v1, :cond_1

    .line 555
    new-instance v5, Ljava/lang/StringBuilder;

    add-int/lit8 v6, v3, 0x3

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v1, v5

    .line 556
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 557
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 558
    const/4 v5, 0x6

    new-array v0, v5, [B

    .line 560
    :cond_1
    const v5, 0xdfff

    const v6, 0xdc00

    if-gt v6, v4, :cond_3

    if-le v4, v5, :cond_2

    goto :goto_1

    .line 561
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 564
    :cond_3
    :goto_1
    const v7, 0xd800

    if-lt v4, v7, :cond_7

    const v8, 0xdbff

    if-ge v8, v4, :cond_4

    goto :goto_2

    .line 567
    :cond_4
    add-int/lit8 v2, v2, 0x1

    .line 568
    if-eq v2, v3, :cond_6

    .line 571
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 572
    .local v8, "C2":C
    if-gt v6, v8, :cond_5

    if-gt v8, v5, :cond_5

    .line 575
    sub-int v5, v4, v7

    shl-int/lit8 v5, v5, 0xa

    sub-int v6, v8, v6

    add-int/2addr v5, v6

    const/high16 v6, 0x10000

    add-int/2addr v5, v6

    .local v5, "V":I
    goto :goto_3

    .line 573
    .end local v5    # "V":I
    :cond_5
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 569
    .end local v8    # "C2":C
    :cond_6
    invoke-static {}, Lorg/mozilla/javascript/NativeGlobal;->uriError()Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 565
    :cond_7
    :goto_2
    move v5, v4

    .line 577
    .restart local v5    # "V":I
    :goto_3
    invoke-static {v0, v5}, Lorg/mozilla/javascript/NativeGlobal;->oneUcs4ToUtf8Char([BI)I

    move-result v6

    .line 578
    .local v6, "L":I
    const/4 v7, 0x0

    .local v7, "j":I
    :goto_4
    if-ge v7, v6, :cond_8

    .line 579
    aget-byte v8, v0, v7

    and-int/lit16 v8, v8, 0xff

    .line 580
    .local v8, "d":I
    const/16 v9, 0x25

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 581
    ushr-int/lit8 v9, v8, 0x4

    invoke-static {v9}, Lorg/mozilla/javascript/NativeGlobal;->toHexChar(I)C

    move-result v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 582
    and-int/lit8 v9, v8, 0xf

    invoke-static {v9}, Lorg/mozilla/javascript/NativeGlobal;->toHexChar(I)C

    move-result v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 578
    .end local v8    # "d":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 547
    .end local v4    # "C":C
    .end local v5    # "V":I
    .end local v6    # "L":I
    .end local v7    # "j":I
    :cond_8
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 586
    .end local v2    # "k":I
    .end local v3    # "length":I
    :cond_9
    if-nez v1, :cond_a

    move-object v2, p0

    goto :goto_6

    :cond_a
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_6
    return-object v2
.end method

.method private static encodeUnescaped(CZ)Z
    .locals 3
    .param p0, "c"    # C
    .param p1, "fullUri"    # Z

    .line 711
    const/16 v0, 0x41

    const/4 v1, 0x1

    if-gt v0, p0, :cond_0

    const/16 v0, 0x5a

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x61

    if-gt v0, p0, :cond_1

    const/16 v0, 0x7a

    if-le p0, v0, :cond_2

    :cond_1
    const/16 v0, 0x30

    if-gt v0, p0, :cond_3

    const/16 v0, 0x39

    if-gt p0, v0, :cond_3

    .line 712
    :cond_2
    return v1

    .line 714
    :cond_3
    const-string v0, "-_.!~*\'()"

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_4

    .line 715
    return v1

    .line 717
    :cond_4
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    .line 718
    const-string v2, ";/?:@&=+$,#"

    invoke-virtual {v2, p0}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_5

    goto :goto_0

    :cond_5
    move v1, v0

    :goto_0
    return v1

    .line 720
    :cond_6
    return v0
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 19
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 27
    new-instance v1, Lorg/mozilla/javascript/NativeGlobal;

    invoke-direct {v1}, Lorg/mozilla/javascript/NativeGlobal;-><init>()V

    .line 29
    .local v1, "obj":Lorg/mozilla/javascript/NativeGlobal;
    const/4 v0, 0x1

    move v3, v0

    .local v3, "id":I
    :goto_0
    const/16 v0, 0xd

    if-gt v3, v0, :cond_1

    .line 31
    const/4 v0, 0x1

    .line 32
    .local v0, "arity":I
    packed-switch v3, :pswitch_data_0

    .line 74
    move-object/from16 v6, p1

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 71
    :pswitch_0
    const-string/jumbo v2, "uneval"

    .line 72
    .local v2, "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto/16 :goto_1

    .line 68
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_1
    const-string/jumbo v2, "unescape"

    .line 69
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 64
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_2
    const-string v2, "parseInt"

    .line 65
    .restart local v2    # "name":Ljava/lang/String;
    const/4 v0, 0x2

    .line 66
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 61
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_3
    const-string v2, "parseFloat"

    .line 62
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 58
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_4
    const-string v2, "isXMLName"

    .line 59
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 55
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_5
    const-string v2, "isNaN"

    .line 56
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 52
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_6
    const-string v2, "isFinite"

    .line 53
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 49
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_7
    const-string v2, "eval"

    .line 50
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 46
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_8
    const-string v2, "escape"

    .line 47
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 43
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_9
    const-string v2, "encodeURIComponent"

    .line 44
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 40
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_a
    const-string v2, "encodeURI"

    .line 41
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 37
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_b
    const-string v2, "decodeURIComponent"

    .line 38
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    goto :goto_1

    .line 34
    .end local v2    # "name":Ljava/lang/String;
    :pswitch_c
    const-string v2, "decodeURI"

    .line 35
    .restart local v2    # "name":Ljava/lang/String;
    move v5, v0

    move-object v4, v2

    .line 76
    .end local v0    # "arity":I
    .end local v2    # "name":Ljava/lang/String;
    .local v4, "name":Ljava/lang/String;
    .local v5, "arity":I
    :goto_1
    new-instance v0, Lorg/mozilla/javascript/IdFunctionObject;

    sget-object v2, Lorg/mozilla/javascript/NativeGlobal;->FTAG:Ljava/lang/Object;

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/IdFunctionObject;-><init>(Lorg/mozilla/javascript/IdFunctionCall;Ljava/lang/Object;ILjava/lang/String;ILorg/mozilla/javascript/Scriptable;)V

    .line 77
    .local v0, "f":Lorg/mozilla/javascript/IdFunctionObject;
    if-eqz p2, :cond_0

    .line 78
    invoke-virtual {v0}, Lorg/mozilla/javascript/IdFunctionObject;->sealObject()V

    .line 80
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/IdFunctionObject;->exportAsScopeProperty()V

    .line 29
    .end local v0    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "arity":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move-object/from16 v6, p1

    .line 83
    .end local v3    # "id":I
    const-string v0, "NaN"

    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    const/4 v3, 0x7

    invoke-static {v6, v0, v2, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 85
    nop

    .line 88
    const-wide/high16 v4, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 85
    const-string v2, "Infinity"

    invoke-static {v6, v2, v0, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 90
    const-string/jumbo v0, "undefined"

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-static {v6, v0, v2, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 92
    const-string v0, "globalThis"

    const/4 v7, 0x2

    invoke-static {v6, v0, v6, v7}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 98
    nop

    .line 99
    const-string v0, "Error"

    invoke-static {v6, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 100
    .local v8, "nativeError":Lorg/mozilla/javascript/Scriptable;
    nop

    .line 102
    const-string/jumbo v0, "prototype"

    invoke-static {v8, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 101
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v9

    .line 104
    .local v9, "nativeErrorProto":Lorg/mozilla/javascript/Scriptable;
    invoke-static {}, Lorg/mozilla/javascript/TopLevel$NativeErrors;->values()[Lorg/mozilla/javascript/TopLevel$NativeErrors;

    move-result-object v10

    array-length v11, v10

    const/4 v0, 0x0

    move v12, v0

    :goto_2
    if-ge v12, v11, :cond_5

    aget-object v13, v10, v12

    .line 105
    .local v13, "error":Lorg/mozilla/javascript/TopLevel$NativeErrors;
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->Error:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    if-ne v13, v0, :cond_2

    .line 107
    move-object/from16 v15, p0

    move v3, v7

    move-object/from16 v18, v10

    goto/16 :goto_4

    .line 109
    :cond_2
    invoke-virtual {v13}, Lorg/mozilla/javascript/TopLevel$NativeErrors;->name()Ljava/lang/String;

    move-result-object v4

    .line 110
    .restart local v4    # "name":Ljava/lang/String;
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v14

    .line 111
    .local v14, "topLevelScope":Lorg/mozilla/javascript/Scriptable;
    sget-object v0, Lorg/mozilla/javascript/TopLevel$Builtins;->Error:Lorg/mozilla/javascript/TopLevel$Builtins;

    .line 113
    move-object/from16 v15, p0

    invoke-static {v15, v14, v0}, Lorg/mozilla/javascript/TopLevel;->getBuiltinCtor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)Lorg/mozilla/javascript/Function;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/IdFunctionObject;

    .line 114
    .local v0, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {v14, v0}, Lorg/mozilla/javascript/NativeError;->makeProto(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/NativeError;

    move-result-object v2

    .line 115
    .local v2, "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    const-string v3, "name"

    invoke-virtual {v2, v3, v4, v7}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 116
    const-string v5, "message"

    move-object/from16 v16, v0

    .end local v0    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .local v16, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    const-string v0, ""

    invoke-virtual {v2, v5, v0, v7}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 118
    sget-object v0, Lorg/mozilla/javascript/TopLevel$NativeErrors;->AggregateError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    if-ne v13, v0, :cond_3

    .line 119
    new-instance v0, Lorg/mozilla/javascript/IdFunctionObject;

    move-object v5, v2

    .end local v2    # "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    .local v5, "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v2, Lorg/mozilla/javascript/NativeGlobal;->FTAG:Ljava/lang/Object;

    move-object/from16 v17, v3

    const/16 v3, 0xf

    move-object/from16 v18, v5

    .end local v5    # "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    .local v18, "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    const/4 v5, 0x2

    move-object/from16 v7, v18

    move-object/from16 v18, v10

    move-object/from16 v10, v17

    .end local v18    # "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    .local v7, "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/IdFunctionObject;-><init>(Lorg/mozilla/javascript/IdFunctionCall;Ljava/lang/Object;ILjava/lang/String;ILorg/mozilla/javascript/Scriptable;)V

    .end local v16    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local v0    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    goto :goto_3

    .line 121
    .end local v0    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .end local v7    # "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    .restart local v2    # "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    .restart local v16    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    :cond_3
    move-object v7, v2

    move-object/from16 v18, v10

    move-object v10, v3

    .end local v2    # "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    .restart local v7    # "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    new-instance v0, Lorg/mozilla/javascript/IdFunctionObject;

    sget-object v2, Lorg/mozilla/javascript/NativeGlobal;->FTAG:Ljava/lang/Object;

    const/16 v3, 0xe

    const/4 v5, 0x1

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/IdFunctionObject;-><init>(Lorg/mozilla/javascript/IdFunctionCall;Ljava/lang/Object;ILjava/lang/String;ILorg/mozilla/javascript/Scriptable;)V

    .line 123
    .end local v16    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local v0    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    :goto_3
    invoke-virtual {v0, v7}, Lorg/mozilla/javascript/IdFunctionObject;->markAsConstructor(Lorg/mozilla/javascript/Scriptable;)V

    .line 124
    invoke-virtual {v0, v8}, Lorg/mozilla/javascript/IdFunctionObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 125
    const-string v2, "constructor"

    invoke-virtual {v7, v2, v7, v0}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 126
    const/4 v3, 0x2

    invoke-virtual {v7, v2, v3}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(Ljava/lang/String;I)V

    .line 127
    invoke-virtual {v7, v9}, Lorg/mozilla/javascript/ScriptableObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 128
    if-eqz p2, :cond_4

    .line 129
    invoke-virtual {v7}, Lorg/mozilla/javascript/ScriptableObject;->sealObject()V

    .line 130
    invoke-virtual {v0}, Lorg/mozilla/javascript/IdFunctionObject;->sealObject()V

    .line 132
    :cond_4
    const/4 v2, 0x3

    invoke-virtual {v0, v10, v2}, Lorg/mozilla/javascript/IdFunctionObject;->setAttributes(Ljava/lang/String;I)V

    .line 133
    const-string v5, "length"

    invoke-virtual {v0, v5, v2}, Lorg/mozilla/javascript/IdFunctionObject;->setAttributes(Ljava/lang/String;I)V

    .line 134
    invoke-virtual {v0}, Lorg/mozilla/javascript/IdFunctionObject;->exportAsScopeProperty()V

    .line 104
    .end local v0    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .end local v4    # "name":Ljava/lang/String;
    .end local v7    # "errorProto":Lorg/mozilla/javascript/ScriptableObject;
    .end local v13    # "error":Lorg/mozilla/javascript/TopLevel$NativeErrors;
    .end local v14    # "topLevelScope":Lorg/mozilla/javascript/Scriptable;
    :goto_4
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v6, p1

    move v7, v3

    move-object/from16 v10, v18

    goto/16 :goto_2

    .line 136
    :cond_5
    move-object/from16 v15, p0

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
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
        :pswitch_0
    .end packed-switch
.end method

.method static isEvalFunction(Ljava/lang/Object;)Z
    .locals 3
    .param p0, "functionObj"    # Ljava/lang/Object;

    .line 498
    instance-of v0, p0, Lorg/mozilla/javascript/IdFunctionObject;

    if-eqz v0, :cond_0

    .line 499
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/IdFunctionObject;

    .line 500
    .local v0, "function":Lorg/mozilla/javascript/IdFunctionObject;
    sget-object v1, Lorg/mozilla/javascript/NativeGlobal;->FTAG:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    .line 501
    const/4 v1, 0x1

    return v1

    .line 504
    .end local v0    # "function":Lorg/mozilla/javascript/IdFunctionObject;
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static js_escape([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14
    .param p0, "args"    # [Ljava/lang/Object;

    .line 386
    const/4 v0, 0x1

    .local v0, "URL_XALPHAS":I
    const/4 v1, 0x2

    .local v1, "URL_XPALPHAS":I
    const/4 v2, 0x4

    .line 388
    .local v2, "URL_PATH":I
    const/4 v3, 0x0

    invoke-static {p0, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v4

    .line 390
    .local v4, "s":Ljava/lang/String;
    const/4 v5, 0x7

    .line 391
    .local v5, "mask":I
    array-length v6, p0

    const/4 v7, 0x1

    if-le v6, v7, :cond_1

    .line 392
    aget-object v6, p0, v7

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v6

    .line 393
    .local v6, "d":D
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_0

    double-to-int v8, v6

    move v5, v8

    int-to-double v8, v8

    cmpl-double v8, v8, v6

    if-nez v8, :cond_0

    and-int/lit8 v8, v5, -0x8

    if-nez v8, :cond_0

    goto :goto_0

    .line 396
    :cond_0
    const-string v8, "msg.bad.esc.mask"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v8, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v3

    throw v3

    .line 400
    .end local v6    # "d":D
    :cond_1
    :goto_0
    const/4 v3, 0x0

    .line 401
    .local v3, "sb":Ljava/lang/StringBuilder;
    const/4 v6, 0x0

    .local v6, "k":I
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    .local v7, "L":I
    :goto_1
    if-eq v6, v7, :cond_c

    .line 402
    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 403
    .local v8, "c":I
    const/16 v9, 0x2b

    if-eqz v5, :cond_6

    const/16 v10, 0x30

    if-lt v8, v10, :cond_2

    const/16 v10, 0x39

    if-le v8, v10, :cond_5

    :cond_2
    const/16 v10, 0x41

    if-lt v8, v10, :cond_3

    const/16 v10, 0x5a

    if-le v8, v10, :cond_5

    :cond_3
    const/16 v10, 0x61

    if-lt v8, v10, :cond_4

    const/16 v10, 0x7a

    if-le v8, v10, :cond_5

    :cond_4
    const/16 v10, 0x40

    if-eq v8, v10, :cond_5

    const/16 v10, 0x2a

    if-eq v8, v10, :cond_5

    const/16 v10, 0x5f

    if-eq v8, v10, :cond_5

    const/16 v10, 0x2d

    if-eq v8, v10, :cond_5

    const/16 v10, 0x2e

    if-eq v8, v10, :cond_5

    and-int/lit8 v10, v5, 0x4

    if-eqz v10, :cond_6

    const/16 v10, 0x2f

    if-eq v8, v10, :cond_5

    if-ne v8, v9, :cond_6

    .line 413
    :cond_5
    if-eqz v3, :cond_b

    .line 414
    int-to-char v9, v8

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 417
    :cond_6
    if-nez v3, :cond_7

    .line 418
    new-instance v10, Ljava/lang/StringBuilder;

    add-int/lit8 v11, v7, 0x3

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v3, v10

    .line 419
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 420
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 424
    :cond_7
    const/16 v10, 0x100

    const/16 v11, 0x25

    if-ge v8, v10, :cond_9

    .line 425
    const/16 v10, 0x20

    if-ne v8, v10, :cond_8

    const/4 v10, 0x2

    if-ne v5, v10, :cond_8

    .line 426
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 427
    goto :goto_5

    .line 429
    :cond_8
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 430
    const/4 v9, 0x2

    .local v9, "hexSize":I
    goto :goto_2

    .line 432
    .end local v9    # "hexSize":I
    :cond_9
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 433
    const/16 v9, 0x75

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 434
    const/4 v9, 0x4

    .line 438
    .restart local v9    # "hexSize":I
    :goto_2
    add-int/lit8 v10, v9, -0x1

    mul-int/lit8 v10, v10, 0x4

    .local v10, "shift":I
    :goto_3
    if-ltz v10, :cond_b

    .line 439
    shr-int v11, v8, v10

    and-int/lit8 v11, v11, 0xf

    .line 440
    .local v11, "digit":I
    const/16 v12, 0xa

    if-ge v11, v12, :cond_a

    add-int/lit8 v12, v11, 0x30

    goto :goto_4

    :cond_a
    add-int/lit8 v12, v11, 0x37

    .line 441
    .local v12, "hc":I
    :goto_4
    int-to-char v13, v12

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 438
    .end local v11    # "digit":I
    .end local v12    # "hc":I
    add-int/lit8 v10, v10, -0x4

    goto :goto_3

    .line 401
    .end local v8    # "c":I
    .end local v9    # "hexSize":I
    .end local v10    # "shift":I
    :cond_b
    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    .line 446
    .end local v6    # "k":I
    .end local v7    # "L":I
    :cond_c
    if-nez v3, :cond_d

    move-object v6, v4

    goto :goto_6

    :cond_d
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_6
    return-object v6
.end method

.method private static js_eval(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 493
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 494
    .local v1, "global":Lorg/mozilla/javascript/Scriptable;
    const-string v4, "eval code"

    const/4 v5, 0x1

    move-object v2, v1

    move-object v0, p0

    move-object v3, p2

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "args":[Ljava/lang/Object;
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    .local v3, "args":[Ljava/lang/Object;
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptRuntime;->evalSpecial(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static js_parseFloat([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10
    .param p0, "args"    # [Ljava/lang/Object;

    .line 274
    array-length v0, p0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    return-object v0

    .line 276
    :cond_0
    const/4 v0, 0x0

    aget-object v1, p0, v0

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 277
    .local v1, "s":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 278
    .local v2, "len":I
    const/4 v3, 0x0

    .line 282
    .local v3, "start":I
    :goto_0
    if-ne v3, v2, :cond_1

    .line 283
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    return-object v0

    .line 285
    :cond_1
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 286
    .local v4, "c":C
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->isStrWhiteSpaceChar(I)Z

    move-result v5

    if-nez v5, :cond_f

    .line 287
    nop

    .line 292
    move v5, v3

    .line 293
    .local v5, "i":I
    const/16 v6, 0x2b

    const/16 v7, 0x2d

    if-eq v4, v6, :cond_2

    if-ne v4, v7, :cond_4

    .line 294
    :cond_2
    add-int/lit8 v5, v5, 0x1

    .line 295
    if-ne v5, v2, :cond_3

    .line 296
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    return-object v0

    .line 298
    :cond_3
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 301
    :cond_4
    const/16 v6, 0x49

    if-ne v4, v6, :cond_7

    .line 303
    add-int/lit8 v6, v5, 0x8

    if-gt v6, v2, :cond_6

    const-string v6, "Infinity"

    const/16 v8, 0x8

    invoke-virtual {v1, v5, v6, v0, v8}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 305
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v7, :cond_5

    .line 306
    const-wide/high16 v6, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    .local v6, "d":D
    goto :goto_1

    .line 308
    .end local v6    # "d":D
    :cond_5
    const-wide/high16 v6, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    .line 310
    .restart local v6    # "d":D
    :goto_1
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    return-object v0

    .line 312
    .end local v6    # "d":D
    :cond_6
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    return-object v0

    .line 316
    :cond_7
    const/4 v0, -0x1

    .line 317
    .local v0, "decimal":I
    const/4 v6, -0x1

    .line 318
    .local v6, "exponent":I
    const/4 v7, 0x0

    .line 319
    .local v7, "exponentValid":Z
    :goto_2
    const/4 v8, -0x1

    if-ge v5, v2, :cond_d

    .line 320
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v9

    sparse-switch v9, :sswitch_data_0

    .line 364
    goto :goto_4

    .line 329
    :sswitch_0
    if-eq v6, v8, :cond_8

    .line 330
    goto :goto_4

    .line 331
    :cond_8
    add-int/lit8 v9, v2, -0x1

    if-ne v5, v9, :cond_9

    .line 332
    goto :goto_4

    .line 334
    :cond_9
    move v6, v5

    .line 335
    goto :goto_3

    .line 358
    :sswitch_1
    if-eq v6, v8, :cond_c

    .line 359
    const/4 v7, 0x1

    goto :goto_3

    .line 322
    :sswitch_2
    if-eq v0, v8, :cond_a

    .line 323
    goto :goto_4

    .line 324
    :cond_a
    move v0, v5

    .line 325
    goto :goto_3

    .line 340
    :sswitch_3
    add-int/lit8 v9, v5, -0x1

    if-eq v6, v9, :cond_b

    .line 341
    goto :goto_4

    .line 342
    :cond_b
    add-int/lit8 v9, v2, -0x1

    if-ne v5, v9, :cond_c

    .line 343
    add-int/lit8 v5, v5, -0x1

    .line 344
    goto :goto_4

    .line 319
    :cond_c
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 368
    :cond_d
    :goto_4
    if-eq v6, v8, :cond_e

    if-nez v7, :cond_e

    .line 369
    move v5, v6

    .line 371
    :cond_e
    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 373
    :try_start_0
    invoke-static {v1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v8
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v8

    .line 374
    :catch_0
    move-exception v8

    .line 375
    .local v8, "ex":Ljava/lang/NumberFormatException;
    sget-object v9, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    return-object v9

    .line 289
    .end local v0    # "decimal":I
    .end local v5    # "i":I
    .end local v6    # "exponent":I
    .end local v7    # "exponentValid":Z
    .end local v8    # "ex":Ljava/lang/NumberFormatException;
    :cond_f
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :sswitch_data_0
    .sparse-switch
        0x2b -> :sswitch_3
        0x2d -> :sswitch_3
        0x2e -> :sswitch_2
        0x30 -> :sswitch_1
        0x31 -> :sswitch_1
        0x32 -> :sswitch_1
        0x33 -> :sswitch_1
        0x34 -> :sswitch_1
        0x35 -> :sswitch_1
        0x36 -> :sswitch_1
        0x37 -> :sswitch_1
        0x38 -> :sswitch_1
        0x39 -> :sswitch_1
        0x45 -> :sswitch_0
        0x65 -> :sswitch_0
    .end sparse-switch
.end method

.method static js_parseInt(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 221
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    .line 222
    .local v1, "s":Ljava/lang/String;
    const/4 v2, 0x1

    invoke-static {p1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32([Ljava/lang/Object;I)I

    move-result v3

    .line 224
    .local v3, "radix":I
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    .line 225
    .local v4, "len":I
    if-nez v4, :cond_0

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    return-object v0

    .line 227
    :cond_0
    const/4 v5, 0x0

    .line 228
    .local v5, "negative":Z
    const/4 v6, 0x0

    .line 231
    .local v6, "start":I
    :cond_1
    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 232
    .local v7, "c":C
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptRuntime;->isStrWhiteSpaceChar(I)Z

    move-result v8

    if-nez v8, :cond_2

    goto :goto_0

    .line 233
    :cond_2
    add-int/lit8 v6, v6, 0x1

    .line 234
    if-lt v6, v4, :cond_1

    .line 236
    :goto_0
    const/16 v8, 0x2b

    if-eq v7, v8, :cond_4

    const/16 v8, 0x2d

    if-ne v7, v8, :cond_3

    move v0, v2

    :cond_3
    move v5, v0

    if-eqz v0, :cond_5

    :cond_4
    add-int/lit8 v6, v6, 0x1

    .line 238
    :cond_5
    const/4 v0, -0x1

    .line 239
    .local v0, "NO_RADIX":I
    const/16 v8, 0x58

    const/16 v9, 0x78

    const/16 v10, 0x30

    if-nez v3, :cond_6

    .line 240
    const/4 v3, -0x1

    goto :goto_1

    .line 241
    :cond_6
    const/4 v11, 0x2

    if-lt v3, v11, :cond_f

    const/16 v11, 0x24

    if-le v3, v11, :cond_7

    goto :goto_5

    .line 243
    :cond_7
    const/16 v11, 0x10

    if-ne v3, v11, :cond_9

    sub-int v11, v4, v6

    if-le v11, v2, :cond_9

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-ne v11, v10, :cond_9

    .line 244
    add-int/lit8 v11, v6, 0x1

    invoke-virtual {v1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 245
    if-eq v7, v9, :cond_8

    if-ne v7, v8, :cond_9

    :cond_8
    add-int/lit8 v6, v6, 0x2

    .line 248
    :cond_9
    :goto_1
    const/4 v11, -0x1

    if-ne v3, v11, :cond_d

    .line 249
    const/16 v3, 0xa

    .line 250
    sub-int v11, v4, v6

    if-le v11, v2, :cond_d

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v10, :cond_d

    .line 251
    add-int/lit8 v2, v6, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 252
    if-eq v7, v9, :cond_c

    if-ne v7, v8, :cond_a

    goto :goto_2

    .line 255
    :cond_a
    if-gt v10, v7, :cond_d

    const/16 v2, 0x39

    if-gt v7, v2, :cond_d

    .line 256
    if-eqz p0, :cond_b

    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    const/16 v8, 0x96

    if-ge v2, v8, :cond_d

    .line 257
    :cond_b
    const/16 v3, 0x8

    .line 258
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 253
    :cond_c
    :goto_2
    const/16 v3, 0x10

    .line 254
    add-int/lit8 v6, v6, 0x2

    .line 264
    :cond_d
    :goto_3
    invoke-static {v1, v6, v3}, Lorg/mozilla/javascript/ScriptRuntime;->stringPrefixToNumber(Ljava/lang/String;II)D

    move-result-wide v8

    .line 265
    .local v8, "d":D
    if-eqz v5, :cond_e

    neg-double v10, v8

    goto :goto_4

    :cond_e
    move-wide v10, v8

    :goto_4
    invoke-static {v10, v11}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    return-object v2

    .line 242
    .end local v8    # "d":D
    :cond_f
    :goto_5
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    return-object v2
.end method

.method private static js_unescape([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14
    .param p0, "args"    # [Ljava/lang/Object;

    .line 451
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    .line 452
    .local v1, "s":Ljava/lang/String;
    const/16 v2, 0x25

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 453
    .local v3, "firstEscapePos":I
    if-ltz v3, :cond_4

    .line 454
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    .line 455
    .local v4, "L":I
    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v5

    .line 456
    .local v5, "buf":[C
    move v6, v3

    .line 457
    .local v6, "destination":I
    move v7, v3

    .local v7, "k":I
    :goto_0
    if-eq v7, v4, :cond_3

    .line 458
    aget-char v8, v5, v7

    .line 459
    .local v8, "c":C
    add-int/lit8 v7, v7, 0x1

    .line 460
    if-ne v8, v2, :cond_2

    if-eq v7, v4, :cond_2

    .line 462
    aget-char v9, v5, v7

    const/16 v10, 0x75

    if-ne v9, v10, :cond_0

    .line 463
    add-int/lit8 v9, v7, 0x1

    .line 464
    .local v9, "start":I
    add-int/lit8 v10, v7, 0x5

    .local v10, "end":I
    goto :goto_1

    .line 466
    .end local v9    # "start":I
    .end local v10    # "end":I
    :cond_0
    move v9, v7

    .line 467
    .restart local v9    # "start":I
    add-int/lit8 v10, v7, 0x2

    .line 469
    .restart local v10    # "end":I
    :goto_1
    if-gt v10, v4, :cond_2

    .line 470
    const/4 v11, 0x0

    .line 471
    .local v11, "x":I
    move v12, v9

    .local v12, "i":I
    :goto_2
    if-eq v12, v10, :cond_1

    .line 472
    aget-char v13, v5, v12

    invoke-static {v13, v11}, Lorg/mozilla/javascript/Kit;->xDigitToInt(II)I

    move-result v11

    .line 471
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 474
    .end local v12    # "i":I
    :cond_1
    if-ltz v11, :cond_2

    .line 475
    int-to-char v8, v11

    .line 476
    move v7, v10

    .line 480
    .end local v9    # "start":I
    .end local v10    # "end":I
    .end local v11    # "x":I
    :cond_2
    aput-char v8, v5, v6

    .line 481
    nop

    .end local v8    # "c":C
    add-int/lit8 v6, v6, 0x1

    .line 482
    goto :goto_0

    .line 483
    .end local v7    # "k":I
    :cond_3
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v5, v0, v6}, Ljava/lang/String;-><init>([CII)V

    move-object v1, v2

    .line 485
    .end local v4    # "L":I
    .end local v5    # "buf":[C
    .end local v6    # "destination":I
    :cond_4
    return-object v1
.end method

.method private static oneUcs4ToUtf8Char([BI)I
    .locals 6
    .param p0, "utf8Buffer"    # [B
    .param p1, "ucs4Char"    # I

    .line 735
    const/4 v0, 0x1

    .line 738
    .local v0, "utf8Length":I
    and-int/lit8 v1, p1, -0x80

    const/4 v2, 0x0

    if-nez v1, :cond_0

    int-to-byte v1, p1

    aput-byte v1, p0, v2

    goto :goto_2

    .line 741
    :cond_0
    ushr-int/lit8 v1, p1, 0xb

    .line 742
    .local v1, "a":I
    const/4 v0, 0x2

    .line 743
    :goto_0
    if-eqz v1, :cond_1

    .line 744
    ushr-int/lit8 v1, v1, 0x5

    .line 745
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 747
    :cond_1
    move v3, v0

    .line 748
    .local v3, "i":I
    :goto_1
    add-int/lit8 v3, v3, -0x1

    if-lez v3, :cond_2

    .line 749
    and-int/lit8 v4, p1, 0x3f

    or-int/lit16 v4, v4, 0x80

    int-to-byte v4, v4

    aput-byte v4, p0, v3

    .line 750
    ushr-int/lit8 p1, p1, 0x6

    goto :goto_1

    .line 752
    :cond_2
    rsub-int/lit8 v4, v0, 0x8

    const/4 v5, 0x1

    shl-int v4, v5, v4

    rsub-int v4, v4, 0x100

    add-int/2addr v4, p1

    int-to-byte v4, v4

    aput-byte v4, p0, v2

    .line 754
    .end local v1    # "a":I
    .end local v3    # "i":I
    :goto_2
    return v0
.end method

.method private static toHexChar(I)C
    .locals 1
    .param p0, "i"    # I

    .line 590
    shr-int/lit8 v0, p0, 0x4

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 591
    :cond_0
    const/16 v0, 0xa

    if-ge p0, v0, :cond_1

    add-int/lit8 v0, p0, 0x30

    goto :goto_0

    :cond_1
    add-int/lit8 v0, p0, -0xa

    add-int/lit8 v0, v0, 0x41

    :goto_0
    int-to-char v0, v0

    return v0
.end method

.method private static unHex(C)I
    .locals 1
    .param p0, "c"    # C

    .line 595
    const/16 v0, 0x41

    if-gt v0, p0, :cond_0

    const/16 v0, 0x46

    if-gt p0, v0, :cond_0

    .line 596
    add-int/lit8 v0, p0, -0x41

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 597
    :cond_0
    const/16 v0, 0x61

    if-gt v0, p0, :cond_1

    const/16 v0, 0x66

    if-gt p0, v0, :cond_1

    .line 598
    add-int/lit8 v0, p0, -0x61

    add-int/lit8 v0, v0, 0xa

    return v0

    .line 599
    :cond_1
    const/16 v0, 0x30

    if-gt v0, p0, :cond_2

    const/16 v0, 0x39

    if-gt p0, v0, :cond_2

    .line 600
    add-int/lit8 v0, p0, -0x30

    return v0

    .line 602
    :cond_2
    const/4 v0, -0x1

    return v0
.end method

.method private static unHex(CC)I
    .locals 3
    .param p0, "c1"    # C
    .param p1, "c2"    # C

    .line 607
    invoke-static {p0}, Lorg/mozilla/javascript/NativeGlobal;->unHex(C)I

    move-result v0

    .line 608
    .local v0, "i1":I
    invoke-static {p1}, Lorg/mozilla/javascript/NativeGlobal;->unHex(C)I

    move-result v1

    .line 609
    .local v1, "i2":I
    if-ltz v0, :cond_0

    if-ltz v1, :cond_0

    .line 610
    shl-int/lit8 v2, v0, 0x4

    or-int/2addr v2, v1

    return v2

    .line 612
    :cond_0
    const/4 v2, -0x1

    return v2
.end method

.method private static uriError()Lorg/mozilla/javascript/EcmaError;
    .locals 2

    .line 724
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    .line 725
    const-string v1, "msg.bad.uri"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 724
    const-string v1, "URIError"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 141
    sget-object v0, Lorg/mozilla/javascript/NativeGlobal;->FTAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 142
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 143
    .local v0, "methodId":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_5

    .line 213
    :pswitch_0
    invoke-static {p2, p3, p1, p5}, Lorg/mozilla/javascript/NativeError;->makeAggregate(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;)Lorg/mozilla/javascript/NativeError;

    move-result-object v1

    return-object v1

    .line 210
    :pswitch_1
    invoke-static {p2, p3, p1, p5}, Lorg/mozilla/javascript/NativeError;->make(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;)Lorg/mozilla/javascript/NativeError;

    move-result-object v1

    return-object v1

    .line 203
    :pswitch_2
    array-length v1, p5

    if-eqz v1, :cond_0

    aget-object v1, p5, v2

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 204
    .local v1, "value":Ljava/lang/Object;
    :goto_0
    invoke-static {p2, p3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->uneval(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 199
    .end local v1    # "value":Ljava/lang/Object;
    :pswitch_3
    invoke-static {p5}, Lorg/mozilla/javascript/NativeGlobal;->js_unescape([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 196
    :pswitch_4
    invoke-static {p2, p5}, Lorg/mozilla/javascript/NativeGlobal;->js_parseInt(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 193
    :pswitch_5
    invoke-static {p5}, Lorg/mozilla/javascript/NativeGlobal;->js_parseFloat([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 187
    :pswitch_6
    array-length v1, p5

    if-nez v1, :cond_1

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1

    :cond_1
    aget-object v1, p5, v2

    .line 188
    .local v1, "name":Ljava/lang/Object;
    :goto_1
    invoke-static {p3}, Lorg/mozilla/javascript/xml/XMLLib;->extractFromScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/xml/XMLLib;

    move-result-object v2

    .line 189
    .local v2, "xmlLib":Lorg/mozilla/javascript/xml/XMLLib;
    invoke-virtual {v2, p2, v1}, Lorg/mozilla/javascript/xml/XMLLib;->isXMLName(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    return-object v3

    .line 176
    .end local v1    # "name":Ljava/lang/Object;
    .end local v2    # "xmlLib":Lorg/mozilla/javascript/xml/XMLLib;
    :pswitch_7
    array-length v3, p5

    if-ge v3, v1, :cond_2

    .line 177
    const/4 v1, 0x1

    .local v1, "result":Z
    goto :goto_2

    .line 179
    .end local v1    # "result":Z
    :cond_2
    aget-object v1, p5, v2

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v1

    .line 180
    .local v1, "d":D
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    move v1, v3

    .line 182
    .local v1, "result":Z
    :goto_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    return-object v2

    .line 166
    .end local v1    # "result":Z
    :pswitch_8
    array-length v3, p5

    if-ge v3, v1, :cond_3

    .line 167
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    .line 169
    :cond_3
    aget-object v1, p5, v2

    invoke-static {v1}, Lorg/mozilla/javascript/NativeNumber;->isFinite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 162
    :pswitch_9
    invoke-static {p2, p3, p5}, Lorg/mozilla/javascript/NativeGlobal;->js_eval(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 159
    :pswitch_a
    invoke-static {p5}, Lorg/mozilla/javascript/NativeGlobal;->js_escape([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 154
    :pswitch_b
    invoke-static {p5, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v3

    .line 155
    .local v3, "str":Ljava/lang/String;
    const/4 v4, 0x3

    if-ne v0, v4, :cond_4

    goto :goto_3

    :cond_4
    move v1, v2

    :goto_3
    invoke-static {v3, v1}, Lorg/mozilla/javascript/NativeGlobal;->encode(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 147
    .end local v3    # "str":Ljava/lang/String;
    :pswitch_c
    invoke-static {p5, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v3

    .line 148
    .restart local v3    # "str":Ljava/lang/String;
    if-ne v0, v1, :cond_5

    goto :goto_4

    :cond_5
    move v1, v2

    :goto_4
    invoke-static {v3, v1}, Lorg/mozilla/javascript/NativeGlobal;->decode(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 216
    .end local v0    # "methodId":I
    .end local v3    # "str":Ljava/lang/String;
    :cond_6
    :goto_5
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->unknown()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_c
        :pswitch_b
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
        :pswitch_0
    .end packed-switch
.end method
