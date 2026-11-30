.class public Lorg/mozilla/javascript/NodeTransformer;
.super Ljava/lang/Object;
.source "NodeTransformer.java"


# instance fields
.field private hasFinally:Z

.field private loopEnds:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lorg/mozilla/javascript/Node;",
            ">;"
        }
    .end annotation
.end field

.field private loops:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lorg/mozilla/javascript/Node;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addBeforeCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p0, "parent"    # Lorg/mozilla/javascript/Node;
    .param p1, "previous"    # Lorg/mozilla/javascript/Node;
    .param p2, "current"    # Lorg/mozilla/javascript/Node;
    .param p3, "toAdd"    # Lorg/mozilla/javascript/Node;

    .line 542
    if-nez p1, :cond_1

    .line 543
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    if-eq p2, v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 544
    :cond_0
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    goto :goto_0

    .line 546
    :cond_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    if-eq p2, v0, :cond_2

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 547
    :cond_2
    invoke-virtual {p0, p3, p1}, Lorg/mozilla/javascript/Node;->addChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 549
    :goto_0
    return-object p3
.end method

.method private static replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 1
    .param p0, "parent"    # Lorg/mozilla/javascript/Node;
    .param p1, "previous"    # Lorg/mozilla/javascript/Node;
    .param p2, "current"    # Lorg/mozilla/javascript/Node;
    .param p3, "replacement"    # Lorg/mozilla/javascript/Node;

    .line 553
    if-nez p1, :cond_1

    .line 554
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    if-eq p2, v0, :cond_0

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 555
    :cond_0
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/javascript/Node;->replaceChild(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    goto :goto_0

    .line 556
    :cond_1
    iget-object v0, p1, Lorg/mozilla/javascript/Node;->next:Lorg/mozilla/javascript/Node;

    if-ne v0, p2, :cond_2

    .line 559
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/Node;->replaceChildAfter(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    goto :goto_0

    .line 561
    :cond_2
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/javascript/Node;->replaceChild(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 563
    :goto_0
    return-object p3
.end method

.method private transformCompilationUnit(Lorg/mozilla/javascript/ast/ScriptNode;Z)V
    .locals 10
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "inStrictMode"    # Z

    .line 51
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NodeTransformer;->loops:Ljava/util/Deque;

    .line 52
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Ljava/util/Deque;

    .line 55
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/NodeTransformer;->hasFinally:Z

    .line 58
    nop

    .line 59
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v1

    const/16 v2, 0x7a

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v3

    :goto_1
    move v8, v1

    .line 60
    .local v8, "createScopeObjects":Z
    if-nez v8, :cond_2

    move v0, v3

    :cond_2
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->flattenSymbolTable(Z)V

    .line 64
    move-object v6, p1

    move-object v7, p1

    move-object v4, p0

    move-object v5, p1

    move v9, p2

    .end local p1    # "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local p2    # "inStrictMode":Z
    .local v5, "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    .local v9, "inStrictMode":Z
    invoke-direct/range {v4 .. v9}, Lorg/mozilla/javascript/NodeTransformer;->transformCompilationUnit_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/Scope;ZZ)V

    .line 65
    return-void
.end method

.method private transformCompilationUnit_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/Scope;ZZ)V
    .locals 18
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "parent"    # Lorg/mozilla/javascript/Node;
    .param p3, "scope"    # Lorg/mozilla/javascript/ast/Scope;
    .param p4, "createScopeObjects"    # Z
    .param p5, "inStrictMode"    # Z

    .line 73
    move-object/from16 v0, p0

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    const/4 v1, 0x0

    .line 76
    .local v1, "node":Lorg/mozilla/javascript/Node;
    :goto_0
    const/4 v2, 0x0

    .line 77
    .local v2, "previous":Lorg/mozilla/javascript/Node;
    if-nez v1, :cond_0

    .line 78
    invoke-virtual {v6}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    move-object v8, v2

    goto :goto_1

    .line 80
    :cond_0
    move-object v2, v1

    .line 81
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    move-object v8, v2

    .line 83
    .end local v2    # "previous":Lorg/mozilla/javascript/Node;
    .local v8, "previous":Lorg/mozilla/javascript/Node;
    :goto_1
    if-nez v1, :cond_1

    .line 84
    nop

    .line 431
    .end local v8    # "previous":Lorg/mozilla/javascript/Node;
    return-void

    .line 87
    .restart local v8    # "previous":Lorg/mozilla/javascript/Node;
    :cond_1
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    .line 88
    .local v2, "type":I
    const/16 v3, 0xac

    const/16 v4, 0xa7

    const/16 v5, 0x8f

    const/16 v9, 0x2c

    if-eqz p4, :cond_5

    const/16 v10, 0xab

    if-eq v2, v5, :cond_2

    const/16 v11, 0x92

    if-eq v2, v11, :cond_2

    if-ne v2, v10, :cond_5

    :cond_2
    instance-of v11, v1, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v11, :cond_5

    .line 91
    move-object v11, v1

    check-cast v11, Lorg/mozilla/javascript/ast/Scope;

    .line 92
    .local v11, "newScope":Lorg/mozilla/javascript/ast/Scope;
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/Scope;->getSymbolTable()Ljava/util/Map;

    move-result-object v12

    if-eqz v12, :cond_5

    .line 95
    new-instance v12, Lorg/mozilla/javascript/Node;

    if-ne v2, v10, :cond_3

    move v10, v3

    goto :goto_2

    :cond_3
    move v10, v4

    :goto_2
    invoke-direct {v12, v10}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 96
    .local v12, "let":Lorg/mozilla/javascript/Node;
    new-instance v10, Lorg/mozilla/javascript/Node;

    invoke-direct {v10, v4}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 97
    .local v10, "innerLet":Lorg/mozilla/javascript/Node;
    invoke-virtual {v12, v10}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 98
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/Scope;->getSymbolTable()Ljava/util/Map;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 99
    .local v14, "name":Ljava/lang/String;
    invoke-static {v9, v14}, Lorg/mozilla/javascript/Node;->newString(ILjava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v15

    invoke-virtual {v10, v15}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 100
    .end local v14    # "name":Ljava/lang/String;
    goto :goto_3

    .line 101
    :cond_4
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Lorg/mozilla/javascript/ast/Scope;->setSymbolTable(Ljava/util/Map;)V

    .line 102
    move-object v13, v1

    .line 103
    .local v13, "oldNode":Lorg/mozilla/javascript/Node;
    invoke-static {v6, v8, v1, v12}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 104
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    .line 105
    invoke-virtual {v12, v13}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    move-object v10, v1

    move v11, v2

    goto :goto_4

    .line 109
    .end local v10    # "innerLet":Lorg/mozilla/javascript/Node;
    .end local v11    # "newScope":Lorg/mozilla/javascript/ast/Scope;
    .end local v12    # "let":Lorg/mozilla/javascript/Node;
    .end local v13    # "oldNode":Lorg/mozilla/javascript/Node;
    :cond_5
    move-object v10, v1

    move v11, v2

    .end local v1    # "node":Lorg/mozilla/javascript/Node;
    .end local v2    # "type":I
    .local v10, "node":Lorg/mozilla/javascript/Node;
    .local v11, "type":I
    :goto_4
    const/16 v2, 0x88

    const/16 v12, 0x7a

    const/16 v13, 0x5a

    const/16 v14, 0x36

    const/16 v17, 0x0

    const/4 v15, 0x3

    const/4 v1, 0x1

    sparse-switch v11, :sswitch_data_0

    goto/16 :goto_1c

    .line 262
    :sswitch_0
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 263
    .local v2, "child":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v13

    if-ne v13, v4, :cond_a

    .line 266
    nop

    .line 267
    invoke-virtual/range {p1 .. p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v3

    if-ne v3, v12, :cond_6

    move-object/from16 v3, p1

    check-cast v3, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 268
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v3

    if-eqz v3, :cond_7

    :cond_6
    move/from16 v17, v1

    :cond_7
    move/from16 v1, v17

    .line 269
    .local v1, "createWith":Z
    invoke-virtual {v0, v1, v6, v8, v10}, Lorg/mozilla/javascript/NodeTransformer;->visitLet(ZLorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 270
    move-object v2, v10

    goto/16 :goto_1d

    .line 311
    .end local v1    # "createWith":Z
    .end local v2    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_1
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Lorg/mozilla/javascript/ast/Scope;->getDefiningScope(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v1

    .line 312
    .local v1, "defining":Lorg/mozilla/javascript/ast/Scope;
    if-eqz v1, :cond_8

    .line 313
    invoke-virtual {v10, v1}, Lorg/mozilla/javascript/Node;->setScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 316
    .end local v1    # "defining":Lorg/mozilla/javascript/ast/Scope;
    :cond_8
    goto/16 :goto_1c

    .line 119
    :sswitch_2
    iget-object v1, v0, Lorg/mozilla/javascript/NodeTransformer;->loops:Ljava/util/Deque;

    invoke-interface {v1, v10}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 120
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 121
    .local v1, "leave":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    if-eq v2, v15, :cond_9

    .line 122
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 124
    :cond_9
    iget-object v2, v0, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Ljava/util/Deque;

    invoke-interface {v2, v1}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 125
    goto/16 :goto_1c

    .line 278
    .end local v1    # "leave":Lorg/mozilla/javascript/Node;
    :cond_a
    :sswitch_3
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 279
    .local v1, "result":Lorg/mozilla/javascript/Node;
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .local v2, "cursor":Lorg/mozilla/javascript/Node;
    :goto_5
    if-eqz v2, :cond_f

    .line 282
    move-object v4, v2

    .line 283
    .local v4, "n":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 284
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    if-ne v5, v9, :cond_d

    .line 285
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->hasChildren()Z

    move-result v5

    if-nez v5, :cond_b

    goto :goto_5

    .line 286
    :cond_b
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v5

    .line 287
    .local v5, "init":Lorg/mozilla/javascript/Node;
    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 288
    invoke-virtual {v4, v14}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 289
    new-instance v12, Lorg/mozilla/javascript/Node;

    .line 291
    const/16 v13, 0xa8

    if-ne v11, v13, :cond_c

    .line 292
    const/16 v13, 0xa9

    goto :goto_6

    .line 293
    :cond_c
    const/16 v13, 0x8

    :goto_6
    invoke-direct {v12, v13, v4, v5}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v4, v12

    .line 296
    .end local v5    # "init":Lorg/mozilla/javascript/Node;
    goto :goto_7

    .line 299
    :cond_d
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    if-ne v5, v3, :cond_e

    .line 301
    :goto_7
    new-instance v5, Lorg/mozilla/javascript/Node;

    const/16 v12, 0x93

    invoke-direct {v5, v12, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 302
    .local v5, "pop":Lorg/mozilla/javascript/Node;
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v12

    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getColumn()I

    move-result v13

    invoke-virtual {v5, v12, v13}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 303
    invoke-virtual {v1, v5}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 304
    .end local v4    # "n":Lorg/mozilla/javascript/Node;
    .end local v5    # "pop":Lorg/mozilla/javascript/Node;
    goto :goto_5

    .line 299
    .restart local v4    # "n":Lorg/mozilla/javascript/Node;
    :cond_e
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3

    .line 305
    .end local v2    # "cursor":Lorg/mozilla/javascript/Node;
    .end local v4    # "n":Lorg/mozilla/javascript/Node;
    :cond_f
    invoke-static {v6, v8, v10, v1}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 306
    move-object v2, v10

    goto/16 :goto_1d

    .line 213
    .end local v1    # "result":Lorg/mozilla/javascript/Node;
    :sswitch_4
    move-object v1, v10

    check-cast v1, Lorg/mozilla/javascript/ast/Jump;

    .line 214
    .local v1, "jump":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Jump;->getJumpStatement()Lorg/mozilla/javascript/ast/Jump;

    move-result-object v3

    .line 215
    .local v3, "jumpStatement":Lorg/mozilla/javascript/ast/Jump;
    if-nez v3, :cond_10

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 217
    :cond_10
    iget-object v4, v0, Lorg/mozilla/javascript/NodeTransformer;->loops:Ljava/util/Deque;

    invoke-interface {v4}, Ljava/util/Deque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_16

    .line 224
    iget-object v4, v0, Lorg/mozilla/javascript/NodeTransformer;->loops:Ljava/util/Deque;

    invoke-interface {v4}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_14

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/Node;

    .line 225
    .local v5, "n":Lorg/mozilla/javascript/Node;
    if-ne v5, v3, :cond_11

    .line 226
    goto :goto_b

    .line 229
    :cond_11
    invoke-virtual {v5}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v9

    .line 230
    .local v9, "elemtype":I
    if-ne v9, v2, :cond_12

    .line 231
    new-instance v12, Lorg/mozilla/javascript/Node;

    invoke-direct {v12, v15}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 232
    .local v12, "leave":Lorg/mozilla/javascript/Node;
    invoke-static {v6, v8, v10, v12}, Lorg/mozilla/javascript/NodeTransformer;->addBeforeCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    .end local v12    # "leave":Lorg/mozilla/javascript/Node;
    goto :goto_9

    .line 233
    :cond_12
    if-ne v9, v13, :cond_13

    .line 234
    move-object v12, v5

    check-cast v12, Lorg/mozilla/javascript/ast/Jump;

    .line 235
    .local v12, "tryNode":Lorg/mozilla/javascript/ast/Jump;
    new-instance v14, Lorg/mozilla/javascript/ast/Jump;

    const/16 v15, 0x95

    invoke-direct {v14, v15}, Lorg/mozilla/javascript/ast/Jump;-><init>(I)V

    .line 236
    .local v14, "jsrFinally":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v12}, Lorg/mozilla/javascript/ast/Jump;->getFinally()Lorg/mozilla/javascript/Node;

    move-result-object v15

    iput-object v15, v14, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 237
    invoke-static {v6, v8, v10, v14}, Lorg/mozilla/javascript/NodeTransformer;->addBeforeCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v8

    goto :goto_a

    .line 233
    .end local v12    # "tryNode":Lorg/mozilla/javascript/ast/Jump;
    .end local v14    # "jsrFinally":Lorg/mozilla/javascript/ast/Jump;
    :cond_13
    :goto_9
    nop

    .line 239
    .end local v5    # "n":Lorg/mozilla/javascript/Node;
    .end local v9    # "elemtype":I
    :goto_a
    const/4 v15, 0x3

    goto :goto_8

    .line 241
    :cond_14
    :goto_b
    const/16 v2, 0x85

    if-ne v11, v2, :cond_15

    .line 242
    iget-object v2, v3, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    iput-object v2, v1, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    goto :goto_c

    .line 244
    :cond_15
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/Jump;->getContinue()Lorg/mozilla/javascript/Node;

    move-result-object v2

    iput-object v2, v1, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 246
    :goto_c
    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/ast/Jump;->setType(I)Lorg/mozilla/javascript/Node;

    .line 248
    move-object v2, v10

    goto/16 :goto_1d

    .line 221
    :cond_16
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 113
    .end local v1    # "jump":Lorg/mozilla/javascript/ast/Jump;
    .end local v3    # "jumpStatement":Lorg/mozilla/javascript/ast/Jump;
    :sswitch_5
    iget-object v1, v0, Lorg/mozilla/javascript/NodeTransformer;->loops:Ljava/util/Deque;

    invoke-interface {v1, v10}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 114
    iget-object v1, v0, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Ljava/util/Deque;

    move-object v2, v10

    check-cast v2, Lorg/mozilla/javascript/ast/Jump;

    iget-object v2, v2, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    invoke-interface {v1, v2}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 115
    goto/16 :goto_1c

    .line 130
    :sswitch_6
    move-object v2, v10

    check-cast v2, Lorg/mozilla/javascript/ast/Jump;

    .line 131
    .local v2, "jump":Lorg/mozilla/javascript/ast/Jump;
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Jump;->getFinally()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 132
    .local v3, "finallytarget":Lorg/mozilla/javascript/Node;
    if-eqz v3, :cond_34

    .line 133
    iput-boolean v1, v0, Lorg/mozilla/javascript/NodeTransformer;->hasFinally:Z

    .line 134
    iget-object v1, v0, Lorg/mozilla/javascript/NodeTransformer;->loops:Ljava/util/Deque;

    invoke-interface {v1, v10}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 135
    iget-object v1, v0, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Ljava/util/Deque;

    invoke-interface {v1, v3}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    goto/16 :goto_1c

    .line 150
    .end local v2    # "jump":Lorg/mozilla/javascript/ast/Jump;
    .end local v3    # "finallytarget":Lorg/mozilla/javascript/Node;
    :sswitch_7
    move-object/from16 v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v1, v10}, Lorg/mozilla/javascript/ast/FunctionNode;->addResumptionPoint(Lorg/mozilla/javascript/Node;)V

    .line 151
    goto/16 :goto_1c

    .line 409
    :sswitch_8
    const/16 v1, 0xc

    invoke-virtual {v10, v1}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, [Ljava/lang/Object;

    .line 410
    .local v9, "propertyIds":[Ljava/lang/Object;
    if-eqz v9, :cond_1a

    .line 411
    array-length v12, v9

    move/from16 v13, v17

    :goto_d
    if-ge v13, v12, :cond_19

    aget-object v14, v9, v13

    .line 412
    .local v14, "propertyId":Ljava/lang/Object;
    instance-of v1, v14, Lorg/mozilla/javascript/Node;

    if-nez v1, :cond_17

    move-object/from16 v3, p1

    goto :goto_f

    .line 413
    :cond_17
    move-object v2, v14

    check-cast v2, Lorg/mozilla/javascript/Node;

    .line 416
    instance-of v1, v10, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v1, :cond_18

    move-object v1, v10

    check-cast v1, Lorg/mozilla/javascript/ast/Scope;

    move-object v3, v1

    goto :goto_e

    :cond_18
    move-object v3, v7

    .line 413
    :goto_e
    move-object/from16 v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/NodeTransformer;->transformCompilationUnit_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/Scope;ZZ)V

    move-object v3, v1

    .line 411
    .end local v14    # "propertyId":Ljava/lang/Object;
    :goto_f
    add-int/lit8 v13, v13, 0x1

    goto :goto_d

    :cond_19
    move-object/from16 v3, p1

    goto/16 :goto_1c

    .line 410
    :cond_1a
    move-object/from16 v3, p1

    goto/16 :goto_1c

    .line 252
    .end local v9    # "propertyIds":[Ljava/lang/Object;
    :sswitch_9
    move-object/from16 v3, p1

    invoke-virtual {v0, v10, v3}, Lorg/mozilla/javascript/NodeTransformer;->visitCall(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 253
    goto/16 :goto_1c

    .line 109
    :sswitch_a
    move-object/from16 v3, p1

    goto :goto_10

    .line 256
    :sswitch_b
    move-object/from16 v3, p1

    invoke-virtual {v0, v10, v3}, Lorg/mozilla/javascript/NodeTransformer;->visitNew(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 257
    goto/16 :goto_1c

    .line 349
    :sswitch_c
    move-object/from16 v3, p1

    if-eqz p5, :cond_1b

    .line 350
    const/16 v1, 0x50

    invoke-virtual {v10, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 351
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v1

    if-ne v1, v14, :cond_1b

    .line 352
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 353
    .local v1, "name":Lorg/mozilla/javascript/Node;
    instance-of v2, v1, Lorg/mozilla/javascript/ast/Name;

    if-eqz v2, :cond_1b

    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/ast/Name;

    .line 354
    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v2

    const-string v4, "eval"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 356
    const-string/jumbo v2, "syntax error"

    invoke-static {v2}, Lorg/mozilla/javascript/Context;->reportError(Ljava/lang/String;)V

    .line 366
    .end local v1    # "name":Lorg/mozilla/javascript/Node;
    :cond_1b
    :goto_10
    if-eqz p4, :cond_1c

    .line 367
    goto/16 :goto_1c

    .line 370
    :cond_1c
    const/16 v1, 0x1f

    if-ne v11, v9, :cond_1d

    .line 371
    move-object v2, v10

    .local v2, "nameSource":Lorg/mozilla/javascript/Node;
    goto :goto_11

    .line 373
    .end local v2    # "nameSource":Lorg/mozilla/javascript/Node;
    :cond_1d
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 374
    .restart local v2    # "nameSource":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v4

    if-eq v4, v14, :cond_1f

    .line 375
    if-ne v11, v1, :cond_1e

    .line 376
    goto/16 :goto_1c

    .line 378
    :cond_1e
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 381
    :cond_1f
    :goto_11
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v4

    if-eqz v4, :cond_20

    .line 382
    goto/16 :goto_1c

    .line 384
    :cond_20
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v4

    .line 385
    .local v4, "name":Ljava/lang/String;
    invoke-virtual {v7, v4}, Lorg/mozilla/javascript/ast/Scope;->getDefiningScope(Ljava/lang/String;)Lorg/mozilla/javascript/ast/Scope;

    move-result-object v5

    .line 386
    .local v5, "defining":Lorg/mozilla/javascript/ast/Scope;
    if-eqz v5, :cond_34

    .line 387
    invoke-virtual {v2, v5}, Lorg/mozilla/javascript/Node;->setScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 388
    if-ne v11, v9, :cond_21

    .line 389
    const/16 v1, 0x3c

    invoke-virtual {v10, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto/16 :goto_1c

    .line 390
    :cond_21
    const/16 v9, 0x2e

    const/16 v12, 0x8

    if-eq v11, v12, :cond_25

    const/16 v12, 0x50

    if-ne v11, v12, :cond_22

    goto :goto_12

    .line 393
    :cond_22
    const/16 v12, 0xa9

    if-ne v11, v12, :cond_23

    .line 394
    const/16 v1, 0xaa

    invoke-virtual {v10, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 395
    invoke-virtual {v2, v9}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto/16 :goto_1c

    .line 396
    :cond_23
    if-ne v11, v1, :cond_24

    .line 398
    new-instance v1, Lorg/mozilla/javascript/Node;

    const/16 v9, 0x31

    invoke-direct {v1, v9}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 399
    .local v1, "n":Lorg/mozilla/javascript/Node;
    invoke-static {v6, v8, v10, v1}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 400
    .end local v1    # "n":Lorg/mozilla/javascript/Node;
    move-object v2, v10

    goto/16 :goto_1d

    .line 401
    :cond_24
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 391
    :cond_25
    :goto_12
    const/16 v1, 0x3d

    invoke-virtual {v10, v1}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 392
    invoke-virtual {v2, v9}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto/16 :goto_1c

    .line 325
    .end local v2    # "nameSource":Lorg/mozilla/javascript/Node;
    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "defining":Lorg/mozilla/javascript/ast/Scope;
    :sswitch_d
    move-object/from16 v3, p1

    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 326
    .local v1, "child":Lorg/mozilla/javascript/Node;
    const/4 v2, 0x7

    if-ne v11, v2, :cond_29

    .line 327
    :goto_13
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v4, 0x1a

    if-ne v2, v4, :cond_26

    .line 328
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_13

    .line 330
    :cond_26
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v4, 0xc

    if-eq v2, v4, :cond_27

    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v4, 0xd

    if-ne v2, v4, :cond_29

    .line 331
    :cond_27
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 332
    .local v2, "first":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getLastChild()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 333
    .local v4, "last":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    const-string/jumbo v12, "undefined"

    if-ne v5, v9, :cond_28

    .line 334
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 335
    move-object v1, v4

    goto :goto_14

    .line 336
    :cond_28
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    if-ne v5, v9, :cond_29

    .line 337
    invoke-virtual {v4}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_29

    .line 338
    move-object v1, v2

    .line 342
    .end local v2    # "first":Lorg/mozilla/javascript/Node;
    .end local v4    # "last":Lorg/mozilla/javascript/Node;
    :cond_29
    :goto_14
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v4, 0x21

    if-ne v2, v4, :cond_34

    .line 343
    const/16 v2, 0x22

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    goto/16 :goto_1c

    .line 155
    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    :sswitch_e
    move-object/from16 v3, p1

    .line 156
    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v4

    if-ne v4, v12, :cond_2a

    move-object v4, v3

    check-cast v4, Lorg/mozilla/javascript/ast/FunctionNode;

    .line 157
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/FunctionNode;->isGenerator()Z

    move-result v4

    if-eqz v4, :cond_2a

    move/from16 v17, v1

    goto :goto_15

    :cond_2a
    nop

    .line 158
    .local v17, "isGenerator":Z
    :goto_15
    if-eqz v17, :cond_2b

    .line 159
    const/16 v4, 0x14

    invoke-virtual {v10, v4, v1}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 168
    :cond_2b
    iget-boolean v1, v0, Lorg/mozilla/javascript/NodeTransformer;->hasFinally:Z

    if-nez v1, :cond_2c

    goto/16 :goto_1c

    .line 169
    :cond_2c
    const/4 v1, 0x0

    .line 171
    .local v1, "unwindBlock":Lorg/mozilla/javascript/Node;
    iget-object v4, v0, Lorg/mozilla/javascript/NodeTransformer;->loops:Ljava/util/Deque;

    invoke-interface {v4}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v9, v1

    .end local v1    # "unwindBlock":Lorg/mozilla/javascript/Node;
    .local v9, "unwindBlock":Lorg/mozilla/javascript/Node;
    :goto_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_31

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Node;

    .line 172
    .local v1, "n":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v12

    .line 173
    .local v12, "elemtype":I
    if-eq v12, v13, :cond_2e

    if-ne v12, v2, :cond_2d

    goto :goto_17

    :cond_2d
    const/4 v14, 0x3

    const/16 v15, 0x95

    goto :goto_19

    .line 175
    :cond_2e
    :goto_17
    if-ne v12, v13, :cond_2f

    .line 176
    new-instance v14, Lorg/mozilla/javascript/ast/Jump;

    const/16 v15, 0x95

    invoke-direct {v14, v15}, Lorg/mozilla/javascript/ast/Jump;-><init>(I)V

    .line 177
    .local v14, "jsrnode":Lorg/mozilla/javascript/ast/Jump;
    move-object/from16 v16, v1

    check-cast v16, Lorg/mozilla/javascript/ast/Jump;

    invoke-virtual/range {v16 .. v16}, Lorg/mozilla/javascript/ast/Jump;->getFinally()Lorg/mozilla/javascript/Node;

    move-result-object v2

    iput-object v2, v14, Lorg/mozilla/javascript/ast/Jump;->target:Lorg/mozilla/javascript/Node;

    .line 178
    nop

    .line 179
    .local v14, "unwind":Lorg/mozilla/javascript/Node;
    move-object v2, v14

    const/4 v14, 0x3

    goto :goto_18

    .line 180
    .end local v14    # "unwind":Lorg/mozilla/javascript/Node;
    :cond_2f
    const/16 v15, 0x95

    new-instance v2, Lorg/mozilla/javascript/Node;

    const/4 v14, 0x3

    invoke-direct {v2, v14}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 182
    .local v2, "unwind":Lorg/mozilla/javascript/Node;
    :goto_18
    if-nez v9, :cond_30

    .line 183
    new-instance v13, Lorg/mozilla/javascript/Node;

    invoke-direct {v13, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v9, v13

    .line 184
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getLineno()I

    move-result v13

    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getColumn()I

    move-result v5

    invoke-virtual {v2, v13, v5}, Lorg/mozilla/javascript/Node;->setLineColumnNumber(II)V

    .line 186
    :cond_30
    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 188
    .end local v1    # "n":Lorg/mozilla/javascript/Node;
    .end local v2    # "unwind":Lorg/mozilla/javascript/Node;
    .end local v12    # "elemtype":I
    :goto_19
    const/16 v2, 0x88

    const/16 v5, 0x8f

    const/16 v13, 0x5a

    goto :goto_16

    .line 189
    :cond_31
    if-eqz v9, :cond_34

    .line 190
    move-object v1, v10

    .line 191
    .local v1, "returnNode":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 192
    .local v12, "returnExpr":Lorg/mozilla/javascript/Node;
    invoke-static {v6, v8, v10, v9}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 193
    if-eqz v12, :cond_33

    if-eqz v17, :cond_32

    goto :goto_1a

    .line 196
    :cond_32
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v4, 0x94

    invoke-direct {v2, v4, v12}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 197
    .local v2, "store":Lorg/mozilla/javascript/Node;
    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 198
    new-instance v4, Lorg/mozilla/javascript/Node;

    const/16 v5, 0x46

    invoke-direct {v4, v5}, Lorg/mozilla/javascript/Node;-><init>(I)V

    move-object v13, v4

    .line 199
    .end local v1    # "returnNode":Lorg/mozilla/javascript/Node;
    .local v13, "returnNode":Lorg/mozilla/javascript/Node;
    invoke-virtual {v9, v13}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 201
    move/from16 v4, p4

    move/from16 v5, p5

    move-object v1, v3

    move-object v3, v7

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/NodeTransformer;->transformCompilationUnit_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/Scope;ZZ)V

    .line 205
    .end local v2    # "store":Lorg/mozilla/javascript/Node;
    goto :goto_1b

    .line 194
    .end local v13    # "returnNode":Lorg/mozilla/javascript/Node;
    .restart local v1    # "returnNode":Lorg/mozilla/javascript/Node;
    :cond_33
    :goto_1a
    invoke-virtual {v9, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 76
    .end local v1    # "returnNode":Lorg/mozilla/javascript/Node;
    .end local v8    # "previous":Lorg/mozilla/javascript/Node;
    .end local v9    # "unwindBlock":Lorg/mozilla/javascript/Node;
    .end local v11    # "type":I
    .end local v12    # "returnExpr":Lorg/mozilla/javascript/Node;
    .end local v17    # "isGenerator":Z
    :goto_1b
    move-object/from16 v7, p3

    move-object v1, v10

    goto/16 :goto_0

    .line 142
    .restart local v8    # "previous":Lorg/mozilla/javascript/Node;
    .restart local v11    # "type":I
    :sswitch_f
    iget-object v1, v0, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_34

    iget-object v1, v0, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v10, :cond_34

    .line 143
    iget-object v1, v0, Lorg/mozilla/javascript/NodeTransformer;->loopEnds:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    .line 144
    iget-object v1, v0, Lorg/mozilla/javascript/NodeTransformer;->loops:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    .line 424
    :cond_34
    :goto_1c
    move-object v2, v10

    .end local v10    # "node":Lorg/mozilla/javascript/Node;
    .local v2, "node":Lorg/mozilla/javascript/Node;
    :goto_1d
    nop

    .line 427
    instance-of v1, v2, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v1, :cond_35

    move-object v7, v2

    check-cast v7, Lorg/mozilla/javascript/ast/Scope;

    move-object v3, v7

    goto :goto_1e

    :cond_35
    move-object/from16 v3, p3

    .line 424
    :goto_1e
    move-object/from16 v1, p1

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/NodeTransformer;->transformCompilationUnit_r(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/Scope;ZZ)V

    .line 430
    .end local v8    # "previous":Lorg/mozilla/javascript/Node;
    .end local v11    # "type":I
    move-object/from16 v0, p0

    move-object/from16 v7, p3

    move-object v1, v2

    goto/16 :goto_0

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_f
        0x4 -> :sswitch_e
        0x7 -> :sswitch_d
        0x8 -> :sswitch_c
        0x1e -> :sswitch_b
        0x1f -> :sswitch_a
        0x20 -> :sswitch_d
        0x2b -> :sswitch_9
        0x2c -> :sswitch_a
        0x48 -> :sswitch_8
        0x4e -> :sswitch_7
        0x5a -> :sswitch_6
        0x7f -> :sswitch_5
        0x85 -> :sswitch_4
        0x86 -> :sswitch_4
        0x87 -> :sswitch_3
        0x88 -> :sswitch_2
        0x90 -> :sswitch_5
        0x91 -> :sswitch_f
        0x92 -> :sswitch_5
        0x97 -> :sswitch_1
        0xa7 -> :sswitch_0
        0xa8 -> :sswitch_3
        0xa9 -> :sswitch_a
        0xac -> :sswitch_0
        0xb3 -> :sswitch_7
    .end sparse-switch
.end method


# virtual methods
.method public final transform(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/CompilerEnvirons;)V
    .locals 1
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "env"    # Lorg/mozilla/javascript/CompilerEnvirons;

    .line 32
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lorg/mozilla/javascript/NodeTransformer;->transform(Lorg/mozilla/javascript/ast/ScriptNode;ZLorg/mozilla/javascript/CompilerEnvirons;)V

    .line 33
    return-void
.end method

.method public final transform(Lorg/mozilla/javascript/ast/ScriptNode;ZLorg/mozilla/javascript/CompilerEnvirons;)V
    .locals 3
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "inStrictMode"    # Z
    .param p3, "env"    # Lorg/mozilla/javascript/CompilerEnvirons;

    .line 36
    move v0, p2

    .line 40
    .local v0, "useStrictMode":Z
    invoke-virtual {p3}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->isInStrictMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 41
    const/4 v0, 0x1

    .line 43
    :cond_0
    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/NodeTransformer;->transformCompilationUnit(Lorg/mozilla/javascript/ast/ScriptNode;Z)V

    .line 44
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 45
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v2

    .line 46
    .local v2, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    invoke-virtual {p0, v2, v0, p3}, Lorg/mozilla/javascript/NodeTransformer;->transform(Lorg/mozilla/javascript/ast/ScriptNode;ZLorg/mozilla/javascript/CompilerEnvirons;)V

    .line 44
    .end local v2    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 48
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method protected visitCall(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 435
    return-void
.end method

.method protected visitLet(ZLorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;
    .locals 19
    .param p1, "createWith"    # Z
    .param p2, "parent"    # Lorg/mozilla/javascript/Node;
    .param p3, "previous"    # Lorg/mozilla/javascript/Node;
    .param p4, "scopeNode"    # Lorg/mozilla/javascript/Node;

    .line 438
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 439
    .local v3, "vars":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v4

    .line 440
    .local v4, "body":Lorg/mozilla/javascript/Node;
    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 441
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 442
    invoke-virtual {v2}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v5

    const/16 v6, 0xac

    if-ne v5, v6, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 445
    .local v5, "isExpression":Z
    :goto_0
    const/16 v7, 0xa7

    const/16 v12, 0x93

    const/16 v13, 0x62

    if-eqz p1, :cond_9

    .line 446
    new-instance v15, Lorg/mozilla/javascript/Node;

    if-eqz v5, :cond_1

    const/16 v16, 0xad

    move/from16 v9, v16

    goto :goto_1

    :cond_1
    const/16 v9, 0x8f

    :goto_1
    const-wide/16 v16, 0x0

    invoke-direct {v15, v9}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 447
    .local v15, "result":Lorg/mozilla/javascript/Node;
    invoke-static {v0, v1, v2, v15}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v9

    .line 448
    .end local v15    # "result":Lorg/mozilla/javascript/Node;
    .local v9, "result":Lorg/mozilla/javascript/Node;
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 449
    .local v10, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    new-instance v15, Lorg/mozilla/javascript/Node;

    const/16 v8, 0x48

    invoke-direct {v15, v8}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 450
    .local v15, "objectLiteral":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v8

    .local v8, "v":Lorg/mozilla/javascript/Node;
    :goto_2
    if-eqz v8, :cond_8

    .line 451
    move-object/from16 v18, v8

    .line 452
    .local v18, "current":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {v18 .. v18}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v11

    if-ne v11, v6, :cond_5

    .line 454
    nop

    .line 455
    const/16 v11, 0x16

    move-object/from16 v6, v18

    .end local v18    # "current":Lorg/mozilla/javascript/Node;
    .local v6, "current":Lorg/mozilla/javascript/Node;
    invoke-virtual {v6, v11}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 456
    .local v11, "destructuringNames":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-virtual {v6}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v18

    .line 457
    .local v18, "c":Lorg/mozilla/javascript/Node;
    invoke-virtual/range {v18 .. v18}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v14

    if-ne v14, v7, :cond_4

    .line 459
    if-eqz v5, :cond_2

    .line 460
    new-instance v14, Lorg/mozilla/javascript/Node;

    invoke-virtual/range {v18 .. v18}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v7

    invoke-direct {v14, v13, v7, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .end local v4    # "body":Lorg/mozilla/javascript/Node;
    .local v14, "body":Lorg/mozilla/javascript/Node;
    goto :goto_3

    .line 462
    .end local v14    # "body":Lorg/mozilla/javascript/Node;
    .restart local v4    # "body":Lorg/mozilla/javascript/Node;
    :cond_2
    new-instance v7, Lorg/mozilla/javascript/Node;

    new-instance v14, Lorg/mozilla/javascript/Node;

    invoke-virtual/range {v18 .. v18}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v13

    invoke-direct {v14, v12, v13}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    const/16 v13, 0x8f

    invoke-direct {v7, v13, v14, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    move-object v14, v7

    .line 466
    .end local v4    # "body":Lorg/mozilla/javascript/Node;
    .restart local v14    # "body":Lorg/mozilla/javascript/Node;
    :goto_3
    if-eqz v11, :cond_3

    .line 467
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 468
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_4
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_3

    .line 469
    new-instance v7, Lorg/mozilla/javascript/Node;

    invoke-static/range {v16 .. v17}, Lorg/mozilla/javascript/Node;->newNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v13

    const/16 v12, 0x8b

    invoke-direct {v7, v12, v13}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v15, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 468
    add-int/lit8 v4, v4, 0x1

    const/16 v12, 0x93

    goto :goto_4

    .line 472
    .end local v4    # "i":I
    :cond_3
    invoke-virtual/range {v18 .. v18}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v4

    move-object/from16 v18, v4

    move-object v4, v14

    .end local v6    # "current":Lorg/mozilla/javascript/Node;
    .local v4, "current":Lorg/mozilla/javascript/Node;
    goto :goto_5

    .line 457
    .end local v14    # "body":Lorg/mozilla/javascript/Node;
    .local v4, "body":Lorg/mozilla/javascript/Node;
    .restart local v6    # "current":Lorg/mozilla/javascript/Node;
    :cond_4
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v7

    throw v7

    .line 452
    .end local v6    # "current":Lorg/mozilla/javascript/Node;
    .end local v11    # "destructuringNames":Ljava/util/List;, "Ljava/util/List<*>;"
    .local v18, "current":Lorg/mozilla/javascript/Node;
    :cond_5
    move-object/from16 v6, v18

    .line 474
    :goto_5
    invoke-virtual/range {v18 .. v18}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v6

    const/16 v7, 0x2c

    if-ne v6, v7, :cond_7

    .line 475
    invoke-virtual/range {v18 .. v18}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->getIndexObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 476
    invoke-virtual/range {v18 .. v18}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v6

    .line 477
    .local v6, "init":Lorg/mozilla/javascript/Node;
    if-nez v6, :cond_6

    .line 478
    new-instance v7, Lorg/mozilla/javascript/Node;

    invoke-static/range {v16 .. v17}, Lorg/mozilla/javascript/Node;->newNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v11

    const/16 v12, 0x8b

    invoke-direct {v7, v12, v11}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    move-object v6, v7

    .line 480
    :cond_6
    invoke-virtual {v15, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 450
    .end local v6    # "init":Lorg/mozilla/javascript/Node;
    .end local v18    # "current":Lorg/mozilla/javascript/Node;
    invoke-virtual {v8}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v8

    const/16 v6, 0xac

    const/16 v7, 0xa7

    const/16 v12, 0x93

    const/16 v13, 0x62

    goto/16 :goto_2

    .line 474
    .restart local v18    # "current":Lorg/mozilla/javascript/Node;
    :cond_7
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v6

    throw v6

    .line 482
    .end local v8    # "v":Lorg/mozilla/javascript/Node;
    .end local v18    # "current":Lorg/mozilla/javascript/Node;
    :cond_8
    const/16 v6, 0xc

    invoke-virtual {v10}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v15, v6, v7}, Lorg/mozilla/javascript/Node;->putProp(ILjava/lang/Object;)V

    .line 483
    new-instance v6, Lorg/mozilla/javascript/Node;

    const/4 v7, 0x2

    invoke-direct {v6, v7, v15}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 484
    .local v6, "newVars":Lorg/mozilla/javascript/Node;
    invoke-virtual {v9, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 485
    new-instance v7, Lorg/mozilla/javascript/Node;

    const/16 v8, 0x88

    invoke-direct {v7, v8, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v9, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 486
    new-instance v7, Lorg/mozilla/javascript/Node;

    const/4 v8, 0x3

    invoke-direct {v7, v8}, Lorg/mozilla/javascript/Node;-><init>(I)V

    invoke-virtual {v9, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 487
    .end local v10    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    .end local v15    # "objectLiteral":Lorg/mozilla/javascript/Node;
    goto/16 :goto_b

    .line 488
    .end local v6    # "newVars":Lorg/mozilla/javascript/Node;
    .end local v9    # "result":Lorg/mozilla/javascript/Node;
    :cond_9
    const-wide/16 v16, 0x0

    new-instance v6, Lorg/mozilla/javascript/Node;

    if-eqz v5, :cond_a

    const/16 v7, 0x62

    goto :goto_6

    :cond_a
    const/16 v7, 0x8f

    :goto_6
    invoke-direct {v6, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 489
    .local v6, "result":Lorg/mozilla/javascript/Node;
    invoke-static {v0, v1, v2, v6}, Lorg/mozilla/javascript/NodeTransformer;->replaceCurrent(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)Lorg/mozilla/javascript/Node;

    move-result-object v9

    .line 490
    .end local v6    # "result":Lorg/mozilla/javascript/Node;
    .restart local v9    # "result":Lorg/mozilla/javascript/Node;
    new-instance v6, Lorg/mozilla/javascript/Node;

    const/16 v7, 0x62

    invoke-direct {v6, v7}, Lorg/mozilla/javascript/Node;-><init>(I)V

    .line 491
    .local v6, "newVars":Lorg/mozilla/javascript/Node;
    invoke-virtual {v3}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v7

    .local v7, "v":Lorg/mozilla/javascript/Node;
    :goto_7
    if-eqz v7, :cond_10

    .line 492
    move-object v8, v7

    .line 493
    .local v8, "current":Lorg/mozilla/javascript/Node;
    invoke-virtual {v8}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v10

    const/16 v11, 0xac

    if-ne v10, v11, :cond_d

    .line 495
    invoke-virtual {v8}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 496
    .local v10, "c":Lorg/mozilla/javascript/Node;
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v12

    const/16 v13, 0xa7

    if-ne v12, v13, :cond_c

    .line 498
    if-eqz v5, :cond_b

    .line 499
    new-instance v12, Lorg/mozilla/javascript/Node;

    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v14

    const/16 v15, 0x62

    invoke-direct {v12, v15, v14, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .end local v4    # "body":Lorg/mozilla/javascript/Node;
    .local v12, "body":Lorg/mozilla/javascript/Node;
    goto :goto_8

    .line 501
    .end local v12    # "body":Lorg/mozilla/javascript/Node;
    .restart local v4    # "body":Lorg/mozilla/javascript/Node;
    :cond_b
    new-instance v12, Lorg/mozilla/javascript/Node;

    new-instance v14, Lorg/mozilla/javascript/Node;

    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v15

    const/16 v11, 0x93

    invoke-direct {v14, v11, v15}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    const/16 v11, 0x8f

    invoke-direct {v12, v11, v14, v4}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 504
    .end local v4    # "body":Lorg/mozilla/javascript/Node;
    .restart local v12    # "body":Lorg/mozilla/javascript/Node;
    :goto_8
    move-object v4, v8

    check-cast v4, Lorg/mozilla/javascript/ast/Scope;

    move-object v11, v2

    check-cast v11, Lorg/mozilla/javascript/ast/Scope;

    invoke-static {v4, v11}, Lorg/mozilla/javascript/ast/Scope;->joinScopes(Lorg/mozilla/javascript/ast/Scope;Lorg/mozilla/javascript/ast/Scope;)V

    .line 505
    invoke-virtual {v10}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v8

    move-object v4, v12

    goto :goto_9

    .line 496
    .end local v12    # "body":Lorg/mozilla/javascript/Node;
    .restart local v4    # "body":Lorg/mozilla/javascript/Node;
    :cond_c
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v11

    throw v11

    .line 493
    .end local v10    # "c":Lorg/mozilla/javascript/Node;
    :cond_d
    const/16 v13, 0xa7

    .line 507
    :goto_9
    invoke-virtual {v8}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v10

    const/16 v11, 0x2c

    if-ne v10, v11, :cond_f

    .line 508
    invoke-virtual {v8}, Lorg/mozilla/javascript/Node;->getString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lorg/mozilla/javascript/Node;->newString(Ljava/lang/String;)Lorg/mozilla/javascript/Node;

    move-result-object v10

    .line 509
    .local v10, "stringNode":Lorg/mozilla/javascript/Node;
    move-object v12, v2

    check-cast v12, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v10, v12}, Lorg/mozilla/javascript/Node;->setScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 510
    invoke-virtual {v8}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v12

    .line 511
    .local v12, "init":Lorg/mozilla/javascript/Node;
    if-nez v12, :cond_e

    .line 512
    new-instance v14, Lorg/mozilla/javascript/Node;

    invoke-static/range {v16 .. v17}, Lorg/mozilla/javascript/Node;->newNumber(D)Lorg/mozilla/javascript/Node;

    move-result-object v15

    const/16 v11, 0x8b

    invoke-direct {v14, v11, v15}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    move-object v12, v14

    goto :goto_a

    .line 511
    :cond_e
    const/16 v11, 0x8b

    .line 514
    :goto_a
    new-instance v14, Lorg/mozilla/javascript/Node;

    const/16 v15, 0x3d

    invoke-direct {v14, v15, v10, v12}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    invoke-virtual {v6, v14}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 491
    .end local v8    # "current":Lorg/mozilla/javascript/Node;
    .end local v10    # "stringNode":Lorg/mozilla/javascript/Node;
    .end local v12    # "init":Lorg/mozilla/javascript/Node;
    invoke-virtual {v7}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v7

    goto/16 :goto_7

    .line 507
    .restart local v8    # "current":Lorg/mozilla/javascript/Node;
    :cond_f
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v10

    throw v10

    .line 516
    .end local v7    # "v":Lorg/mozilla/javascript/Node;
    .end local v8    # "current":Lorg/mozilla/javascript/Node;
    :cond_10
    if-eqz v5, :cond_11

    .line 517
    invoke-virtual {v9, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 518
    const/16 v15, 0x62

    invoke-virtual {v2, v15}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 519
    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 520
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 521
    instance-of v7, v4, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v7, :cond_12

    .line 522
    move-object v7, v4

    check-cast v7, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/Scope;->getParentScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v7

    .line 523
    .local v7, "scopeParent":Lorg/mozilla/javascript/ast/Scope;
    move-object v8, v4

    check-cast v8, Lorg/mozilla/javascript/ast/Scope;

    move-object v10, v2

    check-cast v10, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v8, v10}, Lorg/mozilla/javascript/ast/Scope;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 524
    move-object v8, v2

    check-cast v8, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/ast/Scope;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 525
    .end local v7    # "scopeParent":Lorg/mozilla/javascript/ast/Scope;
    goto :goto_b

    .line 527
    :cond_11
    new-instance v7, Lorg/mozilla/javascript/Node;

    const/16 v11, 0x93

    invoke-direct {v7, v11, v6}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {v9, v7}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 528
    const/16 v11, 0x8f

    invoke-virtual {v2, v11}, Lorg/mozilla/javascript/Node;->setType(I)Lorg/mozilla/javascript/Node;

    .line 529
    invoke-virtual {v9, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 530
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/Node;->addChildrenToBack(Lorg/mozilla/javascript/Node;)V

    .line 531
    instance-of v7, v4, Lorg/mozilla/javascript/ast/Scope;

    if-eqz v7, :cond_12

    .line 532
    move-object v7, v4

    check-cast v7, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/Scope;->getParentScope()Lorg/mozilla/javascript/ast/Scope;

    move-result-object v7

    .line 533
    .restart local v7    # "scopeParent":Lorg/mozilla/javascript/ast/Scope;
    move-object v8, v4

    check-cast v8, Lorg/mozilla/javascript/ast/Scope;

    move-object v10, v2

    check-cast v10, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v8, v10}, Lorg/mozilla/javascript/ast/Scope;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 534
    move-object v8, v2

    check-cast v8, Lorg/mozilla/javascript/ast/Scope;

    invoke-virtual {v8, v7}, Lorg/mozilla/javascript/ast/Scope;->setParentScope(Lorg/mozilla/javascript/ast/Scope;)V

    .line 538
    .end local v7    # "scopeParent":Lorg/mozilla/javascript/ast/Scope;
    :cond_12
    :goto_b
    return-object v9
.end method

.method protected visitNew(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 0
    .param p1, "node"    # Lorg/mozilla/javascript/Node;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 433
    return-void
.end method
