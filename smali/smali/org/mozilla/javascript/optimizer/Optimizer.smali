.class Lorg/mozilla/javascript/optimizer/Optimizer;
.super Ljava/lang/Object;
.source "Optimizer.java"


# static fields
.field static final AnyType:I = 0x3

.field static final NoType:I = 0x0

.field static final NumberType:I = 0x1


# instance fields
.field private inDirectCallFunction:Z

.field private parameterUsedInNumberContext:Z

.field theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildStatementList_r(Lorg/mozilla/javascript/Node;Ljava/util/List;)V
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Node;",
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/Node;",
            ">;)V"
        }
    .end annotation

    .line 428
    .local p1, "statements":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/Node;>;"
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    .line 429
    .local v0, "type":I
    const/16 v1, 0x8f

    if-eq v0, v1, :cond_1

    const/16 v1, 0x9b

    if-eq v0, v1, :cond_1

    const/16 v1, 0x92

    if-eq v0, v1, :cond_1

    const/16 v1, 0x7a

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 439
    :cond_0
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 433
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 434
    .local v1, "child":Lorg/mozilla/javascript/Node;
    :goto_1
    if-eqz v1, :cond_2

    .line 435
    invoke-static {v1, p1}, Lorg/mozilla/javascript/optimizer/Optimizer;->buildStatementList_r(Lorg/mozilla/javascript/Node;Ljava/util/List;)V

    .line 436
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    goto :goto_1

    .line 438
    .end local v1    # "child":Lorg/mozilla/javascript/Node;
    :cond_2
    nop

    .line 441
    :goto_2
    return-void
.end method

