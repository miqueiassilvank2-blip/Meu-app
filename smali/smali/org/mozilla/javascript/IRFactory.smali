.class public final Lorg/mozilla/javascript/IRFactory;
.super Ljava/lang/Object;
.source "IRFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/IRFactory$AstNodePosition;
    }
.end annotation


# static fields
.field private static final ALWAYS_FALSE_BOOLEAN:I = -0x1

.field private static final ALWAYS_TRUE_BOOLEAN:I = 0x1

.field private static final LOOP_DO_WHILE:I = 0x0

.field private static final LOOP_FOR:I = 0x2

.field private static final LOOP_WHILE:I = 0x1


# instance fields
.field private astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

.field private parser:Lorg/mozilla/javascript/Parser;


# direct methods
.method public static synthetic $r8$lambda$I3DAIEFXXfV3SR8-ibZ5Po7sRG0(Lorg/mozilla/javascript/IRFactory;Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;)V
    .locals 2
    .param p1, "env"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "sourceString"    # Ljava/lang/String;

    .line 99
    const/4 v0, 0x0

    invoke-virtual {p1}, Lorg/mozilla/javascript/CompilerEnvirons;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v1

    invoke-direct {p0, p1, v0, p2, v1}, Lorg/mozilla/javascript/IRFactory;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/ErrorReporter;)V

    .line 100
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/ErrorReporter;)V
    .locals 2
    .param p1, "env"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "sourceName"    # Ljava/lang/String;
    .param p3, "sourceString"    # Ljava/lang/String;
    .param p4, "errorReporter"    # Lorg/mozilla/javascript/ErrorReporter;

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    new-instance v0, Lorg/mozilla/javascript/Parser;

    invoke-direct {v0, p1, p4}, Lorg/mozilla/javascript/Parser;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ErrorReporter;)V

    iput-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 114
    new-instance v0, Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-direct {v0, p3}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    .line 115
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    iput-object v1, v0, Lorg/mozilla/javascript/Parser;->currentPos:Lorg/mozilla/javascript/Parser$CurrentPositionReporter;

    .line 116
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Parser;->setSourceURI(Ljava/lang/String;)V

    .line 117
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Lorg/mozilla/javascript/ErrorReporter;)V
    .locals 1
    .param p1, "env"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "sourceString"    # Ljava/lang/String;
    .param p3, "errorReporter"    # Lorg/mozilla/javascript/ErrorReporter;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 105
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/mozilla/javascript/IRFactory;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/javascript/ErrorReporter;)V

    .line 106
    return-void
.end method

