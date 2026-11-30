.class public Lorg/mozilla/javascript/optimizer/Codegen;
.super Ljava/lang/Object;
.source "Codegen.java"

# interfaces
.implements Lorg/mozilla/javascript/Evaluator;


# static fields
.field static final DEFAULT_MAIN_METHOD_CLASS:Ljava/lang/String; = "org.mozilla.javascript.optimizer.OptRuntime"

.field static final FUNCTION_CONSTRUCTOR_SIGNATURE:Ljava/lang/String; = "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;I)V"

.field static final FUNCTION_INIT_SIGNATURE:Ljava/lang/String; = "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V"

.field static final ID_FIELD_NAME:Ljava/lang/String; = "_id"

.field static final REGEXP_INIT_METHOD_NAME:Ljava/lang/String; = "_reInit"

.field static final REGEXP_INIT_METHOD_SIGNATURE:Ljava/lang/String; = "(Lorg/mozilla/javascript/Context;)V"

.field private static final SUPER_CLASS_NAME:Ljava/lang/String; = "org.mozilla.javascript.NativeFunction"

.field static final TEMPLATE_LITERAL_INIT_METHOD_NAME:Ljava/lang/String; = "_qInit"

.field static final TEMPLATE_LITERAL_INIT_METHOD_SIGNATURE:Ljava/lang/String; = "()V"

.field private static final globalLock:Ljava/lang/Object;

.field private static globalSerialClassCounter:I


# instance fields
.field private compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

.field private directCallTargets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/optimizer/OptFunctionNode;",
            ">;"
        }
    .end annotation
.end field