.method private convertParameter(Lorg/mozilla/javascript/Node;)Z
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/Node;

    .line 99
    iget-boolean v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x3c

    if-ne v0, v1, :cond_0

    .line 100
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 101
    .local v0, "varIndex":I
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isParameter(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 102
    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->removeProp(I)V

    .line 103
    const/4 v1, 0x1

    return v1

    .line 106
    .end local v0    # "varIndex":I
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private markDCPNumberContext(Lorg/mozilla/javascript/Node;)V
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/Node;

    .line 90
    iget-boolean v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0x3c

    if-ne v0, v1, :cond_0

    .line 91
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 92
    .local v0, "varIndex":I
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isParameter(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 93
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->parameterUsedInNumberContext:Z

    .line 96
    .end local v0    # "varIndex":I
    :cond_0
    return-void
.end method

.method private optimizeFunction(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V
    .locals 6
    .param p1, "theFunction"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 31
    iget-object v0, p1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 33
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isTargetOfDirectCall()Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    .line 34
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 37
    .local v0, "statementsArray":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/javascript/Node;>;"
    iget-object v1, p1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-static {v1, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->buildStatementList_r(Lorg/mozilla/javascript/Node;Ljava/util/List;)V

    .line 38
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Lorg/mozilla/javascript/Node;

    .line 39
    .local v1, "theStatementNodes":[Lorg/mozilla/javascript/Node;
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 41
    invoke-static {p1, v1}, Lorg/mozilla/javascript/optimizer/Block;->runFlowAnalyzes(Lorg/mozilla/javascript/optimizer/OptFunctionNode;[Lorg/mozilla/javascript/Node;)V

    .line 43
    iget-object v2, p1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->requiresActivation()Z

    move-result v2

    if-nez v2, :cond_2

    .line 51
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->parameterUsedInNumberContext:Z

    .line 52
    array-length v3, v1

    :goto_0
    if-ge v2, v3, :cond_1

    aget-object v4, v1, v2

    .line 53
    .local v4, "theStatementNode":Lorg/mozilla/javascript/Node;
    const/4 v5, 0x1

    invoke-direct {p0, v4, v5}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    .line 52
    .end local v4    # "theStatementNode":Lorg/mozilla/javascript/Node;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 55
    :cond_1
    iget-boolean v2, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->parameterUsedInNumberContext:Z

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->setParameterNumberContext(Z)V

    .line 57
    :cond_2
    return-void
.end method

.method private rewriteAsObjectChildren(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V
    .locals 4
    .param p1, "n"    # Lorg/mozilla/javascript/Node;
    .param p2, "child"    # Lorg/mozilla/javascript/Node;

    .line 412
    nop

    :goto_0
    if-eqz p2, :cond_2

    .line 413
    invoke-virtual {p2}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 414
    .local v0, "nextChild":Lorg/mozilla/javascript/Node;
    const/4 v1, 0x0

    invoke-direct {p0, p2, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v1

    .line 415
    .local v1, "type":I
    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 416
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 417
    invoke-virtual {p1, p2}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 418
    new-instance v2, Lorg/mozilla/javascript/Node;

    const/16 v3, 0xa3

    invoke-direct {v2, v3, p2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    .line 419
    .local v2, "nuChild":Lorg/mozilla/javascript/Node;
    if-nez v0, :cond_0

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    goto :goto_1

    .line 420
    :cond_0
    invoke-virtual {p1, v2, v0}, Lorg/mozilla/javascript/Node;->addChildBefore(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 423
    .end local v2    # "nuChild":Lorg/mozilla/javascript/Node;
    :cond_1
    :goto_1
    move-object p2, v0

    .line 424
    .end local v0    # "nextChild":Lorg/mozilla/javascript/Node;
    .end local v1    # "type":I
    goto :goto_0

    .line 425
    :cond_2
    return-void
.end method

.method private rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I
    .locals 10
    .param p1, "n"    # Lorg/mozilla/javascript/Node;
    .param p2, "desired"    # I

    .line 110
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v0

    const/16 v1, 0xa4

    const/16 v2, 0xa3

    const/4 v3, 0x2

    const/16 v4, 0x8

    const/4 v5, 0x0

    const/4 v6, 0x1

    sparse-switch v0, :sswitch_data_0

    .line 404
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteAsObjectChildren(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 405
    return v5

    .line 113
    :sswitch_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 114
    .local v0, "child":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v1

    .line 115
    .local v1, "type":I
    if-ne v1, v6, :cond_0

    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 116
    :cond_0
    return v5

    .line 140
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "type":I
    :sswitch_1
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 141
    .restart local v0    # "child":Lorg/mozilla/javascript/Node;
    const/16 v1, 0x1f

    invoke-virtual {v0, v1, v5}, Lorg/mozilla/javascript/Node;->getIntProp(II)I

    move-result v1

    if-ne v1, v6, :cond_1

    .line 143
    return v5

    .line 145
    :cond_1
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v1

    .line 146
    .restart local v1    # "type":I
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x3c

    if-ne v2, v3, :cond_3

    .line 147
    if-ne v1, v6, :cond_2

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 148
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 149
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 150
    return v6

    .line 152
    :cond_2
    return v5

    .line 153
    :cond_3
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x27

    if-eq v2, v3, :cond_5

    .line 154
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getType()I

    move-result v2

    const/16 v3, 0x21

    if-ne v2, v3, :cond_4

    goto :goto_0

    .line 157
    :cond_4
    return v5

    .line 155
    :cond_5
    :goto_0
    return v1

    .line 162
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "type":I
    :sswitch_2
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 163
    .local v0, "lChild":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 164
    .local v3, "rChild":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v3, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 165
    .local v7, "rType":I
    iget-object v8, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v8, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v8

    .line 166
    .local v8, "varIndex":I
    iget-boolean v9, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    if-eqz v9, :cond_8

    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v9, v8}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isParameter(I)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 167
    if-ne v7, v6, :cond_7

    .line 168
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 169
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 170
    return v6

    .line 172
    :cond_6
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 173
    return v5

    .line 175
    :cond_7
    return v7

    .line 176
    :cond_8
    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v9, v8}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isNumberVar(I)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 177
    if-eq v7, v6, :cond_9

    .line 178
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 179
    new-instance v2, Lorg/mozilla/javascript/Node;

    invoke-direct {v2, v1, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 181
    :cond_9
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 182
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 183
    return v6

    .line 185
    :cond_a
    if-ne v7, v6, :cond_b

    .line 186
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 187
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 188
    new-instance v1, Lorg/mozilla/javascript/Node;

    invoke-direct {v1, v2, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 191
    :cond_b
    return v5

    .line 124
    .end local v0    # "lChild":Lorg/mozilla/javascript/Node;
    .end local v3    # "rChild":Lorg/mozilla/javascript/Node;
    .end local v7    # "rType":I
    .end local v8    # "varIndex":I
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->getVarIndex(Lorg/mozilla/javascript/Node;)I

    move-result v0

    .line 125
    .local v0, "varIndex":I
    iget-boolean v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->inDirectCallFunction:Z

    if-eqz v1, :cond_c

    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 126
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isParameter(I)Z

    move-result v1

    if-eqz v1, :cond_c

    if-ne p2, v6, :cond_c

    .line 128
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 129
    return v6

    .line 130
    :cond_c
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Optimizer;->theFunction:Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isNumberVar(I)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 131
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 132
    return v6

    .line 134
    :cond_d
    return v5

    .line 119
    .end local v0    # "varIndex":I
    :sswitch_4
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 120
    return v6

    .line 379
    :sswitch_5
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 381
    .local v0, "child":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteAsObjectChildren(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 382
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 384
    const/16 v1, 0x9

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Node;->getProp(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 385
    .local v1, "target":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    if-eqz v1, :cond_f

    .line 390
    :goto_1
    if-eqz v0, :cond_10

    .line 391
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v2

    .line 392
    .local v2, "type":I
    if-ne v2, v6, :cond_e

    .line 393
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 395
    :cond_e
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 396
    .end local v2    # "type":I
    goto :goto_1

    .line 398
    :cond_f
    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteAsObjectChildren(Lorg/mozilla/javascript/Node;Lorg/mozilla/javascript/Node;)V

    .line 400
    :cond_10
    return v5

    .line 327
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "target":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    :sswitch_6
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 328
    .local v0, "arrayBase":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 329
    .local v1, "arrayIndex":Lorg/mozilla/javascript/Node;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v3

    .line 330
    .local v3, "rValue":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 331
    .local v7, "baseType":I
    if-ne v7, v6, :cond_11

    .line 332
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-nez v8, :cond_11

    .line 333
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 334
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v2, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v8}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 337
    :cond_11
    invoke-direct {p0, v1, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v8

    .line 338
    .local v8, "indexType":I
    if-ne v8, v6, :cond_12

    .line 339
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v9

    if-nez v9, :cond_12

    .line 343
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 346
    :cond_12
    invoke-direct {p0, v3, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v4

    .line 347
    .local v4, "rValueType":I
    if-ne v4, v6, :cond_13

    .line 348
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v6

    if-nez v6, :cond_13

    .line 349
    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 350
    new-instance v6, Lorg/mozilla/javascript/Node;

    invoke-direct {v6, v2, v3}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v6}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 353
    :cond_13
    return v5

    .line 357
    .end local v0    # "arrayBase":Lorg/mozilla/javascript/Node;
    .end local v1    # "arrayIndex":Lorg/mozilla/javascript/Node;
    .end local v3    # "rValue":Lorg/mozilla/javascript/Node;
    .end local v4    # "rValueType":I
    .end local v7    # "baseType":I
    .end local v8    # "indexType":I
    :sswitch_7
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 358
    .restart local v0    # "arrayBase":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 359
    .restart local v1    # "arrayIndex":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 360
    .restart local v7    # "baseType":I
    if-ne v7, v6, :cond_14

    .line 361
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-nez v8, :cond_14

    .line 362
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 363
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v2, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v8}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 366
    :cond_14
    invoke-direct {p0, v1, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v2

    .line 367
    .local v2, "indexType":I
    if-ne v2, v6, :cond_15

    .line 368
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v6

    if-nez v6, :cond_15

    .line 372
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 375
    :cond_15
    return v5

    .line 314
    .end local v0    # "arrayBase":Lorg/mozilla/javascript/Node;
    .end local v1    # "arrayIndex":Lorg/mozilla/javascript/Node;
    .end local v2    # "indexType":I
    .end local v7    # "baseType":I
    :sswitch_8
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 315
    .local v0, "child":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v1

    .line 316
    .local v1, "type":I
    if-ne v1, v6, :cond_16

    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v2

    if-nez v2, :cond_16

    .line 317
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 318
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 319
    return v6

    .line 321
    :cond_16
    return v5

    .line 235
    .end local v0    # "child":Lorg/mozilla/javascript/Node;
    .end local v1    # "type":I
    :sswitch_9
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 236
    .local v0, "lChild":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 237
    .local v1, "rChild":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v2

    .line 238
    .local v2, "lType":I
    invoke-direct {p0, v1, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 240
    .local v7, "rType":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_18

    .line 241
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_17

    .line 242
    return v5

    .line 244
    :cond_17
    if-ne v7, v6, :cond_1c

    .line 245
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_2

    .line 248
    :cond_18
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_19

    .line 249
    if-ne v2, v6, :cond_1c

    .line 250
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_2

    .line 253
    :cond_19
    if-ne v2, v6, :cond_1b

    .line 254
    if-ne v7, v6, :cond_1a

    .line 255
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 256
    return v6

    .line 258
    :cond_1a
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_2

    .line 260
    :cond_1b
    if-ne v7, v6, :cond_1c

    .line 261
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 266
    :cond_1c
    :goto_2
    return v5

    .line 199
    .end local v0    # "lChild":Lorg/mozilla/javascript/Node;
    .end local v1    # "rChild":Lorg/mozilla/javascript/Node;
    .end local v2    # "lType":I
    .end local v7    # "rType":I
    :sswitch_a
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 200
    .restart local v0    # "lChild":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v1

    .line 201
    .restart local v1    # "rChild":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v2

    .line 202
    .restart local v2    # "lType":I
    invoke-direct {p0, v1, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 203
    .restart local v7    # "rType":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 204
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 206
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_1e

    .line 207
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_1d

    .line 208
    return v5

    .line 209
    :cond_1d
    if-ne v7, v6, :cond_22

    .line 210
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_3

    .line 212
    :cond_1e
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-eqz v8, :cond_1f

    .line 213
    if-ne v2, v6, :cond_22

    .line 214
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_3

    .line 217
    :cond_1f
    if-ne v2, v6, :cond_21

    .line 218
    if-ne v7, v6, :cond_20

    .line 219
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_3

    .line 221
    :cond_20
    invoke-virtual {p1, v4, v6}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    goto :goto_3

    .line 224
    :cond_21
    if-ne v7, v6, :cond_22

    .line 225
    invoke-virtual {p1, v4, v3}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 230
    :cond_22
    :goto_3
    return v5

    .line 280
    .end local v0    # "lChild":Lorg/mozilla/javascript/Node;
    .end local v1    # "rChild":Lorg/mozilla/javascript/Node;
    .end local v2    # "lType":I
    .end local v7    # "rType":I
    :sswitch_b
    invoke-virtual {p1}, Lorg/mozilla/javascript/Node;->getFirstChild()Lorg/mozilla/javascript/Node;

    move-result-object v0

    .line 281
    .restart local v0    # "lChild":Lorg/mozilla/javascript/Node;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Node;->getNext()Lorg/mozilla/javascript/Node;

    move-result-object v2

    .line 282
    .local v2, "rChild":Lorg/mozilla/javascript/Node;
    invoke-direct {p0, v0, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v3

    .line 283
    .local v3, "lType":I
    invoke-direct {p0, v2, v6}, Lorg/mozilla/javascript/optimizer/Optimizer;->rewriteForNumberVariables(Lorg/mozilla/javascript/Node;I)I

    move-result v7

    .line 284
    .restart local v7    # "rType":I
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 285
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/optimizer/Optimizer;->markDCPNumberContext(Lorg/mozilla/javascript/Node;)V

    .line 286
    if-ne v3, v6, :cond_25

    .line 287
    if-ne v7, v6, :cond_23

    .line 288
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 289
    return v6

    .line 291
    :cond_23
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-nez v8, :cond_24

    .line 292
    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 293
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v1, v2}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v8}, Lorg/mozilla/javascript/Node;->addChildToBack(Lorg/mozilla/javascript/Node;)V

    .line 294
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 296
    :cond_24
    return v6

    .line 298
    :cond_25
    if-ne v7, v6, :cond_27

    .line 299
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/optimizer/Optimizer;->convertParameter(Lorg/mozilla/javascript/Node;)Z

    move-result v8

    if-nez v8, :cond_26

    .line 300
    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Node;->removeChild(Lorg/mozilla/javascript/Node;)V

    .line 301
    new-instance v8, Lorg/mozilla/javascript/Node;

    invoke-direct {v8, v1, v0}, Lorg/mozilla/javascript/Node;-><init>(ILorg/mozilla/javascript/Node;)V

    invoke-virtual {p1, v8}, Lorg/mozilla/javascript/Node;->addChildToFront(Lorg/mozilla/javascript/Node;)V

    .line 302
    invoke-virtual {p1, v4, v5}, Lorg/mozilla/javascript/Node;->putIntProp(II)V

    .line 304
    :cond_26
    return v6

    .line 307
    :cond_27
    const/4 v1, 0x3

    return v1

    :sswitch_data_0
    .sparse-switch
        0x9 -> :sswitch_b
        0xa -> :sswitch_b
        0xb -> :sswitch_b
        0xe -> :sswitch_a
        0xf -> :sswitch_a
        0x10 -> :sswitch_a
        0x11 -> :sswitch_a
        0x12 -> :sswitch_b
        0x13 -> :sswitch_b
        0x15 -> :sswitch_9
        0x16 -> :sswitch_b
        0x17 -> :sswitch_b
        0x18 -> :sswitch_b
        0x19 -> :sswitch_b
        0x1b -> :sswitch_8
        0x1c -> :sswitch_8
        0x1d -> :sswitch_8
        0x27 -> :sswitch_7
        0x29 -> :sswitch_6
        0x2b -> :sswitch_5
        0x2d -> :sswitch_4
        0x3c -> :sswitch_3
        0x3d -> :sswitch_2
        0x51 -> :sswitch_b
        0x77 -> :sswitch_1
        0x78 -> :sswitch_1
        0x93 -> :sswitch_0
        0x9a -> :sswitch_6
        0xaa -> :sswitch_2
    .end sparse-switch
.end method


# virtual methods
.method optimize(Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 3
    .param p1, "scriptOrFn"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 23
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v0

    .line 24
    .local v0, "functionCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_0

    .line 25
    invoke-static {p1, v1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;I)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v2

    .line 26
    .local v2, "f":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    invoke-direct {p0, v2}, Lorg/mozilla/javascript/optimizer/Optimizer;->optimizeFunction(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V

    .line 24
    .end local v2    # "f":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 28
    .end local v1    # "i":I
    :cond_0
    return-void
.end method
