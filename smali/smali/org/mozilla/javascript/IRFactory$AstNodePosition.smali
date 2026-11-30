.class public Lorg/mozilla/javascript/IRFactory$AstNodePosition;
.super Ljava/lang/Object;
.source "IRFactory.java"

# interfaces
.implements Lorg/mozilla/javascript/Parser$CurrentPositionReporter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/IRFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AstNodePosition"
.end annotation


# instance fields
.field private savedLine:Ljava/lang/String;

.field private savedLineOffset:I

.field private savedLineno:I

.field private sourceString:Ljava/lang/String;

.field private stack:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lorg/mozilla/javascript/ast/AstNode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .param p1, "sourceString"    # Ljava/lang/String;

    .line 2378
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2374
    const/4 v0, -0x1

    iput v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->savedLineno:I

    .line 2379
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->stack:Ljava/util/ArrayDeque;

    .line 2380
    iput-object p1, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->sourceString:Ljava/lang/String;

    .line 2381
    return-void
.end method

.method private cutAndSaveLine()V
    .locals 9

    .line 2407
    invoke-virtual {p0}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->getLineno()I

    move-result v0

    .line 2408
    .local v0, "lineno":I
    iget v1, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->savedLineno:I

    if-ne v1, v0, :cond_0

    .line 2409
    return-void

    .line 2412
    :cond_0
    const/4 v1, 0x1

    .line 2413
    .local v1, "l":I
    const/4 v2, 0x0

    .line 2414
    .local v2, "isPrevCR":Z
    const/4 v3, 0x0

    .line 2415
    .local v3, "begin":I
    :goto_0
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->sourceString:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ge v3, v4, :cond_5

    .line 2416
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->sourceString:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 2417
    .local v4, "c":C
    if-eqz v2, :cond_1

    const/16 v7, 0xa

    if-ne v4, v7, :cond_1

    .line 2418
    goto :goto_2

    .line 2420
    :cond_1
    const/16 v7, 0xd

    if-ne v4, v7, :cond_2

    move v7, v6

    goto :goto_1

    :cond_2
    move v7, v5

    :goto_1
    move v2, v7

    .line 2422
    if-ne v1, v0, :cond_3

    .line 2423
    goto :goto_3

    .line 2425
    :cond_3
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 2426
    add-int/lit8 v1, v1, 0x1

    .line 2415
    .end local v4    # "c":C
    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2430
    :cond_5
    :goto_3
    move v4, v3

    .line 2431
    .local v4, "end":I
    :goto_4
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->sourceString:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v4, v7, :cond_7

    .line 2432
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->sourceString:Ljava/lang/String;

    invoke-virtual {v7, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 2433
    .local v7, "c":C
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptRuntime;->isJSLineTerminator(I)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 2434
    goto :goto_5

    .line 2431
    .end local v7    # "c":C
    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 2438
    :cond_7
    :goto_5
    iput v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->savedLineno:I

    .line 2439
    if-nez v4, :cond_8

    .line 2440
    const-string v6, ""

    iput-object v6, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->savedLine:Ljava/lang/String;

    .line 2441
    iput v5, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->savedLineOffset:I

    goto :goto_6

    .line 2443
    :cond_8
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->sourceString:Ljava/lang/String;

    invoke-virtual {v5, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->savedLine:Ljava/lang/String;

    .line 2444
    invoke-virtual {p0}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->getPosition()I

    move-result v5

    sub-int/2addr v5, v3

    add-int/2addr v5, v6

    iput v5, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->savedLineOffset:I

    .line 2446
    :goto_6
    return-void
.end method


# virtual methods
.method public getLength()I
    .locals 1

    .line 2398
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->stack:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getLength()I

    move-result v0

    return v0
.end method

.method public getLine()Ljava/lang/String;
    .locals 1

    .line 2450
    invoke-direct {p0}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->cutAndSaveLine()V

    .line 2451
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->savedLine:Ljava/lang/String;

    return-object v0
.end method

.method public getLineno()I
    .locals 1

    .line 2403
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->stack:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v0

    return v0
.end method

.method public getOffset()I
    .locals 1

    .line 2456
    invoke-direct {p0}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->cutAndSaveLine()V

    .line 2457
    iget v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->savedLineOffset:I

    return v0
.end method

.method public getPosition()I
    .locals 1

    .line 2393
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->stack:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/AstNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getAbsolutePosition()I

    move-result v0

    return v0
.end method

.method public pop()V
    .locals 1

    .line 2388
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->stack:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 2389
    return-void
.end method

.method public push(Lorg/mozilla/javascript/ast/AstNode;)V
    .locals 1
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 2384
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->stack:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 2385
    return-void
.end method