.field private itsConstantList:[D

.field private itsConstantListSize:I

.field mainClassName:Ljava/lang/String;

.field mainClassSignature:Ljava/lang/String;

.field private mainMethodClass:Ljava/lang/String;

.field private scriptOrFnIndexes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lorg/mozilla/javascript/ast/ScriptNode;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1329
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/optimizer/Codegen;->globalLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1338
    const-string v0, "org.mozilla.javascript.optimizer.OptRuntime"

    iput-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainMethodClass:Ljava/lang/String;

    return-void
.end method

.method private static addDoubleWrap(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 4
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 1219
    const-string/jumbo v0, "wrapDouble"

    const-string v1, "(D)Ljava/lang/Double;"

    const/16 v2, 0xb8

    const-string v3, "org/mozilla/javascript/optimizer/OptRuntime"

    invoke-virtual {p0, v2, v3, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1224
    return-void
.end method

.method static badTree()Ljava/lang/RuntimeException;
    .locals 2

    .line 1304
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Bad tree in codegen"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static collectScriptNodes_r(Lorg/mozilla/javascript/ast/ScriptNode;Ljava/util/List;)V
    .locals 3
    .param p0, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ast/ScriptNode;",
            "Ljava/util/List<",
            "Lorg/mozilla/javascript/ast/ScriptNode;",
            ">;)V"
        }
    .end annotation

    .line 241
    .local p1, "x":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/ScriptNode;>;"
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 242
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v0

    .line 243
    .local v0, "nestedCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eq v1, v0, :cond_0

    .line 244
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v2

    invoke-static {v2, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->collectScriptNodes_r(Lorg/mozilla/javascript/ast/ScriptNode;Ljava/util/List;)V

    .line 243
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 246
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method private defineClass(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Class;
    .locals 10
    .param p1, "bytecode"    # Ljava/lang/Object;
    .param p2, "staticSecurityDomain"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 129
    move-object v0, p1

    check-cast v0, [Ljava/lang/Object;

    .line 130
    .local v0, "nameBytesPair":[Ljava/lang/Object;
    const/4 v1, 0x0

    aget-object v1, v0, v1

    check-cast v1, Ljava/lang/String;

    .line 131
    .local v1, "className":Ljava/lang/String;
    const/4 v2, 0x1

    aget-object v2, v0, v2

    check-cast v2, [B

    .line 135
    .local v2, "classBytes":[B
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    .line 137
    .local v3, "rhinoLoader":Ljava/lang/ClassLoader;
    invoke-static {v3, p2}, Lorg/mozilla/javascript/SecurityController;->createLoader(Ljava/lang/ClassLoader;Ljava/lang/Object;)Lorg/mozilla/javascript/GeneratedClassLoader;

    move-result-object v4

    .line 140
    .local v4, "loader":Lorg/mozilla/javascript/GeneratedClassLoader;
    :try_start_0
    invoke-interface {v4, v1, v2}, Lorg/mozilla/javascript/GeneratedClassLoader;->defineClass(Ljava/lang/String;[B)Ljava/lang/Class;

    move-result-object v5

    .line 141
    .local v5, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-interface {v4, v5}, Lorg/mozilla/javascript/GeneratedClassLoader;->linkClass(Ljava/lang/Class;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    return-object v5

    .line 145
    .end local v5    # "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_0
    move-exception v5

    .line 146
    .local v5, "x":Ljava/lang/IllegalArgumentException;
    move-object v6, v5

    .local v6, "e":Ljava/lang/Exception;
    goto :goto_0

    .line 143
    .end local v5    # "x":Ljava/lang/IllegalArgumentException;
    .end local v6    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v5

    .line 144
    .local v5, "x":Ljava/lang/SecurityException;
    move-object v6, v5

    .line 147
    .end local v5    # "x":Ljava/lang/SecurityException;
    .restart local v6    # "e":Ljava/lang/Exception;
    nop

    .line 148
    :goto_0
    new-instance v5, Ljava/lang/RuntimeException;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Malformed optimizer package "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method private emitConstantDudeInitializers(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 12
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 1118
    iget v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantListSize:I

    .line 1119
    .local v0, "N":I
    if-nez v0, :cond_0

    return-void

    .line 1121
    :cond_0
    const-string v1, "()V"

    const/16 v2, 0x18

    const-string v3, "<clinit>"

    invoke-virtual {p1, v3, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1123
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    .line 1124
    .local v1, "array":[D
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v0, :cond_2

    .line 1125
    aget-wide v3, v1, v2

    .line 1126
    .local v3, "num":D
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "_k"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1127
    .local v5, "constantName":Ljava/lang/String;
    invoke-static {v3, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->getStaticConstantWrapperType(D)Ljava/lang/String;

    move-result-object v6

    .line 1128
    .local v6, "constantType":Ljava/lang/String;
    const/16 v7, 0xa

    invoke-virtual {p1, v5, v6, v7}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1129
    double-to-int v7, v3

    .line 1130
    .local v7, "inum":I
    int-to-double v8, v7

    cmpl-double v8, v8, v3

    if-nez v8, :cond_1

    .line 1131
    invoke-virtual {p1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1132
    const-string/jumbo v8, "valueOf"

    const-string v9, "(I)Ljava/lang/Integer;"

    const/16 v10, 0xb8

    const-string v11, "java/lang/Integer"

    invoke-virtual {p1, v10, v11, v8, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1138
    :cond_1
    invoke-virtual {p1, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(D)V

    .line 1139
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->addDoubleWrap(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 1141
    :goto_1
    const/16 v8, 0xb3

    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {p1, v8, v9, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1124
    .end local v3    # "num":D
    .end local v5    # "constantName":Ljava/lang/String;
    .end local v6    # "constantType":Ljava/lang/String;
    .end local v7    # "inum":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1144
    .end local v2    # "i":I
    :cond_2
    const/16 v2, 0xb1

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1145
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 1146
    return-void
.end method

.method private emitDirectConstructor(Lorg/mozilla/classfile/ClassFileWriter;Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V
    .locals 9
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "ofn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 314
    iget-object v0, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    .line 315
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/optimizer/Codegen;->getDirectCtorName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    .line 316
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodSignature(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v1

    .line 314
    const/16 v2, 0xa

    invoke-virtual {p1, v0, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 319
    iget-object v0, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamCount()I

    move-result v0

    .line 320
    .local v0, "argCount":I
    mul-int/lit8 v1, v0, 0x3

    add-int/lit8 v1, v1, 0x4

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 322
    .local v1, "firstLocal":I
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 323
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 324
    const/4 v4, 0x2

    invoke-virtual {p1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 325
    const-string v5, "createObject"

    const-string v6, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;"

    const/16 v7, 0xb6

    const-string v8, "org/mozilla/javascript/BaseFunction"

    invoke-virtual {p1, v7, v8, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addAStore(I)V

    .line 334
    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 335
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 336
    invoke-virtual {p1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 337
    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 338
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_0

    .line 339
    mul-int/lit8 v3, v2, 0x3

    add-int/lit8 v3, v3, 0x4

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 340
    mul-int/lit8 v3, v2, 0x3

    add-int/lit8 v3, v3, 0x5

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addDLoad(I)V

    .line 338
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 342
    .end local v2    # "i":I
    :cond_0
    mul-int/lit8 v2, v0, 0x3

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 343
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    iget-object v3, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    .line 346
    invoke-virtual {p0, v3}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    .line 347
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodSignature(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v4

    .line 343
    const/16 v5, 0xb8

    invoke-virtual {p1, v5, v2, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v2

    .line 349
    .local v2, "exitLabel":I
    const/16 v3, 0x59

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 350
    const/16 v3, 0xc1

    const-string v4, "org/mozilla/javascript/Scriptable"

    invoke-virtual {p1, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 351
    const/16 v3, 0x99

    invoke-virtual {p1, v3, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 353
    const/16 v3, 0xc0

    invoke-virtual {p1, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 354
    const/16 v3, 0xb0

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 355
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 357
    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 358
    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 360
    add-int/lit8 v3, v1, 0x1

    int-to-short v3, v3

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 361
    return-void
.end method

.method private emitRegExpInit(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 18
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 972
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 973
    .local v2, "totalRegCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v4, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v4, v4

    if-eq v3, v4, :cond_0

    .line 974
    iget-object v4, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v4, v4, v3

    invoke-virtual {v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpCount()I

    move-result v4

    add-int/2addr v2, v4

    .line 973
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 976
    .end local v3    # "i":I
    :cond_0
    if-nez v2, :cond_1

    .line 977
    return-void

    .line 980
    :cond_1
    const-string v3, "_reInit"

    const-string v4, "(Lorg/mozilla/javascript/Context;)V"

    const/16 v5, 0xa

    invoke-virtual {v1, v3, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 984
    const/16 v3, 0x4a

    const-string v4, "_reInitDone"

    const-string v6, "Z"

    invoke-virtual {v1, v4, v6, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 985
    const/16 v3, 0xb2

    iget-object v7, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {v1, v3, v7, v4, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 986
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v3

    .line 987
    .local v3, "doInit":I
    const/16 v7, 0x99

    invoke-virtual {v1, v7, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 988
    const/16 v7, 0xb1

    invoke-virtual {v1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 989
    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 992
    const/4 v8, 0x0

    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 993
    const-string v9, "checkRegExpProxy"

    const-string v10, "(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;"

    const/16 v11, 0xb8

    const-string v12, "org/mozilla/javascript/ScriptRuntime"

    invoke-virtual {v1, v11, v12, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 998
    const/4 v9, 0x1

    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addAStore(I)V

    .line 1002
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_1
    iget-object v11, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v11, v11

    if-eq v10, v11, :cond_4

    .line 1003
    iget-object v11, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v11, v11, v10

    .line 1004
    .local v11, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpCount()I

    move-result v13

    .line 1005
    .local v13, "regCount":I
    const/4 v14, 0x0

    .local v14, "j":I
    :goto_2
    if-eq v14, v13, :cond_3

    .line 1006
    invoke-virtual {v0, v11, v14}, Lorg/mozilla/javascript/optimizer/Codegen;->getCompiledRegexpName(Lorg/mozilla/javascript/ast/ScriptNode;I)Ljava/lang/String;

    move-result-object v15

    .line 1007
    .local v15, "reFieldName":Ljava/lang/String;
    const-string v7, "Ljava/lang/Object;"

    .line 1008
    .local v7, "reFieldType":Ljava/lang/String;
    invoke-virtual {v11, v14}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpString(I)Ljava/lang/String;

    move-result-object v12

    .line 1009
    .local v12, "reString":Ljava/lang/String;
    invoke-virtual {v11, v14}, Lorg/mozilla/javascript/ast/ScriptNode;->getRegexpFlags(I)Ljava/lang/String;

    move-result-object v8

    .line 1010
    .local v8, "reFlags":Ljava/lang/String;
    invoke-virtual {v1, v15, v7, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1011
    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 1012
    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 1013
    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 1014
    if-nez v8, :cond_2

    .line 1015
    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto :goto_3

    .line 1017
    :cond_2
    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 1019
    :goto_3
    const-string v5, "compileRegExp"

    const-string v9, "(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;"

    move/from16 v16, v2

    .end local v2    # "totalRegCount":I
    .local v16, "totalRegCount":I
    const/16 v2, 0xb9

    move/from16 v17, v3

    .end local v3    # "doInit":I
    .local v17, "doInit":I
    const-string v3, "org/mozilla/javascript/RegExpProxy"

    invoke-virtual {v1, v2, v3, v5, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1026
    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const/16 v3, 0xb3

    invoke-virtual {v1, v3, v2, v15, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1005
    .end local v7    # "reFieldType":Ljava/lang/String;
    .end local v8    # "reFlags":Ljava/lang/String;
    .end local v12    # "reString":Ljava/lang/String;
    .end local v15    # "reFieldName":Ljava/lang/String;
    add-int/lit8 v14, v14, 0x1

    move/from16 v2, v16

    move/from16 v3, v17

    const/16 v5, 0xa

    const/16 v7, 0xb1

    const/4 v8, 0x0

    const/4 v9, 0x1

    goto :goto_2

    .end local v16    # "totalRegCount":I
    .end local v17    # "doInit":I
    .restart local v2    # "totalRegCount":I
    .restart local v3    # "doInit":I
    :cond_3
    move/from16 v16, v2

    move/from16 v17, v3

    .line 1002
    .end local v2    # "totalRegCount":I
    .end local v3    # "doInit":I
    .end local v11    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local v13    # "regCount":I
    .end local v14    # "j":I
    .restart local v16    # "totalRegCount":I
    .restart local v17    # "doInit":I
    add-int/lit8 v10, v10, 0x1

    const/16 v5, 0xa

    const/16 v7, 0xb1

    const/4 v8, 0x0

    const/4 v9, 0x1

    goto :goto_1

    .end local v16    # "totalRegCount":I
    .end local v17    # "doInit":I
    .restart local v2    # "totalRegCount":I
    .restart local v3    # "doInit":I
    :cond_4
    move/from16 v16, v2

    move/from16 v17, v3

    .line 1030
    .end local v2    # "totalRegCount":I
    .end local v3    # "doInit":I
    .end local v10    # "i":I
    .restart local v16    # "totalRegCount":I
    .restart local v17    # "doInit":I
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1031
    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const/16 v3, 0xb3

    invoke-virtual {v1, v3, v2, v4, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1032
    const/16 v2, 0xb1

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1033
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 1034
    return-void
.end method

.method private emitTemplateLiteralInit(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 20
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 1053
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 1054
    .local v2, "totalTemplateLiteralCount":I
    iget-object v3, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v4, v3

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_0

    aget-object v7, v3, v6

    .line 1055
    .local v7, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralCount()I

    move-result v8

    add-int/2addr v2, v8

    .line 1054
    .end local v7    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1057
    :cond_0
    if-nez v2, :cond_1

    .line 1058
    return-void

    .line 1061
    :cond_1
    const-string v3, "_qInit"

    const-string v4, "()V"

    const/16 v6, 0xa

    invoke-virtual {v1, v3, v4, v6}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1065
    const/16 v3, 0x4a

    const-string v4, "_qInitDone"

    const-string v7, "Z"

    invoke-virtual {v1, v4, v7, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1067
    const/16 v3, 0xb2

    iget-object v8, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {v1, v3, v8, v4, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1068
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v3

    .line 1069
    .local v3, "doInit":I
    const/16 v8, 0x99

    invoke-virtual {v1, v8, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 1070
    const/16 v8, 0xb1

    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1071
    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 1075
    iget-object v9, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v10, v9

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v10, :cond_6

    aget-object v14, v9, v11

    .line 1076
    .local v14, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-virtual {v14}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralCount()I

    move-result v15

    .line 1077
    .local v15, "qCount":I
    if-nez v15, :cond_2

    goto/16 :goto_5

    .line 1078
    :cond_2
    invoke-virtual {v0, v14}, Lorg/mozilla/javascript/optimizer/Codegen;->getTemplateLiteralName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v5

    .line 1079
    .local v5, "qFieldName":Ljava/lang/String;
    const-string v8, "[Ljava/lang/Object;"

    .line 1080
    .local v8, "qFieldType":Ljava/lang/String;
    invoke-virtual {v1, v5, v8, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1081
    invoke-virtual {v1, v15}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1082
    const-string v6, "java/lang/Object"

    const/16 v12, 0xbd

    invoke-virtual {v1, v12, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 1083
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_2
    if-ge v6, v15, :cond_5

    .line 1084
    invoke-virtual {v14, v6}, Lorg/mozilla/javascript/ast/ScriptNode;->getTemplateLiteralStrings(I)Ljava/util/List;

    move-result-object v16

    .line 1085
    .local v16, "strings":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/TemplateCharacters;>;"
    const/16 v13, 0x59

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1086
    invoke-virtual {v1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1087
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v17

    mul-int/lit8 v13, v17, 0x2

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1088
    const-string v13, "java/lang/String"

    invoke-virtual {v1, v12, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 1089
    const/4 v13, 0x0

    .line 1090
    .local v13, "k":I
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_3
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_4

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lorg/mozilla/javascript/ast/TemplateCharacters;

    .line 1092
    .local v19, "s":Lorg/mozilla/javascript/ast/TemplateCharacters;
    const/16 v12, 0x59

    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1093
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "k":I
    .local v12, "k":I
    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1094
    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getValue()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 1095
    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getValue()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    goto :goto_4

    .line 1097
    :cond_3
    const/4 v13, 0x1

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1099
    :goto_4
    const/16 v13, 0x53

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1101
    const/16 v13, 0x59

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1102
    add-int/lit8 v18, v12, 0x1

    .end local v12    # "k":I
    .local v18, "k":I
    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 1103
    invoke-virtual/range {v19 .. v19}, Lorg/mozilla/javascript/ast/TemplateCharacters;->getRawValue()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 1104
    const/16 v12, 0x53

    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1105
    .end local v19    # "s":Lorg/mozilla/javascript/ast/TemplateCharacters;
    move/from16 v13, v18

    const/16 v12, 0xbd

    goto :goto_3

    .line 1106
    .end local v18    # "k":I
    .restart local v13    # "k":I
    :cond_4
    move/from16 v18, v13

    const/16 v12, 0x53

    .end local v13    # "k":I
    .restart local v18    # "k":I
    invoke-virtual {v1, v12}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1083
    .end local v16    # "strings":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/ast/TemplateCharacters;>;"
    .end local v18    # "k":I
    add-int/lit8 v6, v6, 0x1

    const/16 v12, 0xbd

    goto :goto_2

    .line 1108
    .end local v6    # "j":I
    :cond_5
    iget-object v6, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const/16 v12, 0xb3

    invoke-virtual {v1, v12, v6, v5, v8}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1075
    .end local v5    # "qFieldName":Ljava/lang/String;
    .end local v8    # "qFieldType":Ljava/lang/String;
    .end local v14    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local v15    # "qCount":I
    :goto_5
    add-int/lit8 v11, v11, 0x1

    const/16 v6, 0xa

    const/16 v8, 0xb1

    goto/16 :goto_1

    .line 1111
    :cond_6
    const/16 v12, 0xb3

    const/4 v13, 0x1

    invoke-virtual {v1, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 1112
    iget-object v5, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {v1, v12, v5, v4, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1113
    const/16 v4, 0xb1

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1114
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 1115
    return-void
.end method

.method private generateCallMethod(Lorg/mozilla/classfile/ClassFileWriter;Z)V
    .locals 17
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "isStrictMode"    # Z

    .line 440
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;"

    const/16 v3, 0x11

    const-string v4, "call"

    invoke-virtual {v1, v4, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 453
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v2

    .line 454
    .local v2, "nonTopCallLabel":I
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 455
    const-string v4, "hasTopCall"

    const-string v5, "(Lorg/mozilla/javascript/Context;)Z"

    const/16 v6, 0xb8

    const-string v7, "org/mozilla/javascript/ScriptRuntime"

    invoke-virtual {v1, v6, v7, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    const/16 v4, 0x9a

    invoke-virtual {v1, v4, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 461
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 462
    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 463
    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 464
    const/4 v8, 0x3

    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 465
    const/4 v9, 0x4

    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 466
    invoke-virtual/range {p1 .. p2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 467
    const-string v10, "doTopCall"

    const-string v11, "(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;"

    invoke-virtual {v1, v6, v7, v10, v11}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    const/16 v7, 0xb0

    invoke-virtual {v1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 479
    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 482
    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 483
    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 484
    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 485
    invoke-virtual {v1, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 486
    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 488
    iget-object v8, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v8, v8

    .line 489
    .local v8, "end":I
    if-gt v5, v8, :cond_0

    move v4, v3

    .line 491
    .local v4, "generateSwitch":Z
    :cond_0
    const/4 v5, 0x0

    .line 492
    .local v5, "switchStart":I
    const/4 v10, 0x0

    .line 493
    .local v10, "switchStackTop":I
    if-eqz v4, :cond_1

    .line 494
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 495
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "_id"

    const-string v13, "I"

    const/16 v14, 0xb4

    invoke-virtual {v1, v14, v11, v12, v13}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    add-int/lit8 v11, v8, -0x1

    invoke-virtual {v1, v3, v11}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v5

    .line 501
    :cond_1
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-eq v3, v8, :cond_8

    .line 502
    iget-object v11, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v11, v11, v3

    .line 503
    .local v11, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    if-eqz v4, :cond_3

    .line 504
    if-nez v3, :cond_2

    .line 505
    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    .line 506
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()I

    move-result v10

    goto :goto_1

    .line 508
    :cond_2
    add-int/lit8 v12, v3, -0x1

    invoke-virtual {v1, v5, v12, v10}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 511
    :cond_3
    :goto_1
    invoke-virtual {v11}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v12

    const/16 v13, 0x7a

    if-ne v12, v13, :cond_7

    .line 512
    invoke-static {v11}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v12

    .line 513
    .local v12, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    invoke-virtual {v12}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isTargetOfDirectCall()Z

    move-result v13

    if-eqz v13, :cond_6

    .line 514
    iget-object v13, v12, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v13}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamCount()I

    move-result v13

    .line 515
    .local v13, "pcount":I
    if-eqz v13, :cond_5

    .line 518
    const/4 v14, 0x0

    .local v14, "p":I
    :goto_2
    if-eq v14, v13, :cond_4

    .line 519
    const/16 v15, 0xbe

    invoke-virtual {v1, v15}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 520
    invoke-virtual {v1, v14}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 521
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v15

    .line 522
    .local v15, "undefArg":I
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v7

    .line 523
    .local v7, "beyond":I
    const/16 v6, 0xa4

    invoke-virtual {v1, v6, v15}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 525
    invoke-virtual {v1, v9}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 526
    invoke-virtual {v1, v14}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 527
    const/16 v6, 0x32

    invoke-virtual {v1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 528
    const/16 v6, 0xa7

    invoke-virtual {v1, v6, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 529
    invoke-virtual {v1, v15}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 530
    invoke-static {v1}, Lorg/mozilla/javascript/optimizer/Codegen;->pushUndefined(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 531
    invoke-virtual {v1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 533
    const/4 v6, -0x1

    invoke-virtual {v1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->adjustStackTop(I)V

    .line 534
    move/from16 v16, v10

    .end local v10    # "switchStackTop":I
    .local v16, "switchStackTop":I
    const-wide/16 v9, 0x0

    invoke-virtual {v1, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(D)V

    .line 536
    const/4 v6, 0x4

    invoke-virtual {v1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 518
    .end local v7    # "beyond":I
    .end local v15    # "undefArg":I
    add-int/lit8 v14, v14, 0x1

    move v9, v6

    move/from16 v10, v16

    const/16 v6, 0xb8

    const/16 v7, 0xb0

    goto :goto_2

    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_4
    move v6, v9

    move/from16 v16, v10

    .end local v10    # "switchStackTop":I
    .restart local v16    # "switchStackTop":I
    goto :goto_3

    .line 515
    .end local v14    # "p":I
    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_5
    move v6, v9

    move/from16 v16, v10

    .end local v10    # "switchStackTop":I
    .restart local v16    # "switchStackTop":I
    goto :goto_3

    .line 513
    .end local v13    # "pcount":I
    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_6
    move v6, v9

    move/from16 v16, v10

    .end local v10    # "switchStackTop":I
    .restart local v16    # "switchStackTop":I
    goto :goto_3

    .line 511
    .end local v12    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_7
    move v6, v9

    move/from16 v16, v10

    .line 541
    .end local v10    # "switchStackTop":I
    .restart local v16    # "switchStackTop":I
    :goto_3
    iget-object v7, v0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    .line 544
    invoke-virtual {v0, v11}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v9

    .line 545
    invoke-virtual {v0, v11}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodSignature(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v10

    .line 541
    const/16 v12, 0xb8

    invoke-virtual {v1, v12, v7, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    const/16 v7, 0xb0

    invoke-virtual {v1, v7}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 501
    .end local v11    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    add-int/lit8 v3, v3, 0x1

    move v9, v6

    move v6, v12

    move/from16 v10, v16

    goto/16 :goto_0

    .line 548
    .end local v3    # "i":I
    .end local v16    # "switchStackTop":I
    .restart local v10    # "switchStackTop":I
    :cond_8
    const/4 v3, 0x5

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 550
    return-void
.end method

.method private generateCode(Ljava/lang/String;)[B
    .locals 11
    .param p1, "rawSource"    # Ljava/lang/String;

    .line 249
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v0

    const/16 v2, 0x96

    const/4 v3, 0x1

    if-ne v0, v2, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v1

    .line 250
    .local v0, "hasScript":Z
    :goto_0
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v2, v2

    if-gt v2, v3, :cond_2

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v3, v1

    .line 251
    .local v3, "hasFunctions":Z
    :cond_2
    :goto_1
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/ScriptNode;->isInStrictMode()Z

    move-result v2

    .line 253
    .local v2, "isStrictMode":Z
    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v1, v4, v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/ScriptNode;->getSourceName()Ljava/lang/String;

    move-result-object v1

    .line 254
    .local v1, "sourceFile":Ljava/lang/String;
    new-instance v4, Lorg/mozilla/classfile/ClassFileWriter;

    iget-object v5, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const-string v6, "org.mozilla.javascript.NativeFunction"

    invoke-direct {v4, v5, v6, v1}, Lorg/mozilla/classfile/ClassFileWriter;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    .local v4, "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    const-string v5, "I"

    const/4 v6, 0x2

    const-string v7, "_id"

    invoke-virtual {v4, v7, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 257
    if-eqz v3, :cond_3

    .line 258
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->generateFunctionConstructor(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 261
    :cond_3
    if-eqz v0, :cond_4

    .line 262
    const-string v5, "org/mozilla/javascript/Script"

    invoke-virtual {v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInterface(Ljava/lang/String;)V

    .line 263
    invoke-static {v4}, Lorg/mozilla/javascript/optimizer/Codegen;->generateScriptCtor(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 264
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->generateMain(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 265
    invoke-static {v4}, Lorg/mozilla/javascript/optimizer/Codegen;->generateExecute(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 268
    :cond_4
    invoke-direct {p0, v4, v2}, Lorg/mozilla/javascript/optimizer/Codegen;->generateCallMethod(Lorg/mozilla/classfile/ClassFileWriter;Z)V

    .line 269
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->generateResumeGenerator(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 271
    invoke-direct {p0, v4, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->generateNativeFunctionOverrides(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;)V

    .line 273
    iget-object v5, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v5, v5

    .line 274
    .local v5, "count":I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_2
    if-eq v6, v5, :cond_6

    .line 275
    iget-object v7, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v7, v7, v6

    .line 277
    .local v7, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    new-instance v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;

    invoke-direct {v8}, Lorg/mozilla/javascript/optimizer/BodyCodegen;-><init>()V

    .line 278
    .local v8, "bodygen":Lorg/mozilla/javascript/optimizer/BodyCodegen;
    iput-object v4, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->cfw:Lorg/mozilla/classfile/ClassFileWriter;

    .line 279
    iput-object p0, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->codegen:Lorg/mozilla/javascript/optimizer/Codegen;

    .line 280
    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    iput-object v9, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 281
    iput-object v7, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->scriptOrFn:Lorg/mozilla/javascript/ast/ScriptNode;

    .line 282
    iput v6, v8, Lorg/mozilla/javascript/optimizer/BodyCodegen;->scriptOrFnIndex:I

    .line 284
    invoke-virtual {v8}, Lorg/mozilla/javascript/optimizer/BodyCodegen;->generateBodyCode()V

    .line 286
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v9

    const/16 v10, 0x7a

    if-ne v9, v10, :cond_5

    .line 287
    invoke-static {v7}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v9

    .line 288
    .local v9, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    invoke-direct {p0, v4, v9}, Lorg/mozilla/javascript/optimizer/Codegen;->generateFunctionInit(Lorg/mozilla/classfile/ClassFileWriter;Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V

    .line 289
    invoke-virtual {v9}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isTargetOfDirectCall()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 290
    invoke-direct {p0, v4, v9}, Lorg/mozilla/javascript/optimizer/Codegen;->emitDirectConstructor(Lorg/mozilla/classfile/ClassFileWriter;Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V

    .line 274
    .end local v7    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local v8    # "bodygen":Lorg/mozilla/javascript/optimizer/BodyCodegen;
    .end local v9    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 295
    .end local v6    # "i":I
    :cond_6
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->emitRegExpInit(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 296
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->emitTemplateLiteralInit(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 297
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->emitConstantDudeInitializers(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 299
    invoke-virtual {v4}, Lorg/mozilla/classfile/ClassFileWriter;->toByteArray()[B

    move-result-object v6

    return-object v6
.end method

.method private static generateExecute(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 7
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 573
    const-string v0, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;"

    const/16 v1, 0x11

    const-string v2, "exec"

    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 580
    const/4 v0, 0x1

    .line 581
    .local v0, "CONTEXT_ARG":I
    const/4 v1, 0x2

    .line 583
    .local v1, "SCOPE_ARG":I
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 584
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 585
    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 586
    const/16 v3, 0x59

    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 587
    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 588
    nop

    .line 590
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v3

    .line 588
    const/16 v4, 0xb6

    const-string v5, "call"

    const-string v6, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;"

    invoke-virtual {p0, v4, v3, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 599
    const-string/jumbo v2, "processMicrotasks"

    const-string v3, "()V"

    const-string v5, "org.mozilla.javascript.Context"

    invoke-virtual {p0, v4, v5, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    const/16 v2, 0xb0

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 607
    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 608
    return-void
.end method

.method private generateFunctionConstructor(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 14
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 626
    const/4 v0, 0x1

    .line 627
    .local v0, "SCOPE_ARG":I
    const/4 v1, 0x2

    .line 628
    .local v1, "CONTEXT_ARG":I
    const/4 v2, 0x3

    .line 630
    .local v2, "ID_ARG":I
    const-string v3, "<init>"

    const-string v4, "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;I)V"

    const/4 v5, 0x1

    invoke-virtual {p1, v3, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 631
    const/4 v4, 0x0

    invoke-virtual {p1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 632
    const-string v6, "org.mozilla.javascript.NativeFunction"

    const-string v7, "()V"

    const/16 v8, 0xb7

    invoke-virtual {p1, v8, v6, v3, v7}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 634
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 635
    const/4 v3, 0x3

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 636
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "_id"

    const-string v9, "I"

    const/16 v10, 0xb5

    invoke-virtual {p1, v10, v6, v7, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 638
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 639
    const/4 v6, 0x2

    invoke-virtual {p1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 640
    invoke-virtual {p1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 642
    iget-object v7, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v7, v7, v4

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v7

    const/16 v9, 0x96

    if-ne v7, v9, :cond_0

    move v7, v5

    goto :goto_0

    :cond_0
    move v7, v4

    .line 643
    .local v7, "start":I
    :goto_0
    iget-object v9, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v9, v9

    .line 644
    .local v9, "end":I
    if-eq v7, v9, :cond_6

    .line 645
    sub-int v10, v9, v7

    if-gt v6, v10, :cond_1

    goto :goto_1

    :cond_1
    move v5, v4

    .line 647
    .local v5, "generateSwitch":Z
    :goto_1
    const/4 v4, 0x0

    .line 648
    .local v4, "switchStart":I
    const/4 v6, 0x0

    .line 649
    .local v6, "switchStackTop":I
    if-eqz v5, :cond_2

    .line 650
    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 653
    add-int/lit8 v3, v7, 0x1

    add-int/lit8 v10, v9, -0x1

    invoke-virtual {p1, v3, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v4

    .line 656
    :cond_2
    move v3, v7

    .local v3, "i":I
    :goto_2
    if-eq v3, v9, :cond_5

    .line 657
    if-eqz v5, :cond_4

    .line 658
    if-ne v3, v7, :cond_3

    .line 659
    invoke-virtual {p1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    .line 660
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()I

    move-result v6

    goto :goto_3

    .line 662
    :cond_3
    add-int/lit8 v10, v3, -0x1

    sub-int/2addr v10, v7

    invoke-virtual {p1, v4, v10, v6}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 665
    :cond_4
    :goto_3
    iget-object v10, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v10, v10, v3

    invoke-static {v10}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v10

    .line 666
    .local v10, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    iget-object v11, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    .line 669
    invoke-virtual {p0, v10}, Lorg/mozilla/javascript/optimizer/Codegen;->getFunctionInitMethodName(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)Ljava/lang/String;

    move-result-object v12

    .line 666
    const-string v13, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V"

    invoke-virtual {p1, v8, v11, v12, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 671
    const/16 v11, 0xb1

    invoke-virtual {p1, v11}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 656
    .end local v10    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 675
    .end local v3    # "i":I
    :cond_5
    const/4 v3, 0x4

    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 676
    return-void

    .line 644
    .end local v4    # "switchStart":I
    .end local v5    # "generateSwitch":Z
    .end local v6    # "switchStackTop":I
    :cond_6
    invoke-static {}, Lorg/mozilla/javascript/optimizer/Codegen;->badTree()Ljava/lang/RuntimeException;

    move-result-object v3

    throw v3
.end method

.method private generateFunctionInit(Lorg/mozilla/classfile/ClassFileWriter;Lorg/mozilla/javascript/optimizer/OptFunctionNode;)V
    .locals 7
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "ofn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 679
    const/4 v0, 0x1

    .line 680
    .local v0, "CONTEXT_ARG":I
    const/4 v1, 0x2

    .line 681
    .local v1, "SCOPE_ARG":I
    nop

    .line 682
    invoke-virtual {p0, p2}, Lorg/mozilla/javascript/optimizer/Codegen;->getFunctionInitMethodName(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)Ljava/lang/String;

    move-result-object v2

    .line 681
    const-string v3, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)V"

    const/16 v4, 0x12

    invoke-virtual {p1, v2, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 687
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 688
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 689
    const/4 v4, 0x2

    invoke-virtual {p1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 690
    const-string v4, "org/mozilla/javascript/NativeFunction"

    const-string v5, "initScriptFunction"

    const/16 v6, 0xb6

    invoke-virtual {p1, v6, v4, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 697
    iget-object v3, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/FunctionNode;->getRegexpCount()I

    move-result v3

    const/16 v4, 0xb8

    if-eqz v3, :cond_0

    .line 698
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 699
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const-string v3, "_reInit"

    const-string v5, "(Lorg/mozilla/javascript/Context;)V"

    invoke-virtual {p1, v4, v2, v3, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 706
    :cond_0
    iget-object v2, p2, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getTemplateLiteralCount()I

    move-result v2

    if-eqz v2, :cond_1

    .line 707
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    const-string v3, "_qInit"

    const-string v5, "()V"

    invoke-virtual {p1, v4, v2, v3, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 714
    :cond_1
    const/16 v2, 0xb1

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 716
    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 717
    return-void
.end method

.method private generateMain(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 5
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 553
    const-string v0, "([Ljava/lang/String;)V"

    const/16 v1, 0x9

    const-string v2, "main"

    invoke-virtual {p1, v2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 556
    const/16 v0, 0xbb

    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 557
    const/16 v0, 0x59

    invoke-virtual {p1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 558
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "<init>"

    const-string v3, "()V"

    const/16 v4, 0xb7

    invoke-virtual {p1, v4, v0, v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    const/16 v0, 0x2a

    invoke-virtual {p1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 562
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainMethodClass:Ljava/lang/String;

    const-string v1, "(Lorg/mozilla/javascript/Script;[Ljava/lang/String;)V"

    const/16 v3, 0xb8

    invoke-virtual {p1, v3, v0, v2, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 567
    const/16 v0, 0xb1

    invoke-virtual {p1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 569
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 570
    return-void
.end method

.method private generateNativeFunctionOverrides(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;)V
    .locals 28
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "rawSource"    # Ljava/lang/String;

    .line 723
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "getLanguageVersion"

    const-string v3, "()I"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 725
    iget-object v2, v0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v2}, Lorg/mozilla/javascript/CompilerEnvirons;->getLanguageVersion()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 726
    const/16 v2, 0xac

    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 729
    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 734
    const/4 v5, 0x0

    .line 735
    .local v5, "Do_getFunctionName":I
    const/4 v6, 0x1

    .line 736
    .local v6, "Do_getParamCount":I
    const/4 v7, 0x2

    .line 737
    .local v7, "Do_getParamAndVarCount":I
    const/4 v8, 0x3

    .line 738
    .local v8, "Do_getParamOrVarName":I
    const/4 v9, 0x4

    .line 739
    .local v9, "Do_getRawSource":I
    const/4 v10, 0x5

    .line 740
    .local v10, "Do_getParamOrVarConst":I
    const/4 v11, 0x6

    .line 741
    .local v11, "Do_isGeneratorFunction":I
    const/4 v12, 0x7

    .line 742
    .local v12, "Do_hasRestParameter":I
    const/16 v13, 0x8

    .line 743
    .local v13, "Do_hasDefaultParameters":I
    const/16 v14, 0x9

    .line 745
    .local v14, "SWITCH_COUNT":I
    const/4 v15, 0x0

    .local v15, "methodIndex":I
    :goto_0
    const/16 v2, 0x9

    if-eq v15, v2, :cond_14

    .line 746
    const/4 v2, 0x4

    if-ne v15, v2, :cond_0

    if-nez p2, :cond_0

    .line 747
    move-object/from16 v20, v3

    move/from16 v17, v4

    move/from16 v18, v5

    move/from16 v16, v6

    move/from16 v22, v7

    const/16 v0, 0xac

    goto/16 :goto_f

    .line 756
    :cond_0
    const-string v2, "()Ljava/lang/String;"

    const-string v4, "()Z"

    packed-switch v15, :pswitch_data_0

    .line 795
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 791
    :pswitch_0
    const/4 v2, 0x1

    .line 792
    .local v2, "methodLocals":S
    move/from16 v16, v2

    .end local v2    # "methodLocals":S
    .local v16, "methodLocals":S
    const-string v2, "hasDefaultParameters"

    move/from16 v18, v5

    const/4 v5, 0x1

    .end local v5    # "Do_getFunctionName":I
    .local v18, "Do_getFunctionName":I
    invoke-virtual {v1, v2, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 793
    move/from16 v2, v16

    move/from16 v16, v6

    move v6, v5

    goto/16 :goto_1

    .line 787
    .end local v16    # "methodLocals":S
    .end local v18    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_1
    move/from16 v18, v5

    const/4 v5, 0x1

    .end local v5    # "Do_getFunctionName":I
    .restart local v18    # "Do_getFunctionName":I
    const/4 v2, 0x1

    .line 788
    .restart local v2    # "methodLocals":S
    move/from16 v16, v2

    .end local v2    # "methodLocals":S
    .restart local v16    # "methodLocals":S
    const-string v2, "hasRestParameter"

    invoke-virtual {v1, v2, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 789
    move/from16 v2, v16

    move/from16 v16, v6

    const/4 v6, 0x1

    goto/16 :goto_1

    .line 783
    .end local v16    # "methodLocals":S
    .end local v18    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_2
    move/from16 v18, v5

    .end local v5    # "Do_getFunctionName":I
    .restart local v18    # "Do_getFunctionName":I
    const/4 v2, 0x1

    .line 784
    .restart local v2    # "methodLocals":S
    const-string v5, "isGeneratorFunction"

    move/from16 v19, v2

    const/4 v2, 0x4

    .end local v2    # "methodLocals":S
    .local v19, "methodLocals":S
    invoke-virtual {v1, v5, v4, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 785
    move/from16 v16, v6

    move/from16 v2, v19

    const/4 v6, 0x1

    goto :goto_1

    .line 774
    .end local v18    # "Do_getFunctionName":I
    .end local v19    # "methodLocals":S
    .restart local v5    # "Do_getFunctionName":I
    :pswitch_3
    move/from16 v18, v5

    .end local v5    # "Do_getFunctionName":I
    .restart local v18    # "Do_getFunctionName":I
    const/4 v2, 0x3

    .line 775
    .restart local v2    # "methodLocals":S
    const-string v4, "getParamOrVarConst"

    const-string v5, "(I)Z"

    move/from16 v16, v6

    const/4 v6, 0x1

    .end local v6    # "Do_getParamCount":I
    .local v16, "Do_getParamCount":I
    invoke-virtual {v1, v4, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 776
    goto :goto_1

    .line 778
    .end local v2    # "methodLocals":S
    .end local v16    # "Do_getParamCount":I
    .end local v18    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    .restart local v6    # "Do_getParamCount":I
    :pswitch_4
    move/from16 v18, v5

    move/from16 v16, v6

    const/4 v6, 0x1

    .end local v5    # "Do_getFunctionName":I
    .end local v6    # "Do_getParamCount":I
    .restart local v16    # "Do_getParamCount":I
    .restart local v18    # "Do_getFunctionName":I
    const/4 v4, 0x1

    .line 779
    .local v4, "methodLocals":S
    const-string v5, "getRawSource"

    invoke-virtual {v1, v5, v2, v6}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 780
    invoke-virtual/range {p1 .. p2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 781
    move v2, v4

    goto :goto_1

    .line 770
    .end local v4    # "methodLocals":S
    .end local v16    # "Do_getParamCount":I
    .end local v18    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    .restart local v6    # "Do_getParamCount":I
    :pswitch_5
    move/from16 v18, v5

    move/from16 v16, v6

    const/4 v6, 0x1

    .end local v5    # "Do_getFunctionName":I
    .end local v6    # "Do_getParamCount":I
    .restart local v16    # "Do_getParamCount":I
    .restart local v18    # "Do_getFunctionName":I
    const/4 v2, 0x2

    .line 771
    .restart local v2    # "methodLocals":S
    const-string v4, "getParamOrVarName"

    const-string v5, "(I)Ljava/lang/String;"

    invoke-virtual {v1, v4, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 772
    goto :goto_1

    .line 766
    .end local v2    # "methodLocals":S
    .end local v16    # "Do_getParamCount":I
    .end local v18    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    .restart local v6    # "Do_getParamCount":I
    :pswitch_6
    move/from16 v18, v5

    move/from16 v16, v6

    const/4 v6, 0x1

    .end local v5    # "Do_getFunctionName":I
    .end local v6    # "Do_getParamCount":I
    .restart local v16    # "Do_getParamCount":I
    .restart local v18    # "Do_getFunctionName":I
    const/4 v2, 0x1

    .line 767
    .restart local v2    # "methodLocals":S
    const-string v4, "getParamAndVarCount"

    invoke-virtual {v1, v4, v3, v6}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 768
    goto :goto_1

    .line 762
    .end local v2    # "methodLocals":S
    .end local v16    # "Do_getParamCount":I
    .end local v18    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    .restart local v6    # "Do_getParamCount":I
    :pswitch_7
    move/from16 v18, v5

    move/from16 v16, v6

    const/4 v6, 0x1

    .end local v5    # "Do_getFunctionName":I
    .end local v6    # "Do_getParamCount":I
    .restart local v16    # "Do_getParamCount":I
    .restart local v18    # "Do_getFunctionName":I
    const/4 v2, 0x1

    .line 763
    .restart local v2    # "methodLocals":S
    const-string v4, "getParamCount"

    invoke-virtual {v1, v4, v3, v6}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 764
    goto :goto_1

    .line 758
    .end local v2    # "methodLocals":S
    .end local v16    # "Do_getParamCount":I
    .end local v18    # "Do_getFunctionName":I
    .restart local v5    # "Do_getFunctionName":I
    .restart local v6    # "Do_getParamCount":I
    :pswitch_8
    move/from16 v18, v5

    move/from16 v16, v6

    const/4 v6, 0x1

    .end local v5    # "Do_getFunctionName":I
    .end local v6    # "Do_getParamCount":I
    .restart local v16    # "Do_getParamCount":I
    .restart local v18    # "Do_getFunctionName":I
    const/4 v4, 0x1

    .line 759
    .restart local v4    # "methodLocals":S
    const-string v5, "getFunctionName"

    invoke-virtual {v1, v5, v2, v6}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 760
    move v2, v4

    .line 798
    .end local v4    # "methodLocals":S
    .restart local v2    # "methodLocals":S
    :goto_1
    iget-object v4, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v4, v4

    .line 800
    .local v4, "count":I
    const/4 v5, 0x0

    .line 801
    .local v5, "switchStart":I
    const/16 v19, 0x0

    .line 802
    .local v19, "switchStackTop":I
    if-le v4, v6, :cond_1

    .line 805
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 806
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v20, v3

    const-string v3, "_id"

    move/from16 v21, v5

    .end local v5    # "switchStart":I
    .local v21, "switchStart":I
    const-string v5, "I"

    move/from16 v22, v7

    .end local v7    # "Do_getParamAndVarCount":I
    .local v22, "Do_getParamAndVarCount":I
    const/16 v7, 0xb4

    invoke-virtual {v1, v7, v6, v3, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 809
    add-int/lit8 v3, v4, -0x1

    const/4 v5, 0x1

    invoke-virtual {v1, v5, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v3

    move v5, v3

    .end local v21    # "switchStart":I
    .local v3, "switchStart":I
    goto :goto_2

    .line 802
    .end local v3    # "switchStart":I
    .end local v22    # "Do_getParamAndVarCount":I
    .restart local v5    # "switchStart":I
    .restart local v7    # "Do_getParamAndVarCount":I
    :cond_1
    move-object/from16 v20, v3

    move/from16 v21, v5

    move/from16 v22, v7

    .line 812
    .end local v7    # "Do_getParamAndVarCount":I
    .restart local v22    # "Do_getParamAndVarCount":I
    :goto_2
    const/4 v3, 0x0

    move/from16 v6, v19

    .end local v19    # "switchStackTop":I
    .local v3, "i":I
    .local v6, "switchStackTop":I
    :goto_3
    if-eq v3, v4, :cond_13

    .line 813
    iget-object v7, v0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v7, v7, v3

    .line 814
    .local v7, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    if-nez v3, :cond_2

    .line 815
    const/4 v0, 0x1

    if-le v4, v0, :cond_3

    .line 816
    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    .line 817
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()I

    move-result v0

    move v6, v0

    .end local v6    # "switchStackTop":I
    .local v0, "switchStackTop":I
    goto :goto_4

    .line 820
    .end local v0    # "switchStackTop":I
    .restart local v6    # "switchStackTop":I
    :cond_2
    add-int/lit8 v0, v3, -0x1

    invoke-virtual {v1, v5, v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 824
    :cond_3
    :goto_4
    packed-switch v15, :pswitch_data_1

    .line 961
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 939
    :pswitch_9
    instance-of v0, v7, Lorg/mozilla/javascript/ast/FunctionNode;

    if-eqz v0, :cond_5

    .line 940
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getDefaultParams()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    goto :goto_6

    .line 942
    :cond_5
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 944
    :goto_6
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 945
    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    const/16 v17, 0x1

    goto/16 :goto_e

    .line 934
    :pswitch_a
    const/16 v0, 0xac

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->hasRestParameter()Z

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 935
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 936
    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    const/16 v0, 0xac

    const/16 v17, 0x1

    goto/16 :goto_e

    .line 924
    :pswitch_b
    instance-of v0, v7, Lorg/mozilla/javascript/ast/FunctionNode;

    if-eqz v0, :cond_6

    .line 925
    move-object v0, v7

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->isES6Generator()Z

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    goto :goto_7

    .line 927
    :cond_6
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 929
    :goto_7
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 930
    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    const/16 v0, 0xac

    const/16 v17, 0x1

    goto/16 :goto_e

    .line 890
    :pswitch_c
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarCount()I

    move-result v0

    .line 891
    .local v0, "paramAndVarCount":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarConst()[Z

    move-result-object v19

    .line 892
    .local v19, "constness":[Z
    if-nez v0, :cond_7

    .line 896
    move/from16 v23, v3

    .end local v3    # "i":I
    .local v23, "i":I
    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 897
    const/16 v3, 0xac

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    move v0, v3

    move/from16 v24, v4

    move/from16 v25, v5

    const/16 v17, 0x1

    goto/16 :goto_e

    .line 898
    .end local v23    # "i":I
    .restart local v3    # "i":I
    :cond_7
    move/from16 v23, v3

    const/16 v3, 0xac

    .end local v3    # "i":I
    .restart local v23    # "i":I
    const/4 v3, 0x1

    if-ne v0, v3, :cond_8

    .line 901
    const/16 v21, 0x0

    aget-boolean v3, v19, v21

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 902
    const/16 v3, 0xac

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    move v0, v3

    move/from16 v24, v4

    move/from16 v25, v5

    const/16 v17, 0x1

    goto/16 :goto_e

    .line 905
    :cond_8
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 908
    move/from16 v24, v4

    .end local v4    # "count":I
    .local v24, "count":I
    add-int/lit8 v4, v0, -0x1

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v4

    .line 909
    .local v4, "paramSwitchStart":I
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_8
    if-eq v3, v0, :cond_b

    .line 910
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()I

    move-result v25

    if-eqz v25, :cond_9

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 911
    :cond_9
    if-nez v3, :cond_a

    .line 912
    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    move/from16 v25, v0

    move/from16 v26, v3

    goto :goto_9

    .line 914
    :cond_a
    move/from16 v25, v0

    .end local v0    # "paramAndVarCount":I
    .local v25, "paramAndVarCount":I
    add-int/lit8 v0, v3, -0x1

    move/from16 v26, v3

    const/4 v3, 0x0

    .end local v3    # "j":I
    .local v26, "j":I
    invoke-virtual {v1, v4, v0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 916
    :goto_9
    aget-boolean v0, v19, v26

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Z)V

    .line 917
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 909
    add-int/lit8 v3, v26, 0x1

    move/from16 v0, v25

    .end local v26    # "j":I
    .restart local v3    # "j":I
    goto :goto_8

    .end local v25    # "paramAndVarCount":I
    .restart local v0    # "paramAndVarCount":I
    :cond_b
    move/from16 v25, v0

    move/from16 v26, v3

    .line 920
    .end local v0    # "paramAndVarCount":I
    .end local v3    # "j":I
    .end local v4    # "paramSwitchStart":I
    .restart local v25    # "paramAndVarCount":I
    move/from16 v25, v5

    const/16 v0, 0xac

    const/16 v17, 0x1

    goto/16 :goto_e

    .line 950
    .end local v19    # "constness":[Z
    .end local v23    # "i":I
    .end local v24    # "count":I
    .end local v25    # "paramAndVarCount":I
    .local v3, "i":I
    .local v4, "count":I
    :pswitch_d
    move/from16 v23, v3

    move/from16 v24, v4

    .end local v3    # "i":I
    .end local v4    # "count":I
    .restart local v23    # "i":I
    .restart local v24    # "count":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getRawSourceStart()I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 951
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getRawSourceEnd()I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 952
    const-string/jumbo v0, "substring"

    const-string v3, "(II)Ljava/lang/String;"

    const/16 v4, 0xb6

    move/from16 v25, v5

    .end local v5    # "switchStart":I
    .local v25, "switchStart":I
    const-string v5, "java/lang/String"

    invoke-virtual {v1, v4, v5, v0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 957
    const/16 v0, 0xb0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 958
    const/16 v0, 0xac

    const/16 v17, 0x1

    goto/16 :goto_e

    .line 855
    .end local v23    # "i":I
    .end local v24    # "count":I
    .end local v25    # "switchStart":I
    .restart local v3    # "i":I
    .restart local v4    # "count":I
    .restart local v5    # "switchStart":I
    :pswitch_e
    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    const/16 v0, 0xb0

    .end local v3    # "i":I
    .end local v4    # "count":I
    .end local v5    # "switchStart":I
    .restart local v23    # "i":I
    .restart local v24    # "count":I
    .restart local v25    # "switchStart":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarCount()I

    move-result v3

    .line 856
    .local v3, "paramAndVarCount":I
    if-nez v3, :cond_c

    .line 860
    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 861
    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    move/from16 v17, v5

    const/16 v0, 0xac

    goto/16 :goto_e

    .line 862
    :cond_c
    const/4 v5, 0x1

    if-ne v3, v5, :cond_d

    .line 865
    const/4 v4, 0x0

    invoke-virtual {v7, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamOrVarName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 866
    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    move/from16 v17, v5

    const/16 v0, 0xac

    goto/16 :goto_e

    .line 869
    :cond_d
    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 872
    add-int/lit8 v0, v3, -0x1

    invoke-virtual {v1, v5, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v0

    .line 873
    .local v0, "paramSwitchStart":I
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_a
    if-eq v4, v3, :cond_10

    .line 874
    invoke-virtual {v1}, Lorg/mozilla/classfile/ClassFileWriter;->getStackTop()I

    move-result v5

    if-eqz v5, :cond_e

    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 875
    :cond_e
    invoke-virtual {v7, v4}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamOrVarName(I)Ljava/lang/String;

    move-result-object v5

    .line 876
    .local v5, "s":Ljava/lang/String;
    if-nez v4, :cond_f

    .line 877
    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    move/from16 v26, v3

    move/from16 v27, v4

    const/4 v4, 0x0

    goto :goto_b

    .line 879
    :cond_f
    move/from16 v26, v3

    .end local v3    # "paramAndVarCount":I
    .local v26, "paramAndVarCount":I
    add-int/lit8 v3, v4, -0x1

    move/from16 v27, v4

    const/4 v4, 0x0

    .end local v4    # "j":I
    .local v27, "j":I
    invoke-virtual {v1, v0, v3, v4}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 881
    :goto_b
    invoke-virtual {v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 882
    const/16 v3, 0xb0

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 873
    .end local v5    # "s":Ljava/lang/String;
    add-int/lit8 v3, v27, 0x1

    move v4, v3

    move/from16 v3, v26

    .end local v27    # "j":I
    .local v3, "j":I
    goto :goto_a

    .end local v26    # "paramAndVarCount":I
    .local v3, "paramAndVarCount":I
    .restart local v4    # "j":I
    :cond_10
    move/from16 v26, v3

    move/from16 v27, v4

    .line 885
    .end local v0    # "paramSwitchStart":I
    .end local v3    # "paramAndVarCount":I
    .end local v4    # "j":I
    .restart local v26    # "paramAndVarCount":I
    const/16 v0, 0xac

    const/16 v17, 0x1

    goto :goto_e

    .line 848
    .end local v23    # "i":I
    .end local v24    # "count":I
    .end local v25    # "switchStart":I
    .end local v26    # "paramAndVarCount":I
    .local v3, "i":I
    .local v4, "count":I
    .local v5, "switchStart":I
    :pswitch_f
    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    .end local v3    # "i":I
    .end local v4    # "count":I
    .end local v5    # "switchStart":I
    .restart local v23    # "i":I
    .restart local v24    # "count":I
    .restart local v25    # "switchStart":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamAndVarCount()I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 849
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 850
    const/16 v0, 0xac

    const/16 v17, 0x1

    goto :goto_e

    .line 838
    .end local v23    # "i":I
    .end local v24    # "count":I
    .end local v25    # "switchStart":I
    .restart local v3    # "i":I
    .restart local v4    # "count":I
    .restart local v5    # "switchStart":I
    :pswitch_10
    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    .end local v3    # "i":I
    .end local v4    # "count":I
    .end local v5    # "switchStart":I
    .restart local v23    # "i":I
    .restart local v24    # "count":I
    .restart local v25    # "switchStart":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->hasRestParameter()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 839
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamCount()I

    move-result v0

    const/16 v17, 0x1

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    goto :goto_c

    .line 841
    :cond_11
    const/16 v17, 0x1

    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getParamCount()I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 843
    :goto_c
    const/16 v0, 0xac

    invoke-virtual {v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 844
    goto :goto_e

    .line 827
    .end local v23    # "i":I
    .end local v24    # "count":I
    .end local v25    # "switchStart":I
    .restart local v3    # "i":I
    .restart local v4    # "count":I
    .restart local v5    # "switchStart":I
    :pswitch_11
    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    const/16 v0, 0xac

    const/16 v17, 0x1

    .end local v3    # "i":I
    .end local v4    # "count":I
    .end local v5    # "switchStart":I
    .restart local v23    # "i":I
    .restart local v24    # "count":I
    .restart local v25    # "switchStart":I
    invoke-virtual {v7}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v3

    const/16 v4, 0x96

    if-ne v3, v4, :cond_12

    .line 828
    const-string v3, ""

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    goto :goto_d

    .line 830
    :cond_12
    move-object v3, v7

    check-cast v3, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v3}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v3

    .line 831
    .local v3, "name":Ljava/lang/String;
    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 833
    .end local v3    # "name":Ljava/lang/String;
    :goto_d
    const/16 v3, 0xb0

    invoke-virtual {v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 834
    nop

    .line 812
    .end local v7    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    :goto_e
    add-int/lit8 v3, v23, 0x1

    move-object/from16 v0, p0

    move/from16 v4, v24

    move/from16 v5, v25

    .end local v23    # "i":I
    .local v3, "i":I
    goto/16 :goto_3

    .end local v24    # "count":I
    .end local v25    # "switchStart":I
    .restart local v4    # "count":I
    .restart local v5    # "switchStart":I
    :cond_13
    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v25, v5

    const/16 v0, 0xac

    const/16 v17, 0x1

    .line 965
    .end local v3    # "i":I
    .end local v4    # "count":I
    .end local v5    # "switchStart":I
    .restart local v24    # "count":I
    .restart local v25    # "switchStart":I
    invoke-virtual {v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 745
    .end local v2    # "methodLocals":S
    .end local v6    # "switchStackTop":I
    .end local v24    # "count":I
    .end local v25    # "switchStart":I
    :goto_f
    add-int/lit8 v15, v15, 0x1

    move v2, v0

    move/from16 v6, v16

    move/from16 v4, v17

    move/from16 v5, v18

    move-object/from16 v3, v20

    move/from16 v7, v22

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 967
    .end local v15    # "methodIndex":I
    .end local v16    # "Do_getParamCount":I
    .end local v18    # "Do_getFunctionName":I
    .end local v22    # "Do_getParamAndVarCount":I
    .local v5, "Do_getFunctionName":I
    .local v6, "Do_getParamCount":I
    .local v7, "Do_getParamAndVarCount":I
    :cond_14
    return-void

    :pswitch_data_0
    .packed-switch 0x0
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

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch
.end method

.method private generateResumeGenerator(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 10
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 380
    const/4 v0, 0x0

    .line 381
    .local v0, "hasGenerators":Z
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    .line 382
    .local v5, "scriptOrFnNode":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-static {v5}, Lorg/mozilla/javascript/optimizer/Codegen;->isGenerator(Lorg/mozilla/javascript/ast/ScriptNode;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v0, 0x1

    .line 381
    .end local v5    # "scriptOrFnNode":Lorg/mozilla/javascript/ast/ScriptNode;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 387
    :cond_1
    if-nez v0, :cond_2

    return-void

    .line 389
    :cond_2
    const-string v1, "(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"

    const/16 v2, 0x11

    const-string/jumbo v4, "resumeGenerator"

    invoke-virtual {p1, v4, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 398
    invoke-virtual {p1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 399
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 400
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 401
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 402
    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 403
    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 405
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 406
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "_id"

    const-string v5, "I"

    const/16 v6, 0xb4

    invoke-virtual {p1, v6, v2, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v2, v2

    sub-int/2addr v2, v1

    invoke-virtual {p1, v3, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addTableSwitch(II)I

    move-result v1

    .line 409
    .local v1, "startSwitch":I
    invoke-virtual {p1, v1}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchDefault(I)V

    .line 410
    invoke-virtual {p1}, Lorg/mozilla/classfile/ClassFileWriter;->acquireLabel()I

    move-result v2

    .line 412
    .local v2, "endlabel":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    array-length v4, v4

    const/4 v5, 0x6

    const/16 v6, 0xb0

    if-ge v3, v4, :cond_4

    .line 413
    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v4, v4, v3

    .line 414
    .local v4, "n":Lorg/mozilla/javascript/ast/ScriptNode;
    invoke-virtual {p1, v1, v3, v5}, Lorg/mozilla/classfile/ClassFileWriter;->markTableSwitchCase(III)V

    .line 415
    invoke-static {v4}, Lorg/mozilla/javascript/optimizer/Codegen;->isGenerator(Lorg/mozilla/javascript/ast/ScriptNode;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 416
    iget-object v5, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassSignature:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;I)Ljava/lang/Object;"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 423
    .local v5, "type":Ljava/lang/String;
    iget-object v7, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    .line 424
    invoke-virtual {p0, v4}, Lorg/mozilla/javascript/optimizer/Codegen;->getBodyMethodName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "_gen"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 423
    const/16 v9, 0xb8

    invoke-virtual {p1, v9, v7, v8, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    invoke-virtual {p1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 426
    .end local v5    # "type":Ljava/lang/String;
    goto :goto_2

    .line 427
    :cond_3
    const/16 v5, 0xa7

    invoke-virtual {p1, v5, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 412
    .end local v4    # "n":Lorg/mozilla/javascript/ast/ScriptNode;
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 431
    .end local v3    # "i":I
    :cond_4
    invoke-virtual {p1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->markLabel(I)V

    .line 432
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->pushUndefined(Lorg/mozilla/classfile/ClassFileWriter;)V

    .line 433
    invoke-virtual {p1, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 436
    invoke-virtual {p1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 437
    return-void
.end method

.method private static generateScriptCtor(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 5
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 611
    const-string v0, "<init>"

    const-string v1, "()V"

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 613
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 614
    const/16 v3, 0xb7

    const-string v4, "org.mozilla.javascript.NativeFunction"

    invoke-virtual {p0, v3, v4, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 616
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadThis()V

    .line 617
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 618
    invoke-virtual {p0}, Lorg/mozilla/classfile/ClassFileWriter;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "_id"

    const-string v3, "I"

    const/16 v4, 0xb5

    invoke-virtual {p0, v4, v0, v1, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 620
    const/16 v0, 0xb1

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 622
    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 623
    return-void
.end method

.method private static getStaticConstantWrapperType(D)Ljava/lang/String;
    .locals 3
    .param p0, "num"    # D

    .line 1227
    double-to-int v0, p0

    .line 1228
    .local v0, "inum":I
    int-to-double v1, v0

    cmpl-double v1, v1, p0

    if-nez v1, :cond_0

    .line 1229
    const-string v1, "Ljava/lang/Integer;"

    return-object v1

    .line 1231
    :cond_0
    const-string v1, "Ljava/lang/Double;"

    return-object v1
.end method

.method private static initOptFunctions_r(Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 4
    .param p0, "scriptOrFn"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 219
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v1

    .local v1, "N":I
    :goto_0
    if-eq v0, v1, :cond_0

    .line 220
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object v2

    .line 221
    .local v2, "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    new-instance v3, Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    invoke-direct {v3, v2}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;-><init>(Lorg/mozilla/javascript/ast/FunctionNode;)V

    .line 222
    invoke-static {v2}, Lorg/mozilla/javascript/optimizer/Codegen;->initOptFunctions_r(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 219
    .end local v2    # "fn":Lorg/mozilla/javascript/ast/FunctionNode;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 224
    .end local v0    # "i":I
    .end local v1    # "N":I
    :cond_0
    return-void
.end method

.method private initScriptNodesData(Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 6
    .param p1, "scriptOrFn"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 227
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 228
    .local v0, "x":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/javascript/ast/ScriptNode;>;"
    invoke-static {p1, v0}, Lorg/mozilla/javascript/optimizer/Codegen;->collectScriptNodes_r(Lorg/mozilla/javascript/ast/ScriptNode;Ljava/util/List;)V

    .line 230
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 231
    .local v1, "count":I
    new-array v2, v1, [Lorg/mozilla/javascript/ast/ScriptNode;

    iput-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    .line 232
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 234
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnIndexes:Ljava/util/HashMap;

    .line 235
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-eq v2, v1, :cond_0

    .line 236
    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnIndexes:Ljava/util/HashMap;

    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnNodes:[Lorg/mozilla/javascript/ast/ScriptNode;

    aget-object v4, v4, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 238
    .end local v2    # "i":I
    :cond_0
    return-void
.end method

.method static isGenerator(Lorg/mozilla/javascript/ast/ScriptNode;)Z
    .locals 2
    .param p0, "node"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 364
    invoke-virtual {p0}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v0

    const/16 v1, 0x7a

    if-ne v0, v1, :cond_0

    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v0}, Lorg/mozilla/javascript/ast/FunctionNode;->isGenerator()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static pushUndefined(Lorg/mozilla/classfile/ClassFileWriter;)V
    .locals 4
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;

    .line 1235
    const-string v0, "instance"

    const-string v1, "Ljava/lang/Object;"

    const/16 v2, 0xb2

    const-string v3, "org/mozilla/javascript/Undefined"

    invoke-virtual {p0, v2, v3, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1240
    return-void
.end method

.method private transform(Lorg/mozilla/javascript/ast/ScriptNode;)V
    .locals 8
    .param p1, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 178
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->initOptFunctions_r(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 180
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v0}, Lorg/mozilla/javascript/CompilerEnvirons;->isInterpretedMode()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 182
    .local v0, "optimizing":Z
    const/4 v2, 0x0

    .line 183
    .local v2, "possibleDirectCalls":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lorg/mozilla/javascript/optimizer/OptFunctionNode;>;"
    if-eqz v0, :cond_2

    .line 189
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v3

    const/16 v4, 0x96

    if-ne v3, v4, :cond_2

    .line 190
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionCount()I

    move-result v3

    .line 191
    .local v3, "functionCount":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-eq v4, v3, :cond_2

    .line 192
    invoke-static {p1, v4}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;I)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v5

    .line 193
    .local v5, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    iget-object v6, v5, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionType()I

    move-result v6

    if-ne v6, v1, :cond_1

    .line 194
    iget-object v6, v5, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v6}, Lorg/mozilla/javascript/ast/FunctionNode;->getName()Ljava/lang/String;

    move-result-object v6

    .line 195
    .local v6, "name":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_1

    .line 196
    if-nez v2, :cond_0

    .line 197
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    move-object v2, v7

    .line 199
    :cond_0
    invoke-interface {v2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    .end local v5    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .end local v6    # "name":Ljava/lang/String;
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 206
    .end local v3    # "functionCount":I
    .end local v4    # "i":I
    :cond_2
    if-eqz v2, :cond_3

    .line 207
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->directCallTargets:Ljava/util/List;

    .line 210
    :cond_3
    new-instance v1, Lorg/mozilla/javascript/optimizer/OptTransformer;

    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Codegen;->directCallTargets:Ljava/util/List;

    invoke-direct {v1, v2, v3}, Lorg/mozilla/javascript/optimizer/OptTransformer;-><init>(Ljava/util/Map;Ljava/util/List;)V

    .line 211
    .local v1, "ot":Lorg/mozilla/javascript/optimizer/OptTransformer;
    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    invoke-virtual {v1, p1, v3}, Lorg/mozilla/javascript/optimizer/OptTransformer;->transform(Lorg/mozilla/javascript/ast/ScriptNode;Lorg/mozilla/javascript/CompilerEnvirons;)V

    .line 213
    if-eqz v0, :cond_4

    .line 214
    new-instance v3, Lorg/mozilla/javascript/optimizer/Optimizer;

    invoke-direct {v3}, Lorg/mozilla/javascript/optimizer/Optimizer;-><init>()V

    invoke-virtual {v3, p1}, Lorg/mozilla/javascript/optimizer/Optimizer;->optimize(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 216
    :cond_4
    return-void
.end method


# virtual methods
.method public captureStackInfo(Lorg/mozilla/javascript/RhinoException;)V
    .locals 1
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;

    .line 49
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method cleanName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 2
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1256
    const-string v0, ""

    .line 1257
    .local v0, "result":Ljava/lang/String;
    instance-of v1, p1, Lorg/mozilla/javascript/ast/FunctionNode;

    if-eqz v1, :cond_1

    .line 1258
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/FunctionNode;->getFunctionName()Lorg/mozilla/javascript/ast/Name;

    move-result-object v1

    .line 1259
    .local v1, "name":Lorg/mozilla/javascript/ast/Name;
    if-nez v1, :cond_0

    .line 1260
    const-string v0, "anonymous"

    goto :goto_0

    .line 1262
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/ast/Name;->getIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 1264
    .end local v1    # "name":Lorg/mozilla/javascript/ast/Name;
    :goto_0
    goto :goto_1

    .line 1265
    :cond_1
    const-string/jumbo v0, "script"

    .line 1267
    :goto_1
    return-object v0
.end method

.method public compile(Lorg/mozilla/javascript/CompilerEnvirons;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)Ljava/lang/Object;
    .locals 9
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "tree"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p3, "rawSource"    # Ljava/lang/String;
    .param p4, "returnFunction"    # Z

    .line 79
    sget-object v1, Lorg/mozilla/javascript/optimizer/Codegen;->globalLock:Ljava/lang/Object;

    monitor-enter v1

    .line 80
    :try_start_0
    sget v0, Lorg/mozilla/javascript/optimizer/Codegen;->globalSerialClassCounter:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lorg/mozilla/javascript/optimizer/Codegen;->globalSerialClassCounter:I

    .line 81
    .local v0, "serial":I
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    const-string v1, "c"

    .line 84
    .local v1, "baseName":Ljava/lang/String;
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/ScriptNode;->getSourceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 85
    invoke-virtual {p2}, Lorg/mozilla/javascript/ast/ScriptNode;->getSourceName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\W"

    const-string v4, "_"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 86
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isJavaIdentifierStart(C)Z

    move-result v2

    if-nez v2, :cond_0

    .line 87
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 91
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "org.mozilla.javascript.gen."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 93
    .local v5, "mainClassName":Ljava/lang/String;
    nop

    .line 94
    move-object v3, p0

    move-object v4, p1

    move-object v6, p2

    move-object v7, p3

    move v8, p4

    .end local p1    # "compilerEnv":Lorg/mozilla/javascript/CompilerEnvirons;
    .end local p2    # "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local p3    # "rawSource":Ljava/lang/String;
    .end local p4    # "returnFunction":Z
    .local v4, "compilerEnv":Lorg/mozilla/javascript/CompilerEnvirons;
    .local v6, "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    .local v7, "rawSource":Ljava/lang/String;
    .local v8, "returnFunction":Z
    invoke-virtual/range {v3 .. v8}, Lorg/mozilla/javascript/optimizer/Codegen;->compileToClassFile(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)[B

    move-result-object p1

    .line 96
    .local p1, "mainClassBytes":[B
    filled-new-array {v5, p1}, [Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 81
    .end local v0    # "serial":I
    .end local v1    # "baseName":Ljava/lang/String;
    .end local v4    # "compilerEnv":Lorg/mozilla/javascript/CompilerEnvirons;
    .end local v5    # "mainClassName":Ljava/lang/String;
    .end local v6    # "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local v7    # "rawSource":Ljava/lang/String;
    .end local v8    # "returnFunction":Z
    .local p1, "compilerEnv":Lorg/mozilla/javascript/CompilerEnvirons;
    .restart local p2    # "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    .restart local p3    # "rawSource":Ljava/lang/String;
    .restart local p4    # "returnFunction":Z
    :catchall_0
    move-exception v0

    move-object v4, p1

    move-object v6, p2

    move-object v7, p3

    move v8, p4

    move-object p1, v0

    .end local p1    # "compilerEnv":Lorg/mozilla/javascript/CompilerEnvirons;
    .end local p2    # "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    .end local p3    # "rawSource":Ljava/lang/String;
    .end local p4    # "returnFunction":Z
    .restart local v4    # "compilerEnv":Lorg/mozilla/javascript/CompilerEnvirons;
    .restart local v6    # "tree":Lorg/mozilla/javascript/ast/ScriptNode;
    .restart local v7    # "rawSource":Ljava/lang/String;
    .restart local v8    # "returnFunction":Z
    :goto_0
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    :catchall_1
    move-exception v0

    move-object p1, v0

    goto :goto_0
.end method

.method public compileToClassFile(Lorg/mozilla/javascript/CompilerEnvirons;Ljava/lang/String;Lorg/mozilla/javascript/ast/ScriptNode;Ljava/lang/String;Z)[B
    .locals 1
    .param p1, "compilerEnv"    # Lorg/mozilla/javascript/CompilerEnvirons;
    .param p2, "mainClassName"    # Ljava/lang/String;
    .param p3, "scriptOrFn"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p4, "rawSource"    # Ljava/lang/String;
    .param p5, "returnFunction"    # Z

    .line 157
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->compilerEnv:Lorg/mozilla/javascript/CompilerEnvirons;

    .line 159
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/optimizer/Codegen;->transform(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 165
    if-eqz p5, :cond_0

    .line 166
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Lorg/mozilla/javascript/ast/ScriptNode;->getFunctionNode(I)Lorg/mozilla/javascript/ast/FunctionNode;

    move-result-object p3

    .line 169
    :cond_0
    invoke-direct {p0, p3}, Lorg/mozilla/javascript/optimizer/Codegen;->initScriptNodesData(Lorg/mozilla/javascript/ast/ScriptNode;)V

    .line 171
    iput-object p2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    .line 172
    invoke-static {p2}, Lorg/mozilla/classfile/ClassFileWriter;->classNameToSignature(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassSignature:Ljava/lang/String;

    .line 174
    invoke-direct {p0, p4}, Lorg/mozilla/javascript/optimizer/Codegen;->generateCode(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method public createFunctionObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "bytecode"    # Ljava/lang/Object;
    .param p4, "staticSecurityDomain"    # Ljava/lang/Object;

    .line 115
    invoke-direct {p0, p3, p4}, Lorg/mozilla/javascript/optimizer/Codegen;->defineClass(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v0

    .line 119
    .local v0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 120
    .local v1, "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p2, p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 121
    .local v2, "initArgs":[Ljava/lang/Object;
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/mozilla/javascript/NativeFunction;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 124
    .end local v1    # "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v2    # "initArgs":[Ljava/lang/Object;
    .local v3, "f":Lorg/mozilla/javascript/NativeFunction;
    nop

    .line 125
    return-object v3

    .line 122
    .end local v3    # "f":Lorg/mozilla/javascript/NativeFunction;
    :catch_0
    move-exception v1

    .line 123
    .local v1, "ex":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to instantiate compiled class:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public createScriptObject(Ljava/lang/Object;Ljava/lang/Object;)Lorg/mozilla/javascript/Script;
    .locals 6
    .param p1, "bytecode"    # Ljava/lang/Object;
    .param p2, "staticSecurityDomain"    # Ljava/lang/Object;

    .line 101
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/optimizer/Codegen;->defineClass(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v0

    .line 105
    .local v0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    :try_start_0
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/Script;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 108
    .local v1, "script":Lorg/mozilla/javascript/Script;
    nop

    .line 109
    return-object v1

    .line 106
    .end local v1    # "script":Lorg/mozilla/javascript/Script;
    :catch_0
    move-exception v1

    .line 107
    .local v1, "ex":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to instantiate compiled class:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method getBodyMethodName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 4
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1251
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->cleanName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "_c_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getBodyMethodSignature(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 5
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1272
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1273
    iget-object v1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassSignature:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1274
    const-string v1, "Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1278
    invoke-virtual {p1}, Lorg/mozilla/javascript/ast/ScriptNode;->getType()I

    move-result v1

    const/16 v2, 0x7a

    if-ne v1, v2, :cond_0

    .line 1279
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->get(Lorg/mozilla/javascript/ast/ScriptNode;)Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    move-result-object v1

    .line 1280
    .local v1, "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    invoke-virtual {v1}, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->isTargetOfDirectCall()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1281
    iget-object v2, v1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ast/FunctionNode;->getParamCount()I

    move-result v2

    .line 1282
    .local v2, "pCount":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-eq v3, v2, :cond_0

    .line 1283
    const-string v4, "Ljava/lang/Object;D"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1282
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1287
    .end local v1    # "ofn":Lorg/mozilla/javascript/optimizer/OptFunctionNode;
    .end local v2    # "pCount":I
    .end local v3    # "i":I
    :cond_0
    const-string v1, "[Ljava/lang/Object;)Ljava/lang/Object;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1288
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method getCompiledRegexpName(Lorg/mozilla/javascript/ast/ScriptNode;I)Ljava/lang/String;
    .locals 3
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;
    .param p2, "regexpIndex"    # I

    .line 1296
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_re"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getDirectCtorName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 3
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1247
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getFunctionInitMethodName(Lorg/mozilla/javascript/optimizer/OptFunctionNode;)Ljava/lang/String;
    .locals 3
    .param p1, "ofn"    # Lorg/mozilla/javascript/optimizer/OptFunctionNode;

    .line 1292
    iget-object v0, p1, Lorg/mozilla/javascript/optimizer/OptFunctionNode;->fnode:Lorg/mozilla/javascript/ast/FunctionNode;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_i"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I
    .locals 1
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1243
    iget-object v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->scriptOrFnIndexes:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getPatchedStack(Lorg/mozilla/javascript/RhinoException;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;
    .param p2, "nativeStackTrace"    # Ljava/lang/String;

    .line 59
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getScriptStack(Lorg/mozilla/javascript/RhinoException;)Ljava/util/List;
    .locals 1
    .param p1, "ex"    # Lorg/mozilla/javascript/RhinoException;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/RhinoException;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 64
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getSourcePositionFromStack(Lorg/mozilla/javascript/Context;[I)Ljava/lang/String;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "linep"    # [I

    .line 54
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method getTemplateLiteralName(Lorg/mozilla/javascript/ast/ScriptNode;)Ljava/lang/String;
    .locals 3
    .param p1, "n"    # Lorg/mozilla/javascript/ast/ScriptNode;

    .line 1300
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/optimizer/Codegen;->getIndex(Lorg/mozilla/javascript/ast/ScriptNode;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_q"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method pushNumberAsObject(Lorg/mozilla/classfile/ClassFileWriter;D)V
    .locals 8
    .param p1, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "num"    # D

    .line 1149
    const-wide/16 v0, 0x0

    cmpl-double v2, p2, v0

    const-string v3, "org/mozilla/javascript/ScriptRuntime"

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const-string v6, "Ljava/lang/Integer;"

    const/16 v7, 0xb2

    if-nez v2, :cond_1

    .line 1150
    div-double/2addr v4, p2

    cmpl-double v0, v4, v0

    if-lez v0, :cond_0

    .line 1152
    const-string/jumbo v0, "zeroObj"

    invoke-virtual {p1, v7, v3, v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 1158
    :cond_0
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(D)V

    .line 1159
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->addDoubleWrap(Lorg/mozilla/classfile/ClassFileWriter;)V

    goto/16 :goto_2

    .line 1162
    :cond_1
    cmpl-double v0, p2, v4

    const-string v1, "org/mozilla/javascript/optimizer/OptRuntime"

    if-nez v0, :cond_2

    .line 1163
    const-string v0, "oneObj"

    invoke-virtual {p1, v7, v1, v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1168
    return-void

    .line 1170
    :cond_2
    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    cmpl-double v0, p2, v4

    if-nez v0, :cond_3

    .line 1171
    const-string v0, "minusOneObj"

    invoke-virtual {p1, v7, v1, v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1177
    :cond_3
    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1178
    const-string v0, "NaNobj"

    const-string v1, "Ljava/lang/Double;"

    invoke-virtual {p1, v7, v3, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1184
    :cond_4
    iget v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantListSize:I

    const/16 v1, 0x7d0

    if-lt v0, v1, :cond_5

    .line 1189
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(D)V

    .line 1190
    invoke-static {p1}, Lorg/mozilla/javascript/optimizer/Codegen;->addDoubleWrap(Lorg/mozilla/classfile/ClassFileWriter;)V

    goto :goto_2

    .line 1193
    :cond_5
    iget v0, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantListSize:I

    .line 1194
    .local v0, "N":I
    const/4 v1, 0x0

    .line 1195
    .local v1, "index":I
    if-nez v0, :cond_6

    .line 1196
    const/16 v2, 0x40

    new-array v2, v2, [D

    iput-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    goto :goto_1

    .line 1198
    :cond_6
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    .line 1199
    .local v2, "array":[D
    :goto_0
    if-eq v1, v0, :cond_7

    aget-wide v3, v2, v1

    cmpl-double v3, v3, p2

    if-eqz v3, :cond_7

    .line 1200
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1202
    :cond_7
    array-length v3, v2

    if-ne v0, v3, :cond_8

    .line 1203
    mul-int/lit8 v3, v0, 0x2

    new-array v2, v3, [D

    .line 1204
    iget-object v3, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1205
    iput-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    .line 1208
    .end local v2    # "array":[D
    :cond_8
    :goto_1
    if-ne v1, v0, :cond_9

    .line 1209
    iget-object v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantList:[D

    aput-wide p2, v2, v0

    .line 1210
    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lorg/mozilla/javascript/optimizer/Codegen;->itsConstantListSize:I

    .line 1212
    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "_k"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1213
    .local v2, "constantName":Ljava/lang/String;
    invoke-static {p2, p3}, Lorg/mozilla/javascript/optimizer/Codegen;->getStaticConstantWrapperType(D)Ljava/lang/String;

    move-result-object v3

    .line 1214
    .local v3, "constantType":Ljava/lang/String;
    iget-object v4, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainClassName:Ljava/lang/String;

    invoke-virtual {p1, v7, v4, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1216
    .end local v0    # "N":I
    .end local v1    # "index":I
    .end local v2    # "constantName":Ljava/lang/String;
    .end local v3    # "constantType":Ljava/lang/String;
    :goto_2
    return-void
.end method

.method public setEvalScriptFlag(Lorg/mozilla/javascript/Script;)V
    .locals 1
    .param p1, "script"    # Lorg/mozilla/javascript/Script;

    .line 69
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public setMainMethodClass(Ljava/lang/String;)V
    .locals 0
    .param p1, "className"    # Ljava/lang/String;

    .line 1308
    iput-object p1, p0, Lorg/mozilla/javascript/optimizer/Codegen;->mainMethodClass:Ljava/lang/String;

    .line 1309
    return-void
.end method
