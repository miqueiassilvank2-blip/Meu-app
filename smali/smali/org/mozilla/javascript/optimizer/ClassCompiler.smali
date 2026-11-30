.class public Lorg/mozilla/javascript/optimizer/ClassCompiler;
.super Ljava/lang/Object;
.source "ClassCompiler.java"


# instance fields
.field private compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

.field private mainMethodClassName:Ljava/lang/String;

.field private targetExtends:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private targetImplements:[Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/mozilla/javascript/CompilerEnvirons;)V
    .locals 1
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    if-eqz p1, :cond_0

    .line 32
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 33
    const-string v0, "org.mozilla.javascript.optimizer.OptRuntime"

    iput-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->mainMethodClassName:Ljava/lang/String;

    .line 34
    return-void

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method


# virtual methods
.method public compileToClassFiles(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)[Ljava/lang/Object;
    .locals 20
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "sourceLocation"    # Ljava/lang/String;
    .param p3, "lineno"    # I
    .param p4, "mainClassName"    # Ljava/lang/String;

    .line 112
    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move-object/from16 v7, p4

    new-instance v1, Lorg/mozilla/javascript/Parser;

    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/Parser;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;)V

    .line 113
    .local v1, "p":Lorg/mozilla/javascript/Parser;
    move-object/from16 v8, p2

    move/from16 v9, p3

    invoke-virtual {v1, v5, v8, v9}, Lorg/mozilla/javascript/Parser;->parse(Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/ast/AstRoot;

    move-result-object v2

    .line 114
    .local v2, "ast":Lorg/mozilla/javascript/ast/AstRoot;
    new-instance v3, Lorg/mozilla/javascript/IRFactory;

    iget-object v4, v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-direct {v3, v4, v5}, Lorg/mozilla/javascript/IRFactory;-><init>(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;)V

    .line 115
    .local v3, "irf":Lorg/mozilla/javascript/IRFactory;
    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/IRFactory;->transformTree(Lorg/mozilla/javascript/ast/AstRoot;)Lorg/mozilla/javascript/ast/ScriptNode;

    move-result-object v4

    .line 117
    .local v4, "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    iget-object v6, v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v6}, Lorg/mozilla/javascript/CompilerEnvirons;->isGeneratingSource()Z

    move-result v6

    const/4 v10, 0x0

    if-eqz v6, :cond_0

    .line 118
    invoke-virtual {v4, v5}, Lorg/mozilla/javascript/ast/ScriptNode;->setRawSource(Ljava/lang/String;)V

    .line 119
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4, v10, v6}, Lorg/mozilla/javascript/ast/ScriptNode;->setRawSourceBounds(II)V

    .line 123
    :cond_0
    const/4 v11, 0x0

    .line 124
    .end local v3    # "irf":Lorg/mozilla/javascript/IRFactory;
    .local v11, "irf":Lorg/mozilla/javascript/IRFactory;
    const/4 v12, 0x0

    .line 125
    .end local v2    # "ast":Lorg/mozilla/javascript/ast/AstRoot;
    .local v12, "ast":Lorg/mozilla/javascript/ast/AstRoot;
    const/4 v13, 0x0

    .line 127
    .end local v1    # "p":Lorg/mozilla/javascript/Parser;
    .local v13, "p":Lorg/mozilla/javascript/Parser;
    invoke-virtual {v0}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->getTargetExtends()Ljava/lang/Class;

    move-result-object v14

    .line 128
    .local v14, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->getTargetImplements()[Ljava/lang/Class;

    move-result-object v15

    .line 130
    .local v15, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    if-nez v15, :cond_1

    if-nez v14, :cond_1

    const/4 v10, 0x1

    .line 131
    .local v10, "isPrimary":Z
    :cond_1
    if-eqz v10, :cond_2

    .line 132
    move-object/from16 v1, p4

    move-object v3, v1

    .local v1, "scriptClassName":Ljava/lang/String;
    goto :goto_0

    .line 134
    .end local v1    # "scriptClassName":Ljava/lang/String;
    :cond_2
    const-string v1, "1"

    invoke-virtual {v0, v7, v1}, Lorg/mozilla/javascript/optimizer/ClassCompiler;->makeAuxiliaryClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v3, v1

    .line 137
    .local v3, "scriptClassName":Ljava/lang/String;
    :goto_0
    new-instance v1, Lorg/mozilla/javascript/optimizer/Codegen;

    invoke-direct {v1}, Lorg/mozilla/javascript/optimizer/Codegen;-><init>()V

    .line 138
    .local v1, "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->mainMethodClassName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/optimizer/Codegen;->setMainMethodClass(Ljava/lang/String;)V

    .line 139
    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 140
    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/Codegen;->compileToClassFile(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)[B

    move-result-object v2

    .line 142
    .local v2, "scriptClassBytes":[B
    if-eqz v10, :cond_3

    .line 143
    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v5

    return-object v5

    .line 145
    :cond_3
    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v5

    .line 146
    .local v5, "functionCount":I
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 147
    .local v6, "functionNames":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/16 v16, 0x0

    move/from16 v0, v16

    .local v0, "i":I
    :goto_1
    if-eq v0, v5, :cond_5

    .line 148
    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v16

    .line 149
    .local v16, "ofn":Lorg/mozilla/javascript/ast/FunctionNode;
    move/from16 v17, v0

    .end local v0    # "i":I
    .local v17, "i":I
    invoke-virtual/range {v16 .. v16}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v0

    .line 150
    .local v0, "name":Ljava/lang/String;
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v18

    if-eqz v18, :cond_4

    .line 151
    invoke-virtual/range {v16 .. v16}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamCount()I

    move-result v18

    move-object/from16 v19, v1

    .end local v1    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    .local v19, "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v6, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 150
    .end local v19    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    .restart local v1    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    :cond_4
    move-object/from16 v19, v1

    .line 147
    .end local v0    # "name":Ljava/lang/String;
    .end local v1    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    .end local v16    # "ofn":Lorg/mozilla/javascript/ast/FunctionNode;
    .restart local v19    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    :goto_2
    add-int/lit8 v0, v17, 0x1

    move-object/from16 v1, v19

    .end local v17    # "i":I
    .local v0, "i":I
    goto :goto_1

    .end local v19    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    .restart local v1    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    :cond_5
    move/from16 v17, v0

    move-object/from16 v19, v1

    .line 154
    .end local v0    # "i":I
    .end local v1    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    .restart local v19    # "codegen":Lorg/mozilla/javascript/optimizer/Codegen;
    if-nez v14, :cond_6

    .line 155
    sget-object v14, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    .line 157
    :cond_6
    nop

    .line 158
    invoke-static {v6, v7, v14, v15, v3}, Lorg/mozilla/javascript/JavaAdapter;->createAdapterCode(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;Ljava/lang/String;)[B

    move-result-object v0

    .line 161
    .local v0, "mainClassBytes":[B
    filled-new-array {v7, v0, v3, v2}, [Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public getCompilerEnv()Lorg/mozilla/javascript/CompilerEnvirons;
    .locals 1

    .line 58
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    return-object v0
.end method

.method public getMainMethodClass()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->mainMethodClassName:Ljava/lang/String;

    return-object v0
.end method

.method public getTargetExtends()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetExtends:Ljava/lang/Class;

    return-object v0
.end method

.method public getTargetImplements()[Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetImplements:[Ljava/lang/Class;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetImplements:[Ljava/lang/Class;

    invoke-virtual {v0}, [Ljava/lang/Class;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Class;

    :goto_0
    return-object v0
.end method

.method protected makeAuxiliaryClassName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "mainClassName"    # Ljava/lang/String;
    .param p2, "auxMarker"    # Ljava/lang/String;

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setMainMethodClass(Ljava/lang/String;)V
    .locals 0
    .param p1, "className"    # Ljava/lang/String;

    .line 44
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->mainMethodClassName:Ljava/lang/String;

    .line 45
    return-void
.end method

.method public setTargetExtends(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 72
    .local p1, "extendsClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetExtends:Ljava/lang/Class;

    .line 73
    return-void
.end method

.method public setTargetImplements([Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 87
    .local p1, "implementsClasses":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, [Ljava/lang/Class;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Class;

    :goto_0
    iput-object v0, p0, Lorg/mozilla/javascript/optimizer/ClassCompiler;->targetImplements:[Ljava/lang/Class;

    .line 88
    return-void
.end method
