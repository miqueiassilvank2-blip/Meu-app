.class public Lorg/mozilla/javascript/regexp/RegExpImpl;
.super Ljava/lang/Object;
.source "RegExpImpl.java"

# interfaces
.implements Lorg/mozilla/javascript/RegExpProxy;


# instance fields
.field protected input:Ljava/lang/String;

.field protected lastMatch:Lorg/mozilla/javascript/regexp/SubString;

.field protected lastParen:Lorg/mozilla/javascript/regexp/SubString;

.field protected leftContext:Lorg/mozilla/javascript/regexp/SubString;

.field protected multiline:Z

.field protected parens:[Lorg/mozilla/javascript/regexp/SubString;

.field protected rightContext:Lorg/mozilla/javascript/regexp/SubString;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;IZ)Lorg/mozilla/javascript/regexp/NativeRegExp;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "optarg"    # I
    .param p4, "forceFlat"    # Z

    .line 180
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 181
    .local v0, "topScope":Lorg/mozilla/javascript/Scriptable;
    array-length v1, p2

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    aget-object v1, p2, v2

    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v1, v3, :cond_0

    goto :goto_1

    .line 186
    :cond_0
    aget-object v1, p2, v2

    instance-of v1, v1, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v1, :cond_1

    .line 187
    aget-object v1, p2, v2

    check-cast v1, Lorg/mozilla/javascript/regexp/NativeRegExp;

    .local v1, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    goto :goto_2

    .line 189
    .end local v1    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    :cond_1
    aget-object v1, p2, v2

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 191
    .local v1, "src":Ljava/lang/String;
    array-length v3, p2

    if-ge p3, v3, :cond_2

    .line 192
    aput-object v1, p2, v2

    .line 193
    aget-object v2, p2, p3

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .local v2, "opt":Ljava/lang/String;
    goto :goto_0

    .line 195
    .end local v2    # "opt":Ljava/lang/String;
    :cond_2
    const/4 v2, 0x0

    .line 197
    .restart local v2    # "opt":Ljava/lang/String;
    :goto_0
    invoke-static {p0, v1, v2, p4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v3

    .line 198
    .local v3, "compiled":Lorg/mozilla/javascript/regexp/RECompiled;
    nop

    .line 200
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v4

    .line 199
    invoke-static {v4, v0, v3}, Lorg/mozilla/javascript/regexp/NativeRegExpInstantiator;->withLanguageVersionScopeCompiled(ILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RECompiled;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v4

    move-object v1, v4

    .local v4, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    goto :goto_2

    .line 182
    .end local v1    # "src":Ljava/lang/String;
    .end local v2    # "opt":Ljava/lang/String;
    .end local v3    # "compiled":Lorg/mozilla/javascript/regexp/RECompiled;
    .end local v4    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    :cond_3
    :goto_1
    const-string v1, ""

    invoke-static {p0, v1, v1, v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v1

    .line 183
    .local v1, "compiled":Lorg/mozilla/javascript/regexp/RECompiled;
    nop

    .line 185
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    .line 184
    invoke-static {v2, v0, v1}, Lorg/mozilla/javascript/regexp/NativeRegExpInstantiator;->withLanguageVersionScopeCompiled(ILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RECompiled;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v1

    .line 186
    .local v1, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    nop

    .line 202
    :goto_2
    return-object v1
.end method

.method private static do_replace(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;)V
    .locals 10
    .param p0, "rdata"    # Lorg/mozilla/javascript/regexp/GlobData;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "regExpImpl"    # Lorg/mozilla/javascript/regexp/RegExpImpl;

    .line 518
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    .line 519
    .local v0, "charBuf":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 520
    .local v1, "cp":I
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    .line 521
    .local v2, "da":Ljava/lang/String;
    iget v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->dollar:I

    .line 522
    .local v3, "dp":I
    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    .line 523
    const/4 v4, 0x1

    new-array v4, v4, [I

    .line 525
    .local v4, "skip":[I
    :cond_0
    sub-int v5, v3, v1

    .line 526
    .local v5, "len":I
    invoke-virtual {v0, v2, v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 527
    move v1, v3

    .line 528
    invoke-static {p1, p2, v2, v3, v4}, Lorg/mozilla/javascript/regexp/RegExpImpl;->interpretDollar(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;I[I)Lorg/mozilla/javascript/regexp/SubString;

    move-result-object v6

    .line 529
    .local v6, "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-eqz v6, :cond_2

    .line 530
    iget v5, v6, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 531
    if-lez v5, :cond_1

    .line 532
    iget-object v7, v6, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    iget v8, v6, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iget v9, v6, Lorg/mozilla/javascript/regexp/SubString;->index:I

    add-int/2addr v9, v5

    invoke-virtual {v0, v7, v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 534
    :cond_1
    const/4 v7, 0x0

    aget v8, v4, v7

    add-int/2addr v1, v8

    .line 535
    aget v7, v4, v7

    add-int/2addr v3, v7

    goto :goto_0

    .line 537
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 539
    :goto_0
    const/16 v7, 0x24

    invoke-virtual {v2, v7, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 540
    .end local v5    # "len":I
    .end local v6    # "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-gez v3, :cond_0

    .line 542
    .end local v4    # "skip":[I
    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    .line 543
    .local v4, "daL":I
    if-le v4, v1, :cond_4

    .line 544
    invoke-virtual {v0, v2, v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 546
    :cond_4
    return-void
.end method

.method private static find_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/javascript/RegExpProxy;Lorg/mozilla/javascript/Scriptable;[I[I[Z[[Ljava/lang/String;)I
    .locals 14
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "target"    # Ljava/lang/String;
    .param p3, "separator"    # Ljava/lang/String;
    .param p4, "version"    # I
    .param p5, "reProxy"    # Lorg/mozilla/javascript/RegExpProxy;
    .param p6, "re"    # Lorg/mozilla/javascript/Scriptable;
    .param p7, "ip"    # [I
    .param p8, "matchlen"    # [I
    .param p9, "matched"    # [Z
    .param p10, "parensp"    # [[Ljava/lang/String;

    .line 667
    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v10, p4

    const/4 v0, 0x0

    aget v11, p7, v0

    .line 668
    .local v11, "i":I
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v12

    .line 675
    .local v12, "length":I
    const/4 v1, -0x1

    const/4 v2, 0x1

    const/16 v5, 0x78

    if-ne v10, v5, :cond_5

    if-nez p6, :cond_5

    .line 677
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v2, :cond_5

    .line 678
    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    if-ne v6, v7, :cond_5

    .line 680
    if-nez v11, :cond_1

    .line 681
    :goto_0
    if-ge v11, v12, :cond_0

    invoke-virtual {v3, v11}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 682
    :cond_0
    aput v11, p7, v0

    .line 686
    :cond_1
    if-ne v11, v12, :cond_2

    return v1

    .line 689
    :cond_2
    :goto_1
    if-ge v11, v12, :cond_3

    invoke-virtual {v3, v11}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    if-nez v1, :cond_3

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 692
    :cond_3
    move v1, v11

    .line 693
    .local v1, "j":I
    :goto_2
    if-ge v1, v12, :cond_4

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_4

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 696
    :cond_4
    sub-int v2, v1, v11

    aput v2, p8, v0

    .line 697
    return v11

    .line 710
    .end local v1    # "j":I
    :cond_5
    if-le v11, v12, :cond_6

    return v1

    .line 717
    :cond_6
    if-eqz p6, :cond_7

    .line 718
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v0, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    invoke-interface/range {v0 .. v9}, Lorg/mozilla/javascript/RegExpProxy;->find_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;[I[I[Z[[Ljava/lang/String;)I

    move-result v13

    return v13

    .line 727
    :cond_7
    if-eqz v10, :cond_8

    const/16 v6, 0x82

    if-ge v10, v6, :cond_8

    if-nez v12, :cond_8

    .line 728
    return v1

    .line 740
    :cond_8
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_c

    .line 741
    if-ne v10, v5, :cond_a

    .line 742
    if-ne v11, v12, :cond_9

    .line 743
    aput v2, p8, v0

    .line 744
    return v11

    .line 746
    :cond_9
    add-int/lit8 v0, v11, 0x1

    return v0

    .line 748
    :cond_a
    if-ne v11, v12, :cond_b

    goto :goto_3

    :cond_b
    add-int/lit8 v1, v11, 0x1

    :goto_3
    return v1

    .line 754
    :cond_c
    aget v2, p7, v0

    if-lt v2, v12, :cond_d

    return v12

    .line 756
    :cond_d
    aget v0, p7, v0

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 758
    .end local v11    # "i":I
    .local v0, "i":I
    if-eq v0, v1, :cond_e

    move v1, v0

    goto :goto_4

    :cond_e
    move v1, v12

    :goto_4
    return v1
.end method

.method private static interpretDollar(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;I[I)Lorg/mozilla/javascript/regexp/SubString;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "res"    # Lorg/mozilla/javascript/regexp/RegExpImpl;
    .param p2, "da"    # Ljava/lang/String;
    .param p3, "dp"    # I
    .param p4, "skip"    # [I

    .line 442
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x24

    if-eq v0, v1, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 445
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    .line 446
    .local v0, "version":I
    const/16 v1, 0x8c

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-gt v0, v1, :cond_1

    .line 447
    if-lez p3, :cond_1

    add-int/lit8 v3, p3, -0x1

    invoke-virtual {p2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_1

    return-object v2

    .line 449
    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    .line 450
    .local v3, "daL":I
    add-int/lit8 v4, p3, 0x1

    if-lt v4, v3, :cond_2

    return-object v2

    .line 452
    :cond_2
    add-int/lit8 v4, p3, 0x1

    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 453
    .local v4, "dc":C
    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_b

    .line 455
    if-eqz v0, :cond_5

    if-gt v0, v1, :cond_5

    .line 456
    const/16 v1, 0x30

    if-ne v4, v1, :cond_3

    return-object v2

    .line 458
    :cond_3
    const/4 v1, 0x0

    .line 459
    .local v1, "num":I
    move v2, p3

    .line 460
    .local v2, "cp":I
    :goto_0
    add-int/lit8 v2, v2, 0x1

    if-ge v2, v3, :cond_a

    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    move v4, v5

    invoke-static {v5}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 461
    mul-int/lit8 v5, v1, 0xa

    add-int/lit8 v7, v4, -0x30

    add-int/2addr v5, v7

    .line 462
    .local v5, "tmp":I
    if-ge v5, v1, :cond_4

    goto :goto_2

    .line 463
    :cond_4
    move v1, v5

    goto :goto_0

    .line 467
    .end local v1    # "num":I
    .end local v2    # "cp":I
    .end local v5    # "tmp":I
    :cond_5
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    if-nez v1, :cond_6

    move v1, v6

    goto :goto_1

    :cond_6
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    array-length v1, v1

    .line 468
    .local v1, "parenCount":I
    :goto_1
    add-int/lit8 v5, v4, -0x30

    .line 469
    .local v5, "num":I
    if-le v5, v1, :cond_7

    return-object v2

    .line 470
    :cond_7
    add-int/lit8 v7, p3, 0x2

    .line 471
    .local v7, "cp":I
    add-int/lit8 v8, p3, 0x2

    if-ge v8, v3, :cond_8

    .line 472
    add-int/lit8 v8, p3, 0x2

    invoke-virtual {p2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 473
    invoke-static {v4}, Lorg/mozilla/javascript/regexp/NativeRegExp;->isDigit(C)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 474
    mul-int/lit8 v8, v5, 0xa

    add-int/lit8 v9, v4, -0x30

    add-int/2addr v8, v9

    .line 475
    .local v8, "tmp":I
    if-gt v8, v1, :cond_8

    .line 476
    add-int/lit8 v7, v7, 0x1

    .line 477
    move v5, v8

    .line 481
    .end local v8    # "tmp":I
    :cond_8
    if-nez v5, :cond_9

    return-object v2

    :cond_9
    move v1, v5

    move v2, v7

    .line 484
    .end local v5    # "num":I
    .end local v7    # "cp":I
    .local v1, "num":I
    .restart local v2    # "cp":I
    :cond_a
    :goto_2
    add-int/lit8 v1, v1, -0x1

    .line 485
    sub-int v5, v2, p3

    aput v5, p4, v6

    .line 486
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/regexp/RegExpImpl;->getParenSubString(I)Lorg/mozilla/javascript/regexp/SubString;

    move-result-object v5

    return-object v5

    .line 489
    .end local v1    # "num":I
    .end local v2    # "cp":I
    :cond_b
    const/4 v1, 0x2

    aput v1, p4, v6

    .line 490
    sparse-switch v4, :sswitch_data_0

    .line 513
    return-object v2

    .line 498
    :sswitch_0
    const/16 v1, 0x78

    if-ne v0, v1, :cond_c

    .line 506
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iput v6, v1, Lorg/mozilla/javascript/regexp/SubString;->index:I

    .line 507
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget-object v2, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iget v2, v2, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iput v2, v1, Lorg/mozilla/javascript/regexp/SubString;->length:I

    .line 509
    :cond_c
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    return-object v1

    .line 496
    :sswitch_1
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastParen:Lorg/mozilla/javascript/regexp/SubString;

    return-object v1

    .line 511
    :sswitch_2
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    return-object v1

    .line 494
    :sswitch_3
    iget-object v1, p1, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    return-object v1

    .line 492
    :sswitch_4
    new-instance v1, Lorg/mozilla/javascript/regexp/SubString;

    const-string v2, "$"

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;)V

    return-object v1

    :sswitch_data_0
    .sparse-switch
        0x24 -> :sswitch_4
        0x26 -> :sswitch_3
        0x27 -> :sswitch_2
        0x2b -> :sswitch_1
        0x60 -> :sswitch_0
    .end sparse-switch
.end method

.method private static matchOrReplace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/regexp/RegExpImpl;Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/regexp/NativeRegExp;)Ljava/lang/Object;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "reImpl"    # Lorg/mozilla/javascript/regexp/RegExpImpl;
    .param p5, "data"    # Lorg/mozilla/javascript/regexp/GlobData;
    .param p6, "re"    # Lorg/mozilla/javascript/regexp/NativeRegExp;

    .line 214
    move-object/from16 v7, p5

    iget-object v4, v7, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    .line 215
    .local v4, "str":Ljava/lang/String;
    invoke-virtual/range {p6 .. p6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getFlags()I

    move-result v0

    const/4 v8, 0x1

    and-int/2addr v0, v8

    const/4 v9, 0x0

    if-eqz v0, :cond_0

    move v0, v8

    goto :goto_0

    :cond_0
    move v0, v9

    :goto_0
    iput-boolean v0, v7, Lorg/mozilla/javascript/regexp/GlobData;->global:Z

    .line 216
    filled-new-array {v9}, [I

    move-result-object v5

    .line 217
    .local v5, "indexp":[I
    const/4 v10, 0x0

    .line 218
    .local v10, "result":Ljava/lang/Object;
    iget v0, v7, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    .line 219
    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    move-object/from16 v0, p6

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v6

    .line 220
    .end local v10    # "result":Ljava/lang/Object;
    .local v6, "result":Ljava/lang/Object;
    if-eqz v6, :cond_1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 221
    iget-object v0, v3, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v0, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .end local v6    # "result":Ljava/lang/Object;
    .local v0, "result":Ljava/lang/Object;
    goto/16 :goto_5

    .line 222
    .end local v0    # "result":Ljava/lang/Object;
    .restart local v6    # "result":Ljava/lang/Object;
    :cond_1
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .end local v6    # "result":Ljava/lang/Object;
    .restart local v0    # "result":Ljava/lang/Object;
    goto/16 :goto_5

    .line 223
    .end local v0    # "result":Ljava/lang/Object;
    .restart local v10    # "result":Ljava/lang/Object;
    :cond_2
    move-object/from16 v3, p4

    iget-boolean v0, v7, Lorg/mozilla/javascript/regexp/GlobData;->global:Z

    const/4 v11, 0x2

    if-eqz v0, :cond_a

    .line 224
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Integer;

    move-object/from16 v1, p6

    iput-object v0, v1, Lorg/mozilla/javascript/regexp/NativeRegExp;->lastIndex:Ljava/lang/Object;

    .line 225
    const/4 v0, 0x0

    move-object v12, v10

    move v10, v0

    .local v10, "count":I
    .local v12, "result":Ljava/lang/Object;
    :goto_1
    aget v0, v5, v9

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_9

    .line 226
    const/4 v6, 0x0

    move-object/from16 v2, p1

    move-object v0, v1

    move-object/from16 v1, p0

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v12

    .line 227
    move-object v6, v4

    move-object v13, v5

    .end local v4    # "str":Ljava/lang/String;
    .end local v5    # "indexp":[I
    .local v6, "str":Ljava/lang/String;
    .local v13, "indexp":[I
    if-eqz v12, :cond_8

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v12, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_3

    .line 228
    :cond_3
    iget v0, v7, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    if-ne v0, v8, :cond_4

    .line 229
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static {v7, v1, v2, v10, v3}, Lorg/mozilla/javascript/regexp/RegExpImpl;->match_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/regexp/RegExpImpl;)V

    goto :goto_2

    .line 231
    :cond_4
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget v0, v7, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    if-eq v0, v11, :cond_5

    iget v0, v7, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    const/4 v4, 0x3

    if-eq v0, v4, :cond_5

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 232
    :cond_5
    iget-object v14, v3, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 233
    .local v14, "lastMatch":Lorg/mozilla/javascript/regexp/SubString;
    iget v4, v7, Lorg/mozilla/javascript/regexp/GlobData;->leftIndex:I

    .line 234
    .local v4, "leftIndex":I
    iget v0, v14, Lorg/mozilla/javascript/regexp/SubString;->index:I

    sub-int v5, v0, v4

    .line 235
    .local v5, "leftlen":I
    iget v0, v14, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iget v15, v14, Lorg/mozilla/javascript/regexp/SubString;->length:I

    add-int/2addr v0, v15

    iput v0, v7, Lorg/mozilla/javascript/regexp/GlobData;->leftIndex:I

    .line 236
    move-object v0, v7

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/RegExpImpl;->replace_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;II)V

    .line 238
    .end local v4    # "leftIndex":I
    .end local v5    # "leftlen":I
    .end local v14    # "lastMatch":Lorg/mozilla/javascript/regexp/SubString;
    :goto_2
    iget-object v0, v3, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    iget v0, v0, Lorg/mozilla/javascript/regexp/SubString;->length:I

    if-nez v0, :cond_7

    .line 239
    aget v0, v13, v9

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_6

    goto :goto_3

    .line 240
    :cond_6
    aget v0, v13, v9

    add-int/2addr v0, v8

    aput v0, v13, v9

    .line 225
    :cond_7
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, p6

    move-object v4, v6

    move-object v5, v13

    goto :goto_1

    .end local v10    # "count":I
    :cond_8
    :goto_3
    move-object v0, v12

    goto :goto_4

    .end local v6    # "str":Ljava/lang/String;
    .end local v13    # "indexp":[I
    .local v4, "str":Ljava/lang/String;
    .local v5, "indexp":[I
    .restart local v10    # "count":I
    :cond_9
    move-object v6, v4

    move-object v13, v5

    .end local v4    # "str":Ljava/lang/String;
    .end local v5    # "indexp":[I
    .restart local v6    # "str":Ljava/lang/String;
    .restart local v13    # "indexp":[I
    move-object v0, v12

    .end local v10    # "count":I
    .end local v12    # "result":Ljava/lang/Object;
    .restart local v0    # "result":Ljava/lang/Object;
    :goto_4
    move-object v4, v6

    move-object v5, v13

    goto :goto_5

    .line 244
    .end local v0    # "result":Ljava/lang/Object;
    .end local v6    # "str":Ljava/lang/String;
    .end local v13    # "indexp":[I
    .restart local v4    # "str":Ljava/lang/String;
    .restart local v5    # "indexp":[I
    .local v10, "result":Ljava/lang/Object;
    :cond_a
    move-object v6, v4

    move-object v13, v5

    .line 251
    .end local v4    # "str":Ljava/lang/String;
    .end local v5    # "indexp":[I
    .restart local v6    # "str":Ljava/lang/String;
    .restart local v13    # "indexp":[I
    iget v0, v7, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    if-ne v0, v11, :cond_b

    move v8, v9

    .line 245
    :cond_b
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p6

    move-object v4, v6

    move v6, v8

    move-object v5, v13

    .end local v6    # "str":Ljava/lang/String;
    .end local v13    # "indexp":[I
    .restart local v4    # "str":Ljava/lang/String;
    .restart local v5    # "indexp":[I
    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v6

    move-object v0, v6

    .line 254
    .end local v10    # "result":Ljava/lang/Object;
    .restart local v0    # "result":Ljava/lang/Object;
    :goto_5
    return-object v0
.end method

.method private static match_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/regexp/RegExpImpl;)V
    .locals 4
    .param p0, "mdata"    # Lorg/mozilla/javascript/regexp/GlobData;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "count"    # I
    .param p4, "reImpl"    # Lorg/mozilla/javascript/regexp/RegExpImpl;

    .line 347
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    if-nez v0, :cond_0

    .line 348
    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    .line 350
    :cond_0
    iget-object v0, p4, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 351
    .local v0, "matchsub":Lorg/mozilla/javascript/regexp/SubString;
    invoke-virtual {v0}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v1

    .line 352
    .local v1, "matchstr":Ljava/lang/String;
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    iget-object v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v2, p3, v3, v1}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 353
    return-void
.end method

.method private static replace_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;II)V
    .locals 8
    .param p0, "rdata"    # Lorg/mozilla/javascript/regexp/GlobData;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "reImpl"    # Lorg/mozilla/javascript/regexp/RegExpImpl;
    .param p4, "leftIndex"    # I
    .param p5, "leftlen"    # I

    .line 367
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->lambda:Lorg/mozilla/javascript/Function;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 370
    iget-object v0, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    .line 371
    .local v0, "parens":[Lorg/mozilla/javascript/regexp/SubString;
    if-nez v0, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    array-length v2, v0

    .line 372
    .local v2, "parenCount":I
    :goto_0
    add-int/lit8 v3, v2, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    .line 373
    .local v3, "args":[Ljava/lang/Object;
    iget-object v4, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    invoke-virtual {v4}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    .line 374
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-ge v1, v2, :cond_2

    .line 375
    aget-object v4, v0, v1

    .line 376
    .local v4, "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-eqz v4, :cond_1

    .line 377
    add-int/lit8 v5, v1, 0x1

    invoke-virtual {v4}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    goto :goto_2

    .line 379
    :cond_1
    add-int/lit8 v5, v1, 0x1

    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    aput-object v6, v3, v5

    .line 374
    .end local v4    # "sub":Lorg/mozilla/javascript/regexp/SubString;
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 382
    .end local v1    # "i":I
    :cond_2
    add-int/lit8 v1, v2, 0x1

    iget-object v4, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v4, v4, Lorg/mozilla/javascript/regexp/SubString;->length:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    .line 383
    add-int/lit8 v1, v2, 0x2

    iget-object v4, p0, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    aput-object v4, v3, v1

    .line 388
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->getRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v1

    if-eq p3, v1, :cond_3

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 389
    :cond_3
    new-instance v1, Lorg/mozilla/javascript/regexp/RegExpImpl;

    invoke-direct {v1}, Lorg/mozilla/javascript/regexp/RegExpImpl;-><init>()V

    .line 390
    .local v1, "re2":Lorg/mozilla/javascript/regexp/RegExpImpl;
    iget-boolean v4, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->multiline:Z

    iput-boolean v4, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->multiline:Z

    .line 391
    iget-object v4, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->input:Ljava/lang/String;

    iput-object v4, v1, Lorg/mozilla/javascript/regexp/RegExpImpl;->input:Ljava/lang/String;

    .line 392
    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setRegExpProxy(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/RegExpProxy;)V

    .line 394
    :try_start_0
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 395
    .local v4, "parent":Lorg/mozilla/javascript/Scriptable;
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/GlobData;->lambda:Lorg/mozilla/javascript/Function;

    invoke-interface {v5, p1, v4, v4, v3}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 396
    .local v5, "result":Ljava/lang/Object;
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 398
    .end local v4    # "parent":Lorg/mozilla/javascript/Scriptable;
    .end local v5    # "result":Ljava/lang/Object;
    .local v6, "lambdaStr":Ljava/lang/String;
    invoke-static {p1, p3}, Lorg/mozilla/javascript/ScriptRuntime;->setRegExpProxy(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/RegExpProxy;)V

    .line 399
    nop

    .line 400
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    .line 401
    .end local v1    # "re2":Lorg/mozilla/javascript/regexp/RegExpImpl;
    .end local v2    # "parenCount":I
    .end local v3    # "args":[Ljava/lang/Object;
    .local v0, "replen":I
    goto :goto_4

    .line 398
    .end local v6    # "lambdaStr":Ljava/lang/String;
    .local v0, "parens":[Lorg/mozilla/javascript/regexp/SubString;
    .restart local v1    # "re2":Lorg/mozilla/javascript/regexp/RegExpImpl;
    .restart local v2    # "parenCount":I
    .restart local v3    # "args":[Ljava/lang/Object;
    :catchall_0
    move-exception v4

    invoke-static {p1, p3}, Lorg/mozilla/javascript/ScriptRuntime;->setRegExpProxy(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/RegExpProxy;)V

    .line 399
    throw v4

    .line 402
    .end local v0    # "parens":[Lorg/mozilla/javascript/regexp/SubString;
    .end local v1    # "re2":Lorg/mozilla/javascript/regexp/RegExpImpl;
    .end local v2    # "parenCount":I
    .end local v3    # "args":[Ljava/lang/Object;
    :cond_4
    const/4 v6, 0x0

    .line 403
    .restart local v6    # "lambdaStr":Ljava/lang/String;
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 404
    .local v0, "replen":I
    iget v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->dollar:I

    if-ltz v2, :cond_7

    .line 405
    const/4 v2, 0x1

    new-array v2, v2, [I

    .line 406
    .local v2, "skip":[I
    iget v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->dollar:I

    .line 408
    .local v3, "dp":I
    :cond_5
    iget-object v4, p0, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    invoke-static {p1, p3, v4, v3, v2}, Lorg/mozilla/javascript/regexp/RegExpImpl;->interpretDollar(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;I[I)Lorg/mozilla/javascript/regexp/SubString;

    move-result-object v4

    .line 409
    .local v4, "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-eqz v4, :cond_6

    .line 410
    iget v5, v4, Lorg/mozilla/javascript/regexp/SubString;->length:I

    aget v7, v2, v1

    sub-int/2addr v5, v7

    add-int/2addr v0, v5

    .line 411
    aget v5, v2, v1

    add-int/2addr v3, v5

    goto :goto_3

    .line 413
    :cond_6
    add-int/lit8 v3, v3, 0x1

    .line 415
    :goto_3
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    const/16 v7, 0x24

    invoke-virtual {v5, v7, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 416
    .end local v4    # "sub":Lorg/mozilla/javascript/regexp/SubString;
    if-gez v3, :cond_5

    .line 420
    .end local v2    # "skip":[I
    .end local v3    # "dp":I
    :cond_7
    :goto_4
    add-int v1, p5, v0

    iget-object v2, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    iget v2, v2, Lorg/mozilla/javascript/regexp/SubString;->length:I

    add-int/2addr v1, v2

    .line 421
    .local v1, "growth":I
    iget-object v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    .line 422
    .local v2, "charBuf":Ljava/lang/StringBuilder;
    if-nez v2, :cond_8

    .line 423
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v2, v3

    .line 424
    iput-object v2, p0, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    goto :goto_5

    .line 426
    :cond_8
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->ensureCapacity(I)V

    .line 429
    :goto_5
    iget-object v3, p3, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    iget-object v3, v3, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    add-int v4, p4, p5

    invoke-virtual {v2, v3, p4, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 430
    iget-object v3, p0, Lorg/mozilla/javascript/regexp/GlobData;->lambda:Lorg/mozilla/javascript/Function;

    if-eqz v3, :cond_9

    .line 431
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 433
    :cond_9
    invoke-static {p0, p1, p3}, Lorg/mozilla/javascript/regexp/RegExpImpl;->do_replace(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/regexp/RegExpImpl;)V

    .line 435
    :goto_6
    return-void
.end method


# virtual methods
.method public action(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 20
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;
    .param p5, "actionType"    # I

    .line 48
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v3, p4

    move/from16 v7, p5

    new-instance v5, Lorg/mozilla/javascript/regexp/GlobData;

    invoke-direct {v5}, Lorg/mozilla/javascript/regexp/GlobData;-><init>()V

    .line 49
    .local v5, "data":Lorg/mozilla/javascript/regexp/GlobData;
    iput v7, v5, Lorg/mozilla/javascript/regexp/GlobData;->mode:I

    .line 50
    invoke-static/range {p3 .. p3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v5, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    .line 52
    const/16 v2, 0xa0

    const/4 v6, 0x0

    packed-switch v7, :pswitch_data_0

    .line 173
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 67
    :pswitch_0
    const v4, 0x7fffffff

    .line 68
    .local v4, "optarg":I
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v8

    if-ge v8, v2, :cond_0

    .line 69
    const/4 v4, 0x1

    move v8, v4

    goto :goto_0

    .line 68
    :cond_0
    move v8, v4

    .line 72
    .end local v4    # "optarg":I
    .local v8, "optarg":I
    :goto_0
    invoke-static {v0, v1, v3, v8, v6}, Lorg/mozilla/javascript/regexp/RegExpImpl;->createRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;IZ)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v6

    .line 73
    .local v6, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    move-object/from16 v4, p0

    move-object/from16 v2, p3

    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/RegExpImpl;->matchOrReplace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/regexp/RegExpImpl;Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/regexp/NativeRegExp;)Ljava/lang/Object;

    move-result-object v9

    return-object v9

    .line 79
    .end local v6    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .end local v8    # "optarg":I
    :pswitch_1
    array-length v4, v3

    const/4 v8, 0x1

    if-lez v4, :cond_1

    aget-object v4, v3, v6

    instance-of v4, v4, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-eqz v4, :cond_1

    move v4, v8

    goto :goto_1

    :cond_1
    move v4, v6

    .line 82
    .local v4, "useRE":Z
    :goto_1
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v9

    const/4 v10, 0x2

    if-ge v9, v2, :cond_3

    .line 83
    array-length v2, v3

    if-le v2, v10, :cond_2

    move v2, v8

    goto :goto_2

    :cond_2
    move v2, v6

    :goto_2
    or-int/2addr v4, v2

    move v9, v4

    goto :goto_3

    .line 82
    :cond_3
    move v9, v4

    .line 86
    .end local v4    # "useRE":Z
    .local v9, "useRE":Z
    :goto_3
    const/4 v2, 0x0

    .line 87
    .local v2, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    const/4 v4, 0x0

    .line 88
    .local v4, "search":Ljava/lang/String;
    const/4 v11, 0x3

    if-eqz v9, :cond_6

    .line 89
    invoke-static {v0, v1, v3, v10, v8}, Lorg/mozilla/javascript/regexp/RegExpImpl;->createRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;IZ)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    .line 90
    if-ne v11, v7, :cond_5

    .line 91
    invoke-virtual {v2}, Lorg/mozilla/javascript/regexp/NativeRegExp;->getFlags()I

    move-result v12

    and-int/2addr v12, v8

    if-eqz v12, :cond_4

    goto :goto_4

    .line 92
    :cond_4
    const-string/jumbo v6, "replaceAll must be called with a global RegExp"

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6

    .line 100
    :cond_5
    :goto_4
    move-object v12, v4

    goto :goto_6

    .line 96
    :cond_6
    array-length v12, v3

    if-ge v12, v8, :cond_7

    sget-object v12, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_5

    :cond_7
    aget-object v12, v3, v6

    .line 97
    .local v12, "arg0":Ljava/lang/Object;
    :goto_5
    invoke-static {v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v12, v4

    .line 100
    .end local v4    # "search":Ljava/lang/String;
    .local v12, "search":Ljava/lang/String;
    :goto_6
    array-length v4, v3

    if-ge v4, v10, :cond_8

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_7

    :cond_8
    aget-object v4, v3, v8

    :goto_7
    move-object v8, v4

    .line 101
    .local v8, "arg1":Ljava/lang/Object;
    const/4 v4, 0x0

    .line 102
    .local v4, "repstr":Ljava/lang/String;
    const/4 v10, 0x0

    .line 103
    .local v10, "lambda":Lorg/mozilla/javascript/Function;
    instance-of v13, v8, Lorg/mozilla/javascript/Function;

    if-eqz v13, :cond_a

    .line 104
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v13

    const/16 v14, 0xc8

    if-lt v13, v14, :cond_9

    instance-of v13, v8, Lorg/mozilla/javascript/regexp/NativeRegExp;

    if-nez v13, :cond_a

    .line 106
    :cond_9
    move-object v10, v8

    check-cast v10, Lorg/mozilla/javascript/Function;

    move-object v13, v10

    move-object v10, v4

    goto :goto_8

    .line 108
    :cond_a
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v13, v10

    move-object v10, v4

    .line 111
    .end local v4    # "repstr":Ljava/lang/String;
    .local v10, "repstr":Ljava/lang/String;
    .local v13, "lambda":Lorg/mozilla/javascript/Function;
    :goto_8
    iput-object v13, v5, Lorg/mozilla/javascript/regexp/GlobData;->lambda:Lorg/mozilla/javascript/Function;

    .line 112
    iput-object v10, v5, Lorg/mozilla/javascript/regexp/GlobData;->repstr:Ljava/lang/String;

    .line 113
    const/4 v14, -0x1

    if-nez v10, :cond_b

    move v4, v14

    goto :goto_9

    :cond_b
    const/16 v4, 0x24

    invoke-virtual {v10, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    :goto_9
    iput v4, v5, Lorg/mozilla/javascript/regexp/GlobData;->dollar:I

    .line 114
    const/4 v15, 0x0

    iput-object v15, v5, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    .line 115
    iput v6, v5, Lorg/mozilla/javascript/regexp/GlobData;->leftIndex:I

    .line 118
    if-eqz v9, :cond_f

    .line 119
    move-object/from16 v4, p0

    move-object v6, v2

    move-object/from16 v2, p3

    .end local v2    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .restart local v6    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/RegExpImpl;->matchOrReplace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/regexp/RegExpImpl;Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/regexp/NativeRegExp;)Ljava/lang/Object;

    move-result-object v11

    .line 120
    move-object/from16 v16, v6

    .end local v6    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .local v11, "result":Ljava/lang/Object;
    .local v16, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    iget-object v0, v5, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    if-nez v0, :cond_e

    .line 121
    iget-boolean v0, v5, Lorg/mozilla/javascript/regexp/GlobData;->global:Z

    if-nez v0, :cond_d

    if-eqz v11, :cond_d

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v11}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_a

    .line 125
    :cond_c
    iget-object v6, v4, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 126
    .local v6, "lc":Lorg/mozilla/javascript/regexp/SubString;
    iget v4, v6, Lorg/mozilla/javascript/regexp/SubString;->index:I

    move-object v0, v5

    .end local v5    # "data":Lorg/mozilla/javascript/regexp/GlobData;
    .local v0, "data":Lorg/mozilla/javascript/regexp/GlobData;
    iget v5, v6, Lorg/mozilla/javascript/regexp/SubString;->length:I

    move-object/from16 v3, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/RegExpImpl;->replace_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;II)V

    move-object v5, v0

    move-object v4, v3

    .end local v0    # "data":Lorg/mozilla/javascript/regexp/GlobData;
    .restart local v5    # "data":Lorg/mozilla/javascript/regexp/GlobData;
    goto :goto_b

    .line 123
    .end local v6    # "lc":Lorg/mozilla/javascript/regexp/SubString;
    :cond_d
    :goto_a
    iget-object v0, v5, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    return-object v0

    .line 128
    .end local v11    # "result":Ljava/lang/Object;
    :cond_e
    :goto_b
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v6, p4

    goto/16 :goto_f

    .line 129
    .end local v16    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .restart local v2    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    :cond_f
    move-object/from16 v4, p0

    move-object/from16 v16, v2

    .end local v2    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .restart local v16    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    iget-object v0, v5, Lorg/mozilla/javascript/regexp/GlobData;->str:Ljava/lang/String;

    .line 130
    .local v0, "str":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    .local v1, "strLen":I
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v2

    .line 131
    .local v2, "searchLen":I
    const/4 v3, -0x1

    .local v3, "index":I
    const/16 v17, 0x0

    move/from16 v11, v17

    .line 133
    .local v11, "lastIndex":I
    :goto_c
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v18

    if-eqz v18, :cond_12

    .line 134
    if-ne v3, v14, :cond_10

    .line 135
    const/4 v3, 0x0

    goto :goto_e

    .line 137
    :cond_10
    if-ge v11, v1, :cond_11

    add-int/lit8 v18, v11, 0x1

    goto :goto_d

    :cond_11
    move/from16 v18, v14

    :goto_d
    move/from16 v3, v18

    .end local v3    # "index":I
    .local v18, "index":I
    goto :goto_e

    .line 140
    .end local v18    # "index":I
    .restart local v3    # "index":I
    :cond_12
    invoke-virtual {v0, v12, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    .line 143
    :goto_e
    if-ne v3, v14, :cond_14

    .line 144
    iget-object v6, v5, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    if-nez v6, :cond_13

    .line 145
    return-object v0

    .line 144
    :cond_13
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v6, p4

    goto :goto_f

    .line 150
    :cond_14
    iput-object v15, v4, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    .line 151
    iput-object v15, v4, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastParen:Lorg/mozilla/javascript/regexp/SubString;

    .line 152
    new-instance v14, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v14, v0, v6, v3}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;II)V

    iput-object v14, v4, Lorg/mozilla/javascript/regexp/RegExpImpl;->leftContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 153
    new-instance v14, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v14, v0, v3, v2}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;II)V

    iput-object v14, v4, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 154
    new-instance v14, Lorg/mozilla/javascript/regexp/SubString;

    add-int v15, v3, v2

    sub-int v19, v1, v3

    sub-int v6, v19, v2

    invoke-direct {v14, v0, v15, v6}, Lorg/mozilla/javascript/regexp/SubString;-><init>(Ljava/lang/String;II)V

    iput-object v14, v4, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 158
    move-object v6, v0

    move-object v0, v5

    .end local v5    # "data":Lorg/mozilla/javascript/regexp/GlobData;
    .local v0, "data":Lorg/mozilla/javascript/regexp/GlobData;
    .local v6, "str":Ljava/lang/String;
    sub-int v5, v3, v11

    move v14, v1

    move v15, v2

    move/from16 v19, v3

    move-object v3, v4

    move v4, v11

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v11, v6

    move-object/from16 v6, p4

    .end local v1    # "strLen":I
    .end local v2    # "searchLen":I
    .end local v3    # "index":I
    .end local v6    # "str":Ljava/lang/String;
    .local v4, "lastIndex":I
    .local v11, "str":Ljava/lang/String;
    .local v14, "strLen":I
    .local v15, "searchLen":I
    .local v19, "index":I
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/regexp/RegExpImpl;->replace_glob(Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;II)V

    .line 159
    move-object v5, v0

    move-object v0, v1

    move-object v1, v2

    move v2, v4

    move-object v4, v3

    .end local v0    # "data":Lorg/mozilla/javascript/regexp/GlobData;
    .end local v4    # "lastIndex":I
    .local v2, "lastIndex":I
    .restart local v5    # "data":Lorg/mozilla/javascript/regexp/GlobData;
    add-int v2, v19, v15

    .line 161
    const/4 v3, 0x3

    if-eq v7, v3, :cond_15

    .line 162
    nop

    .line 167
    .end local v2    # "lastIndex":I
    .end local v11    # "str":Ljava/lang/String;
    .end local v14    # "strLen":I
    .end local v15    # "searchLen":I
    .end local v19    # "index":I
    :goto_f
    iget-object v2, v4, Lorg/mozilla/javascript/regexp/RegExpImpl;->rightContext:Lorg/mozilla/javascript/regexp/SubString;

    .line 168
    .local v2, "rc":Lorg/mozilla/javascript/regexp/SubString;
    iget-object v3, v5, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    iget-object v11, v2, Lorg/mozilla/javascript/regexp/SubString;->str:Ljava/lang/String;

    iget v14, v2, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iget v15, v2, Lorg/mozilla/javascript/regexp/SubString;->index:I

    iget v4, v2, Lorg/mozilla/javascript/regexp/SubString;->length:I

    add-int/2addr v15, v4

    invoke-virtual {v3, v11, v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 169
    iget-object v3, v5, Lorg/mozilla/javascript/regexp/GlobData;->charBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 161
    .local v2, "lastIndex":I
    .restart local v11    # "str":Ljava/lang/String;
    .restart local v14    # "strLen":I
    .restart local v15    # "searchLen":I
    .restart local v19    # "index":I
    :cond_15
    move-object/from16 v4, p0

    move-object v0, v11

    move v1, v14

    move/from16 v3, v19

    const/4 v6, 0x0

    const/4 v14, -0x1

    move v11, v2

    move v2, v15

    const/4 v15, 0x0

    goto/16 :goto_c

    .line 55
    .end local v2    # "lastIndex":I
    .end local v8    # "arg1":Ljava/lang/Object;
    .end local v9    # "useRE":Z
    .end local v10    # "repstr":Ljava/lang/String;
    .end local v11    # "str":Ljava/lang/String;
    .end local v12    # "search":Ljava/lang/String;
    .end local v13    # "lambda":Lorg/mozilla/javascript/Function;
    .end local v14    # "strLen":I
    .end local v15    # "searchLen":I
    .end local v16    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .end local v19    # "index":I
    :pswitch_2
    move-object v6, v3

    const v3, 0x7fffffff

    .line 56
    .local v3, "optarg":I
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v4

    if-ge v4, v2, :cond_16

    .line 57
    const/4 v3, 0x1

    move v8, v3

    goto :goto_10

    .line 56
    :cond_16
    move v8, v3

    .line 60
    .end local v3    # "optarg":I
    .local v8, "optarg":I
    :goto_10
    const/4 v2, 0x0

    invoke-static {v0, v1, v6, v8, v2}, Lorg/mozilla/javascript/regexp/RegExpImpl;->createRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;IZ)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v2

    .line 61
    .local v2, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    move-object/from16 v4, p0

    move-object v3, v6

    move-object v6, v2

    move-object/from16 v2, p3

    .end local v2    # "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    .local v6, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/regexp/RegExpImpl;->matchOrReplace(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/regexp/RegExpImpl;Lorg/mozilla/javascript/regexp/GlobData;Lorg/mozilla/javascript/regexp/NativeRegExp;)Ljava/lang/Object;

    move-result-object v9

    .line 62
    .local v9, "rval":Ljava/lang/Object;
    iget-object v0, v5, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    if-nez v0, :cond_17

    move-object v0, v9

    goto :goto_11

    :cond_17
    iget-object v0, v5, Lorg/mozilla/javascript/regexp/GlobData;->arrayobj:Lorg/mozilla/javascript/Scriptable;

    :goto_11
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public compileRegExp(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "source"    # Ljava/lang/String;
    .param p3, "flags"    # Ljava/lang/String;

    .line 36
    const/4 v0, 0x0

    invoke-static {p1, p2, p3, v0}, Lorg/mozilla/javascript/regexp/NativeRegExp;->compileRE(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;Z)Lorg/mozilla/javascript/regexp/RECompiled;

    move-result-object v0

    return-object v0
.end method

.method public find_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;[I[I[Z[[Ljava/lang/String;)I
    .locals 12
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "target"    # Ljava/lang/String;
    .param p4, "separator"    # Ljava/lang/String;
    .param p5, "reObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p6, "ip"    # [I
    .param p7, "matchlen"    # [I
    .param p8, "matched"    # [Z
    .param p9, "parensp"    # [[Ljava/lang/String;

    .line 268
    const/4 v0, 0x0

    aget v1, p6, v0

    .line 269
    .local v1, "i":I
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    .line 272
    .local v2, "length":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v3

    .line 273
    .local v3, "version":I
    move-object/from16 v4, p5

    check-cast v4, Lorg/mozilla/javascript/regexp/NativeRegExp;

    .line 277
    .local v4, "re":Lorg/mozilla/javascript/regexp/NativeRegExp;
    :goto_0
    aget v11, p6, v0

    .line 278
    .local v11, "ipsave":I
    aput v1, p6, v0

    .line 279
    const/4 v10, 0x0

    move-object v7, p0

    move-object v5, p1

    move-object v6, p2

    move-object v8, p3

    move-object/from16 v9, p6

    invoke-virtual/range {v4 .. v10}, Lorg/mozilla/javascript/regexp/NativeRegExp;->executeRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RegExpImpl;Ljava/lang/String;[II)Ljava/lang/Object;

    move-result-object v10

    .line 280
    .local v10, "ret":Ljava/lang/Object;
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v10}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    if-nez v5, :cond_0

    .line 282
    aput v11, p6, v0

    .line 283
    aput v6, p7, v0

    .line 284
    aput-boolean v0, p8, v0

    .line 285
    return v2

    .line 287
    :cond_0
    aget v1, p6, v0

    .line 288
    aput v11, p6, v0

    .line 289
    aput-boolean v6, p8, v0

    .line 291
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/RegExpImpl;->lastMatch:Lorg/mozilla/javascript/regexp/SubString;

    .line 292
    .local v5, "sep":Lorg/mozilla/javascript/regexp/SubString;
    iget v8, v5, Lorg/mozilla/javascript/regexp/SubString;->length:I

    aput v8, p7, v0

    .line 293
    aget v8, p7, v0

    if-nez v8, :cond_3

    .line 300
    aget v8, p6, v0

    if-ne v1, v8, :cond_3

    .line 307
    if-ne v1, v2, :cond_2

    .line 308
    const/16 v8, 0x78

    if-ne v3, v8, :cond_1

    .line 309
    aput v6, p7, v0

    .line 310
    move v6, v1

    .local v6, "result":I
    goto :goto_1

    .line 311
    .end local v6    # "result":I
    :cond_1
    const/4 v6, -0x1

    .line 312
    .restart local v6    # "result":I
    goto :goto_1

    .line 314
    .end local v6    # "result":I
    :cond_2
    add-int/lit8 v1, v1, 0x1

    .line 315
    goto :goto_0

    .line 319
    :cond_3
    aget v6, p7, v0

    sub-int v6, v1, v6

    .line 320
    .restart local v6    # "result":I
    nop

    .line 322
    .end local v5    # "sep":Lorg/mozilla/javascript/regexp/SubString;
    .end local v10    # "ret":Ljava/lang/Object;
    .end local v11    # "ipsave":I
    :goto_1
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    if-nez v5, :cond_4

    move v5, v0

    goto :goto_2

    :cond_4
    iget-object v5, p0, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    array-length v5, v5

    .line 323
    .local v5, "size":I
    :goto_2
    new-array v8, v5, [Ljava/lang/String;

    aput-object v8, p9, v0

    .line 324
    const/4 v8, 0x0

    .local v8, "num":I
    :goto_3
    if-ge v8, v5, :cond_5

    .line 325
    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/regexp/RegExpImpl;->getParenSubString(I)Lorg/mozilla/javascript/regexp/SubString;

    move-result-object v9

    .line 326
    .local v9, "parsub":Lorg/mozilla/javascript/regexp/SubString;
    aget-object v10, p9, v0

    invoke-virtual {v9}, Lorg/mozilla/javascript/regexp/SubString;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v8

    .line 324
    .end local v9    # "parsub":Lorg/mozilla/javascript/regexp/SubString;
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 328
    .end local v8    # "num":I
    :cond_5
    return v6
.end method

.method getParenSubString(I)Lorg/mozilla/javascript/regexp/SubString;
    .locals 1
    .param p1, "i"    # I

    .line 333
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 334
    iget-object v0, p0, Lorg/mozilla/javascript/regexp/RegExpImpl;->parens:[Lorg/mozilla/javascript/regexp/SubString;

    aget-object v0, v0, p1

    .line 335
    .local v0, "parsub":Lorg/mozilla/javascript/regexp/SubString;
    if-eqz v0, :cond_0

    .line 336
    return-object v0

    .line 339
    .end local v0    # "parsub":Lorg/mozilla/javascript/regexp/SubString;
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/regexp/SubString;

    invoke-direct {v0}, Lorg/mozilla/javascript/regexp/SubString;-><init>()V

    return-object v0
.end method

.method public isRegExp(Lorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "obj"    # Lorg/mozilla/javascript/Scriptable;

    .line 31
    instance-of v0, p1, Lorg/mozilla/javascript/regexp/NativeRegExp;

    return v0
.end method

.method public js_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "target"    # Ljava/lang/String;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 556
    move-object/from16 v11, p4

    const/4 v12, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v0, v1, v12}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v13

    .line 559
    .local v13, "result":Lorg/mozilla/javascript/Scriptable;
    array-length v2, v11

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    aget-object v2, v11, v3

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v2, v4, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v12

    :goto_0
    move v14, v2

    .line 560
    .local v14, "limited":Z
    const-wide/16 v4, 0x0

    .line 561
    .local v4, "limit":J
    if-eqz v14, :cond_3

    .line 563
    aget-object v2, v11, v3

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(Ljava/lang/Object;)J

    move-result-wide v4

    .line 564
    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-nez v2, :cond_1

    .line 565
    return-object v13

    .line 567
    :cond_1
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v2

    int-to-long v6, v2

    cmp-long v2, v4, v6

    if-lez v2, :cond_2

    .line 568
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v2

    int-to-long v6, v2

    const-wide/16 v8, 0x1

    add-long v4, v6, v8

    move-wide v15, v4

    goto :goto_1

    .line 567
    :cond_2
    move-wide v15, v4

    goto :goto_1

    .line 561
    :cond_3
    move-wide v15, v4

    .line 573
    .end local v4    # "limit":J
    .local v15, "limit":J
    :goto_1
    array-length v2, v11

    if-lt v2, v3, :cond_12

    aget-object v2, v11, v12

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v2, v4, :cond_4

    move-object/from16 v2, p3

    move/from16 v17, v12

    goto/16 :goto_b

    .line 578
    :cond_4
    const/4 v2, 0x0

    .line 579
    .local v2, "separator":Ljava/lang/String;
    new-array v8, v3, [I

    .line 580
    .local v8, "matchlen":[I
    const/4 v4, 0x0

    .line 581
    .local v4, "re":Lorg/mozilla/javascript/Scriptable;
    const/4 v5, 0x0

    .line 582
    .local v5, "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    aget-object v6, v11, v12

    instance-of v6, v6, Lorg/mozilla/javascript/Scriptable;

    if-eqz v6, :cond_6

    .line 583
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->getRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v5

    .line 584
    if-eqz v5, :cond_5

    .line 585
    aget-object v6, v11, v12

    check-cast v6, Lorg/mozilla/javascript/Scriptable;

    .line 586
    .local v6, "test":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v5, v6}, Lorg/mozilla/javascript/RegExpProxy;->isRegExp(Lorg/mozilla/javascript/Scriptable;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 587
    move-object v4, v6

    goto :goto_2

    .line 591
    .end local v6    # "test":Lorg/mozilla/javascript/Scriptable;
    :cond_5
    move-object v6, v4

    goto :goto_2

    .line 582
    :cond_6
    move-object v6, v4

    .line 591
    .end local v4    # "re":Lorg/mozilla/javascript/Scriptable;
    .local v6, "re":Lorg/mozilla/javascript/Scriptable;
    :goto_2
    if-nez v6, :cond_7

    .line 592
    aget-object v4, v11, v12

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 593
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    aput v4, v8, v12

    .line 597
    :cond_7
    filled-new-array {v12}, [I

    move-result-object v7

    .line 599
    .local v7, "ip":[I
    const/4 v4, 0x0

    .line 600
    .local v4, "len":I
    new-array v9, v3, [Z

    aput-boolean v12, v9, v12

    .line 601
    .local v9, "matched":[Z
    const/4 v3, 0x0

    filled-new-array {v3}, [[Ljava/lang/String;

    move-result-object v10

    .line 602
    .local v10, "parens":[[Ljava/lang/String;
    move v3, v4

    .end local v4    # "len":I
    .local v3, "len":I
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v4

    .line 603
    .local v4, "version":I
    :goto_3
    nop

    .line 604
    move/from16 v17, v12

    move v12, v3

    move-object v3, v2

    move-object/from16 v2, p3

    .end local v2    # "separator":Ljava/lang/String;
    .local v3, "separator":Ljava/lang/String;
    .local v12, "len":I
    invoke-static/range {v0 .. v10}, Lorg/mozilla/javascript/regexp/RegExpImpl;->find_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;ILorg/mozilla/javascript/RegExpProxy;Lorg/mozilla/javascript/Scriptable;[I[I[Z[[Ljava/lang/String;)I

    move-result v18

    move/from16 v0, v18

    .local v0, "match":I
    if-ltz v18, :cond_11

    .line 608
    if-eqz v14, :cond_9

    move-object/from16 v18, v5

    move-object v1, v6

    .end local v5    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .end local v6    # "re":Lorg/mozilla/javascript/Scriptable;
    .local v1, "re":Lorg/mozilla/javascript/Scriptable;
    .local v18, "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    int-to-long v5, v12

    cmp-long v5, v5, v15

    if-gez v5, :cond_8

    goto :goto_5

    :cond_8
    :goto_4
    move/from16 v19, v0

    move-object/from16 v20, v1

    goto/16 :goto_a

    .end local v1    # "re":Lorg/mozilla/javascript/Scriptable;
    .end local v18    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .restart local v5    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .restart local v6    # "re":Lorg/mozilla/javascript/Scriptable;
    :cond_9
    move-object/from16 v18, v5

    move-object v1, v6

    .end local v5    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .end local v6    # "re":Lorg/mozilla/javascript/Scriptable;
    .restart local v1    # "re":Lorg/mozilla/javascript/Scriptable;
    .restart local v18    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    :goto_5
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-le v0, v5, :cond_a

    goto :goto_4

    .line 611
    :cond_a
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_b

    move-object/from16 v5, p3

    .local v5, "substr":Ljava/lang/String;
    goto :goto_6

    .line 612
    .end local v5    # "substr":Ljava/lang/String;
    :cond_b
    aget v5, v7, v17

    invoke-virtual {v2, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 614
    .restart local v5    # "substr":Ljava/lang/String;
    :goto_6
    invoke-interface {v13, v12, v13, v5}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 615
    add-int/lit8 v6, v12, 0x1

    .line 621
    .end local v12    # "len":I
    .local v6, "len":I
    if-eqz v1, :cond_f

    aget-boolean v12, v9, v17

    if-eqz v12, :cond_f

    .line 622
    aget-object v12, v10, v17

    array-length v12, v12

    .line 623
    .local v12, "size":I
    const/16 v19, 0x0

    move/from16 v22, v19

    move/from16 v19, v0

    move/from16 v0, v22

    .local v0, "num":I
    .local v19, "match":I
    :goto_7
    if-ge v0, v12, :cond_e

    .line 624
    if-eqz v14, :cond_c

    move/from16 v21, v0

    move-object/from16 v20, v1

    .end local v0    # "num":I
    .end local v1    # "re":Lorg/mozilla/javascript/Scriptable;
    .local v20, "re":Lorg/mozilla/javascript/Scriptable;
    .local v21, "num":I
    int-to-long v0, v6

    cmp-long v0, v0, v15

    if-ltz v0, :cond_d

    goto :goto_8

    .end local v20    # "re":Lorg/mozilla/javascript/Scriptable;
    .end local v21    # "num":I
    .restart local v0    # "num":I
    .restart local v1    # "re":Lorg/mozilla/javascript/Scriptable;
    :cond_c
    move/from16 v21, v0

    move-object/from16 v20, v1

    .line 625
    .end local v0    # "num":I
    .end local v1    # "re":Lorg/mozilla/javascript/Scriptable;
    .restart local v20    # "re":Lorg/mozilla/javascript/Scriptable;
    .restart local v21    # "num":I
    :cond_d
    aget-object v0, v10, v17

    aget-object v0, v0, v21

    invoke-interface {v13, v6, v13, v0}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 626
    add-int/lit8 v6, v6, 0x1

    .line 623
    add-int/lit8 v0, v21, 0x1

    move-object/from16 v1, v20

    .end local v21    # "num":I
    .restart local v0    # "num":I
    goto :goto_7

    .end local v20    # "re":Lorg/mozilla/javascript/Scriptable;
    .restart local v1    # "re":Lorg/mozilla/javascript/Scriptable;
    :cond_e
    move/from16 v21, v0

    move-object/from16 v20, v1

    .line 628
    .end local v0    # "num":I
    .end local v1    # "re":Lorg/mozilla/javascript/Scriptable;
    .restart local v20    # "re":Lorg/mozilla/javascript/Scriptable;
    :goto_8
    aput-boolean v17, v9, v17

    goto :goto_9

    .line 621
    .end local v12    # "size":I
    .end local v19    # "match":I
    .end local v20    # "re":Lorg/mozilla/javascript/Scriptable;
    .local v0, "match":I
    .restart local v1    # "re":Lorg/mozilla/javascript/Scriptable;
    :cond_f
    move/from16 v19, v0

    move-object/from16 v20, v1

    .line 630
    .end local v0    # "match":I
    .end local v1    # "re":Lorg/mozilla/javascript/Scriptable;
    .restart local v19    # "match":I
    .restart local v20    # "re":Lorg/mozilla/javascript/Scriptable;
    :goto_9
    aget v0, v8, v17

    add-int v0, v19, v0

    aput v0, v7, v17

    .line 632
    const/16 v0, 0x82

    if-ge v4, v0, :cond_10

    if-eqz v4, :cond_10

    .line 637
    if-nez v14, :cond_10

    aget v0, v7, v17

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_10

    move v12, v6

    goto :goto_a

    .line 639
    .end local v5    # "substr":Ljava/lang/String;
    :cond_10
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object v2, v3

    move v3, v6

    move/from16 v12, v17

    move-object/from16 v5, v18

    move-object/from16 v6, v20

    goto/16 :goto_3

    .line 604
    .end local v18    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .end local v19    # "match":I
    .end local v20    # "re":Lorg/mozilla/javascript/Scriptable;
    .restart local v0    # "match":I
    .local v5, "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .local v6, "re":Lorg/mozilla/javascript/Scriptable;
    .local v12, "len":I
    :cond_11
    move/from16 v19, v0

    move-object/from16 v18, v5

    move-object/from16 v20, v6

    .line 640
    .end local v0    # "match":I
    .end local v5    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .end local v6    # "re":Lorg/mozilla/javascript/Scriptable;
    .restart local v18    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .restart local v19    # "match":I
    .restart local v20    # "re":Lorg/mozilla/javascript/Scriptable;
    :goto_a
    return-object v13

    .line 573
    .end local v3    # "separator":Ljava/lang/String;
    .end local v4    # "version":I
    .end local v7    # "ip":[I
    .end local v8    # "matchlen":[I
    .end local v9    # "matched":[Z
    .end local v10    # "parens":[[Ljava/lang/String;
    .end local v12    # "len":I
    .end local v18    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .end local v19    # "match":I
    .end local v20    # "re":Lorg/mozilla/javascript/Scriptable;
    :cond_12
    move-object/from16 v2, p3

    move/from16 v17, v12

    .line 574
    :goto_b
    move/from16 v0, v17

    invoke-interface {v13, v0, v13, v2}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 575
    return-object v13
.end method

.method public register(Lorg/mozilla/javascript/ScriptableObject;Z)V
    .locals 6
    .param p1, "scope"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p2, "sealed"    # Z

    .line 24
    invoke-static {p1, p2}, Lorg/mozilla/javascript/regexp/NativeRegExpStringIterator;->init(Lorg/mozilla/javascript/ScriptableObject;Z)V

    .line 25
    new-instance v0, Lorg/mozilla/javascript/LazilyLoadedCtor;

    const-string v3, "org.mozilla.javascript.regexp.NativeRegExp"

    const/4 v5, 0x1

    const-string v2, "RegExp"

    move-object v1, p1

    move v4, p2

    .end local p1    # "scope":Lorg/mozilla/javascript/ScriptableObject;
    .end local p2    # "sealed":Z
    .local v1, "scope":Lorg/mozilla/javascript/ScriptableObject;
    .local v4, "sealed":Z
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/LazilyLoadedCtor;-><init>(Lorg/mozilla/javascript/ScriptableObject;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 27
    return-void
.end method

.method public wrapRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "compiled"    # Ljava/lang/Object;

    .line 41
    nop

    .line 42
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    move-object v1, p3

    check-cast v1, Lorg/mozilla/javascript/regexp/RECompiled;

    .line 41
    invoke-static {v0, p2, v1}, Lorg/mozilla/javascript/regexp/NativeRegExpInstantiator;->withLanguageVersionScopeCompiled(ILorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/regexp/RECompiled;)Lorg/mozilla/javascript/regexp/NativeRegExp;

    move-result-object v0

    return-object v0
.end method