.method private static addSwitchCase(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 4
    .param p0, "switchBlock"    # Lorg/mozilla/javascript/Node;
    .param p1, "caseExpression"    # Lorg/mozilla/javascript/Node;
    .param p2, "statements"    # Lorg/mozilla/javascript/Node;

    .line 1336
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x8f

    if-ne v0, v1, :cond_2

    .line 1337
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/Jump;

    .line 1338
    .local v0, "switchNode":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Jump;->getType()I

    move-result v1

    const/16 v2, 0x7f

    if-ne v1, v2, :cond_1

    .line 1340
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1341
    .local v1, "gotoTarget":Lorg/mozilla/javascript/Node;
    if-eqz p1, :cond_0

    .line 1342
    new-instance v2, Lorg/mozilla/javascript/ast/Jump;

    const/16 v3, 0x80

    invoke-direct {v2, v3, p1}, Lorg/mozilla/javascript/ast/Jump;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1343
    .local v2, "caseNode":Lorg/mozilla/javascript/ast/Jump;
    iput-object v1, v2, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1344
    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1345
    .end local v2    # "caseNode":Lorg/mozilla/javascript/ast/Jump;
    goto :goto_0

    .line 1346
    :cond_0
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/Jump;->setDefault(Lorg/mozilla/javascript/Node;)V

    .line 1348
    :goto_0
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1349
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1350
    return-void

    .line 1338
    .end local v1    # "gotoTarget":Lorg/mozilla/javascript/Node;
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1336
    .end local v0    # "switchNode":Lorg/mozilla/javascript/ast/Jump;
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private arrayCompTransformHelper(Lorg/mozilla/javascript/ast/ArrayComprehension;Ljava/lang/String;)Lorg/mozilla/javascript/Node;
    .locals 21
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ArrayComprehension;
    .param p2, "arrayName"    # Ljava/lang/String;

    .line 331
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getLineno()I

    move-result v10

    .local v10, "lineno":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getColumn()I

    move-result v11

    .line 332
    .local v11, "column":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getResult()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 334
    .local v0, "expr":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getLoops()Ljava/util/List;

    move-result-object v12

    .line 335
    .local v12, "loops":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;>;"
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    .line 338
    .local v13, "numLoops":I
    new-array v14, v13, [Lorg/mozilla/javascript/Node;

    .line 339
    .local v14, "iterators":[Lorg/mozilla/javascript/Node;
    new-array v15, v13, [Lorg/mozilla/javascript/Node;

    .line 341
    .local v15, "iteratedObjs":[Lorg/mozilla/javascript/Node;
    const/4 v2, 0x0

    move-object v7, v0

    .end local v0    # "expr":Lorg/mozilla/javascript/Node;
    .local v2, "i":I
    .local v7, "expr":Lorg/mozilla/javascript/Node;
    :goto_0
    if-ge v2, v13, :cond_1

    .line 342
    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;

    .line 343
    .local v3, "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->getIterator()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 344
    .local v4, "iter":Lorg/mozilla/javascript/ast/AstNode;
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 346
    const/4 v0, 0x0

    .line 347
    .local v0, "name":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v5

    const/16 v6, 0x2c

    const/4 v8, 0x0

    if-ne v5, v6, :cond_0

    .line 348
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getString()Ljava/lang/String;

    move-result-object v5

    .end local v0    # "name":Ljava/lang/String;
    .local v5, "name":Ljava/lang/String;
    goto :goto_1

    .line 351
    .end local v5    # "name":Ljava/lang/String;
    .restart local v0    # "name":Ljava/lang/String;
    :cond_0
    iget-object v5, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v5, v5, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v5

    .line 352
    .end local v0    # "name":Ljava/lang/String;
    .restart local v5    # "name":Ljava/lang/String;
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v6, 0x60

    invoke-virtual {v0, v6, v5, v8}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 353
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 356
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    const/16 v6, 0x63

    invoke-direct {v1, v6, v4, v0}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 354
    const/16 v6, 0x62

    invoke-static {v6, v0, v7}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v7, v0

    .line 359
    :goto_1
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 362
    .local v0, "init":Lorg/mozilla/javascript/Node;
    iget-object v6, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v9, 0xa7

    invoke-virtual {v6, v9, v5, v8}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 363
    aput-object v0, v14, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 365
    .end local v0    # "init":Lorg/mozilla/javascript/Node;
    .end local v5    # "name":Ljava/lang/String;
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v0}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 366
    nop

    .line 368
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->getIteratedObject()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    aput-object v0, v15, v2

    .line 341
    .end local v3    # "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    .end local v4    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 365
    .restart local v3    # "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    .restart local v4    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_0
    move-exception v0

    iget-object v5, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v5}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 366
    throw v0

    .line 372
    .end local v2    # "i":I
    .end local v3    # "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    .end local v4    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 376
    move-object/from16 v8, p2

    invoke-virtual {v0, v8}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    move-object/from16 v9, p1

    iget v6, v9, Lorg/mozilla/javascript/ast/ArrayComprehension;->type:I

    .line 375
    const/4 v3, 0x0

    const-string/jumbo v4, "push"

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/IRFactory;->createPropertyGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Ljava/lang/String;II)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 373
    const/16 v2, 0x2b

    invoke-direct {v1, v2, v0}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 378
    .local v2, "call":Lorg/mozilla/javascript/Node;
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x93

    invoke-direct {v0, v3, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 379
    .local v0, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, v10, v11}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 381
    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getFilter()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 382
    invoke-virtual {v9}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getFilter()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    invoke-direct {v1, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-static {v3, v0, v4, v10, v11}, Lorg/mozilla/javascript/IRFactory;->createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 386
    :cond_2
    const/4 v3, 0x0

    .line 388
    .local v3, "pushed":I
    add-int/lit8 v5, v13, -0x1

    move-object v6, v0

    move v0, v5

    .local v0, "i":I
    .local v6, "body":Lorg/mozilla/javascript/Node;
    :goto_2
    if-ltz v0, :cond_4

    .line 389
    :try_start_1
    invoke-interface {v12, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;

    .line 390
    .local v5, "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    nop

    .line 393
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->getLineno()I

    move-result v4

    .line 394
    move/from16 v17, v0

    .end local v0    # "i":I
    .local v17, "i":I
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->getColumn()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 391
    move-object/from16 v18, v2

    const/4 v2, 0x0

    .end local v2    # "call":Lorg/mozilla/javascript/Node;
    .local v18, "call":Lorg/mozilla/javascript/Node;
    :try_start_2
    invoke-direct {v1, v2, v4, v0}, Lorg/mozilla/javascript/IRFactory;->createLoopNode(Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 395
    .local v0, "loop":Lorg/mozilla/javascript/ast/Scope;
    iget-object v4, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 396
    add-int/lit8 v16, v3, 0x1

    .line 397
    .end local v3    # "pushed":I
    .local v16, "pushed":I
    :try_start_3
    aget-object v4, v14, v17
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move-object v3, v7

    move-object v7, v5

    .end local v5    # "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    .local v3, "expr":Lorg/mozilla/javascript/Node;
    .local v7, "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    :try_start_4
    aget-object v5, v15, v17

    .line 405
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->isForEach()Z

    move-result v8

    .line 406
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;->isForOf()Z

    move-result v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 398
    move-object/from16 v19, v2

    const/16 v2, 0xa7

    move-object/from16 v20, v3

    move-object v3, v0

    move-object/from16 v0, v19

    move/from16 v19, v11

    move-object/from16 v11, v20

    move-object/from16 v20, v18

    move/from16 v18, v10

    move-object/from16 v10, v20

    .end local v0    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .local v3, "loop":Lorg/mozilla/javascript/ast/Scope;
    .local v10, "call":Lorg/mozilla/javascript/Node;
    .local v11, "expr":Lorg/mozilla/javascript/Node;
    .local v18, "lineno":I
    .local v19, "column":I
    :try_start_5
    invoke-direct/range {v1 .. v9}, Lorg/mozilla/javascript/IRFactory;->createForIn(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;ZZ)Lorg/mozilla/javascript/Node;

    move-result-object v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-object v6, v2

    .line 388
    .end local v3    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .end local v7    # "acl":Lorg/mozilla/javascript/ast/ArrayComprehensionLoop;
    add-int/lit8 v2, v17, -0x1

    move-object/from16 v9, p1

    move-object/from16 v8, p2

    move-object v4, v0

    move v0, v2

    move-object v2, v10

    move-object v7, v11

    move/from16 v3, v16

    move/from16 v10, v18

    move/from16 v11, v19

    .end local v17    # "i":I
    .local v2, "i":I
    goto :goto_2

    .line 409
    .end local v2    # "i":I
    :catchall_1
    move-exception v0

    move/from16 v3, v16

    goto :goto_3

    .end local v19    # "column":I
    .local v3, "expr":Lorg/mozilla/javascript/Node;
    .local v10, "lineno":I
    .local v11, "column":I
    .local v18, "call":Lorg/mozilla/javascript/Node;
    :catchall_2
    move-exception v0

    move-object/from16 v19, v18

    move/from16 v18, v10

    move-object/from16 v10, v19

    move/from16 v19, v11

    move-object v11, v3

    move/from16 v3, v16

    .end local v3    # "expr":Lorg/mozilla/javascript/Node;
    .local v10, "call":Lorg/mozilla/javascript/Node;
    .local v11, "expr":Lorg/mozilla/javascript/Node;
    .local v18, "lineno":I
    .restart local v19    # "column":I
    goto :goto_3

    .end local v19    # "column":I
    .local v7, "expr":Lorg/mozilla/javascript/Node;
    .local v10, "lineno":I
    .local v11, "column":I
    .local v18, "call":Lorg/mozilla/javascript/Node;
    :catchall_3
    move-exception v0

    move-object/from16 v19, v18

    move/from16 v18, v10

    move-object/from16 v10, v19

    move/from16 v19, v11

    move-object v11, v7

    move/from16 v3, v16

    .end local v7    # "expr":Lorg/mozilla/javascript/Node;
    .local v10, "call":Lorg/mozilla/javascript/Node;
    .local v11, "expr":Lorg/mozilla/javascript/Node;
    .local v18, "lineno":I
    .restart local v19    # "column":I
    goto :goto_3

    .end local v16    # "pushed":I
    .end local v19    # "column":I
    .local v3, "pushed":I
    .restart local v7    # "expr":Lorg/mozilla/javascript/Node;
    .local v10, "lineno":I
    .local v11, "column":I
    .local v18, "call":Lorg/mozilla/javascript/Node;
    :catchall_4
    move-exception v0

    move-object/from16 v19, v18

    move/from16 v18, v10

    move-object/from16 v10, v19

    move/from16 v19, v11

    move-object v11, v7

    .end local v7    # "expr":Lorg/mozilla/javascript/Node;
    .local v10, "call":Lorg/mozilla/javascript/Node;
    .local v11, "expr":Lorg/mozilla/javascript/Node;
    .local v18, "lineno":I
    .restart local v19    # "column":I
    goto :goto_3

    .end local v18    # "lineno":I
    .end local v19    # "column":I
    .local v2, "call":Lorg/mozilla/javascript/Node;
    .restart local v7    # "expr":Lorg/mozilla/javascript/Node;
    .local v10, "lineno":I
    .local v11, "column":I
    :catchall_5
    move-exception v0

    move/from16 v18, v10

    move/from16 v19, v11

    move-object v10, v2

    move-object v11, v7

    .end local v2    # "call":Lorg/mozilla/javascript/Node;
    .end local v7    # "expr":Lorg/mozilla/javascript/Node;
    .local v10, "call":Lorg/mozilla/javascript/Node;
    .local v11, "expr":Lorg/mozilla/javascript/Node;
    .restart local v18    # "lineno":I
    .restart local v19    # "column":I
    :goto_3
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_4
    if-ge v2, v3, :cond_3

    .line 410
    iget-object v4, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 409
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 412
    .end local v2    # "i":I
    :cond_3
    throw v0

    .line 388
    .end local v18    # "lineno":I
    .end local v19    # "column":I
    .local v0, "i":I
    .local v2, "call":Lorg/mozilla/javascript/Node;
    .restart local v7    # "expr":Lorg/mozilla/javascript/Node;
    .local v10, "lineno":I
    .local v11, "column":I
    :cond_4
    move/from16 v17, v0

    move/from16 v18, v10

    move/from16 v19, v11

    move-object v10, v2

    move-object v11, v7

    .line 409
    .end local v0    # "i":I
    .end local v2    # "call":Lorg/mozilla/javascript/Node;
    .end local v7    # "expr":Lorg/mozilla/javascript/Node;
    .local v10, "call":Lorg/mozilla/javascript/Node;
    .local v11, "expr":Lorg/mozilla/javascript/Node;
    .restart local v18    # "lineno":I
    .restart local v19    # "column":I
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_5
    if-ge v0, v3, :cond_5

    .line 410
    iget-object v2, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 409
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 412
    .end local v0    # "i":I
    :cond_5
    nop

    .line 416
    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 417
    return-object v6
.end method

.method private static closeSwitch(Lorg/mozilla/javascript/Node;)V
    .locals 4
    .param p0, "switchBlock"    # Lorg/mozilla/javascript/Node;

    .line 1353
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x8f

    if-ne v0, v1, :cond_2

    .line 1354
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/Jump;

    .line 1355
    .local v0, "switchNode":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Jump;->getType()I

    move-result v1

    const/16 v2, 0x7f

    if-ne v1, v2, :cond_1

    .line 1357
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1360
    .local v1, "switchBreakTarget":Lorg/mozilla/javascript/Node;
    iput-object v1, v0, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1362
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Jump;->getDefault()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1363
    .local v2, "defaultTarget":Lorg/mozilla/javascript/Node;
    if-nez v2, :cond_0

    .line 1364
    move-object v2, v1

    .line 1367
    :cond_0
    const/4 v3, 0x5

    invoke-static {v3, v2}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v3

    invoke-virtual {p0, v3, v0}, Lorg/mozilla/javascript/Node;->addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1368
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1369
    return-void

    .line 1355
    .end local v1    # "switchBreakTarget":Lorg/mozilla/javascript/Node;
    .end local v2    # "defaultTarget":Lorg/mozilla/javascript/Node;
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1353
    .end local v0    # "switchNode":Lorg/mozilla/javascript/ast/Jump;
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 9
    .param p1, "assignType"    # I
    .param p2, "left"    # Lorg/mozilla/javascript/Node;
    .param p3, "right"    # Lorg/mozilla/javascript/Node;

    .line 2198
    invoke-static {p2}, Lorg/mozilla/javascript/IRFactory;->makeReference(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 2199
    .local v0, "ref":Lorg/mozilla/javascript/Node;
    if-nez v0, :cond_3

    .line 2200
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    const/16 v2, 0x47

    if-eq v1, v2, :cond_1

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    const/16 v2, 0x48

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 2207
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.bad.assign.left"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2208
    return-object p3

    .line 2201
    :cond_1
    :goto_0
    const/16 v1, 0x63

    if-eq p1, v1, :cond_2

    .line 2202
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const-string v2, "msg.bad.destruct.op"

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 2203
    return-object p3

    .line 2205
    :cond_2
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    new-instance v2, Lorg/mozilla/javascript/IRFactory$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lorg/mozilla/javascript/IRFactory$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/IRFactory;)V

    const/4 v3, -0x1

    invoke-virtual {v1, v3, p2, p3, v2}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1

    .line 2210
    :cond_3
    move-object p2, v0

    .line 2213
    packed-switch p1, :pswitch_data_0

    .line 2264
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 2261
    :pswitch_0
    const/16 v1, 0xb9

    .line 2262
    .local v1, "assignOp":I
    goto :goto_1

    .line 2258
    .end local v1    # "assignOp":I
    :pswitch_1
    const/16 v1, 0x51

    .line 2259
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2255
    .end local v1    # "assignOp":I
    :pswitch_2
    const/16 v1, 0x19

    .line 2256
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2252
    .end local v1    # "assignOp":I
    :pswitch_3
    const/16 v1, 0x18

    .line 2253
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2249
    .end local v1    # "assignOp":I
    :pswitch_4
    const/16 v1, 0x17

    .line 2250
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2246
    .end local v1    # "assignOp":I
    :pswitch_5
    const/16 v1, 0x16

    .line 2247
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2243
    .end local v1    # "assignOp":I
    :pswitch_6
    const/16 v1, 0x15

    .line 2244
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2240
    .end local v1    # "assignOp":I
    :pswitch_7
    const/16 v1, 0x14

    .line 2241
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2237
    .end local v1    # "assignOp":I
    :pswitch_8
    const/16 v1, 0x13

    .line 2238
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2234
    .end local v1    # "assignOp":I
    :pswitch_9
    const/16 v1, 0x12

    .line 2235
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2231
    .end local v1    # "assignOp":I
    :pswitch_a
    const/16 v1, 0x76

    .line 2232
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2228
    .end local v1    # "assignOp":I
    :pswitch_b
    const/16 v1, 0xb

    .line 2229
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2225
    .end local v1    # "assignOp":I
    :pswitch_c
    const/16 v1, 0xa

    .line 2226
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2222
    .end local v1    # "assignOp":I
    :pswitch_d
    const/16 v1, 0x75

    .line 2223
    .restart local v1    # "assignOp":I
    goto :goto_1

    .line 2219
    .end local v1    # "assignOp":I
    :pswitch_e
    const/16 v1, 0x9

    .line 2220
    .restart local v1    # "assignOp":I
    nop

    .line 2267
    :goto_1
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    .line 2268
    .local v2, "nodeType":I
    const/16 v3, 0x98

    sparse-switch v2, :sswitch_data_0

    .line 2297
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 2289
    :sswitch_0
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 2290
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/Parser;->checkMutableReference(Lorg/mozilla/javascript/Node;)V

    .line 2291
    new-instance v4, Lorg/mozilla/javascript/Node;

    invoke-direct {v4, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 2292
    .local v4, "opLeft":Lorg/mozilla/javascript/Node;
    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-direct {v3, v1, v4, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 2293
    .local v3, "op":Lorg/mozilla/javascript/Node;
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v6, 0x9c

    invoke-direct {v5, v6, v0, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    invoke-direct {p0, v5, p2}, Lorg/mozilla/javascript/IRFactory;->propagateSuperFromLhs(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    return-object v5

    .line 2271
    .end local v3    # "op":Lorg/mozilla/javascript/Node;
    .end local v4    # "opLeft":Lorg/mozilla/javascript/Node;
    :sswitch_1
    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-direct {v3, v1, p2, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 2272
    .restart local v3    # "op":Lorg/mozilla/javascript/Node;
    const/16 v4, 0x36

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 2273
    .local v4, "lvalueLeft":Lorg/mozilla/javascript/Node;
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v6, 0x8

    invoke-direct {v5, v6, v4, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    invoke-direct {p0, v5, p2}, Lorg/mozilla/javascript/IRFactory;->propagateSuperFromLhs(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    return-object v5

    .line 2278
    .end local v3    # "op":Lorg/mozilla/javascript/Node;
    .end local v4    # "lvalueLeft":Lorg/mozilla/javascript/Node;
    :sswitch_2
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 2279
    .local v4, "obj":Lorg/mozilla/javascript/Node;
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 2281
    .local v5, "id":Lorg/mozilla/javascript/Node;
    const/16 v6, 0x21

    if-ne v2, v6, :cond_4

    const/16 v6, 0x99

    goto :goto_2

    :cond_4
    const/16 v6, 0x9a

    .line 2283
    .local v6, "type":I
    :goto_2
    new-instance v7, Lorg/mozilla/javascript/Node;

    invoke-direct {v7, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 2284
    .local v7, "opLeft":Lorg/mozilla/javascript/Node;
    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-direct {v3, v1, v7, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 2285
    .restart local v3    # "op":Lorg/mozilla/javascript/Node;
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v6, v4, v5, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    invoke-direct {p0, v8, p2}, Lorg/mozilla/javascript/IRFactory;->propagateSuperFromLhs(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    return-object v8

    .line 2216
    .end local v1    # "assignOp":I
    .end local v2    # "nodeType":I
    .end local v3    # "op":Lorg/mozilla/javascript/Node;
    .end local v4    # "obj":Lorg/mozilla/javascript/Node;
    .end local v5    # "id":Lorg/mozilla/javascript/Node;
    .end local v6    # "type":I
    .end local v7    # "opLeft":Lorg/mozilla/javascript/Node;
    :pswitch_f
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, p2, p3}, Lorg/mozilla/javascript/Parser;->simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lorg/mozilla/javascript/IRFactory;->propagateSuperFromLhs(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x63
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
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_2
        0x27 -> :sswitch_2
        0x2c -> :sswitch_1
        0x49 -> :sswitch_0
    .end sparse-switch
.end method

.method private static createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p0, "nodeType"    # I
    .param p1, "left"    # Lorg/mozilla/javascript/Node;
    .param p2, "right"    # Lorg/mozilla/javascript/Node;

    .line 2068
    const/4 v0, -0x1

    const/4 v1, 0x1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/16 v4, 0x1c

    const/16 v5, 0x2d

    sparse-switch p0, :sswitch_data_0

    goto/16 :goto_3

    .line 2165
    :sswitch_0
    invoke-static {p1}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v2

    .line 2166
    .local v2, "leftStatus":I
    if-ne v2, v0, :cond_0

    .line 2168
    return-object p1

    .line 2169
    :cond_0
    if-ne v2, v1, :cond_f

    .line 2171
    return-object p2

    .line 2182
    .end local v2    # "leftStatus":I
    :sswitch_1
    invoke-static {p1}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v2

    .line 2183
    .restart local v2    # "leftStatus":I
    if-ne v2, v1, :cond_1

    .line 2185
    return-object p1

    .line 2186
    :cond_1
    if-ne v2, v0, :cond_f

    .line 2188
    return-object p2

    .line 2145
    .end local v2    # "leftStatus":I
    :sswitch_2
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_f

    .line 2146
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    .line 2147
    .local v0, "rd":D
    iget v6, p1, Lorg/mozilla/javascript/Node;->type:I

    if-ne v6, v5, :cond_2

    .line 2149
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    div-double/2addr v2, v0

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2150
    return-object p1

    .line 2151
    :cond_2
    cmpl-double v2, v0, v2

    if-nez v2, :cond_3

    .line 2154
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, v4, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v2

    .line 2156
    .end local v0    # "rd":D
    :cond_3
    goto/16 :goto_3

    .line 2123
    :sswitch_3
    iget v0, p1, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_6

    .line 2124
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    .line 2125
    .local v0, "ld":D
    iget v6, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v6, v5, :cond_4

    .line 2127
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    mul-double/2addr v2, v0

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2128
    return-object p1

    .line 2129
    :cond_4
    cmpl-double v2, v0, v2

    if-nez v2, :cond_5

    .line 2131
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, v4, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v2

    .line 2129
    .end local v0    # "ld":D
    :cond_5
    goto :goto_0

    .line 2133
    :cond_6
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_7

    .line 2134
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_f

    .line 2137
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-direct {v0, v4, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v0

    .line 2133
    :cond_7
    :goto_0
    goto/16 :goto_3

    .line 2102
    :sswitch_4
    iget v0, p1, Lorg/mozilla/javascript/Node;->type:I

    const-wide/16 v1, 0x0

    if-ne v0, v5, :cond_a

    .line 2103
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v3

    .line 2104
    .local v3, "ld":D
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_8

    .line 2106
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    sub-double v0, v3, v0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2107
    return-object p1

    .line 2108
    :cond_8
    cmpl-double v0, v3, v1

    if-nez v0, :cond_9

    .line 2110
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x1d

    invoke-direct {v0, v1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v0

    .line 2108
    .end local v3    # "ld":D
    :cond_9
    goto :goto_1

    .line 2112
    :cond_a
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_b

    .line 2113
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v5

    cmpl-double v0, v5, v1

    if-nez v0, :cond_f

    .line 2116
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-direct {v0, v4, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v0

    .line 2112
    :cond_b
    :goto_1
    goto :goto_3

    .line 2071
    :sswitch_5
    iget v0, p1, Lorg/mozilla/javascript/Node;->type:I

    const/16 v1, 0xa

    const/16 v2, 0x2e

    if-ne v0, v2, :cond_d

    .line 2073
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v2, :cond_c

    .line 2074
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v0

    .local v0, "s2":Ljava/lang/String;
    goto :goto_2

    .line 2075
    .end local v0    # "s2":Ljava/lang/String;
    :cond_c
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_f

    .line 2076
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->numberToString(DI)Ljava/lang/String;

    move-result-object v0

    .line 2080
    .restart local v0    # "s2":Ljava/lang/String;
    :goto_2
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 2081
    .local v1, "s1":Ljava/lang/String;
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->setString(Ljava/lang/String;)V

    .line 2082
    return-object p1

    .line 2083
    .end local v0    # "s2":Ljava/lang/String;
    .end local v1    # "s1":Ljava/lang/String;
    :cond_d
    iget v0, p1, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_f

    .line 2084
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v5, :cond_e

    .line 2085
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v0

    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    add-double/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 2086
    return-object p1

    .line 2087
    :cond_e
    iget v0, p2, Lorg/mozilla/javascript/Node;->type:I

    if-ne v0, v2, :cond_f

    .line 2089
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v2

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->numberToString(DI)Ljava/lang/String;

    move-result-object v0

    .line 2090
    .local v0, "s1":Ljava/lang/String;
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 2091
    .local v1, "s2":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lorg/mozilla/javascript/Node;->setString(Ljava/lang/String;)V

    .line 2092
    return-object p2

    .line 2194
    .end local v0    # "s1":Ljava/lang/String;
    .end local v1    # "s2":Ljava/lang/String;
    :cond_f
    :goto_3
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v0

    :sswitch_data_0
    .sparse-switch
        0x15 -> :sswitch_5
        0x16 -> :sswitch_4
        0x17 -> :sswitch_3
        0x18 -> :sswitch_2
        0x75 -> :sswitch_1
        0x76 -> :sswitch_0
    .end sparse-switch
.end method

.method private createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "nodeType"    # I
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 1923
    const/4 v0, 0x0

    .line 1924
    .local v0, "type":I
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    const/16 v2, 0x2c

    const-string v3, "eval"

    if-ne v1, v2, :cond_2

    .line 1925
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 1926
    .local v1, "name":Ljava/lang/String;
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1927
    const/4 v0, 0x1

    goto :goto_0

    .line 1928
    :cond_0
    const-string v2, "With"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1929
    const/4 v0, 0x2

    .line 1931
    .end local v1    # "name":Ljava/lang/String;
    :cond_1
    :goto_0
    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    const/16 v2, 0x21

    if-ne v1, v2, :cond_1

    .line 1932
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    .line 1933
    .restart local v1    # "name":Ljava/lang/String;
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1934
    const/4 v0, 0x1

    .line 1937
    .end local v1    # "name":Ljava/lang/String;
    :cond_3
    :goto_1
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1938
    .local v1, "node":Lorg/mozilla/javascript/Node;
    if-eqz v0, :cond_4

    .line 1940
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 1941
    const/16 v2, 0xa

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 1943
    :cond_4
    return-object v1
.end method

.method private createCatch(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p1, "varName"    # Lorg/mozilla/javascript/Node;
    .param p2, "catchCond"    # Lorg/mozilla/javascript/Node;
    .param p3, "stmts"    # Lorg/mozilla/javascript/Node;
    .param p4, "lineno"    # I
    .param p5, "column"    # I

    .line 1390
    const/16 v0, 0x8d

    if-nez p1, :cond_0

    .line 1391
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object p1, v1

    move-object v3, p1

    goto :goto_0

    .line 1390
    :cond_0
    move-object v3, p1

    .line 1393
    .end local p1    # "varName":Lorg/mozilla/javascript/Node;
    .local v3, "varName":Lorg/mozilla/javascript/Node;
    :goto_0
    if-nez p2, :cond_1

    .line 1394
    new-instance p1, Lorg/mozilla/javascript/Node;

    invoke-direct {p1, v0}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object p2, p1

    move-object v4, p2

    goto :goto_1

    .line 1393
    :cond_1
    move-object v4, p2

    .line 1396
    .end local p2    # "catchCond":Lorg/mozilla/javascript/Node;
    .local v4, "catchCond":Lorg/mozilla/javascript/Node;
    :goto_1
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x89

    move-object v5, p3

    move v6, p4

    move v7, p5

    .end local p3    # "stmts":Lorg/mozilla/javascript/Node;
    .end local p4    # "lineno":I
    .end local p5    # "column":I
    .local v5, "stmts":Lorg/mozilla/javascript/Node;
    .local v6, "lineno":I
    .local v7, "column":I
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)V

    return-object v1
.end method

.method private static createCondExpr(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p0, "cond"    # Lorg/mozilla/javascript/Node;
    .param p1, "ifTrue"    # Lorg/mozilla/javascript/Node;
    .param p2, "ifFalse"    # Lorg/mozilla/javascript/Node;

    .line 1841
    invoke-static {p0}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 1842
    .local v0, "condStatus":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1843
    return-object p1

    .line 1844
    :cond_0
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 1845
    return-object p2

    .line 1847
    :cond_1
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x73

    invoke-direct {v1, v2, p0, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v1
.end method

.method private createElementGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "target"    # Lorg/mozilla/javascript/Node;
    .param p2, "namespace"    # Ljava/lang/String;
    .param p3, "elem"    # Lorg/mozilla/javascript/Node;
    .param p4, "memberTypeFlags"    # I

    .line 2028
    if-nez p2, :cond_1

    if-nez p4, :cond_1

    .line 2031
    if-eqz p1, :cond_0

    .line 2032
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x27

    invoke-direct {v0, v1, p1, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    return-object v0

    .line 2031
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 2034
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/IRFactory;->createMemberRefGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private static createExprStatementNoReturn(Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p0, "expr"    # Lorg/mozilla/javascript/Node;
    .param p1, "lineno"    # I
    .param p2, "column"    # I

    .line 1372
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x93

    invoke-direct {v0, v1, p0, p1, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    return-object v0
.end method

.method private static createFor(Lorg/mozilla/javascript/ast/Scope;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p0, "loop"    # Lorg/mozilla/javascript/ast/Scope;
    .param p1, "init"    # Lorg/mozilla/javascript/Node;
    .param p2, "test"    # Lorg/mozilla/javascript/Node;
    .param p3, "incr"    # Lorg/mozilla/javascript/Node;
    .param p4, "body"    # Lorg/mozilla/javascript/Node;

    .line 1458
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0xa7

    if-ne v0, v1, :cond_0

    .line 1462
    invoke-static {p0}, Lorg/mozilla/javascript/ast/Scope;->splitScope(Lorg/mozilla/javascript/ast/Scope;)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 1463
    .local v0, "let":Lorg/mozilla/javascript/ast/Scope;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/Scope;->setType(I)Lorg/mozilla/javascript/Node;

    .line 1464
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/Scope;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1465
    new-instance v6, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x8d

    invoke-direct {v6, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    const/4 v3, 0x2

    move-object v2, p0

    move-object v5, p2

    move-object v7, p3

    move-object v4, p4

    .end local p0    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .end local p2    # "test":Lorg/mozilla/javascript/Node;
    .end local p3    # "incr":Lorg/mozilla/javascript/Node;
    .end local p4    # "body":Lorg/mozilla/javascript/Node;
    .local v2, "loop":Lorg/mozilla/javascript/ast/Scope;
    .local v4, "body":Lorg/mozilla/javascript/Node;
    .local v5, "test":Lorg/mozilla/javascript/Node;
    .local v7, "incr":Lorg/mozilla/javascript/Node;
    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object p0

    move-object v1, v2

    move-object v3, v4

    move-object v4, v5

    move-object v6, v7

    .end local v2    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .end local v5    # "test":Lorg/mozilla/javascript/Node;
    .end local v7    # "incr":Lorg/mozilla/javascript/Node;
    .local v1, "loop":Lorg/mozilla/javascript/ast/Scope;
    .local v3, "body":Lorg/mozilla/javascript/Node;
    .local v4, "test":Lorg/mozilla/javascript/Node;
    .local v6, "incr":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/ast/Scope;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1466
    return-object v0

    .line 1468
    .end local v0    # "let":Lorg/mozilla/javascript/ast/Scope;
    .end local v1    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .end local v3    # "body":Lorg/mozilla/javascript/Node;
    .end local v4    # "test":Lorg/mozilla/javascript/Node;
    .end local v6    # "incr":Lorg/mozilla/javascript/Node;
    .restart local p0    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .restart local p2    # "test":Lorg/mozilla/javascript/Node;
    .restart local p3    # "incr":Lorg/mozilla/javascript/Node;
    .restart local p4    # "body":Lorg/mozilla/javascript/Node;
    :cond_0
    move-object v1, p0

    move-object v4, p2

    move-object v6, p3

    move-object v3, p4

    .end local p0    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .end local p2    # "test":Lorg/mozilla/javascript/Node;
    .end local p3    # "incr":Lorg/mozilla/javascript/Node;
    .end local p4    # "body":Lorg/mozilla/javascript/Node;
    .restart local v1    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .restart local v3    # "body":Lorg/mozilla/javascript/Node;
    .restart local v4    # "test":Lorg/mozilla/javascript/Node;
    .restart local v6    # "incr":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x2

    move-object v5, p1

    .end local p1    # "init":Lorg/mozilla/javascript/Node;
    .local v5, "init":Lorg/mozilla/javascript/Node;
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object p0

    return-object p0
.end method

.method private createForIn(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;ZZ)Lorg/mozilla/javascript/Node;
    .locals 23
    .param p1, "declType"    # I
    .param p2, "loop"    # Lorg/mozilla/javascript/Node;
    .param p3, "lhs"    # Lorg/mozilla/javascript/Node;
    .param p4, "obj"    # Lorg/mozilla/javascript/Node;
    .param p5, "body"    # Lorg/mozilla/javascript/Node;
    .param p6, "ast"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p7, "isForEach"    # Z
    .param p8, "isForOf"    # Z

    .line 1531
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    move-object/from16 v3, p6

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1533
    const/4 v0, -0x1

    .line 1534
    .local v0, "destructuring":I
    const/4 v4, 0x0

    .line 1536
    .local v4, "destructuringLen":I
    :try_start_0
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 1537
    .local v5, "type":I
    const/4 v6, 0x0

    const-string v7, "msg.bad.for.in.lhs"

    const/16 v8, 0x47

    const/16 v9, 0xa7

    const/16 v10, 0x87

    const/16 v11, 0x48

    if-eq v5, v10, :cond_3

    if-ne v5, v9, :cond_0

    goto :goto_2

    .line 1552
    :cond_0
    if-eq v5, v8, :cond_2

    if-ne v5, v11, :cond_1

    goto :goto_0

    .line 1559
    :cond_1
    :try_start_1
    invoke-static {v2}, Lorg/mozilla/javascript/IRFactory;->makeReference(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 1560
    .local v8, "lvalue":Lorg/mozilla/javascript/Node;
    if-nez v8, :cond_8

    .line 1561
    iget-object v9, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v9, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1562
    nop

    .line 1607
    iget-object v7, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v7}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 1562
    return-object v6

    .line 1553
    .end local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    :cond_2
    :goto_0
    move v0, v5

    .line 1554
    move-object/from16 v8, p3

    .line 1555
    .restart local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    const/4 v4, 0x0

    .line 1556
    :try_start_2
    instance-of v6, v2, Lorg/mozilla/javascript/ast/ArrayLiteral;

    if-eqz v6, :cond_8

    .line 1557
    move-object v6, v2

    check-cast v6, Lorg/mozilla/javascript/ast/ArrayLiteral;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getDestructuringLength()I

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v4, v6

    goto :goto_5

    .line 1607
    .end local v0    # "destructuring":I
    .end local v4    # "destructuringLen":I
    .end local v5    # "type":I
    .end local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v0

    move/from16 v3, p1

    move-object/from16 v9, p2

    move-object/from16 v14, p4

    :goto_1
    move-object/from16 v15, p5

    goto/16 :goto_c

    .line 1538
    .restart local v0    # "destructuring":I
    .restart local v4    # "destructuringLen":I
    .restart local v5    # "type":I
    :cond_3
    :goto_2
    :try_start_3
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 1539
    .local v12, "kid":Lorg/mozilla/javascript/Node;
    invoke-virtual {v12}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    .line 1540
    .local v13, "kidType":I
    if-eq v13, v8, :cond_6

    if-ne v13, v11, :cond_4

    goto :goto_3

    .line 1546
    :cond_4
    const/16 v8, 0x2c

    if-ne v13, v8, :cond_5

    .line 1547
    :try_start_4
    invoke-virtual {v12}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    move-object v8, v6

    .local v6, "lvalue":Lorg/mozilla/javascript/Node;
    goto :goto_4

    .line 1549
    .end local v6    # "lvalue":Lorg/mozilla/javascript/Node;
    :cond_5
    iget-object v8, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1550
    nop

    .line 1607
    iget-object v7, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v7}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 1550
    return-object v6

    .line 1541
    :cond_6
    :goto_3
    move v0, v13

    move v5, v13

    .line 1542
    move-object v6, v12

    .line 1543
    .restart local v6    # "lvalue":Lorg/mozilla/javascript/Node;
    const/4 v4, 0x0

    .line 1544
    :try_start_5
    instance-of v7, v12, Lorg/mozilla/javascript/ast/ArrayLiteral;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    if-eqz v7, :cond_7

    .line 1545
    :try_start_6
    move-object v7, v12

    check-cast v7, Lorg/mozilla/javascript/ast/ArrayLiteral;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getDestructuringLength()I

    move-result v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move v4, v7

    move-object v8, v6

    goto :goto_4

    .line 1544
    :cond_7
    move-object v8, v6

    .line 1552
    .end local v6    # "lvalue":Lorg/mozilla/javascript/Node;
    .end local v12    # "kid":Lorg/mozilla/javascript/Node;
    .end local v13    # "kidType":I
    .restart local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    :goto_4
    nop

    .line 1566
    :cond_8
    :goto_5
    :try_start_7
    new-instance v6, Lorg/mozilla/javascript/Node;

    const/16 v7, 0x9b

    invoke-direct {v6, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1568
    .local v6, "localBlock":Lorg/mozilla/javascript/Node;
    const/4 v7, -0x1

    if-eqz p7, :cond_9

    .line 1569
    const/16 v12, 0x40

    goto :goto_6

    .line 1570
    :cond_9
    if-eqz p8, :cond_a

    .line 1571
    const/16 v12, 0x42

    goto :goto_6

    .line 1572
    :cond_a
    if-eq v0, v7, :cond_b

    .line 1573
    const/16 v12, 0x41

    goto :goto_6

    .line 1574
    :cond_b
    const/16 v12, 0x3f

    :goto_6
    nop

    .line 1575
    .local v12, "initType":I
    new-instance v13, Lorg/mozilla/javascript/Node;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    move-object/from16 v14, p4

    :try_start_8
    invoke-direct {v13, v12, v14}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1576
    .local v13, "init":Lorg/mozilla/javascript/Node;
    const/4 v15, 0x3

    invoke-virtual {v13, v15, v6}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1577
    new-instance v9, Lorg/mozilla/javascript/Node;

    const/16 v10, 0x43

    invoke-direct {v9, v10}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1578
    .local v9, "cond":Lorg/mozilla/javascript/Node;
    invoke-virtual {v9, v15, v6}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1579
    new-instance v10, Lorg/mozilla/javascript/Node;

    const/16 v11, 0x44

    invoke-direct {v10, v11}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1580
    .local v10, "id":Lorg/mozilla/javascript/Node;
    invoke-virtual {v10, v15, v6}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1582
    new-instance v11, Lorg/mozilla/javascript/Node;

    const/16 v15, 0x8f

    invoke-direct {v11, v15}, Lorg/mozilla/javascript/Node;-><init>(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    .line 1584
    .local v11, "newBody":Lorg/mozilla/javascript/Node;
    if-eq v0, v7, :cond_f

    .line 1585
    :try_start_9
    iget-object v7, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    new-instance v15, Lorg/mozilla/javascript/IRFactory$$ExternalSyntheticLambda0;

    invoke-direct {v15, v1}, Lorg/mozilla/javascript/IRFactory$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/IRFactory;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 1586
    move/from16 v3, p1

    :try_start_a
    invoke-virtual {v7, v3, v8, v10, v15}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    .line 1587
    .local v7, "assign":Lorg/mozilla/javascript/Node;
    if-nez p7, :cond_e

    if-nez p8, :cond_e

    const/16 v15, 0x48

    if-eq v0, v15, :cond_d

    const/4 v15, 0x2

    if-eq v4, v15, :cond_c

    goto :goto_7

    :cond_c
    move/from16 v22, v0

    goto :goto_9

    .line 1592
    :cond_d
    :goto_7
    iget-object v15, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    move/from16 v22, v0

    .end local v0    # "destructuring":I
    .local v22, "destructuring":I
    const-string v0, "msg.bad.for.in.destruct"

    invoke-virtual {v15, v0}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_9

    .line 1587
    .end local v22    # "destructuring":I
    .restart local v0    # "destructuring":I
    :cond_e
    move/from16 v22, v0

    .end local v0    # "destructuring":I
    .restart local v22    # "destructuring":I
    goto :goto_9

    .line 1607
    .end local v4    # "destructuringLen":I
    .end local v5    # "type":I
    .end local v6    # "localBlock":Lorg/mozilla/javascript/Node;
    .end local v7    # "assign":Lorg/mozilla/javascript/Node;
    .end local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    .end local v9    # "cond":Lorg/mozilla/javascript/Node;
    .end local v10    # "id":Lorg/mozilla/javascript/Node;
    .end local v11    # "newBody":Lorg/mozilla/javascript/Node;
    .end local v12    # "initType":I
    .end local v13    # "init":Lorg/mozilla/javascript/Node;
    .end local v22    # "destructuring":I
    :catchall_1
    move-exception v0

    goto :goto_8

    :catchall_2
    move-exception v0

    move/from16 v3, p1

    :goto_8
    move-object/from16 v9, p2

    goto/16 :goto_1

    .line 1595
    .restart local v0    # "destructuring":I
    .restart local v4    # "destructuringLen":I
    .restart local v5    # "type":I
    .restart local v6    # "localBlock":Lorg/mozilla/javascript/Node;
    .restart local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    .restart local v9    # "cond":Lorg/mozilla/javascript/Node;
    .restart local v10    # "id":Lorg/mozilla/javascript/Node;
    .restart local v11    # "newBody":Lorg/mozilla/javascript/Node;
    .restart local v12    # "initType":I
    .restart local v13    # "init":Lorg/mozilla/javascript/Node;
    :cond_f
    move/from16 v3, p1

    move/from16 v22, v0

    .end local v0    # "destructuring":I
    .restart local v22    # "destructuring":I
    :try_start_b
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v8, v10}, Lorg/mozilla/javascript/Parser;->simpleAssignment(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v7, v0

    .line 1597
    .restart local v7    # "assign":Lorg/mozilla/javascript/Node;
    :goto_9
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v15, 0x93

    invoke-direct {v0, v15, v7}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v11, v0}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 1598
    move-object/from16 v15, p5

    :try_start_c
    invoke-virtual {v11, v15}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1600
    move-object/from16 v16, p2

    check-cast v16, Lorg/mozilla/javascript/ast/Jump;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v17, 0x1

    move-object/from16 v19, v9

    move-object/from16 v18, v11

    .end local v9    # "cond":Lorg/mozilla/javascript/Node;
    .end local v11    # "newBody":Lorg/mozilla/javascript/Node;
    .local v18, "newBody":Lorg/mozilla/javascript/Node;
    .local v19, "cond":Lorg/mozilla/javascript/Node;
    invoke-static/range {v16 .. v21}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    move-object v9, v0

    .line 1601
    .end local p2    # "loop":Lorg/mozilla/javascript/Node;
    .local v9, "loop":Lorg/mozilla/javascript/Node;
    :try_start_d
    invoke-virtual {v9, v13}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 1602
    const/16 v0, 0x87

    if-eq v5, v0, :cond_10

    const/16 v0, 0xa7

    if-ne v5, v0, :cond_11

    :cond_10
    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 1603
    :cond_11
    invoke-virtual {v6, v9}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 1605
    nop

    .line 1607
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v0}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 1605
    return-object v6

    .line 1607
    .end local v4    # "destructuringLen":I
    .end local v5    # "type":I
    .end local v6    # "localBlock":Lorg/mozilla/javascript/Node;
    .end local v7    # "assign":Lorg/mozilla/javascript/Node;
    .end local v8    # "lvalue":Lorg/mozilla/javascript/Node;
    .end local v10    # "id":Lorg/mozilla/javascript/Node;
    .end local v12    # "initType":I
    .end local v13    # "init":Lorg/mozilla/javascript/Node;
    .end local v18    # "newBody":Lorg/mozilla/javascript/Node;
    .end local v19    # "cond":Lorg/mozilla/javascript/Node;
    .end local v22    # "destructuring":I
    :catchall_3
    move-exception v0

    goto :goto_c

    .end local v9    # "loop":Lorg/mozilla/javascript/Node;
    .restart local p2    # "loop":Lorg/mozilla/javascript/Node;
    :catchall_4
    move-exception v0

    goto :goto_b

    :catchall_5
    move-exception v0

    goto :goto_a

    :catchall_6
    move-exception v0

    move/from16 v3, p1

    goto :goto_a

    :catchall_7
    move-exception v0

    move/from16 v3, p1

    move-object/from16 v14, p4

    :goto_a
    move-object/from16 v15, p5

    :goto_b
    move-object/from16 v9, p2

    .end local p2    # "loop":Lorg/mozilla/javascript/Node;
    .restart local v9    # "loop":Lorg/mozilla/javascript/Node;
    :goto_c
    iget-object v4, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v4}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 1608
    throw v0
.end method

.method private static createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p0, "cond"    # Lorg/mozilla/javascript/Node;
    .param p1, "ifTrue"    # Lorg/mozilla/javascript/Node;
    .param p2, "ifFalse"    # Lorg/mozilla/javascript/Node;
    .param p3, "lineno"    # I
    .param p4, "column"    # I

    .line 1803
    invoke-static {p0}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 1804
    .local v0, "condStatus":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1805
    return-object p1

    .line 1806
    :cond_0
    const/4 v1, -0x1

    const/16 v2, 0x8f

    if-ne v0, v1, :cond_2

    .line 1807
    if-eqz p2, :cond_1

    .line 1808
    return-object p2

    .line 1811
    :cond_1
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v2, p3, p4}, Lorg/mozilla/javascript/Node;-><init>(III)V

    return-object v1

    .line 1814
    :cond_2
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v2, p3, p4}, Lorg/mozilla/javascript/Node;-><init>(III)V

    .line 1815
    .local v1, "result":Lorg/mozilla/javascript/Node;
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1816
    .local v2, "ifNotTarget":Lorg/mozilla/javascript/Node;
    new-instance v3, Lorg/mozilla/javascript/ast/Jump;

    const/4 v4, 0x7

    invoke-direct {v3, v4, p0}, Lorg/mozilla/javascript/ast/Jump;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1817
    .local v3, "IFNE":Lorg/mozilla/javascript/ast/Jump;
    iput-object v2, v3, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1819
    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1820
    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/Node;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1822
    if-eqz p2, :cond_3

    .line 1823
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1824
    .local v4, "endTarget":Lorg/mozilla/javascript/Node;
    const/4 v5, 0x5

    invoke-static {v5, v4}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1825
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1826
    invoke-virtual {v1, p2}, Lorg/mozilla/javascript/Node;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1827
    invoke-virtual {v1, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1828
    .end local v4    # "endTarget":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 1829
    :cond_3
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1832
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 1833
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1834
    .local v4, "conditionalChild":Lorg/mozilla/javascript/Node;
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v5

    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getColumn()I

    move-result v6

    invoke-virtual {v1, v5, v6}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 1837
    .end local v4    # "conditionalChild":Lorg/mozilla/javascript/Node;
    :cond_4
    return-object v1
.end method

.method private static createIncDec(IZLorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p0, "nodeType"    # I
    .param p1, "post"    # Z
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 1947
    invoke-static {p2}, Lorg/mozilla/javascript/IRFactory;->makeReference(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object p2

    .line 1948
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 1950
    .local v0, "childType":I
    sparse-switch v0, :sswitch_data_0

    .line 1968
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1956
    :sswitch_0
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, p0, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1957
    .local v1, "n":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x0

    .line 1958
    .local v2, "incrDecrMask":I
    const/16 v3, 0x78

    if-ne p0, v3, :cond_0

    .line 1959
    or-int/lit8 v2, v2, 0x1

    .line 1961
    :cond_0
    if-eqz p1, :cond_1

    .line 1962
    or-int/lit8 v2, v2, 0x2

    .line 1964
    :cond_1
    const/16 v3, 0xd

    invoke-virtual {v1, v3, v2}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 1965
    return-object v1

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_0
        0x27 -> :sswitch_0
        0x2c -> :sswitch_0
        0x49 -> :sswitch_0
    .end sparse-switch
.end method

.method private static createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 10
    .param p0, "loop"    # Lorg/mozilla/javascript/ast/Jump;
    .param p1, "loopType"    # I
    .param p2, "body"    # Lorg/mozilla/javascript/Node;
    .param p3, "cond"    # Lorg/mozilla/javascript/Node;
    .param p4, "init"    # Lorg/mozilla/javascript/Node;
    .param p5, "incr"    # Lorg/mozilla/javascript/Node;

    .line 1473
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1474
    .local v0, "bodyTarget":Lorg/mozilla/javascript/Node;
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1475
    .local v1, "condTarget":Lorg/mozilla/javascript/Node;
    const/16 v2, 0x8d

    const/4 v3, 0x2

    if-ne p1, v3, :cond_0

    invoke-virtual {p3}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-ne v4, v2, :cond_0

    .line 1476
    new-instance v4, Lorg/mozilla/javascript/Node;

    const/16 v5, 0x32

    invoke-direct {v4, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object p3, v4

    .line 1478
    :cond_0
    new-instance v4, Lorg/mozilla/javascript/ast/Jump;

    const/4 v5, 0x6

    invoke-direct {v4, v5, p3}, Lorg/mozilla/javascript/ast/Jump;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1479
    .local v4, "IFEQ":Lorg/mozilla/javascript/ast/Jump;
    iput-object v0, v4, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1480
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 1482
    .local v5, "breakTarget":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1483
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/ast/Jump;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1484
    const/4 v6, 0x1

    if-eq p1, v6, :cond_1

    if-ne p1, v3, :cond_2

    .line 1486
    :cond_1
    new-instance v7, Lorg/mozilla/javascript/Node;

    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/Jump;->getLineno()I

    move-result v8

    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/Jump;->getColumn()I

    move-result v9

    invoke-direct {v7, v2, v8, v9}, Lorg/mozilla/javascript/Node;-><init>(III)V

    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/ast/Jump;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1488
    :cond_2
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1489
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1490
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1492
    iput-object v5, p0, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1493
    move-object v7, v1

    .line 1495
    .local v7, "continueTarget":Lorg/mozilla/javascript/Node;
    if-eq p1, v6, :cond_3

    if-ne p1, v3, :cond_7

    .line 1497
    :cond_3
    const/4 v6, 0x5

    invoke-static {v6, v1}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v6

    invoke-virtual {p0, v6}, Lorg/mozilla/javascript/ast/Jump;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 1499
    if-ne p1, v3, :cond_7

    .line 1500
    invoke-virtual {p4}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v3

    .line 1501
    .local v3, "initType":I
    const/16 v6, 0x93

    if-eq v3, v2, :cond_5

    .line 1502
    const/16 v8, 0x87

    if-eq v3, v8, :cond_4

    const/16 v8, 0xa7

    if-eq v3, v8, :cond_4

    .line 1503
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v6, p4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    move-object p4, v8

    .line 1505
    :cond_4
    invoke-virtual {p0, p4}, Lorg/mozilla/javascript/ast/Jump;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 1507
    :cond_5
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 1508
    .local v8, "incrTarget":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v8, p2}, Lorg/mozilla/javascript/ast/Jump;->addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1509
    invoke-virtual {p5}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v9

    if-eq v9, v2, :cond_6

    .line 1510
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, v6, p5}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1511
    .end local p5    # "incr":Lorg/mozilla/javascript/Node;
    .local v2, "incr":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v2, v8}, Lorg/mozilla/javascript/ast/Jump;->addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object p5, v2

    .line 1513
    .end local v2    # "incr":Lorg/mozilla/javascript/Node;
    .restart local p5    # "incr":Lorg/mozilla/javascript/Node;
    :cond_6
    move-object v7, v8

    .line 1517
    .end local v3    # "initType":I
    .end local v8    # "incrTarget":Lorg/mozilla/javascript/Node;
    :cond_7
    invoke-virtual {p0, v7}, Lorg/mozilla/javascript/ast/Jump;->setContinue(Lorg/mozilla/javascript/Node;)V

    .line 1518
    return-object p0
.end method

.method private createLoopNode(Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/ast/Scope;
    .locals 2
    .param p1, "loopLabel"    # Lorg/mozilla/javascript/Node;
    .param p2, "lineno"    # I
    .param p3, "column"    # I

    .line 1450
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v1, 0x92

    invoke-virtual {v0, v1, p2, p3}, Lorg/mozilla/javascript/Parser;->createScopeNode(III)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v0

    .line 1451
    .local v0, "result":Lorg/mozilla/javascript/ast/Scope;
    if-eqz p1, :cond_0

    .line 1452
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/Jump;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/ast/Jump;->setLoop(Lorg/mozilla/javascript/ast/Jump;)V

    .line 1454
    :cond_0
    return-object v0
.end method

.method private createMemberRefGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "target"    # Lorg/mozilla/javascript/Node;
    .param p2, "namespace"    # Ljava/lang/String;
    .param p3, "elem"    # Lorg/mozilla/javascript/Node;
    .param p4, "memberTypeFlags"    # I

    .line 2038
    const/4 v0, 0x0

    .line 2039
    .local v0, "nsNode":Lorg/mozilla/javascript/Node;
    if-eqz p2, :cond_1

    .line 2041
    const-string v1, "*"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2042
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x2f

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v0, v1

    goto :goto_0

    .line 2044
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1, p2}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 2048
    :cond_1
    :goto_0
    if-nez p1, :cond_3

    .line 2049
    if-nez p2, :cond_2

    .line 2050
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x57

    invoke-direct {v1, v2, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .local v1, "ref":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 2052
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    :cond_2
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x58

    invoke-direct {v1, v2, v0, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .restart local v1    # "ref":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 2055
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    :cond_3
    if-nez p2, :cond_4

    .line 2056
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x55

    invoke-direct {v1, v2, p1, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .restart local v1    # "ref":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 2058
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    :cond_4
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x56

    invoke-direct {v1, v2, p1, v0, p3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 2061
    .restart local v1    # "ref":Lorg/mozilla/javascript/Node;
    :goto_1
    if-eqz p4, :cond_5

    .line 2062
    const/16 v2, 0x10

    invoke-virtual {v1, v2, p4}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 2064
    :cond_5
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x49

    invoke-direct {v2, v3, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v2
.end method

.method private createPropertyGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Ljava/lang/String;II)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p1, "target"    # Lorg/mozilla/javascript/Node;
    .param p2, "namespace"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "memberTypeFlags"    # I
    .param p5, "type"    # I

    .line 1973
    const/4 v0, 0x1

    if-nez p2, :cond_7

    if-nez p4, :cond_7

    .line 1974
    if-nez p1, :cond_0

    .line 1975
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p3}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 1977
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v2, 0x21

    invoke-virtual {v1, p3, v2}, Lorg/mozilla/javascript/Parser;->checkActivationName(Ljava/lang/String;I)V

    .line 1978
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptRuntime;->isSpecialProperty(Ljava/lang/String;)Z

    move-result v1

    const/16 v3, 0x4f

    const/16 v4, 0xba

    const/16 v5, 0x1e

    if-eqz v1, :cond_4

    .line 1979
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    if-ne v1, v3, :cond_2

    .line 1985
    instance-of v1, p1, Lorg/mozilla/javascript/ast/KeywordLiteral;

    if-eqz v1, :cond_1

    .line 1988
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/KeywordLiteral;

    .line 1989
    .local v1, "oldTarget":Lorg/mozilla/javascript/ast/KeywordLiteral;
    new-instance v2, Lorg/mozilla/javascript/ast/KeywordLiteral;

    .line 1991
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/KeywordLiteral;->getPosition()I

    move-result v3

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/KeywordLiteral;->getLength()I

    move-result v6

    const/16 v7, 0x30

    invoke-direct {v2, v3, v6, v7}, Lorg/mozilla/javascript/ast/KeywordLiteral;-><init>(III)V

    move-object p1, v2

    .line 1992
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/KeywordLiteral;->getLineno()I

    move-result v2

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/KeywordLiteral;->getColumn()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    goto :goto_0

    .line 1986
    .end local v1    # "oldTarget":Lorg/mozilla/javascript/ast/KeywordLiteral;
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 1995
    :cond_2
    :goto_0
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x4d

    invoke-direct {v1, v2, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1996
    .local v1, "ref":Lorg/mozilla/javascript/Node;
    const/16 v2, 0x11

    invoke-virtual {v1, v2, p3}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1997
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x49

    invoke-direct {v2, v3, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1998
    .local v2, "getRef":Lorg/mozilla/javascript/Node;
    if-ne p5, v4, :cond_3

    .line 1999
    invoke-virtual {v1, v5, v0}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 2000
    invoke-virtual {v2, v5, v0}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 2002
    :cond_3
    return-object v2

    .line 2005
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    .end local v2    # "getRef":Lorg/mozilla/javascript/Node;
    :cond_4
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-static {p3}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    invoke-direct {v1, v2, p1, v6}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 2006
    .local v1, "node":Lorg/mozilla/javascript/Node;
    if-ne p5, v4, :cond_5

    .line 2007
    invoke-virtual {v1, v5, v0}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 2009
    :cond_5
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    if-ne v2, v3, :cond_6

    .line 2010
    const/16 v2, 0x1f

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 2012
    :cond_6
    return-object v1

    .line 2014
    .end local v1    # "node":Lorg/mozilla/javascript/Node;
    :cond_7
    invoke-static {p3}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 2015
    .local v1, "elem":Lorg/mozilla/javascript/Node;
    or-int/2addr p4, v0

    .line 2016
    invoke-direct {p0, p1, p2, v1, p4}, Lorg/mozilla/javascript/IRFactory;->createMemberRefGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private static createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p0, "string"    # Ljava/lang/String;

    .line 1376
    invoke-static {p0}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private createTryCatchFinally(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;
    .locals 21
    .param p1, "tryBlock"    # Lorg/mozilla/javascript/Node;
    .param p2, "catchBlocks"    # Lorg/mozilla/javascript/Node;
    .param p3, "finallyBlock"    # Lorg/mozilla/javascript/Node;
    .param p4, "lineno"    # I
    .param p5, "column"    # I

    .line 1627
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    const/16 v2, 0x8f

    if-eqz v1, :cond_1

    .line 1629
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v3

    if-ne v3, v2, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->hasChildren()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 1632
    .local v3, "hasFinally":Z
    :goto_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-ne v4, v2, :cond_2

    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->hasChildren()Z

    move-result v2

    if-nez v2, :cond_2

    if-nez v3, :cond_2

    .line 1633
    return-object v0

    .line 1636
    :cond_2
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Node;->hasChildren()Z

    move-result v2

    .line 1639
    .local v2, "hasCatch":Z
    if-nez v3, :cond_3

    if-nez v2, :cond_3

    .line 1641
    return-object v0

    .line 1644
    :cond_3
    new-instance v4, Lorg/mozilla/javascript/Node;

    const/16 v5, 0x9b

    invoke-direct {v4, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1645
    .local v4, "handlerBlock":Lorg/mozilla/javascript/Node;
    new-instance v6, Lorg/mozilla/javascript/ast/Jump;

    const/16 v7, 0x5a

    invoke-direct {v6, v7, v0}, Lorg/mozilla/javascript/ast/Jump;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1646
    .local v6, "pn":Lorg/mozilla/javascript/ast/Jump;
    move/from16 v7, p4

    move/from16 v8, p5

    invoke-virtual {v6, v7, v8}, Lorg/mozilla/javascript/ast/Jump;->setLineColumnNumber(II)V

    .line 1647
    const/4 v9, 0x3

    invoke-virtual {v6, v9, v4}, Lorg/mozilla/javascript/ast/Jump;->putProp(ILjava/lang/Object;)V

    .line 1649
    const/4 v10, 0x5

    if-eqz v2, :cond_7

    .line 1651
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 1652
    .local v11, "endCatch":Lorg/mozilla/javascript/Node;
    invoke-static {v10, v11}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v12

    invoke-virtual {v6, v12}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1655
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 1656
    .local v12, "catchTarget":Lorg/mozilla/javascript/Node;
    iput-object v12, v6, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 1658
    invoke-virtual {v6, v12}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1708
    new-instance v13, Lorg/mozilla/javascript/Node;

    invoke-direct {v13, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1711
    .local v13, "catchScopeBlock":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 1712
    .local v5, "cb":Lorg/mozilla/javascript/Node;
    const/4 v14, 0x0

    .line 1713
    .local v14, "hasDefault":Z
    const/4 v15, 0x0

    .line 1714
    .local v15, "scopeIndex":I
    :goto_1
    if-eqz v5, :cond_5

    .line 1715
    invoke-virtual {v5}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v10

    .local v10, "catchLineno":I
    invoke-virtual {v5}, Lorg/mozilla/javascript/Node;->getColumn()I

    move-result v9

    .line 1717
    .local v9, "catchColumn":I
    invoke-virtual {v5}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1718
    .local v0, "name":Lorg/mozilla/javascript/Node;
    move/from16 v16, v2

    .end local v2    # "hasCatch":Z
    .local v16, "hasCatch":Z
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1719
    .local v2, "cond":Lorg/mozilla/javascript/Node;
    move/from16 v17, v3

    .end local v3    # "hasFinally":Z
    .local v17, "hasFinally":Z
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 1720
    .local v3, "catchStatement":Lorg/mozilla/javascript/Node;
    invoke-virtual {v5, v0}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1721
    invoke-virtual {v5, v2}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1722
    invoke-virtual {v5, v3}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1728
    move-object/from16 v18, v5

    .end local v5    # "cb":Lorg/mozilla/javascript/Node;
    .local v18, "cb":Lorg/mozilla/javascript/Node;
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/4 v7, 0x3

    invoke-direct {v5, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1729
    const/4 v5, 0x5

    invoke-static {v5, v11}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v7

    invoke-virtual {v3, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1733
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    const/16 v7, 0x8d

    if-ne v5, v7, :cond_4

    .line 1734
    move-object v5, v3

    .line 1735
    .local v5, "condStmt":Lorg/mozilla/javascript/Node;
    const/4 v7, 0x1

    move v14, v7

    .end local v14    # "hasDefault":Z
    .local v7, "hasDefault":Z
    goto :goto_2

    .line 1737
    .end local v5    # "condStmt":Lorg/mozilla/javascript/Node;
    .end local v7    # "hasDefault":Z
    .restart local v14    # "hasDefault":Z
    :cond_4
    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v10, v9}, Lorg/mozilla/javascript/IRFactory;->createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 1742
    .restart local v5    # "condStmt":Lorg/mozilla/javascript/Node;
    :goto_2
    new-instance v7, Lorg/mozilla/javascript/Node;

    move-object/from16 v19, v2

    .end local v2    # "cond":Lorg/mozilla/javascript/Node;
    .local v19, "cond":Lorg/mozilla/javascript/Node;
    const/16 v2, 0x3e

    move-object/from16 v20, v3

    .end local v3    # "catchStatement":Lorg/mozilla/javascript/Node;
    .local v20, "catchStatement":Lorg/mozilla/javascript/Node;
    invoke-static {v4}, Lorg/mozilla/javascript/IRFactory;->createUseLocal(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-direct {v7, v2, v0, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1743
    .local v7, "catchScope":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x3

    invoke-virtual {v7, v2, v13}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1744
    const/16 v2, 0xe

    invoke-virtual {v7, v2, v15}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 1745
    invoke-virtual {v13, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1748
    nop

    .line 1750
    invoke-static {v13}, Lorg/mozilla/javascript/IRFactory;->createUseLocal(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1749
    move-object/from16 v3, p0

    invoke-direct {v3, v2, v5, v10, v9}, Lorg/mozilla/javascript/IRFactory;->createWith(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1748
    invoke-virtual {v13, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1756
    invoke-virtual/range {v18 .. v18}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1757
    .end local v18    # "cb":Lorg/mozilla/javascript/Node;
    .local v2, "cb":Lorg/mozilla/javascript/Node;
    nop

    .end local v0    # "name":Lorg/mozilla/javascript/Node;
    .end local v5    # "condStmt":Lorg/mozilla/javascript/Node;
    .end local v7    # "catchScope":Lorg/mozilla/javascript/Node;
    .end local v9    # "catchColumn":I
    .end local v10    # "catchLineno":I
    .end local v19    # "cond":Lorg/mozilla/javascript/Node;
    .end local v20    # "catchStatement":Lorg/mozilla/javascript/Node;
    add-int/lit8 v15, v15, 0x1

    .line 1758
    move-object/from16 v0, p1

    move/from16 v7, p4

    move-object v5, v2

    move/from16 v2, v16

    move/from16 v3, v17

    const/4 v9, 0x3

    const/4 v10, 0x5

    goto/16 :goto_1

    .line 1759
    .end local v16    # "hasCatch":Z
    .end local v17    # "hasFinally":Z
    .local v2, "hasCatch":Z
    .local v3, "hasFinally":Z
    .local v5, "cb":Lorg/mozilla/javascript/Node;
    :cond_5
    move/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v18, v5

    move-object/from16 v3, p0

    .end local v2    # "hasCatch":Z
    .end local v3    # "hasFinally":Z
    .end local v5    # "cb":Lorg/mozilla/javascript/Node;
    .restart local v16    # "hasCatch":Z
    .restart local v17    # "hasFinally":Z
    .restart local v18    # "cb":Lorg/mozilla/javascript/Node;
    invoke-virtual {v6, v13}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1760
    if-nez v14, :cond_6

    .line 1762
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x38

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1763
    .local v0, "rethrow":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x3

    invoke-virtual {v0, v2, v4}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1764
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1767
    .end local v0    # "rethrow":Lorg/mozilla/javascript/Node;
    :cond_6
    invoke-virtual {v6, v11}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    goto :goto_3

    .line 1649
    .end local v11    # "endCatch":Lorg/mozilla/javascript/Node;
    .end local v12    # "catchTarget":Lorg/mozilla/javascript/Node;
    .end local v13    # "catchScopeBlock":Lorg/mozilla/javascript/Node;
    .end local v14    # "hasDefault":Z
    .end local v15    # "scopeIndex":I
    .end local v16    # "hasCatch":Z
    .end local v17    # "hasFinally":Z
    .end local v18    # "cb":Lorg/mozilla/javascript/Node;
    .restart local v2    # "hasCatch":Z
    .restart local v3    # "hasFinally":Z
    :cond_7
    move/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v3, p0

    .line 1770
    .end local v2    # "hasCatch":Z
    .end local v3    # "hasFinally":Z
    .restart local v16    # "hasCatch":Z
    .restart local v17    # "hasFinally":Z
    :goto_3
    if-eqz v17, :cond_8

    .line 1771
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1772
    .local v0, "finallyTarget":Lorg/mozilla/javascript/Node;
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/Jump;->setFinally(Lorg/mozilla/javascript/Node;)V

    .line 1775
    const/16 v2, 0x95

    invoke-static {v2, v0}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v2

    invoke-virtual {v6, v2}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1778
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1779
    .local v2, "finallyEnd":Lorg/mozilla/javascript/Node;
    const/4 v5, 0x5

    invoke-static {v5, v2}, Lorg/mozilla/javascript/IRFactory;->makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;

    move-result-object v5

    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1781
    invoke-virtual {v6, v0}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1782
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v7, 0x8a

    invoke-direct {v5, v7, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1783
    .local v5, "fBlock":Lorg/mozilla/javascript/Node;
    const/4 v7, 0x3

    invoke-virtual {v5, v7, v4}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 1784
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1786
    invoke-virtual {v6, v2}, Lorg/mozilla/javascript/ast/Jump;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1788
    .end local v0    # "finallyTarget":Lorg/mozilla/javascript/Node;
    .end local v2    # "finallyEnd":Lorg/mozilla/javascript/Node;
    .end local v5    # "fBlock":Lorg/mozilla/javascript/Node;
    :cond_8
    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1789
    return-object v4
.end method

.method private static createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p0, "nodeType"    # I
    .param p1, "child"    # Lorg/mozilla/javascript/Node;

    .line 1851
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 1852
    .local v0, "childType":I
    const/16 v1, 0x32

    const/16 v2, 0x2c

    const/16 v3, 0x2d

    const/4 v4, 0x1

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_4

    .line 1882
    :pswitch_1
    if-ne v0, v2, :cond_8

    .line 1883
    const/16 v1, 0x97

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 1884
    return-object p1

    .line 1856
    :pswitch_2
    if-ne v0, v2, :cond_0

    .line 1859
    const/16 v1, 0x36

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 1860
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1861
    .local v1, "right":Lorg/mozilla/javascript/Node;
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, p0, p1, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1862
    .end local v1    # "right":Lorg/mozilla/javascript/Node;
    .local v2, "n":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .end local v2    # "n":Lorg/mozilla/javascript/Node;
    :cond_0
    const/16 v2, 0x21

    if-eq v0, v2, :cond_3

    const/16 v2, 0x27

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 1868
    :cond_1
    const/16 v2, 0x49

    if-ne v0, v2, :cond_2

    .line 1869
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1870
    .local v1, "ref":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1871
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x4b

    invoke-direct {v2, v3, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1872
    .end local v1    # "ref":Lorg/mozilla/javascript/Node;
    .restart local v2    # "n":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 1874
    .end local v2    # "n":Lorg/mozilla/javascript/Node;
    :cond_2
    new-instance v2, Lorg/mozilla/javascript/Node;

    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-direct {v3, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-direct {v2, p0, v3, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .restart local v2    # "n":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 1863
    .end local v2    # "n":Lorg/mozilla/javascript/Node;
    :cond_3
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1864
    .local v1, "left":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1865
    .local v2, "right":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1866
    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 1867
    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-direct {v3, p0, v1, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v2, v3

    .line 1868
    .end local v1    # "left":Lorg/mozilla/javascript/Node;
    .local v2, "n":Lorg/mozilla/javascript/Node;
    nop

    .line 1876
    :goto_1
    const/4 v1, 0x0

    const/16 v3, 0x1f

    invoke-virtual {p1, v3, v1}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v1

    if-ne v1, v4, :cond_4

    .line 1877
    invoke-virtual {v2, v3, v4}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 1879
    :cond_4
    return-object v2

    .line 1895
    .end local v2    # "n":Lorg/mozilla/javascript/Node;
    :pswitch_3
    if-ne v0, v3, :cond_8

    .line 1896
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v1

    neg-double v1, v1

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 1897
    return-object p1

    .line 1888
    :pswitch_4
    if-ne v0, v3, :cond_8

    .line 1889
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v1

    .line 1890
    .local v1, "value":I
    not-int v2, v1

    int-to-double v2, v2

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/javascript/Node;->setDouble(D)V

    .line 1891
    return-object p1

    .line 1902
    .end local v1    # "value":I
    :pswitch_5
    invoke-static {p1}, Lorg/mozilla/javascript/IRFactory;->isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I

    move-result v2

    .line 1903
    .local v2, "status":I
    if-eqz v2, :cond_8

    .line 1905
    if-ne v2, v4, :cond_5

    .line 1906
    const/16 v3, 0x31

    .local v3, "type":I
    goto :goto_2

    .line 1908
    .end local v3    # "type":I
    :cond_5
    const/16 v3, 0x32

    .line 1910
    .restart local v3    # "type":I
    :goto_2
    if-eq v0, v1, :cond_7

    const/16 v1, 0x31

    if-ne v0, v1, :cond_6

    goto :goto_3

    .line 1914
    :cond_6
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    return-object v1

    .line 1911
    :cond_7
    :goto_3
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 1912
    return-object p1

    .line 1919
    .end local v2    # "status":I
    .end local v3    # "type":I
    :cond_8
    :goto_4
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x1a
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static createUseLocal(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p0, "localBlock"    # Lorg/mozilla/javascript/Node;

    .line 2308
    const/16 v0, 0x9b

    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 2309
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x3b

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 2310
    .local v0, "result":Lorg/mozilla/javascript/Node;
    const/4 v1, 0x3

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 2311
    return-object v0

    .line 2308
    .end local v0    # "result":Lorg/mozilla/javascript/Node;
    :cond_0
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method private createWith(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "obj"    # Lorg/mozilla/javascript/Node;
    .param p2, "body"    # Lorg/mozilla/javascript/Node;
    .param p3, "lineno"    # I
    .param p4, "column"    # I

    .line 1793
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 1794
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x8f

    invoke-direct {v0, v1, p3, p4}, Lorg/mozilla/javascript/Node;-><init>(III)V

    .line 1795
    .local v0, "result":Lorg/mozilla/javascript/Node;
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1796
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x88

    invoke-direct {v1, v2, p2, p3, p4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    .line 1797
    .local v1, "bodyNode":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Node;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1798
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1799
    return-object v0
.end method

.method private genExprTransformHelper(Lorg/mozilla/javascript/ast/GeneratorExpression;)Lorg/mozilla/javascript/Node;
    .locals 21
    .param p1, "node"    # Lorg/mozilla/javascript/ast/GeneratorExpression;

    .line 756
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getLineno()I

    move-result v10

    .local v10, "lineno":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getColumn()I

    move-result v11

    .line 757
    .local v11, "column":I
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getResult()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 759
    .local v0, "expr":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getLoops()Ljava/util/List;

    move-result-object v12

    .line 760
    .local v12, "loops":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;>;"
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    .line 763
    .local v13, "numLoops":I
    new-array v14, v13, [Lorg/mozilla/javascript/Node;

    .line 764
    .local v14, "iterators":[Lorg/mozilla/javascript/Node;
    new-array v15, v13, [Lorg/mozilla/javascript/Node;

    .line 766
    .local v15, "iteratedObjs":[Lorg/mozilla/javascript/Node;
    const/4 v2, 0x0

    move v3, v2

    move-object v2, v0

    .end local v0    # "expr":Lorg/mozilla/javascript/Node;
    .local v2, "expr":Lorg/mozilla/javascript/Node;
    .local v3, "i":I
    :goto_0
    if-ge v3, v13, :cond_1

    .line 767
    invoke-interface {v12, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;

    .line 769
    .local v4, "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->getIterator()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v5

    .line 770
    .local v5, "iter":Lorg/mozilla/javascript/ast/AstNode;
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 772
    const/4 v0, 0x0

    .line 773
    .local v0, "name":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v6

    const/16 v7, 0x2c

    const/4 v8, 0x0

    if-ne v6, v7, :cond_0

    .line 774
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/AstNode;->getString()Ljava/lang/String;

    move-result-object v6

    .end local v0    # "name":Ljava/lang/String;
    .local v6, "name":Ljava/lang/String;
    goto :goto_1

    .line 777
    .end local v6    # "name":Ljava/lang/String;
    .restart local v0    # "name":Ljava/lang/String;
    :cond_0
    iget-object v6, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v6, v6, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v6

    .line 778
    .end local v0    # "name":Ljava/lang/String;
    .restart local v6    # "name":Ljava/lang/String;
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v7, 0x60

    invoke-virtual {v0, v7, v6, v8}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 779
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 782
    invoke-virtual {v0, v6}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    const/16 v7, 0x63

    invoke-direct {v1, v7, v5, v0}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 780
    const/16 v7, 0x62

    invoke-static {v7, v0, v2}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v2, v0

    .line 785
    :goto_1
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v6}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 788
    .local v0, "init":Lorg/mozilla/javascript/Node;
    iget-object v7, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v9, 0xa7

    invoke-virtual {v7, v9, v6, v8}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 789
    aput-object v0, v14, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 791
    .end local v0    # "init":Lorg/mozilla/javascript/Node;
    .end local v6    # "name":Ljava/lang/String;
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v0}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 792
    nop

    .line 794
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->getIteratedObject()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    aput-object v0, v15, v3

    .line 766
    .end local v4    # "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    .end local v5    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 791
    .restart local v4    # "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    .restart local v5    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_0
    move-exception v0

    iget-object v6, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v6}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 792
    throw v0

    .line 798
    .end local v3    # "i":I
    .end local v4    # "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    .end local v5    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getLineno()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getColumn()I

    move-result v4

    const/16 v5, 0x4e

    invoke-direct {v0, v5, v2, v3, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    move-object v3, v0

    .line 800
    .local v3, "yield":Lorg/mozilla/javascript/Node;
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v4, 0x93

    invoke-direct {v0, v4, v3, v10, v11}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    .line 802
    .local v0, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getFilter()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 803
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getFilter()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {v1, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-static {v4, v0, v5, v10, v11}, Lorg/mozilla/javascript/IRFactory;->createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 807
    :cond_2
    const/4 v4, 0x0

    .line 809
    .local v4, "pushed":I
    add-int/lit8 v6, v13, -0x1

    move/from16 v20, v6

    move-object v6, v0

    move/from16 v0, v20

    .local v0, "i":I
    .local v6, "body":Lorg/mozilla/javascript/Node;
    :goto_2
    if-ltz v0, :cond_4

    .line 810
    :try_start_1
    invoke-interface {v12, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;

    .line 811
    .local v7, "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    nop

    .line 814
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->getLineno()I

    move-result v8

    .line 815
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->getColumn()I

    move-result v9

    .line 812
    invoke-direct {v1, v5, v8, v9}, Lorg/mozilla/javascript/IRFactory;->createLoopNode(Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v8

    .line 816
    .local v8, "loop":Lorg/mozilla/javascript/ast/Scope;
    iget-object v9, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v9, v8}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 817
    add-int/lit8 v16, v4, 0x1

    .line 818
    .end local v4    # "pushed":I
    .local v16, "pushed":I
    :try_start_2
    aget-object v4, v14, v0

    move-object v9, v5

    aget-object v5, v15, v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 826
    move-object/from16 v17, v3

    move-object v3, v8

    .end local v8    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .local v3, "loop":Lorg/mozilla/javascript/ast/Scope;
    .local v17, "yield":Lorg/mozilla/javascript/Node;
    :try_start_3
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->isForEach()Z

    move-result v8

    .line 827
    move-object/from16 v18, v9

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;->isForOf()Z

    move-result v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 819
    move-object/from16 v19, v2

    .end local v2    # "expr":Lorg/mozilla/javascript/Node;
    .local v19, "expr":Lorg/mozilla/javascript/Node;
    const/16 v2, 0xa7

    :try_start_4
    invoke-direct/range {v1 .. v9}, Lorg/mozilla/javascript/IRFactory;->createForIn(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;ZZ)Lorg/mozilla/javascript/Node;

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v6, v2

    .line 809
    .end local v3    # "loop":Lorg/mozilla/javascript/ast/Scope;
    .end local v7    # "acl":Lorg/mozilla/javascript/ast/GeneratorExpressionLoop;
    add-int/lit8 v0, v0, -0x1

    move/from16 v4, v16

    move-object/from16 v3, v17

    move-object/from16 v5, v18

    move-object/from16 v2, v19

    goto :goto_2

    .line 830
    .end local v0    # "i":I
    :catchall_1
    move-exception v0

    move/from16 v4, v16

    goto :goto_3

    .end local v19    # "expr":Lorg/mozilla/javascript/Node;
    .restart local v2    # "expr":Lorg/mozilla/javascript/Node;
    :catchall_2
    move-exception v0

    move-object/from16 v19, v2

    move/from16 v4, v16

    .end local v2    # "expr":Lorg/mozilla/javascript/Node;
    .restart local v19    # "expr":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .end local v17    # "yield":Lorg/mozilla/javascript/Node;
    .end local v19    # "expr":Lorg/mozilla/javascript/Node;
    .restart local v2    # "expr":Lorg/mozilla/javascript/Node;
    .local v3, "yield":Lorg/mozilla/javascript/Node;
    :catchall_3
    move-exception v0

    move-object/from16 v19, v2

    move-object/from16 v17, v3

    move/from16 v4, v16

    .end local v2    # "expr":Lorg/mozilla/javascript/Node;
    .end local v3    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v17    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v19    # "expr":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .end local v16    # "pushed":I
    .end local v17    # "yield":Lorg/mozilla/javascript/Node;
    .end local v19    # "expr":Lorg/mozilla/javascript/Node;
    .restart local v2    # "expr":Lorg/mozilla/javascript/Node;
    .restart local v3    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v4    # "pushed":I
    :catchall_4
    move-exception v0

    move-object/from16 v19, v2

    move-object/from16 v17, v3

    .end local v2    # "expr":Lorg/mozilla/javascript/Node;
    .end local v3    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v17    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v19    # "expr":Lorg/mozilla/javascript/Node;
    :goto_3
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_4
    if-ge v2, v4, :cond_3

    .line 831
    iget-object v3, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v3}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 830
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 833
    .end local v2    # "i":I
    :cond_3
    throw v0

    .line 809
    .end local v17    # "yield":Lorg/mozilla/javascript/Node;
    .end local v19    # "expr":Lorg/mozilla/javascript/Node;
    .restart local v0    # "i":I
    .local v2, "expr":Lorg/mozilla/javascript/Node;
    .restart local v3    # "yield":Lorg/mozilla/javascript/Node;
    :cond_4
    move-object/from16 v19, v2

    move-object/from16 v17, v3

    .line 830
    .end local v0    # "i":I
    .end local v2    # "expr":Lorg/mozilla/javascript/Node;
    .end local v3    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v17    # "yield":Lorg/mozilla/javascript/Node;
    .restart local v19    # "expr":Lorg/mozilla/javascript/Node;
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_5
    if-ge v0, v4, :cond_5

    .line 831
    iget-object v2, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 830
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 833
    .end local v0    # "i":I
    :cond_5
    nop

    .line 835
    return-object v6
.end method

.method private static initFunction(Lorg/mozilla/javascript/ast/FunctionNode;ILorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p0, "fnNode"    # Lorg/mozilla/javascript/ast/FunctionNode;
    .param p1, "functionIndex"    # I
    .param p2, "statements"    # Lorg/mozilla/javascript/Node;
    .param p3, "functionType"    # I

    .line 1401
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionType(I)V

    .line 1402
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/ast/FunctionNode;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1404
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionCount()I

    move-result v0

    .line 1405
    .local v0, "functionCount":I
    if-eqz v0, :cond_0

    .line 1407
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRequiresActivation()V

    .line 1410
    :cond_0
    const/4 v1, 0x2

    const/16 v2, 0x7a

    if-ne p3, v1, :cond_1

    .line 1411
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    .line 1412
    .local v1, "name":Lorg/mozilla/javascript/ast/Name;
    if-eqz v1, :cond_1

    .line 1413
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->length()I

    move-result v3

    if-eqz v3, :cond_1

    .line 1414
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->getSymbol(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Symbol;

    move-result-object v3

    if-nez v3, :cond_1

    .line 1422
    new-instance v3, Lorg/mozilla/javascript/ast/Symbol;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lorg/mozilla/javascript/ast/Symbol;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/ast/FunctionNode;->putSymbol(Lorg/mozilla/javascript/ast/Symbol;)V

    .line 1423
    new-instance v3, Lorg/mozilla/javascript/Node;

    new-instance v4, Lorg/mozilla/javascript/Node;

    .line 1428
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x36

    invoke-static {v6, v5}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    new-instance v6, Lorg/mozilla/javascript/Node;

    const/16 v7, 0x45

    invoke-direct {v6, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    const/16 v7, 0x8

    invoke-direct {v4, v7, v5, v6}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    const/16 v5, 0x93

    invoke-direct {v3, v5, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1430
    .local v3, "setFn":Lorg/mozilla/javascript/Node;
    invoke-virtual {p2, v3}, Lorg/mozilla/javascript/Node;->addChildrenToFront(Lorg/mozilla/javascript/Node;)V

    .line 1435
    .end local v1    # "name":Lorg/mozilla/javascript/ast/Name;
    .end local v3    # "setFn":Lorg/mozilla/javascript/Node;
    :cond_1
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1436
    .local v1, "lastStmt":Lorg/mozilla/javascript/Node;
    const/4 v3, 0x4

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-eq v4, v3, :cond_3

    .line 1437
    :cond_2
    new-instance v4, Lorg/mozilla/javascript/Node;

    invoke-direct {v4, v3}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-virtual {p2, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1440
    :cond_3
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1441
    .local v2, "result":Lorg/mozilla/javascript/Node;
    const/4 v3, 0x1

    invoke-virtual {v2, v3, p1}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 1442
    return-object v2
.end method

.method private static isAlwaysDefinedBoolean(Lorg/mozilla/javascript/Node;)I
    .locals 7
    .param p0, "node"    # Lorg/mozilla/javascript/Node;

    .line 2338
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    packed-switch v0, :pswitch_data_0

    .line 2353
    :pswitch_0
    const/4 v0, 0x0

    return v0

    .line 2343
    :pswitch_1
    return v1

    .line 2341
    :pswitch_2
    return v2

    .line 2346
    :pswitch_3
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getDouble()D

    move-result-wide v3

    .line 2347
    .local v3, "num":D
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_0

    const-wide/16 v5, 0x0

    cmpl-double v0, v3, v5

    if-eqz v0, :cond_0

    .line 2348
    return v1

    .line 2350
    :cond_0
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x2d
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static makeJump(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/ast/Jump;
    .locals 1
    .param p0, "type"    # I
    .param p1, "target"    # Lorg/mozilla/javascript/Node;

    .line 2315
    new-instance v0, Lorg/mozilla/javascript/ast/Jump;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/ast/Jump;-><init>(I)V

    .line 2316
    .local v0, "n":Lorg/mozilla/javascript/ast/Jump;
    iput-object p1, v0, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 2317
    return-object v0
.end method

.method private static makeReference(Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p0, "node"    # Lorg/mozilla/javascript/Node;

    .line 2321
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 2322
    .local v0, "type":I
    sparse-switch v0, :sswitch_data_0

    .line 2333
    const/4 v1, 0x0

    return-object v1

    .line 2329
    :sswitch_0
    const/16 v1, 0x4c

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 2330
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x49

    invoke-direct {v1, v2, p0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v1

    .line 2327
    :sswitch_1
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x21 -> :sswitch_1
        0x27 -> :sswitch_1
        0x2b -> :sswitch_0
        0x2c -> :sswitch_1
        0x49 -> :sswitch_1
    .end sparse-switch
.end method

.method private propagateSuperFromLhs(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "result"    # Lorg/mozilla/javascript/Node;
    .param p2, "left"    # Lorg/mozilla/javascript/Node;

    .line 2301
    const/4 v0, 0x0

    const/16 v1, 0x1f

    invoke-virtual {p2, v1, v0}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 2302
    invoke-virtual {p1, v1, v2}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 2304
    :cond_0
    return-object p1
.end method

.method private transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 145
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 232
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ExpressionStatement;

    if-eqz v0, :cond_2

    .line 233
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ExpressionStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformExprStmt(Lorg/mozilla/javascript/ast/ExpressionStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 179
    :sswitch_0
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ElementGet;

    if-eqz v0, :cond_0

    .line 180
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ElementGet;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformElementGet(Lorg/mozilla/javascript/ast/ElementGet;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 182
    :cond_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformPropertyGet(Lorg/mozilla/javascript/ast/PropertyGet;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 209
    :sswitch_1
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformTemplateLiteralCall(Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 207
    :sswitch_2
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/TemplateLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformTemplateLiteral(Lorg/mozilla/javascript/ast/TemplateLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 173
    :sswitch_3
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/GeneratorExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformGenExpr(Lorg/mozilla/javascript/ast/GeneratorExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 147
    :sswitch_4
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ArrayComprehension;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformArrayComp(Lorg/mozilla/javascript/ast/ArrayComprehension;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 215
    :sswitch_5
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformScript(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 153
    :sswitch_6
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transformBlock(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 164
    :sswitch_7
    return-object p1

    .line 227
    :sswitch_8
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/WithStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformWith(Lorg/mozilla/javascript/ast/WithStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 159
    :sswitch_9
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ContinueStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformContinue(Lorg/mozilla/javascript/ast/ContinueStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 155
    :sswitch_a
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/BreakStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformBreak(Lorg/mozilla/javascript/ast/BreakStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 166
    :sswitch_b
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ForInLoop;

    if-eqz v0, :cond_1

    .line 167
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ForInLoop;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformForInLoop(Lorg/mozilla/javascript/ast/ForInLoop;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 169
    :cond_1
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ForLoop;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformForLoop(Lorg/mozilla/javascript/ast/ForLoop;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 161
    :sswitch_c
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/DoLoop;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformDoLoop(Lorg/mozilla/javascript/ast/DoLoop;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 225
    :sswitch_d
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/WhileLoop;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformWhileLoop(Lorg/mozilla/javascript/ast/WhileLoop;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 219
    :sswitch_e
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/SwitchStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformSwitch(Lorg/mozilla/javascript/ast/SwitchStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 187
    :sswitch_f
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/IfStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformIf(Lorg/mozilla/javascript/ast/IfStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 171
    :sswitch_10
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformFunction(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 185
    :sswitch_11
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ConditionalExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformCondExpr(Lorg/mozilla/javascript/ast/ConditionalExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 223
    :sswitch_12
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/TryStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformTry(Lorg/mozilla/javascript/ast/TryStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 151
    :sswitch_13
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/BigIntLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformBigInt(Lorg/mozilla/javascript/ast/BigIntLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 196
    :sswitch_14
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Parser;->setRequiresActivation()V

    .line 197
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transformLiteral(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 230
    :sswitch_15
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/Yield;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformYield(Lorg/mozilla/javascript/ast/Yield;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 205
    :sswitch_16
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ObjectLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformObjectLiteral(Lorg/mozilla/javascript/ast/ObjectLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 149
    :sswitch_17
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ArrayLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformArrayLiteral(Lorg/mozilla/javascript/ast/ArrayLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 221
    :sswitch_18
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ThrowStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformThrow(Lorg/mozilla/javascript/ast/ThrowStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 211
    :sswitch_19
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/RegExpLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformRegExp(Lorg/mozilla/javascript/ast/RegExpLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 194
    :sswitch_1a
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transformLiteral(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 217
    :sswitch_1b
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/StringLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformString(Lorg/mozilla/javascript/ast/StringLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 201
    :sswitch_1c
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/NumberLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformNumber(Lorg/mozilla/javascript/ast/NumberLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 199
    :sswitch_1d
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformName(Lorg/mozilla/javascript/ast/Name;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 157
    :sswitch_1e
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionCall;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformFunctionCall(Lorg/mozilla/javascript/ast/FunctionCall;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 175
    :sswitch_1f
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ElementGet;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformElementGet(Lorg/mozilla/javascript/ast/ElementGet;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 177
    :sswitch_20
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformPropertyGet(Lorg/mozilla/javascript/ast/PropertyGet;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 203
    :sswitch_21
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/NewExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformNewExpr(Lorg/mozilla/javascript/ast/NewExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 213
    :sswitch_22
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ReturnStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformReturn(Lorg/mozilla/javascript/ast/ReturnStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 235
    :cond_2
    instance-of v0, p1, Lorg/mozilla/javascript/ast/Assignment;

    if-eqz v0, :cond_3

    .line 236
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/Assignment;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformAssignment(Lorg/mozilla/javascript/ast/Assignment;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 238
    :cond_3
    instance-of v0, p1, Lorg/mozilla/javascript/ast/UnaryExpression;

    if-eqz v0, :cond_4

    .line 239
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/UnaryExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformUnary(Lorg/mozilla/javascript/ast/UnaryExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 241
    :cond_4
    instance-of v0, p1, Lorg/mozilla/javascript/ast/UpdateExpression;

    if-eqz v0, :cond_5

    .line 242
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/UpdateExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformUpdate(Lorg/mozilla/javascript/ast/UpdateExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 244
    :cond_5
    instance-of v0, p1, Lorg/mozilla/javascript/ast/XmlMemberGet;

    if-eqz v0, :cond_6

    .line 245
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/XmlMemberGet;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformXmlMemberGet(Lorg/mozilla/javascript/ast/XmlMemberGet;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 247
    :cond_6
    instance-of v0, p1, Lorg/mozilla/javascript/ast/InfixExpression;

    if-eqz v0, :cond_7

    .line 248
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/InfixExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformInfix(Lorg/mozilla/javascript/ast/InfixExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 250
    :cond_7
    instance-of v0, p1, Lorg/mozilla/javascript/ast/VariableDeclaration;

    if-eqz v0, :cond_8

    .line 251
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/VariableDeclaration;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformVariables(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 253
    :cond_8
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    if-eqz v0, :cond_9

    .line 254
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformParenExpr(Lorg/mozilla/javascript/ast/ParenthesizedExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 256
    :cond_9
    instance-of v0, p1, Lorg/mozilla/javascript/ast/ComputedPropertyKey;

    if-eqz v0, :cond_a

    .line 257
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/ComputedPropertyKey;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformComputedPropertyKey(Lorg/mozilla/javascript/ast/ComputedPropertyKey;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 259
    :cond_a
    instance-of v0, p1, Lorg/mozilla/javascript/ast/LabeledStatement;

    if-eqz v0, :cond_b

    .line 260
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/LabeledStatement;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformLabeledStatement(Lorg/mozilla/javascript/ast/LabeledStatement;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 262
    :cond_b
    instance-of v0, p1, Lorg/mozilla/javascript/ast/LetNode;

    if-eqz v0, :cond_c

    .line 263
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/LetNode;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformLetNode(Lorg/mozilla/javascript/ast/LetNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 265
    :cond_c
    instance-of v0, p1, Lorg/mozilla/javascript/ast/XmlRef;

    if-eqz v0, :cond_d

    .line 266
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/XmlRef;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformXmlRef(Lorg/mozilla/javascript/ast/XmlRef;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 268
    :cond_d
    instance-of v0, p1, Lorg/mozilla/javascript/ast/XmlLiteral;

    if-eqz v0, :cond_e

    .line 269
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/XmlLiteral;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformXmlLiteral(Lorg/mozilla/javascript/ast/XmlLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 271
    :cond_e
    instance-of v0, p1, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    if-eqz v0, :cond_f

    .line 272
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformGeneratorMethodDefinition(Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 274
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t transform: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_22
        0x1e -> :sswitch_21
        0x21 -> :sswitch_20
        0x27 -> :sswitch_1f
        0x2b -> :sswitch_1e
        0x2c -> :sswitch_1d
        0x2d -> :sswitch_1c
        0x2e -> :sswitch_1b
        0x2f -> :sswitch_1a
        0x30 -> :sswitch_1a
        0x31 -> :sswitch_1a
        0x32 -> :sswitch_1a
        0x35 -> :sswitch_19
        0x37 -> :sswitch_18
        0x47 -> :sswitch_17
        0x48 -> :sswitch_16
        0x4e -> :sswitch_15
        0x4f -> :sswitch_14
        0x59 -> :sswitch_13
        0x5a -> :sswitch_12
        0x73 -> :sswitch_11
        0x7a -> :sswitch_10
        0x7d -> :sswitch_f
        0x7f -> :sswitch_e
        0x82 -> :sswitch_d
        0x83 -> :sswitch_c
        0x84 -> :sswitch_b
        0x85 -> :sswitch_a
        0x86 -> :sswitch_9
        0x88 -> :sswitch_8
        0x8d -> :sswitch_7
        0x8f -> :sswitch_6
        0x96 -> :sswitch_5
        0xab -> :sswitch_4
        0xae -> :sswitch_1a
        0xaf -> :sswitch_7
        0xb0 -> :sswitch_3
        0xb3 -> :sswitch_15
        0xb4 -> :sswitch_2
        0xb7 -> :sswitch_1
        0xba -> :sswitch_0
    .end sparse-switch
.end method

.method private transformArrayComp(Lorg/mozilla/javascript/ast/ArrayComprehension;)Lorg/mozilla/javascript/Node;
    .locals 9
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ArrayComprehension;

    .line 299
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getLineno()I

    move-result v0

    .local v0, "lineno":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayComprehension;->getColumn()I

    move-result v1

    .line 300
    .local v1, "column":I
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v3, 0xab

    invoke-virtual {v2, v3, v0, v1}, Lorg/mozilla/javascript/Parser;->createScopeNode(III)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v2

    .line 301
    .local v2, "scopeNode":Lorg/mozilla/javascript/ast/Scope;
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v3, v3, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v3

    .line 302
    .local v3, "arrayName":Ljava/lang/String;
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 304
    :try_start_0
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v4, p1}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 306
    :try_start_1
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const/16 v5, 0xa7

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v3, v6}, Lorg/mozilla/javascript/Parser;->defineSymbol(ILjava/lang/String;Z)V

    .line 307
    new-instance v4, Lorg/mozilla/javascript/Node;

    const/16 v5, 0x8f

    invoke-direct {v4, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 308
    .local v4, "block":Lorg/mozilla/javascript/Node;
    invoke-virtual {v4, v0, v1}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 309
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const-string v6, "Array"

    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    const/16 v6, 0x1e

    invoke-direct {p0, v6, v5}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 310
    .local v5, "newArray":Lorg/mozilla/javascript/Node;
    new-instance v6, Lorg/mozilla/javascript/Node;

    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 314
    invoke-virtual {v7, v3}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    .line 313
    const/16 v8, 0x63

    invoke-direct {p0, v8, v7, v5}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    const/16 v8, 0x93

    invoke-direct {v6, v8, v7, v0, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    .line 317
    .local v6, "init":Lorg/mozilla/javascript/Node;
    invoke-virtual {v4, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 318
    invoke-direct {p0, p1, v3}, Lorg/mozilla/javascript/IRFactory;->arrayCompTransformHelper(Lorg/mozilla/javascript/ast/ArrayComprehension;Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    invoke-virtual {v4, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 319
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/ast/Scope;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 320
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v7, v3}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    invoke-virtual {v2, v7}, Lorg/mozilla/javascript/ast/Scope;->addChildToBack(Lorg/mozilla/javascript/Node;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 321
    nop

    .line 323
    :try_start_2
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v7}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 326
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v7}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 321
    return-object v2

    .line 323
    .end local v4    # "block":Lorg/mozilla/javascript/Node;
    .end local v5    # "newArray":Lorg/mozilla/javascript/Node;
    .end local v6    # "init":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v4

    :try_start_3
    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v5}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 324
    nop

    .end local v0    # "lineno":I
    .end local v1    # "column":I
    .end local v2    # "scopeNode":Lorg/mozilla/javascript/ast/Scope;
    .end local v3    # "arrayName":Ljava/lang/String;
    .end local p1    # "node":Lorg/mozilla/javascript/ast/ArrayComprehension;
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 326
    .restart local v0    # "lineno":I
    .restart local v1    # "column":I
    .restart local v2    # "scopeNode":Lorg/mozilla/javascript/ast/Scope;
    .restart local v3    # "arrayName":Ljava/lang/String;
    .restart local p1    # "node":Lorg/mozilla/javascript/ast/ArrayComprehension;
    :catchall_1
    move-exception v4

    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v5}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 327
    throw v4
.end method

.method private transformArrayLiteral(Lorg/mozilla/javascript/ast/ArrayLiteral;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ArrayLiteral;

    .line 421
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayLiteral;->isDestructuring()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 422
    return-object p1

    .line 424
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getElements()Ljava/util/List;

    move-result-object v0

    .line 425
    .local v0, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x47

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 426
    .local v1, "array":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x0

    .line 427
    .local v2, "skipIndexes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 428
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/AstNode;

    .line 429
    .local v4, "elem":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v5

    const/16 v6, 0x8d

    if-eq v5, v6, :cond_1

    .line 430
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    goto :goto_1

    .line 432
    :cond_1
    if-nez v2, :cond_2

    .line 433
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v5

    .line 435
    :cond_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 427
    .end local v4    # "elem":Lorg/mozilla/javascript/ast/AstNode;
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 438
    .end local v3    # "i":I
    :cond_3
    const/16 v3, 0x15

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ArrayLiteral;->getDestructuringLength()I

    move-result v4

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 439
    if-eqz v2, :cond_5

    .line 440
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [I

    .line 441
    .local v3, "skips":[I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 442
    .end local v4    # "i":I
    :cond_4
    const/16 v4, 0xb

    invoke-virtual {v1, v4, v3}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 444
    .end local v3    # "skips":[I
    :cond_5
    return-object v1
.end method

.method private transformAssignment(Lorg/mozilla/javascript/ast/Assignment;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/ast/Assignment;

    .line 448
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 449
    .local v0, "right":Lorg/mozilla/javascript/ast/AstNode;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->removeParens(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 450
    .local v1, "left":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0, p1, v1, v0}, Lorg/mozilla/javascript/IRFactory;->transformAssignmentLeft(Lorg/mozilla/javascript/ast/Assignment;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 452
    const/4 v2, 0x0

    .line 453
    .local v2, "target":Lorg/mozilla/javascript/Node;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/IRFactory;->isDestructuring(Lorg/mozilla/javascript/Node;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 454
    move-object v2, v1

    goto :goto_0

    .line 456
    :cond_0
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 459
    :goto_0
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v3, v1}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 461
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getType()I

    move-result v3

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-direct {p0, v3, v2, v4}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 463
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v4}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 461
    return-object v3

    .line 463
    :catchall_0
    move-exception v3

    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v4}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 464
    throw v3
.end method

.method private transformAssignmentLeft(Lorg/mozilla/javascript/ast/Assignment;Lorg/mozilla/javascript/ast/AstNode;Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/ast/AstNode;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/Assignment;
    .param p2, "left"    # Lorg/mozilla/javascript/ast/AstNode;
    .param p3, "right"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 468
    invoke-virtual {p3}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_1

    .line 469
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getType()I

    move-result v0

    const/16 v1, 0x63

    if-ne v0, v1, :cond_1

    instance-of v0, p2, Lorg/mozilla/javascript/ast/Name;

    if-eqz v0, :cond_1

    instance-of v0, p3, Lorg/mozilla/javascript/ast/KeywordLiteral;

    if-eqz v0, :cond_1

    .line 473
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ast/Name;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 474
    .local v0, "identifier":Ljava/lang/String;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Assignment;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .local v1, "p":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    if-eqz v1, :cond_1

    .line 475
    instance-of v2, v1, Lorg/mozilla/javascript/ast/FunctionNode;

    if-eqz v2, :cond_0

    .line 476
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v2

    .line 477
    .local v2, "functionName":Lorg/mozilla/javascript/ast/Name;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 478
    new-instance v3, Lorg/mozilla/javascript/ast/PropertyGet;

    invoke-direct {v3}, Lorg/mozilla/javascript/ast/PropertyGet;-><init>()V

    .line 479
    .local v3, "propertyGet":Lorg/mozilla/javascript/ast/PropertyGet;
    new-instance v4, Lorg/mozilla/javascript/ast/KeywordLiteral;

    invoke-direct {v4}, Lorg/mozilla/javascript/ast/KeywordLiteral;-><init>()V

    .line 480
    .local v4, "thisKeyword":Lorg/mozilla/javascript/ast/KeywordLiteral;
    const/16 v5, 0x30

    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/KeywordLiteral;->setType(I)Lorg/mozilla/javascript/ast/KeywordLiteral;

    .line 481
    invoke-virtual {v3, v4}, Lorg/mozilla/javascript/ast/PropertyGet;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 482
    invoke-virtual {v3, p2}, Lorg/mozilla/javascript/ast/PropertyGet;->setRight(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 483
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/ast/Assignment;->setLeft(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 484
    return-object v3

    .line 474
    .end local v2    # "functionName":Lorg/mozilla/javascript/ast/Name;
    .end local v3    # "propertyGet":Lorg/mozilla/javascript/ast/PropertyGet;
    .end local v4    # "thisKeyword":Lorg/mozilla/javascript/ast/KeywordLiteral;
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    goto :goto_0

    .line 489
    .end local v0    # "identifier":Ljava/lang/String;
    .end local v1    # "p":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    return-object p2
.end method

.method private transformBigInt(Lorg/mozilla/javascript/ast/BigIntLiteral;)Lorg/mozilla/javascript/Node;
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/ast/BigIntLiteral;

    .line 493
    return-object p1
.end method

.method private transformBlock(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 497
    instance-of v0, p1, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v0, :cond_0

    .line 498
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 501
    :cond_0
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 502
    .local v0, "kids":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/Node;>;"
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Node;

    .line 503
    .local v2, "kid":Lorg/mozilla/javascript/Node;
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 504
    nop

    .end local v2    # "kid":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 505
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->removeChildren()V

    .line 506
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Node;

    .line 507
    .restart local v2    # "kid":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/ast/AstNode;->addChildToBack(Lorg/mozilla/javascript/Node;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 508
    .end local v2    # "kid":Lorg/mozilla/javascript/Node;
    goto :goto_1

    .line 509
    :cond_2
    nop

    .line 511
    instance-of v1, p1, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v1, :cond_3

    .line 512
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 509
    :cond_3
    return-object p1

    .line 511
    .end local v0    # "kids":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/Node;>;"
    :catchall_0
    move-exception v0

    instance-of v1, p1, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v1, :cond_4

    .line 512
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 514
    :cond_4
    throw v0
.end method

.method private transformBreak(Lorg/mozilla/javascript/ast/BreakStatement;)Lorg/mozilla/javascript/Node;
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/ast/BreakStatement;

    .line 518
    return-object p1
.end method

.method private transformComputedPropertyKey(Lorg/mozilla/javascript/ast/ComputedPropertyKey;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ComputedPropertyKey;

    .line 976
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 977
    .local v0, "transformedExpression":Lorg/mozilla/javascript/Node;
    new-instance v1, Lorg/mozilla/javascript/Node;

    iget v2, p1, Lorg/mozilla/javascript/ast/ComputedPropertyKey;->type:I

    invoke-direct {v1, v2, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    return-object v1
.end method

.method private transformCondExpr(Lorg/mozilla/javascript/ast/ConditionalExpression;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ConditionalExpression;

    .line 522
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ConditionalExpression;->getTestExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 523
    .local v0, "test":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ConditionalExpression;->getTrueExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 524
    .local v1, "ifTrue":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ConditionalExpression;->getFalseExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 525
    .local v2, "ifFalse":Lorg/mozilla/javascript/Node;
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/IRFactory;->createCondExpr(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    return-object v3
.end method

.method private transformContinue(Lorg/mozilla/javascript/ast/ContinueStatement;)Lorg/mozilla/javascript/Node;
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ContinueStatement;

    .line 529
    return-object p1
.end method

.method private transformDefaultXmlNamespace(Lorg/mozilla/javascript/ast/UnaryExpression;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/UnaryExpression;

    .line 1325
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UnaryExpression;->getOperand()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1326
    .local v0, "child":Lorg/mozilla/javascript/Node;
    const/16 v1, 0x52

    invoke-static {v1, v0}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1
.end method

.method private transformDoLoop(Lorg/mozilla/javascript/ast/DoLoop;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/DoLoop;

    .line 533
    const/16 v0, 0x92

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/DoLoop;->setType(I)Lorg/mozilla/javascript/Node;

    .line 534
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 536
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/DoLoop;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v3, v0

    .line 537
    .local v3, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/DoLoop;->getCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 538
    .local v4, "cond":Lorg/mozilla/javascript/Node;
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object v1, p1

    .end local p1    # "loop":Lorg/mozilla/javascript/ast/DoLoop;
    .local v1, "loop":Lorg/mozilla/javascript/ast/DoLoop;
    :try_start_1
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 540
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 538
    return-object p1

    .line 540
    .end local v3    # "body":Lorg/mozilla/javascript/Node;
    .end local v4    # "cond":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_0

    .end local v1    # "loop":Lorg/mozilla/javascript/ast/DoLoop;
    .restart local p1    # "loop":Lorg/mozilla/javascript/ast/DoLoop;
    :catchall_1
    move-exception v0

    move-object v1, p1

    move-object p1, v0

    .end local p1    # "loop":Lorg/mozilla/javascript/ast/DoLoop;
    .restart local v1    # "loop":Lorg/mozilla/javascript/ast/DoLoop;
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 541
    throw p1
.end method

.method private transformElementGet(Lorg/mozilla/javascript/ast/ElementGet;)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ElementGet;

    .line 547
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ElementGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 548
    .local v0, "target":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ElementGet;->getElement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 549
    .local v1, "element":Lorg/mozilla/javascript/Node;
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0x27

    invoke-direct {v2, v3, v0, v1}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 550
    .local v2, "getElem":Lorg/mozilla/javascript/Node;
    iget v3, p1, Lorg/mozilla/javascript/ast/ElementGet;->type:I

    const/16 v4, 0xba

    const/4 v5, 0x1

    if-ne v3, v4, :cond_0

    .line 551
    const/16 v3, 0x1e

    invoke-virtual {v2, v3, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 553
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v3

    const/16 v4, 0x4f

    if-ne v3, v4, :cond_1

    .line 554
    const/16 v3, 0x1f

    invoke-virtual {v2, v3, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 556
    :cond_1
    return-object v2
.end method

.method private transformExprStmt(Lorg/mozilla/javascript/ast/ExpressionStatement;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ExpressionStatement;

    .line 560
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ExpressionStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 561
    .local v0, "expr":Lorg/mozilla/javascript/Node;
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ExpressionStatement;->getType()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ExpressionStatement;->getLineno()I

    move-result v3

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ExpressionStatement;->getColumn()I

    move-result v4

    invoke-direct {v1, v2, v0, v3, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    return-object v1
.end method

.method private transformForInLoop(Lorg/mozilla/javascript/ast/ForInLoop;)Lorg/mozilla/javascript/Node;
    .locals 11
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/ForInLoop;

    .line 565
    const/16 v0, 0x92

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/ForInLoop;->setType(I)Lorg/mozilla/javascript/Node;

    .line 566
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 568
    const/4 v0, -0x1

    .line 569
    .local v0, "declType":I
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->getIterator()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    .line 570
    .local v1, "iter":Lorg/mozilla/javascript/ast/AstNode;
    instance-of v2, v1, Lorg/mozilla/javascript/ast/VariableDeclaration;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v2, :cond_0

    .line 571
    :try_start_1
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v0, v2

    move v3, v0

    goto :goto_0

    .line 579
    .end local v0    # "declType":I
    .end local v1    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    :catchall_0
    move-exception v0

    move-object v2, p0

    move-object v4, p1

    goto :goto_1

    .line 570
    .restart local v0    # "declType":I
    .restart local v1    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    :cond_0
    move v3, v0

    .line 573
    .end local v0    # "declType":I
    .local v3, "declType":I
    :goto_0
    :try_start_2
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 574
    .local v5, "lhs":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->getIteratedObject()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 575
    .local v6, "obj":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    .line 576
    .local v7, "body":Lorg/mozilla/javascript/Node;
    nop

    .line 577
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->isForEach()Z

    move-result v9

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForInLoop;->isForOf()Z

    move-result v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 576
    move-object v8, p1

    move-object v2, p0

    move-object v4, p1

    .end local p1    # "loop":Lorg/mozilla/javascript/ast/ForInLoop;
    .local v4, "loop":Lorg/mozilla/javascript/ast/ForInLoop;
    :try_start_3
    invoke-direct/range {v2 .. v10}, Lorg/mozilla/javascript/IRFactory;->createForIn(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/AstNode;ZZ)Lorg/mozilla/javascript/Node;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 579
    iget-object v0, v2, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 576
    return-object p1

    .line 579
    .end local v1    # "iter":Lorg/mozilla/javascript/ast/AstNode;
    .end local v3    # "declType":I
    .end local v5    # "lhs":Lorg/mozilla/javascript/Node;
    .end local v6    # "obj":Lorg/mozilla/javascript/Node;
    .end local v7    # "body":Lorg/mozilla/javascript/Node;
    :catchall_1
    move-exception v0

    goto :goto_1

    .end local v4    # "loop":Lorg/mozilla/javascript/ast/ForInLoop;
    .restart local p1    # "loop":Lorg/mozilla/javascript/ast/ForInLoop;
    :catchall_2
    move-exception v0

    move-object v2, p0

    move-object v4, p1

    .end local p1    # "loop":Lorg/mozilla/javascript/ast/ForInLoop;
    .restart local v4    # "loop":Lorg/mozilla/javascript/ast/ForInLoop;
    :goto_1
    iget-object p1, v2, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {p1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 580
    throw v0
.end method

.method private transformForLoop(Lorg/mozilla/javascript/ast/ForLoop;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/ForLoop;

    .line 584
    const/16 v0, 0x92

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/ForLoop;->setType(I)Lorg/mozilla/javascript/Node;

    .line 587
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v0, v0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 588
    .local v0, "savedScope":Lorg/mozilla/javascript/ast/Scope;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object p1, v1, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 590
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForLoop;->getInitializer()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 591
    .local v1, "init":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForLoop;->getCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 592
    .local v2, "test":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForLoop;->getIncrement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 593
    .local v3, "incr":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ForLoop;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 594
    .local v4, "body":Lorg/mozilla/javascript/Node;
    invoke-static {p1, v1, v2, v3, v4}, Lorg/mozilla/javascript/IRFactory;->createFor(Lorg/mozilla/javascript/ast/Scope;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 596
    iget-object v6, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object v0, v6, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 594
    return-object v5

    .line 596
    .end local v1    # "init":Lorg/mozilla/javascript/Node;
    .end local v2    # "test":Lorg/mozilla/javascript/Node;
    .end local v3    # "incr":Lorg/mozilla/javascript/Node;
    .end local v4    # "body":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v1

    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object v0, v2, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 597
    throw v1
.end method

.method private transformFunction(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;
    .locals 20
    .param p1, "fn"    # Lorg/mozilla/javascript/ast/FunctionNode;

    .line 601
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {p0 .. p1}, Lorg/mozilla/javascript/IRFactory;->decompileFunctionHeader(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 602
    .local v3, "mexpr":Lorg/mozilla/javascript/Node;
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v0, v0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/ast/ScriptNode;->addFunction(Lorg/mozilla/javascript/ast/FunctionNode;)I

    move-result v4

    .line 604
    .local v4, "index":I
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Parser;->createPerFunctionVariables(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    move-result-object v5

    .line 608
    .local v5, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    const/16 v0, 0x17

    const/4 v6, 0x1

    :try_start_0
    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getProp(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/Node;

    .line 609
    .local v7, "destructuring":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/ast/FunctionNode;->removeProp(I)V

    .line 611
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getLineno()I

    move-result v0

    move v8, v0

    .local v8, "lineno":I
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/AstNode;->getColumn()I

    move-result v0

    move v9, v0

    .line 612
    .local v9, "column":I
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v10, v0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/2addr v10, v6

    iput v10, v0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 613
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v10, v0

    .line 616
    .local v10, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getDefaultParams()Ljava/util/List;

    move-result-object v0

    move-object v11, v0

    .line 617
    .local v11, "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    if-eqz v11, :cond_3

    .line 618
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    sub-int/2addr v13, v6

    .local v13, "i":I
    :goto_0
    if-lez v13, :cond_2

    .line 619
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    instance-of v14, v14, Lorg/mozilla/javascript/ast/AstNode;

    if-eqz v14, :cond_1

    add-int/lit8 v14, v13, -0x1

    .line 620
    invoke-interface {v11, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    instance-of v14, v14, Ljava/lang/String;

    if-eqz v14, :cond_0

    .line 621
    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/mozilla/javascript/ast/AstNode;

    .line 622
    .local v14, "rhs":Lorg/mozilla/javascript/ast/AstNode;
    add-int/lit8 v15, v13, -0x1

    invoke-interface {v11, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 623
    .local v15, "name":Ljava/lang/String;
    move/from16 v16, v6

    :try_start_1
    iget-object v6, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 627
    invoke-virtual {v6, v15}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    iget-object v12, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const-string/jumbo v0, "undefined"

    .line 628
    invoke-virtual {v12, v0}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 625
    const/16 v12, 0x33

    invoke-static {v12, v6, v0}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    new-instance v6, Lorg/mozilla/javascript/Node;

    iget-object v12, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 633
    invoke-virtual {v12, v15}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 634
    move-object/from16 v17, v5

    .end local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .local v17, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    :try_start_2
    invoke-direct {v1, v14}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 631
    move-object/from16 v18, v11

    const/16 v11, 0x63

    .end local v11    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .local v18, "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    invoke-direct {v1, v11, v12, v5}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 635
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v11

    .line 636
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getColumn()I

    move-result v12

    move/from16 v19, v13

    const/16 v13, 0x93

    .end local v13    # "i":I
    .local v19, "i":I
    invoke-direct {v6, v13, v5, v11, v12}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    .line 638
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v5

    .line 639
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getColumn()I

    move-result v11

    .line 624
    const/4 v12, 0x0

    invoke-static {v0, v6, v12, v5, v11}, Lorg/mozilla/javascript/IRFactory;->createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 623
    invoke-virtual {v10, v0}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    goto :goto_1

    .line 677
    .end local v7    # "destructuring":Lorg/mozilla/javascript/Node;
    .end local v8    # "lineno":I
    .end local v9    # "column":I
    .end local v10    # "body":Lorg/mozilla/javascript/Node;
    .end local v14    # "rhs":Lorg/mozilla/javascript/ast/AstNode;
    .end local v15    # "name":Ljava/lang/String;
    .end local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local v18    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v19    # "i":I
    .restart local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    :catchall_0
    move-exception v0

    move-object/from16 v17, v5

    goto/16 :goto_5

    .line 620
    .restart local v7    # "destructuring":Lorg/mozilla/javascript/Node;
    .restart local v8    # "lineno":I
    .restart local v9    # "column":I
    .restart local v10    # "body":Lorg/mozilla/javascript/Node;
    .restart local v11    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v13    # "i":I
    :cond_0
    move-object/from16 v17, v5

    move/from16 v16, v6

    move-object/from16 v18, v11

    move/from16 v19, v13

    .end local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local v11    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v13    # "i":I
    .restart local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local v18    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v19    # "i":I
    goto :goto_1

    .line 619
    .end local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local v18    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v19    # "i":I
    .restart local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local v11    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v13    # "i":I
    :cond_1
    move-object/from16 v17, v5

    move/from16 v16, v6

    move-object/from16 v18, v11

    move/from16 v19, v13

    .line 641
    .end local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local v11    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v13    # "i":I
    .restart local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local v18    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v19    # "i":I
    :goto_1
    add-int/lit8 v13, v19, -0x2

    move/from16 v6, v16

    move-object/from16 v5, v17

    move-object/from16 v11, v18

    .end local v19    # "i":I
    .restart local v13    # "i":I
    goto/16 :goto_0

    .line 618
    .end local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local v18    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local v11    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_2
    move-object/from16 v17, v5

    move/from16 v16, v6

    move-object/from16 v18, v11

    move/from16 v19, v13

    .end local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local v11    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v13    # "i":I
    .restart local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local v18    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v19    # "i":I
    goto :goto_2

    .line 617
    .end local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local v18    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .end local v19    # "i":I
    .restart local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local v11    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :cond_3
    move-object/from16 v17, v5

    move/from16 v16, v6

    move-object/from16 v18, v11

    .line 646
    .end local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local v11    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    .restart local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local v18    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :goto_2
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getDestructuringRvalues()Ljava/util/List;

    move-result-object v0

    move-object v5, v0

    .line 647
    .local v5, "dfns":Ljava/util/List;, "Ljava/util/List<[Lorg/mozilla/javascript/Node;>;"
    if-eqz v5, :cond_5

    .line 648
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Lorg/mozilla/javascript/Node;

    .line 649
    .local v6, "i":[Lorg/mozilla/javascript/Node;
    const/4 v11, 0x0

    aget-object v11, v6, v11

    .line 650
    .local v11, "a":Lorg/mozilla/javascript/Node;
    aget-object v12, v6, v16

    instance-of v12, v12, Lorg/mozilla/javascript/ast/AstNode;

    if-eqz v12, :cond_4

    .line 651
    aget-object v12, v6, v16

    check-cast v12, Lorg/mozilla/javascript/ast/AstNode;

    .line 652
    .local v12, "b":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {v1, v12}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Lorg/mozilla/javascript/Node;->replaceChild(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 654
    .end local v6    # "i":[Lorg/mozilla/javascript/Node;
    .end local v11    # "a":Lorg/mozilla/javascript/Node;
    .end local v12    # "b":Lorg/mozilla/javascript/ast/AstNode;
    :cond_4
    goto :goto_3

    .line 657
    :cond_5
    if-eqz v7, :cond_6

    .line 658
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v13, 0x93

    invoke-direct {v0, v13, v7, v8, v9}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    invoke-virtual {v10, v0}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 661
    :cond_6
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v0

    move v6, v0

    .line 662
    .local v6, "syntheticType":I
    invoke-static {v2, v4, v10, v6}, Lorg/mozilla/javascript/IRFactory;->initFunction(Lorg/mozilla/javascript/ast/FunctionNode;ILorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v11, v0

    .line 663
    .local v11, "pn":Lorg/mozilla/javascript/Node;
    if-eqz v3, :cond_7

    .line 664
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 666
    const/16 v0, 0x63

    :try_start_3
    invoke-direct {v1, v0, v3, v11}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v11, v0

    .line 668
    :try_start_4
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v0}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 669
    nop

    .line 670
    const/4 v0, 0x2

    if-eq v6, v0, :cond_7

    .line 671
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getLineno()I

    move-result v0

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getColumn()I

    move-result v12

    invoke-static {v11, v0, v12}, Lorg/mozilla/javascript/IRFactory;->createExprStatementNoReturn(Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v11, v0

    goto :goto_4

    .line 668
    :catchall_1
    move-exception v0

    iget-object v12, v1, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v12}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 669
    nop

    .end local v3    # "mexpr":Lorg/mozilla/javascript/Node;
    .end local v4    # "index":I
    .end local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local p1    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 674
    .restart local v3    # "mexpr":Lorg/mozilla/javascript/Node;
    .restart local v4    # "index":I
    .restart local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local p1    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    :cond_7
    :goto_4
    nop

    .line 677
    iget-object v0, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v12, v0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/lit8 v12, v12, -0x1

    iput v12, v0, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 678
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 674
    return-object v11

    .line 677
    .end local v5    # "dfns":Ljava/util/List;, "Ljava/util/List<[Lorg/mozilla/javascript/Node;>;"
    .end local v6    # "syntheticType":I
    .end local v7    # "destructuring":Lorg/mozilla/javascript/Node;
    .end local v8    # "lineno":I
    .end local v9    # "column":I
    .end local v10    # "body":Lorg/mozilla/javascript/Node;
    .end local v11    # "pn":Lorg/mozilla/javascript/Node;
    .end local v18    # "defaultParams":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    :catchall_2
    move-exception v0

    goto :goto_5

    .end local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .local v5, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    :catchall_3
    move-exception v0

    move-object/from16 v17, v5

    move/from16 v16, v6

    .end local v5    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local v17    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    :goto_5
    iget-object v5, v1, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v6, v5, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 678
    invoke-virtual/range {v17 .. v17}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 679
    throw v0
.end method

.method private transformFunctionCall(Lorg/mozilla/javascript/ast/FunctionCall;)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/FunctionCall;

    .line 683
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 685
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionCall;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 686
    .local v0, "transformedTarget":Lorg/mozilla/javascript/Node;
    const/16 v1, 0x2b

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 687
    .local v1, "call":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionCall;->getLineno()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionCall;->getColumn()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 688
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionCall;->getArguments()Ljava/util/List;

    move-result-object v2

    .line 689
    .local v2, "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 690
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/ast/AstNode;

    .line 691
    .local v4, "arg":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 689
    .end local v4    # "arg":Lorg/mozilla/javascript/ast/AstNode;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 693
    .end local v3    # "i":I
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionCall;->isOptionalCall()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 694
    const/16 v3, 0x1e

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 696
    :cond_1
    const/4 v3, 0x0

    const/16 v5, 0x1f

    invoke-virtual {v0, v5, v3}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v3

    if-ne v3, v4, :cond_2

    .line 697
    invoke-virtual {v1, v5, v4}, Lorg/mozilla/javascript/Node;->putIntProp(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 699
    :cond_2
    nop

    .line 701
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v3}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 699
    return-object v1

    .line 701
    .end local v0    # "transformedTarget":Lorg/mozilla/javascript/Node;
    .end local v1    # "call":Lorg/mozilla/javascript/Node;
    .end local v2    # "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v1}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 702
    throw v0
.end method

.method private transformGenExpr(Lorg/mozilla/javascript/ast/GeneratorExpression;)Lorg/mozilla/javascript/Node;
    .locals 12
    .param p1, "node"    # Lorg/mozilla/javascript/ast/GeneratorExpression;

    .line 708
    new-instance v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-direct {v0}, Lorg/mozilla/javascript/ast/FunctionNode;-><init>()V

    .line 709
    .local v0, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v1, v1, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getNextTempName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/FunctionNode;->setSourceName(Ljava/lang/String;)V

    .line 710
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setIsGenerator()V

    .line 711
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ast/FunctionNode;->setFunctionType(I)V

    .line 712
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->setRequiresActivation()V

    .line 714
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IRFactory;->decompileFunctionHeader(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 715
    .local v2, "mexpr":Lorg/mozilla/javascript/Node;
    iget-object v3, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v3, v3, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v3, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->addFunction(Lorg/mozilla/javascript/ast/FunctionNode;)I

    move-result v3

    .line 717
    .local v3, "index":I
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/Parser;->createPerFunctionVariables(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Parser$PerFunctionVariables;

    move-result-object v4

    .line 721
    .local v4, "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    const/16 v5, 0x17

    :try_start_0
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/ast/FunctionNode;->getProp(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/Node;

    .line 722
    .local v6, "destructuring":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/ast/FunctionNode;->removeProp(I)V

    .line 724
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getLineno()I

    move-result v5

    .local v5, "lineno":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getColumn()I

    move-result v7

    .line 725
    .local v7, "column":I
    iget-object v8, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v9, v8, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v8, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 726
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->genExprTransformHelper(Lorg/mozilla/javascript/ast/GeneratorExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 728
    .local v8, "body":Lorg/mozilla/javascript/Node;
    if-eqz v6, :cond_0

    .line 729
    new-instance v9, Lorg/mozilla/javascript/Node;

    const/16 v10, 0x93

    invoke-direct {v9, v10, v6, v5, v7}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    invoke-virtual {v8, v9}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 732
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v9

    .line 733
    .local v9, "syntheticType":I
    invoke-static {v0, v3, v8, v9}, Lorg/mozilla/javascript/IRFactory;->initFunction(Lorg/mozilla/javascript/ast/FunctionNode;ILorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 734
    .local v10, "pn":Lorg/mozilla/javascript/Node;
    if-eqz v2, :cond_1

    .line 735
    iget-object v11, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v11, v0}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 737
    const/16 v11, 0x63

    :try_start_1
    invoke-direct {p0, v11, v2, v10}, Lorg/mozilla/javascript/IRFactory;->createAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v10, v11

    .line 739
    :try_start_2
    iget-object v11, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v11}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 740
    nop

    .line 741
    if-eq v9, v1, :cond_1

    .line 742
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getLineno()I

    move-result v1

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getColumn()I

    move-result v11

    invoke-static {v10, v1, v11}, Lorg/mozilla/javascript/IRFactory;->createExprStatementNoReturn(Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v1

    move-object v10, v1

    goto :goto_0

    .line 739
    :catchall_0
    move-exception v1

    iget-object v11, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v11}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 740
    nop

    .end local v0    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    .end local v2    # "mexpr":Lorg/mozilla/javascript/Node;
    .end local v3    # "index":I
    .end local v4    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .end local p1    # "node":Lorg/mozilla/javascript/ast/GeneratorExpression;
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 746
    .end local v5    # "lineno":I
    .end local v6    # "destructuring":Lorg/mozilla/javascript/Node;
    .end local v7    # "column":I
    .end local v8    # "body":Lorg/mozilla/javascript/Node;
    .end local v9    # "syntheticType":I
    .restart local v0    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    .restart local v2    # "mexpr":Lorg/mozilla/javascript/Node;
    .restart local v3    # "index":I
    .restart local v4    # "savedVars":Lorg/mozilla/javascript/Parser$PerFunctionVariables;
    .restart local p1    # "node":Lorg/mozilla/javascript/ast/GeneratorExpression;
    :cond_1
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v5, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/lit8 v5, v5, -0x1

    iput v5, v1, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 747
    invoke-virtual {v4}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 748
    nop

    .line 750
    const/16 v1, 0x2b

    invoke-direct {p0, v1, v10}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 751
    .local v1, "call":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getLineno()I

    move-result v5

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/GeneratorExpression;->getColumn()I

    move-result v6

    invoke-virtual {v1, v5, v6}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 752
    return-object v1

    .line 746
    .end local v1    # "call":Lorg/mozilla/javascript/Node;
    .end local v10    # "pn":Lorg/mozilla/javascript/Node;
    :catchall_1
    move-exception v1

    iget-object v5, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget v6, v5, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    add-int/lit8 v6, v6, -0x1

    iput v6, v5, Lorg/mozilla/javascript/Parser;->nestingOfFunction:I

    .line 747
    invoke-virtual {v4}, Lorg/mozilla/javascript/Parser$PerFunctionVariables;->restore()V

    .line 748
    throw v1
.end method

.method private transformGeneratorMethodDefinition(Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p1, "node"    # Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;

    .line 1331
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/GeneratorMethodDefinition;->getMethodName()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private transformIf(Lorg/mozilla/javascript/ast/IfStatement;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "n"    # Lorg/mozilla/javascript/ast/IfStatement;

    .line 839
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 840
    .local v0, "cond":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getThenPart()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 841
    .local v1, "ifTrue":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x0

    .line 842
    .local v2, "ifFalse":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getElsePart()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 843
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getElsePart()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 845
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getLineno()I

    move-result v3

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/IfStatement;->getColumn()I

    move-result v4

    invoke-static {v0, v1, v2, v3, v4}, Lorg/mozilla/javascript/IRFactory;->createIf(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v3

    return-object v3
.end method

.method private transformInfix(Lorg/mozilla/javascript/ast/InfixExpression;)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/InfixExpression;

    .line 849
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 850
    .local v0, "left":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 851
    .local v1, "right":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getType()I

    move-result v2

    invoke-static {v2, v0, v1}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 858
    .local v2, "binaryNode":Lorg/mozilla/javascript/Node;
    if-eq v2, v0, :cond_0

    if-eq v2, v1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 859
    .local v3, "nodeCreated":Z
    :goto_0
    if-eqz v3, :cond_1

    .line 860
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getLineno()I

    move-result v4

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/InfixExpression;->getColumn()I

    move-result v5

    invoke-virtual {v2, v4, v5}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 863
    :cond_1
    return-object v2
.end method

.method private transformLabeledStatement(Lorg/mozilla/javascript/ast/LabeledStatement;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "ls"    # Lorg/mozilla/javascript/ast/LabeledStatement;

    .line 867
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->getFirstLabel()Lorg/mozilla/javascript/ast/Label;

    move-result-object v0

    .line 868
    .local v0, "label":Lorg/mozilla/javascript/ast/Label;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LabeledStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 872
    .local v1, "statement":Lorg/mozilla/javascript/Node;
    invoke-static {}, Lorg/mozilla/javascript/Node;->newTarget()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 873
    .local v2, "breakTarget":Lorg/mozilla/javascript/Node;
    new-instance v3, Lorg/mozilla/javascript/Node;

    const/16 v4, 0x8f

    invoke-direct {v3, v4, v0, v1, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 874
    .local v3, "block":Lorg/mozilla/javascript/Node;
    iput-object v2, v0, Lorg/mozilla/javascript/ast/Label;->target:Lorg/mozilla/javascript/Node;

    .line 876
    return-object v3
.end method

.method private transformLetNode(Lorg/mozilla/javascript/ast/LetNode;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/LetNode;

    .line 880
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 882
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LetNode;->getVariables()Lorg/mozilla/javascript/ast/VariableDeclaration;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transformVariableInitializers(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 883
    .local v0, "vars":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/LetNode;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 884
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LetNode;->getType()I

    move-result v1

    const/16 v2, 0xac

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 885
    .local v1, "letExpr":Z
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LetNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 886
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/LetNode;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/ast/LetNode;->addChildToBack(Lorg/mozilla/javascript/Node;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 888
    :cond_1
    nop

    .line 890
    iget-object v2, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v2}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 888
    return-object p1

    .line 890
    .end local v0    # "vars":Lorg/mozilla/javascript/Node;
    .end local v1    # "letExpr":Z
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 891
    throw v0
.end method

.method private transformLiteral(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/AstNode;

    .line 898
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getParent()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    instance-of v0, v0, Lorg/mozilla/javascript/ast/FunctionCall;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v0

    const/16 v1, 0x4f

    if-ne v0, v1, :cond_0

    .line 899
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    const-string v1, "msg.super.shorthand.function"

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Parser;->reportError(Ljava/lang/String;)V

    .line 900
    :cond_0
    return-object p1
.end method

.method private transformName(Lorg/mozilla/javascript/ast/Name;)Lorg/mozilla/javascript/Node;
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/ast/Name;

    .line 904
    return-object p1
.end method

.method private transformNewExpr(Lorg/mozilla/javascript/ast/NewExpression;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/ast/NewExpression;

    .line 908
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    const/16 v1, 0x1e

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 909
    .local v0, "nx":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getLineno()I

    move-result v1

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getColumn()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 910
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getArguments()Ljava/util/List;

    move-result-object v1

    .line 911
    .local v1, "args":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 912
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    .line 913
    .local v3, "arg":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 911
    .end local v3    # "arg":Lorg/mozilla/javascript/ast/AstNode;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 915
    .end local v2    # "i":I
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getInitializer()Lorg/mozilla/javascript/ast/ObjectLiteral;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 916
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/NewExpression;->getInitializer()Lorg/mozilla/javascript/ast/ObjectLiteral;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/mozilla/javascript/IRFactory;->transformObjectLiteral(Lorg/mozilla/javascript/ast/ObjectLiteral;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 918
    :cond_1
    return-object v0
.end method

.method private transformNumber(Lorg/mozilla/javascript/ast/NumberLiteral;)Lorg/mozilla/javascript/Node;
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/ast/NumberLiteral;

    .line 922
    return-object p1
.end method

.method private transformObjectLiteral(Lorg/mozilla/javascript/ast/ObjectLiteral;)Lorg/mozilla/javascript/Node;
    .locals 10
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ObjectLiteral;

    .line 926
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ObjectLiteral;->isDestructuring()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 927
    return-object p1

    .line 932
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ObjectLiteral;->getElements()Ljava/util/List;

    move-result-object v0

    .line 933
    .local v0, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ObjectProperty;>;"
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x48

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 934
    .local v1, "object":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ObjectLiteral;->getLineno()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ObjectLiteral;->getColumn()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 936
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 937
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .local v2, "properties":[Ljava/lang/Object;
    goto :goto_3

    .line 939
    .end local v2    # "properties":[Ljava/lang/Object;
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .local v2, "size":I
    const/4 v3, 0x0

    .line 940
    .local v3, "i":I
    new-array v4, v2, [Ljava/lang/Object;

    .line 941
    .local v4, "properties":[Ljava/lang/Object;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/ast/ObjectProperty;

    .line 942
    .local v6, "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ObjectProperty;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    invoke-static {v7}, Lorg/mozilla/javascript/Parser;->getPropKey(Lorg/mozilla/javascript/Node;)Ljava/lang/Object;

    move-result-object v7

    .line 943
    .local v7, "propKey":Ljava/lang/Object;
    if-nez v7, :cond_2

    .line 944
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ObjectProperty;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    invoke-direct {p0, v8}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 945
    .local v8, "theId":Lorg/mozilla/javascript/Node;
    add-int/lit8 v9, v3, 0x1

    .end local v3    # "i":I
    .local v9, "i":I
    aput-object v8, v4, v3

    .line 946
    .end local v8    # "theId":Lorg/mozilla/javascript/Node;
    move v3, v9

    goto :goto_1

    .line 947
    .end local v9    # "i":I
    .restart local v3    # "i":I
    :cond_2
    add-int/lit8 v8, v3, 0x1

    .end local v3    # "i":I
    .local v8, "i":I
    aput-object v7, v4, v3

    move v3, v8

    .line 950
    .end local v8    # "i":I
    .restart local v3    # "i":I
    :goto_1
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ObjectProperty;->getRight()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v8

    invoke-direct {p0, v8}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 951
    .local v8, "right":Lorg/mozilla/javascript/Node;
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ObjectProperty;->isGetterMethod()Z

    move-result v9

    if-eqz v9, :cond_3

    .line 952
    const/16 v9, 0xa5

    invoke-static {v9, v8}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    goto :goto_2

    .line 953
    :cond_3
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ObjectProperty;->isSetterMethod()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 954
    const/16 v9, 0xa6

    invoke-static {v9, v8}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    goto :goto_2

    .line 955
    :cond_4
    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/ObjectProperty;->isNormalMethod()Z

    move-result v9

    if-eqz v9, :cond_5

    .line 956
    const/16 v9, 0xb1

    invoke-static {v9, v8}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .line 958
    :cond_5
    :goto_2
    invoke-virtual {v1, v8}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 959
    .end local v6    # "prop":Lorg/mozilla/javascript/ast/ObjectProperty;
    .end local v7    # "propKey":Ljava/lang/Object;
    .end local v8    # "right":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 941
    :cond_6
    move-object v2, v4

    .line 961
    .end local v3    # "i":I
    .end local v4    # "properties":[Ljava/lang/Object;
    .local v2, "properties":[Ljava/lang/Object;
    :goto_3
    const/16 v3, 0xc

    invoke-virtual {v1, v3, v2}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 962
    return-object v1
.end method

.method private transformParenExpr(Lorg/mozilla/javascript/ast/ParenthesizedExpression;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    .line 966
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 967
    .local v0, "expr":Lorg/mozilla/javascript/ast/AstNode;
    :goto_0
    instance-of v1, v0, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    if-eqz v1, :cond_0

    .line 968
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ast/ParenthesizedExpression;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ParenthesizedExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    goto :goto_0

    .line 970
    :cond_0
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 971
    .local v1, "result":Lorg/mozilla/javascript/Node;
    const/16 v2, 0x13

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 972
    return-object v1
.end method

.method private transformPropertyGet(Lorg/mozilla/javascript/ast/PropertyGet;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "node"    # Lorg/mozilla/javascript/ast/PropertyGet;

    .line 981
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/PropertyGet;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 982
    .local v2, "target":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/PropertyGet;->getProperty()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v4

    .line 983
    .local v4, "name":Ljava/lang/String;
    const/4 v5, 0x0

    iget v6, p1, Lorg/mozilla/javascript/ast/PropertyGet;->type:I

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/IRFactory;->createPropertyGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Ljava/lang/String;II)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private transformRegExp(Lorg/mozilla/javascript/ast/RegExpLiteral;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p1, "node"    # Lorg/mozilla/javascript/ast/RegExpLiteral;

    .line 1025
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v0, v0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ast/ScriptNode;->addRegExp(Lorg/mozilla/javascript/ast/RegExpLiteral;)V

    .line 1026
    return-object p1
.end method

.method private transformReturn(Lorg/mozilla/javascript/ast/ReturnStatement;)Lorg/mozilla/javascript/Node;
    .locals 6
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ReturnStatement;

    .line 1030
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ReturnStatement;->getReturnValue()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    .line 1031
    .local v0, "rv":Lorg/mozilla/javascript/ast/AstNode;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1032
    .local v1, "value":Lorg/mozilla/javascript/Node;
    :goto_0
    const/4 v2, 0x4

    if-nez v0, :cond_1

    .line 1033
    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ReturnStatement;->getLineno()I

    move-result v4

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ReturnStatement;->getColumn()I

    move-result v5

    invoke-direct {v3, v2, v4, v5}, Lorg/mozilla/javascript/Node;-><init>(III)V

    goto :goto_1

    .line 1034
    :cond_1
    new-instance v3, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ReturnStatement;->getLineno()I

    move-result v4

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ReturnStatement;->getColumn()I

    move-result v5

    invoke-direct {v3, v2, v1, v4, v5}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    .line 1032
    :goto_1
    return-object v3
.end method

.method private transformScript(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1038
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v0, v0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 1039
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object p1, v0, Lorg/mozilla/javascript/Parser;->currentScope:Lorg/mozilla/javascript/ast/Scope;

    .line 1040
    new-instance v0, Lorg/mozilla/javascript/Node;

    const/16 v1, 0x8f

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 1041
    .local v0, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Node;

    .line 1042
    .local v2, "kid":Lorg/mozilla/javascript/Node;
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    invoke-direct {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1043
    .end local v2    # "kid":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 1044
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->removeChildren()V

    .line 1045
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1046
    .local v1, "children":Lorg/mozilla/javascript/Node;
    if-eqz v1, :cond_2

    .line 1047
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 1049
    :cond_2
    return-object p1
.end method

.method private transformString(Lorg/mozilla/javascript/ast/StringLiteral;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/StringLiteral;

    .line 1053
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/StringLiteral;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1054
    .local v0, "stringNode":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/StringLiteral;->getLineno()I

    move-result v1

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/StringLiteral;->getColumn()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 1055
    return-object v0
.end method

.method private transformSwitch(Lorg/mozilla/javascript/ast/SwitchStatement;)Lorg/mozilla/javascript/Node;
    .locals 11
    .param p1, "node"    # Lorg/mozilla/javascript/ast/SwitchStatement;

    .line 1098
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/SwitchStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1099
    .local v0, "switchExpr":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/SwitchStatement;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1101
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/SwitchStatement;->getLineno()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/SwitchStatement;->getColumn()I

    move-result v3

    const/16 v4, 0x8f

    invoke-direct {v1, v4, p1, v2, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    .line 1103
    .local v1, "block":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/SwitchStatement;->getCases()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/SwitchCase;

    .line 1104
    .local v3, "sc":Lorg/mozilla/javascript/ast/SwitchCase;
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/SwitchCase;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 1105
    .local v4, "expr":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v5, 0x0

    .line 1107
    .local v5, "caseExpr":Lorg/mozilla/javascript/Node;
    if-eqz v4, :cond_0

    .line 1108
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 1111
    :cond_0
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/SwitchCase;->getStatements()Ljava/util/List;

    move-result-object v6

    .line 1112
    .local v6, "stmts":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    new-instance v7, Lorg/mozilla/javascript/ast/Block;

    invoke-direct {v7}, Lorg/mozilla/javascript/ast/Block;-><init>()V

    .line 1113
    .local v7, "body":Lorg/mozilla/javascript/Node;
    if-eqz v6, :cond_1

    .line 1114
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/mozilla/javascript/ast/AstNode;

    .line 1115
    .local v9, "kid":Lorg/mozilla/javascript/ast/AstNode;
    invoke-direct {p0, v9}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    invoke-virtual {v7, v10}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1116
    .end local v9    # "kid":Lorg/mozilla/javascript/ast/AstNode;
    goto :goto_1

    .line 1118
    :cond_1
    invoke-static {v1, v5, v7}, Lorg/mozilla/javascript/IRFactory;->addSwitchCase(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 1119
    .end local v3    # "sc":Lorg/mozilla/javascript/ast/SwitchCase;
    .end local v4    # "expr":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "caseExpr":Lorg/mozilla/javascript/Node;
    .end local v6    # "stmts":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    .end local v7    # "body":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 1120
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/IRFactory;->closeSwitch(Lorg/mozilla/javascript/Node;)V

    .line 1121
    return-object v1
.end method

.method private transformTemplateLiteral(Lorg/mozilla/javascript/ast/TemplateLiteral;)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p1, "node"    # Lorg/mozilla/javascript/ast/TemplateLiteral;

    .line 987
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TemplateLiteral;->getElements()Ljava/util/List;

    move-result-object v0

    .line 989
    .local v0, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    const-string v1, ""

    invoke-static {v1}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 990
    .local v1, "pn":Lorg/mozilla/javascript/Node;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/ast/AstNode;

    .line 991
    .local v3, "elem":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v4

    const/16 v5, 0xb5

    const/16 v6, 0x15

    if-eq v4, v5, :cond_0

    .line 992
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-static {v6, v1, v4}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_1

    .line 994
    :cond_0
    move-object v4, v3

    check-cast v4, Lorg/mozilla/javascript/ast/TemplateCharacters;

    .line 996
    .local v4, "chars":Lorg/mozilla/javascript/ast/TemplateCharacters;
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getValue()Ljava/lang/String;

    move-result-object v5

    .line 997
    .local v5, "value":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_1

    .line 998
    invoke-static {v5}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    invoke-static {v6, v1, v7}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1001
    .end local v3    # "elem":Lorg/mozilla/javascript/ast/AstNode;
    .end local v4    # "chars":Lorg/mozilla/javascript/ast/TemplateCharacters;
    .end local v5    # "value":Ljava/lang/String;
    :cond_1
    :goto_1
    goto :goto_0

    .line 1002
    :cond_2
    return-object v1
.end method

.method private transformTemplateLiteralCall(Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p1, "node"    # Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;

    .line 1006
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1007
    .local v0, "transformedTarget":Lorg/mozilla/javascript/Node;
    const/16 v1, 0x2b

    invoke-direct {p0, v1, v0}, Lorg/mozilla/javascript/IRFactory;->createCallOrNew(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1008
    .local v1, "call":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->getLineno()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->getColumn()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 1009
    const/4 v2, 0x0

    const/16 v3, 0x1f

    invoke-virtual {v0, v3, v2}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    .line 1010
    invoke-virtual {v1, v3, v4}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 1012
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TaggedTemplateLiteral;->getTemplateLiteral()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/ast/TemplateLiteral;

    .line 1013
    .local v2, "templateLiteral":Lorg/mozilla/javascript/ast/TemplateLiteral;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/TemplateLiteral;->getElements()Ljava/util/List;

    move-result-object v3

    .line 1014
    .local v3, "elems":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/AstNode;>;"
    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1015
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/ast/AstNode;

    .line 1016
    .local v5, "elem":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v5}, Lorg/mozilla/javascript/ast/AstNode;->getType()I

    move-result v6

    const/16 v7, 0xb5

    if-eq v6, v7, :cond_1

    .line 1017
    invoke-direct {p0, v5}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    invoke-virtual {v1, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1019
    .end local v5    # "elem":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    goto :goto_0

    .line 1020
    :cond_2
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iget-object v4, v4, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v4, v2}, Lorg/mozilla/javascript/ast/ScriptNode;->addTemplateLiteral(Lorg/mozilla/javascript/ast/TemplateLiteral;)V

    .line 1021
    return-object v1
.end method

.method private transformThrow(Lorg/mozilla/javascript/ast/ThrowStatement;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/ThrowStatement;

    .line 1125
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ThrowStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1126
    .local v0, "value":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ThrowStatement;->getLineno()I

    move-result v1

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ThrowStatement;->getColumn()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 1127
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v2, 0x37

    invoke-direct {v1, v2, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 1128
    .local v1, "nx":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ThrowStatement;->getLineno()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ThrowStatement;->getColumn()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 1129
    return-object v1
.end method

.method private transformTry(Lorg/mozilla/javascript/ast/TryStatement;)Lorg/mozilla/javascript/Node;
    .locals 14
    .param p1, "node"    # Lorg/mozilla/javascript/ast/TryStatement;

    .line 1133
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getTryBlock()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 1135
    .local v2, "tryBlock":Lorg/mozilla/javascript/Node;
    new-instance v3, Lorg/mozilla/javascript/ast/Block;

    invoke-direct {v3}, Lorg/mozilla/javascript/ast/Block;-><init>()V

    .line 1136
    .local v3, "catchBlocks":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getCatchClauses()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ast/CatchClause;

    .line 1137
    .local v1, "cc":Lorg/mozilla/javascript/ast/CatchClause;
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/CatchClause;->getVarName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v4

    .line 1138
    .local v4, "varName":Lorg/mozilla/javascript/ast/Name;
    const/4 v5, 0x0

    .line 1139
    .local v5, "catchCond":Lorg/mozilla/javascript/Node;
    const/4 v6, 0x0

    .line 1141
    .local v6, "varNameNode":Lorg/mozilla/javascript/Node;
    if-eqz v4, :cond_1

    .line 1142
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 1144
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/CatchClause;->getCatchCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v7

    .line 1145
    .local v7, "ccc":Lorg/mozilla/javascript/ast/AstNode;
    if-eqz v7, :cond_0

    .line 1146
    invoke-direct {p0, v7}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    move-object v10, v5

    move-object v9, v6

    goto :goto_1

    .line 1148
    :cond_0
    new-instance v8, Lorg/mozilla/javascript/ast/EmptyExpression;

    invoke-direct {v8}, Lorg/mozilla/javascript/ast/EmptyExpression;-><init>()V

    move-object v5, v8

    move-object v10, v5

    move-object v9, v6

    goto :goto_1

    .line 1141
    .end local v7    # "ccc":Lorg/mozilla/javascript/ast/AstNode;
    :cond_1
    move-object v10, v5

    move-object v9, v6

    .line 1152
    .end local v5    # "catchCond":Lorg/mozilla/javascript/Node;
    .end local v6    # "varNameNode":Lorg/mozilla/javascript/Node;
    .local v9, "varNameNode":Lorg/mozilla/javascript/Node;
    .local v10, "catchCond":Lorg/mozilla/javascript/Node;
    :goto_1
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/CatchClause;->getBody()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v5

    invoke-direct {p0, v5}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v11

    .line 1154
    .local v11, "body":Lorg/mozilla/javascript/Node;
    nop

    .line 1155
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/CatchClause;->getLineno()I

    move-result v12

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/CatchClause;->getColumn()I

    move-result v13

    move-object v8, p0

    invoke-direct/range {v8 .. v13}, Lorg/mozilla/javascript/IRFactory;->createCatch(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 1154
    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1156
    .end local v1    # "cc":Lorg/mozilla/javascript/ast/CatchClause;
    .end local v4    # "varName":Lorg/mozilla/javascript/ast/Name;
    .end local v9    # "varNameNode":Lorg/mozilla/javascript/Node;
    .end local v10    # "catchCond":Lorg/mozilla/javascript/Node;
    .end local v11    # "body":Lorg/mozilla/javascript/Node;
    goto :goto_0

    .line 1157
    :cond_2
    move-object v8, p0

    const/4 v0, 0x0

    .line 1158
    .local v0, "finallyBlock":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getFinallyBlock()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1159
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getFinallyBlock()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v4, v0

    goto :goto_2

    .line 1158
    :cond_3
    move-object v4, v0

    .line 1161
    .end local v0    # "finallyBlock":Lorg/mozilla/javascript/Node;
    .local v4, "finallyBlock":Lorg/mozilla/javascript/Node;
    :goto_2
    nop

    .line 1162
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getLineno()I

    move-result v5

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/TryStatement;->getColumn()I

    move-result v6

    .line 1161
    move-object v1, v8

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/IRFactory;->createTryCatchFinally(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0
.end method

.method private transformUnary(Lorg/mozilla/javascript/ast/UnaryExpression;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/UnaryExpression;

    .line 1166
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UnaryExpression;->getType()I

    move-result v0

    .line 1167
    .local v0, "type":I
    const/16 v1, 0x52

    if-ne v0, v1, :cond_0

    .line 1168
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transformDefaultXmlNamespace(Lorg/mozilla/javascript/ast/UnaryExpression;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1

    .line 1171
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UnaryExpression;->getOperand()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1172
    .local v1, "child":Lorg/mozilla/javascript/Node;
    invoke-static {v0, v1}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    return-object v2
.end method

.method private transformUpdate(Lorg/mozilla/javascript/ast/UpdateExpression;)Lorg/mozilla/javascript/Node;
    .locals 3
    .param p1, "node"    # Lorg/mozilla/javascript/ast/UpdateExpression;

    .line 1176
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->getType()I

    move-result v0

    .line 1177
    .local v0, "type":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->getOperand()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1178
    .local v1, "child":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/UpdateExpression;->isPostfix()Z

    move-result v2

    invoke-static {v0, v2, v1}, Lorg/mozilla/javascript/IRFactory;->createIncDec(IZLorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v2

    return-object v2
.end method

.method private transformVariableInitializers(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;
    .locals 10
    .param p1, "node"    # Lorg/mozilla/javascript/ast/VariableDeclaration;

    .line 1187
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->getVariables()Ljava/util/List;

    move-result-object v0

    .line 1188
    .local v0, "vars":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/VariableInitializer;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/ast/VariableInitializer;

    .line 1189
    .local v2, "var":Lorg/mozilla/javascript/ast/VariableInitializer;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/VariableInitializer;->getTarget()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v3

    .line 1190
    .local v3, "target":Lorg/mozilla/javascript/ast/AstNode;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/VariableInitializer;->getInitializer()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v4

    .line 1192
    .local v4, "init":Lorg/mozilla/javascript/ast/AstNode;
    const/4 v5, 0x0

    .line 1193
    .local v5, "left":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/VariableInitializer;->isDestructuring()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1194
    move-object v5, v3

    goto :goto_1

    .line 1196
    :cond_0
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 1199
    :goto_1
    const/4 v6, 0x0

    .line 1200
    .local v6, "right":Lorg/mozilla/javascript/Node;
    if-eqz v4, :cond_1

    .line 1201
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 1204
    :cond_1
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/VariableInitializer;->isDestructuring()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1205
    if-nez v6, :cond_2

    .line 1206
    invoke-virtual {p1, v5}, Lorg/mozilla/javascript/ast/VariableDeclaration;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    goto :goto_2

    .line 1208
    :cond_2
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v7, v2}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 1210
    :try_start_0
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    .line 1212
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/VariableDeclaration;->getType()I

    move-result v8

    new-instance v9, Lorg/mozilla/javascript/IRFactory$$ExternalSyntheticLambda0;

    invoke-direct {v9, p0}, Lorg/mozilla/javascript/IRFactory$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/IRFactory;)V

    .line 1211
    invoke-virtual {v7, v8, v5, v6, v9}, Lorg/mozilla/javascript/Parser;->createDestructuringAssignment(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Parser$Transformer;)Lorg/mozilla/javascript/Node;

    move-result-object v7

    .line 1213
    .local v7, "d":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1, v7}, Lorg/mozilla/javascript/ast/VariableDeclaration;->addChildToBack(Lorg/mozilla/javascript/Node;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1215
    .end local v7    # "d":Lorg/mozilla/javascript/Node;
    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v7}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 1216
    goto :goto_2

    .line 1215
    :catchall_0
    move-exception v1

    iget-object v7, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v7}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 1216
    throw v1

    .line 1219
    :cond_3
    if-eqz v6, :cond_4

    .line 1220
    invoke-virtual {v5, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1222
    :cond_4
    invoke-virtual {p1, v5}, Lorg/mozilla/javascript/ast/VariableDeclaration;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1224
    .end local v2    # "var":Lorg/mozilla/javascript/ast/VariableInitializer;
    .end local v3    # "target":Lorg/mozilla/javascript/ast/AstNode;
    .end local v4    # "init":Lorg/mozilla/javascript/ast/AstNode;
    .end local v5    # "left":Lorg/mozilla/javascript/Node;
    .end local v6    # "right":Lorg/mozilla/javascript/Node;
    :goto_2
    goto :goto_0

    .line 1225
    :cond_5
    return-object p1
.end method

.method private transformVariables(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/ast/VariableDeclaration;

    .line 1182
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transformVariableInitializers(Lorg/mozilla/javascript/ast/VariableDeclaration;)Lorg/mozilla/javascript/Node;

    .line 1183
    return-object p1
.end method

.method private transformWhileLoop(Lorg/mozilla/javascript/ast/WhileLoop;)Lorg/mozilla/javascript/Node;
    .locals 7
    .param p1, "loop"    # Lorg/mozilla/javascript/ast/WhileLoop;

    .line 1229
    const/16 v0, 0x92

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/WhileLoop;->setType(I)Lorg/mozilla/javascript/Node;

    .line 1230
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/Parser;->pushScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 1232
    :try_start_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WhileLoop;->getCondition()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    move-object v4, v0

    .line 1233
    .local v4, "cond":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WhileLoop;->getBody()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1234
    .local v3, "body":Lorg/mozilla/javascript/Node;
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x1

    move-object v1, p1

    .end local p1    # "loop":Lorg/mozilla/javascript/ast/WhileLoop;
    .local v1, "loop":Lorg/mozilla/javascript/ast/WhileLoop;
    :try_start_1
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/IRFactory;->createLoop(Lorg/mozilla/javascript/ast/Jump;ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1236
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1234
    return-object p1

    .line 1236
    .end local v3    # "body":Lorg/mozilla/javascript/Node;
    .end local v4    # "cond":Lorg/mozilla/javascript/Node;
    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_0

    .end local v1    # "loop":Lorg/mozilla/javascript/ast/WhileLoop;
    .restart local p1    # "loop":Lorg/mozilla/javascript/ast/WhileLoop;
    :catchall_1
    move-exception v0

    move-object v1, p1

    move-object p1, v0

    .end local p1    # "loop":Lorg/mozilla/javascript/ast/WhileLoop;
    .restart local v1    # "loop":Lorg/mozilla/javascript/ast/WhileLoop;
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Parser;->popScope()V

    .line 1237
    throw p1
.end method

.method private transformWith(Lorg/mozilla/javascript/ast/WithStatement;)Lorg/mozilla/javascript/Node;
    .locals 4
    .param p1, "node"    # Lorg/mozilla/javascript/ast/WithStatement;

    .line 1241
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WithStatement;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1242
    .local v0, "expr":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WithStatement;->getStatement()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1243
    .local v1, "stmt":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WithStatement;->getLineno()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/WithStatement;->getColumn()I

    move-result v3

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/mozilla/javascript/IRFactory;->createWith(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;II)Lorg/mozilla/javascript/Node;

    move-result-object v2

    return-object v2
.end method

.method private transformXmlLiteral(Lorg/mozilla/javascript/ast/XmlLiteral;)Lorg/mozilla/javascript/Node;
    .locals 13
    .param p1, "node"    # Lorg/mozilla/javascript/ast/XmlLiteral;

    .line 1256
    new-instance v0, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlLiteral;->getLineno()I

    move-result v1

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlLiteral;->getColumn()I

    move-result v2

    const/16 v3, 0x1e

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/javascript/Node;-><init>(III)V

    .line 1257
    .local v0, "pnXML":Lorg/mozilla/javascript/Node;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlLiteral;->getFragments()Ljava/util/List;

    move-result-object v1

    .line 1259
    .local v1, "frags":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/XmlFragment;>;"
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/ast/XmlString;

    .line 1260
    .local v2, "first":Lorg/mozilla/javascript/ast/XmlString;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/XmlString;->getXml()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "<>"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    .line 1261
    .local v3, "anon":Z
    iget-object v4, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    if-eqz v3, :cond_0

    const-string v5, "XMLList"

    goto :goto_0

    :cond_0
    const-string v5, "XML"

    :goto_0
    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Parser;->createName(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1263
    const/4 v4, 0x0

    .line 1264
    .local v4, "pn":Lorg/mozilla/javascript/Node;
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/mozilla/javascript/ast/XmlFragment;

    .line 1265
    .local v6, "frag":Lorg/mozilla/javascript/ast/XmlFragment;
    instance-of v7, v6, Lorg/mozilla/javascript/ast/XmlString;

    const/16 v8, 0x15

    if-eqz v7, :cond_2

    .line 1266
    move-object v7, v6

    check-cast v7, Lorg/mozilla/javascript/ast/XmlString;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/XmlString;->getXml()Ljava/lang/String;

    move-result-object v7

    .line 1267
    .local v7, "xml":Ljava/lang/String;
    if-nez v4, :cond_1

    .line 1268
    invoke-static {v7}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    goto :goto_2

    .line 1270
    :cond_1
    invoke-static {v7}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v9

    invoke-static {v8, v4, v9}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1272
    .end local v7    # "xml":Ljava/lang/String;
    :goto_2
    goto :goto_5

    .line 1273
    :cond_2
    move-object v7, v6

    check-cast v7, Lorg/mozilla/javascript/ast/XmlExpression;

    .line 1274
    .local v7, "xexpr":Lorg/mozilla/javascript/ast/XmlExpression;
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/XmlExpression;->isXmlAttribute()Z

    move-result v9

    .line 1276
    .local v9, "isXmlAttr":Z
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/XmlExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    instance-of v10, v10, Lorg/mozilla/javascript/ast/EmptyExpression;

    if-eqz v10, :cond_3

    .line 1277
    const-string v10, ""

    invoke-static {v10}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .local v10, "expr":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .line 1279
    .end local v10    # "expr":Lorg/mozilla/javascript/Node;
    :cond_3
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/XmlExpression;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v10

    invoke-direct {p0, v10}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1281
    .restart local v10    # "expr":Lorg/mozilla/javascript/Node;
    :goto_3
    if-eqz v9, :cond_4

    .line 1283
    const/16 v11, 0x53

    invoke-static {v11, v10}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1284
    const-string v11, "\""

    invoke-static {v11}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v12

    invoke-static {v8, v12, v10}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 1285
    .local v12, "prepend":Lorg/mozilla/javascript/Node;
    invoke-static {v11}, Lorg/mozilla/javascript/IRFactory;->createString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v11

    invoke-static {v8, v12, v11}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1286
    .end local v12    # "prepend":Lorg/mozilla/javascript/Node;
    goto :goto_4

    .line 1287
    :cond_4
    const/16 v11, 0x54

    invoke-static {v11, v10}, Lorg/mozilla/javascript/IRFactory;->createUnary(ILorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 1289
    :goto_4
    invoke-static {v8, v4, v10}, Lorg/mozilla/javascript/IRFactory;->createBinary(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 1291
    .end local v6    # "frag":Lorg/mozilla/javascript/ast/XmlFragment;
    .end local v7    # "xexpr":Lorg/mozilla/javascript/ast/XmlExpression;
    .end local v9    # "isXmlAttr":Z
    .end local v10    # "expr":Lorg/mozilla/javascript/Node;
    :goto_5
    goto :goto_1

    .line 1293
    :cond_5
    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 1294
    return-object v0
.end method

.method private transformXmlMemberGet(Lorg/mozilla/javascript/ast/XmlMemberGet;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/ast/XmlMemberGet;

    .line 1298
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getMemberRef()Lorg/mozilla/javascript/ast/XmlRef;

    move-result-object v0

    .line 1299
    .local v0, "ref":Lorg/mozilla/javascript/ast/XmlRef;
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getLeft()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 1300
    .local v1, "pn":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/XmlRef;->isAttributeAccess()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1301
    .local v2, "flags":I
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlMemberGet;->getType()I

    move-result v3

    const/16 v4, 0x9d

    if-ne v3, v4, :cond_1

    .line 1302
    or-int/lit8 v2, v2, 0x4

    .line 1304
    :cond_1
    invoke-direct {p0, v1, v0, v2}, Lorg/mozilla/javascript/IRFactory;->transformXmlRef(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/XmlRef;I)Lorg/mozilla/javascript/Node;

    move-result-object v3

    return-object v3
.end method

.method private transformXmlRef(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/XmlRef;I)Lorg/mozilla/javascript/Node;
    .locals 8
    .param p1, "pn"    # Lorg/mozilla/javascript/Node;
    .param p2, "node"    # Lorg/mozilla/javascript/ast/XmlRef;
    .param p3, "memberTypeFlags"    # I

    .line 1314
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/XmlRef;->getNamespace()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    .line 1315
    .local v0, "namespace":Lorg/mozilla/javascript/ast/Name;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v4, v1

    .line 1316
    .local v4, "ns":Ljava/lang/String;
    instance-of v1, p2, Lorg/mozilla/javascript/ast/XmlPropRef;

    if-eqz v1, :cond_1

    .line 1317
    move-object v1, p2

    check-cast v1, Lorg/mozilla/javascript/ast/XmlPropRef;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/XmlPropRef;->getPropName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v5

    .line 1318
    .local v5, "name":Ljava/lang/String;
    iget v7, p2, Lorg/mozilla/javascript/ast/XmlRef;->type:I

    move-object v2, p0

    move-object v3, p1

    move v6, p3

    .end local p1    # "pn":Lorg/mozilla/javascript/Node;
    .end local p3    # "memberTypeFlags":I
    .local v3, "pn":Lorg/mozilla/javascript/Node;
    .local v6, "memberTypeFlags":I
    invoke-direct/range {v2 .. v7}, Lorg/mozilla/javascript/IRFactory;->createPropertyGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Ljava/lang/String;II)Lorg/mozilla/javascript/Node;

    move-result-object p1

    return-object p1

    .line 1320
    .end local v3    # "pn":Lorg/mozilla/javascript/Node;
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "memberTypeFlags":I
    .restart local p1    # "pn":Lorg/mozilla/javascript/Node;
    .restart local p3    # "memberTypeFlags":I
    :cond_1
    move-object v2, p0

    move-object v3, p1

    move v6, p3

    .end local p1    # "pn":Lorg/mozilla/javascript/Node;
    .end local p3    # "memberTypeFlags":I
    .restart local v3    # "pn":Lorg/mozilla/javascript/Node;
    .restart local v6    # "memberTypeFlags":I
    move-object p1, p2

    check-cast p1, Lorg/mozilla/javascript/ast/XmlElemRef;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlElemRef;->getExpression()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object p1

    .line 1321
    .local p1, "expr":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v3, v4, p1, v6}, Lorg/mozilla/javascript/IRFactory;->createElementGet(Lorg/mozilla/javascript/Node;Ljava/lang/String;Lorg/mozilla/javascript/Node;I)Lorg/mozilla/javascript/Node;

    move-result-object p3

    return-object p3
.end method

.method private transformXmlRef(Lorg/mozilla/javascript/ast/XmlRef;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "node"    # Lorg/mozilla/javascript/ast/XmlRef;

    .line 1309
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/XmlRef;->isAttributeAccess()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1310
    .local v0, "memberTypeFlags":I
    :goto_0
    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lorg/mozilla/javascript/IRFactory;->transformXmlRef(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/XmlRef;I)Lorg/mozilla/javascript/Node;

    move-result-object v1

    return-object v1
.end method

.method private transformYield(Lorg/mozilla/javascript/ast/Yield;)Lorg/mozilla/javascript/Node;
    .locals 5
    .param p1, "node"    # Lorg/mozilla/javascript/ast/Yield;

    .line 1247
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getValue()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getValue()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 1248
    .local v0, "kid":Lorg/mozilla/javascript/Node;
    :goto_0
    if-eqz v0, :cond_1

    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getType()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getLineno()I

    move-result v3

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getColumn()I

    move-result v4

    invoke-direct {v1, v2, v0, v3, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;II)V

    return-object v1

    .line 1249
    :cond_1
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getType()I

    move-result v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getLineno()I

    move-result v3

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/Yield;->getColumn()I

    move-result v4

    invoke-direct {v1, v2, v3, v4}, Lorg/mozilla/javascript/Node;-><init>(III)V

    return-object v1
.end method


# virtual methods
.method decompileFunctionHeader(Lorg/mozilla/javascript/ast/FunctionNode;)Lorg/mozilla/javascript/Node;
    .locals 2
    .param p1, "fn"    # Lorg/mozilla/javascript/ast/FunctionNode;

    .line 2362
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2363
    return-object v1

    .line 2364
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getMemberExprNode()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2365
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/FunctionNode;->getMemberExprNode()Lorg/mozilla/javascript/ast/AstNode;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    return-object v0

    .line 2367
    :cond_1
    return-object v1
.end method

.method isDestructuring(Lorg/mozilla/javascript/Node;)Z
    .locals 1
    .param p1, "n"    # Lorg/mozilla/javascript/Node;

    .line 2358
    instance-of v0, p1, Lorg/mozilla/javascript/ast/DestructuringForm;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ast/DestructuringForm;

    invoke-interface {v0}, Lorg/mozilla/javascript/ast/DestructuringForm;->isDestructuring()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public transformTree(Lorg/mozilla/javascript/ast/AstRoot;)Lorg/mozilla/javascript/ast/ScriptNode;
    .locals 3
    .param p1, "root"    # Lorg/mozilla/javascript/ast/AstRoot;

    .line 121
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    iput-object p1, v0, Lorg/mozilla/javascript/Parser;->currentScriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 122
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstRoot;->isInStrictMode()Z

    move-result v1

    iput-boolean v1, v0, Lorg/mozilla/javascript/Parser;->inUseStrictDirective:Z

    .line 129
    iget-object v0, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->push(Lorg/mozilla/javascript/ast/AstNode;)V

    .line 131
    :try_start_0
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/IRFactory;->transform(Lorg/mozilla/javascript/ast/AstNode;)Lorg/mozilla/javascript/Node;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ast/ScriptNode;
    :try_end_0
    .catch Lorg/mozilla/javascript/Parser$ParserException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v1}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 131
    return-object v0

    .line 136
    :catchall_0
    move-exception v0

    goto :goto_0

    .line 132
    :catch_0
    move-exception v0

    .line 133
    .local v0, "e":Lorg/mozilla/javascript/Parser$ParserException;
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->parser:Lorg/mozilla/javascript/Parser;

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/AstRoot;->getLineno()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Parser;->reportErrorsIfExists(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 134
    nop

    .line 136
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v1}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 134
    const/4 v1, 0x0

    return-object v1

    .line 136
    .end local v0    # "e":Lorg/mozilla/javascript/Parser$ParserException;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/IRFactory;->astNodePos:Lorg/mozilla/javascript/IRFactory$AstNodePosition;

    invoke-virtual {v1}, Lorg/mozilla/javascript/IRFactory$AstNodePosition;->pop()V

    .line 137
    throw v0
.end method
