.class public Lorg/mozilla/javascript/AbstractEcmaObjectOperations;
.super Ljava/lang/Object;
.source "AbstractEcmaObjectOperations.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;,
        Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 29
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static createListFromArrayLike(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/util/function/Predicate;Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "o"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "msg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 318
    .local p2, "elementTypesPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Ljava/lang/Object;>;"
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    .line 319
    .local v0, "obj":Lorg/mozilla/javascript/ScriptableObject;
    instance-of v1, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v1, :cond_2

    .line 320
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    invoke-virtual {v1}, Lorg/mozilla/javascript/NativeArray;->toArray()[Ljava/lang/Object;

    move-result-object v1

    .line 321
    .local v1, "arr":[Ljava/lang/Object;
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 322
    .local v4, "next":Ljava/lang/Object;
    invoke-interface {p2, v4}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 321
    .end local v4    # "next":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 323
    .restart local v4    # "next":Ljava/lang/Object;
    :cond_0
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 326
    .end local v4    # "next":Ljava/lang/Object;
    :cond_1
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 329
    .end local v1    # "arr":[Ljava/lang/Object;
    :cond_2
    invoke-static {p0, v0}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->lengthOfArrayLike(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 330
    .local v1, "len":J
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 331
    .local v3, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    const-wide/16 v4, 0x0

    .line 332
    .local v4, "index":J
    :goto_1
    cmp-long v6, v4, v1

    if-gez v6, :cond_4

    .line 334
    long-to-int v6, v4

    invoke-static {v0, v6}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v6

    .line 335
    .local v6, "next":Ljava/lang/Object;
    invoke-interface {p2, v6}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 338
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 339
    const-wide/16 v7, 0x1

    add-long/2addr v4, v7

    .line 340
    .end local v6    # "next":Ljava/lang/Object;
    goto :goto_1

    .line 336
    .restart local v6    # "next":Ljava/lang/Object;
    :cond_3
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 341
    .end local v6    # "next":Ljava/lang/Object;
    :cond_4
    return-object v3
.end method

.method static groupBy(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;)Ljava/util/Map;
    .locals 19
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p3, "items"    # Ljava/lang/Object;
    .param p4, "callback"    # Ljava/lang/Object;
    .param p5, "keyCoercion"    # Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Lorg/mozilla/javascript/Scriptable;",
            "Lorg/mozilla/javascript/IdFunctionObject;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 267
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v6, 0xc8

    if-lt v0, v6, :cond_0

    .line 268
    move-object/from16 v6, p2

    invoke-static {v1, v3, v6}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    goto :goto_0

    .line 267
    :cond_0
    move-object/from16 v6, p2

    .line 270
    :goto_0
    instance-of v0, v4, Lorg/mozilla/javascript/Callable;

    if-eqz v0, :cond_6

    .line 276
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v7, v0

    .line 277
    .local v7, "groups":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/util/List<Ljava/lang/Object;>;>;"
    invoke-static {v3, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->callIterator(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v8

    .line 278
    .local v8, "iterator":Ljava/lang/Object;
    new-instance v0, Lorg/mozilla/javascript/IteratorLikeIterable;

    invoke-direct {v0, v1, v2, v8}, Lorg/mozilla/javascript/IteratorLikeIterable;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    move-object v9, v0

    .line 279
    .local v9, "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    const-wide/16 v10, 0x0

    .line 280
    .local v10, "i":D
    :try_start_0
    invoke-virtual {v9}, Lorg/mozilla/javascript/IteratorLikeIterable;->iterator()Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 281
    .local v12, "o":Ljava/lang/Object;
    const-wide v13, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v13, v10, v13

    if-gtz v13, :cond_4

    .line 286
    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    filled-new-array {v12, v13}, [Ljava/lang/Object;

    move-result-object v13

    .line 287
    .local v13, "args":[Ljava/lang/Object;
    move-object v14, v4

    check-cast v14, Lorg/mozilla/javascript/Callable;

    sget-object v15, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 288
    invoke-interface {v14, v1, v2, v15, v13}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    .line 289
    .local v14, "key":Ljava/lang/Object;
    sget-object v15, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;->PROPERTY:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;

    if-ne v5, v15, :cond_1

    .line 290
    invoke-static {v14}, Lorg/mozilla/javascript/ScriptRuntime;->isSymbol(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_2

    .line 291
    invoke-static {v14}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    move-object v14, v15

    goto :goto_2

    .line 294
    :cond_1
    sget-object v15, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;->COLLECTION:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;

    if-ne v5, v15, :cond_3

    .line 295
    instance-of v15, v14, Ljava/lang/Number;

    if-eqz v15, :cond_2

    move-object v15, v14

    check-cast v15, Ljava/lang/Number;

    .line 296
    invoke-virtual {v15}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v15

    sget-wide v17, Lorg/mozilla/javascript/ScriptRuntime;->negativeZero:D

    cmpl-double v15, v15, v17

    if-nez v15, :cond_2

    .line 297
    sget-object v15, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Integer;

    move-object v14, v15

    .line 301
    :cond_2
    :goto_2
    new-instance v15, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$$ExternalSyntheticLambda0;

    invoke-direct {v15}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v7, v14, v15}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/List;

    .line 302
    .local v15, "group":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    invoke-interface {v15, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 304
    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    add-double v10, v10, v16

    .line 305
    .end local v12    # "o":Ljava/lang/Object;
    .end local v13    # "args":[Ljava/lang/Object;
    .end local v14    # "key":Ljava/lang/Object;
    .end local v15    # "group":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Object;>;"
    goto :goto_1

    .line 294
    .restart local v12    # "o":Ljava/lang/Object;
    .restart local v13    # "args":[Ljava/lang/Object;
    .restart local v14    # "key":Ljava/lang/Object;
    :cond_3
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    .end local v7    # "groups":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/util/List<Ljava/lang/Object;>;>;"
    .end local v8    # "iterator":Ljava/lang/Object;
    .end local v9    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .end local p3    # "items":Ljava/lang/Object;
    .end local p4    # "callback":Ljava/lang/Object;
    .end local p5    # "keyCoercion":Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;
    throw v0

    .line 282
    .end local v13    # "args":[Ljava/lang/Object;
    .end local v14    # "key":Ljava/lang/Object;
    .restart local v7    # "groups":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/util/List<Ljava/lang/Object;>;>;"
    .restart local v8    # "iterator":Ljava/lang/Object;
    .restart local v9    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local p3    # "items":Ljava/lang/Object;
    .restart local p4    # "callback":Ljava/lang/Object;
    .restart local p5    # "keyCoercion":Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;
    :cond_4
    invoke-virtual {v9}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V

    .line 283
    const-string v0, "Too many values to iterate"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    .end local v7    # "groups":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/util/List<Ljava/lang/Object;>;>;"
    .end local v8    # "iterator":Ljava/lang/Object;
    .end local v9    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .end local p3    # "items":Ljava/lang/Object;
    .end local p4    # "callback":Ljava/lang/Object;
    .end local p5    # "keyCoercion":Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;
    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 306
    .end local v10    # "i":D
    .end local v12    # "o":Ljava/lang/Object;
    .restart local v7    # "groups":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/util/List<Ljava/lang/Object;>;>;"
    .restart local v8    # "iterator":Ljava/lang/Object;
    .restart local v9    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local p3    # "items":Ljava/lang/Object;
    .restart local p4    # "callback":Ljava/lang/Object;
    .restart local p5    # "keyCoercion":Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;
    :cond_5
    invoke-virtual {v9}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V

    .line 308
    .end local v9    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    return-object v7

    .line 278
    .restart local v9    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    :catchall_0
    move-exception v0

    move-object v10, v0

    :try_start_1
    invoke-virtual {v9}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v10

    .line 271
    .end local v7    # "groups":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/util/List<Ljava/lang/Object;>;>;"
    .end local v8    # "iterator":Ljava/lang/Object;
    .end local v9    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    :cond_6
    nop

    .line 272
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 271
    const-string v7, "msg.isnt.function"

    invoke-static {v7, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method static hasOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "o"    # Ljava/lang/Object;
    .param p2, "property"    # Ljava/lang/Object;

    .line 50
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 52
    .local v0, "obj":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, p2, Lorg/mozilla/javascript/Symbol;

    if-eqz v1, :cond_0

    .line 53
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v1

    move-object v2, p2

    check-cast v2, Lorg/mozilla/javascript/Symbol;

    invoke-interface {v1, v2, v0}, Lorg/mozilla/javascript/SymbolScriptable;->has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    .local v1, "result":Z
    goto :goto_0

    .line 55
    .end local v1    # "result":Z
    :cond_0
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v1

    .line 56
    .local v1, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v2, v1, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 57
    iget v2, v1, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-interface {v0, v2, v0}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v2

    move v1, v2

    .local v2, "result":Z
    goto :goto_0

    .line 59
    .end local v2    # "result":Z
    :cond_1
    iget-object v2, v1, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-interface {v0, v2, v0}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v2

    move v1, v2

    .line 63
    .local v1, "result":Z
    :goto_0
    return v1
.end method

.method static isCompatiblePropertyDescriptor(Lorg/mozilla/javascript/Context;ZLorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/ScriptableObject;)Z
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "extensible"    # Z
    .param p2, "desc"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p3, "current"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 362
    sget-object v1, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    sget-object v2, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    move-object v0, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "extensible":Z
    .end local p2    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    .end local p3    # "current":Lorg/mozilla/javascript/ScriptableObject;
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    .local v3, "extensible":Z
    .local v4, "desc":Lorg/mozilla/javascript/ScriptableObject;
    .local v5, "current":Lorg/mozilla/javascript/ScriptableObject;
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->validateAndApplyPropertyDescriptor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZLorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result p0

    return p0
.end method

.method static isConstructor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "argument"    # Ljava/lang/Object;

    .line 488
    instance-of v0, p1, Lorg/mozilla/javascript/LambdaConstructor;

    if-eqz v0, :cond_0

    .line 489
    const/4 v0, 0x1

    return v0

    .line 491
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/LambdaFunction;

    if-eqz v0, :cond_1

    .line 492
    const/4 v0, 0x0

    return v0

    .line 495
    :cond_1
    instance-of v0, p1, Lorg/mozilla/javascript/Constructable;

    return v0
.end method

.method static synthetic lambda$groupBy$0(Ljava/lang/Object;)Ljava/util/List;
    .locals 1
    .param p0, "k"    # Ljava/lang/Object;

    .line 301
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method static lengthOfArrayLike(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "o"    # Lorg/mozilla/javascript/Scriptable;

    .line 350
    const-string v0, "length"

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 351
    .local v0, "value":Ljava/lang/Object;
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toLength([Ljava/lang/Object;I)J

    move-result-wide v1

    .line 352
    .local v1, "len":J
    return-wide v1
.end method

.method static put(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Z)V
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "o"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "p"    # I
    .param p3, "v"    # Ljava/lang/Object;
    .param p4, "isThrow"    # Z

    .line 238
    invoke-static {p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 239
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p1

    .line 241
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v1, :cond_2

    .line 242
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ScriptableObject;

    invoke-virtual {v1, p2, p1, p3, p4}, Lorg/mozilla/javascript/ScriptableObject;->putOwnProperty(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 244
    :cond_1
    invoke-interface {p1, p2, p1, p3}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_0

    .line 246
    :cond_2
    invoke-interface {v0, p2, p1, p3}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 248
    :goto_0
    return-void
.end method

.method static put(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;Z)V
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "o"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "p"    # Ljava/lang/String;
    .param p3, "v"    # Ljava/lang/Object;
    .param p4, "isThrow"    # Z

    .line 220
    invoke-static {p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 221
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p1

    .line 223
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v1, :cond_2

    .line 224
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ScriptableObject;

    invoke-virtual {v1, p2, p1, p3, p4}, Lorg/mozilla/javascript/ScriptableObject;->putOwnProperty(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 226
    :cond_1
    invoke-interface {p1, p2, p1, p3}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_0

    .line 228
    :cond_2
    invoke-interface {v0, p2, p1, p3}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 230
    :goto_0
    return-void
.end method

.method static setIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "o"    # Ljava/lang/Object;
    .param p2, "level"    # Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    .line 138
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    .line 140
    .local v0, "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ScriptableObject;->preventExtensions()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 141
    return v2

    .line 144
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_5

    aget-object v6, v3, v5

    .line 145
    .local v6, "key":Ljava/lang/Object;
    invoke-virtual {v0, p0, v6}, Lorg/mozilla/javascript/ScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v7

    .line 147
    .local v7, "desc":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v8, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->SEALED:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    const-string v9, "configurable"

    if-ne p2, v8, :cond_1

    .line 148
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v7, v9}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 149
    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v7, v9, v7, v8}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 151
    invoke-virtual {v0, p0, v6, v7, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)Z

    goto :goto_1

    .line 154
    :cond_1
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v8

    if-eqz v8, :cond_2

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 155
    const-string/jumbo v10, "writable"

    invoke-virtual {v7, v10}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 156
    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v7, v10, v7, v8}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 158
    :cond_2
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v7, v9}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 159
    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v7, v9, v7, v8}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 161
    :cond_3
    invoke-virtual {v0, p0, v6, v7, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)Z

    .line 144
    .end local v6    # "key":Ljava/lang/Object;
    .end local v7    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    :cond_4
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 165
    :cond_5
    return v1
.end method

.method public static speciesConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Constructable;)Lorg/mozilla/javascript/Constructable;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "s"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "defaultConstructor"    # Lorg/mozilla/javascript/Constructable;

    .line 196
    const-string v0, "constructor"

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 197
    .local v0, "constructor":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_5

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 200
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->isObject(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 204
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    sget-object v2, Lorg/mozilla/javascript/SymbolKey;->SPECIES:Lorg/mozilla/javascript/SymbolKey;

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;

    move-result-object v1

    .line 205
    .local v1, "species":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_3

    if-eqz v1, :cond_3

    invoke-static {v1}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 208
    :cond_1
    instance-of v2, v1, Lorg/mozilla/javascript/Constructable;

    if-eqz v2, :cond_2

    .line 211
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Constructable;

    return-object v2

    .line 209
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "msg.not.ctor"

    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 206
    :cond_3
    :goto_0
    return-object p2

    .line 201
    .end local v1    # "species":Ljava/lang/Object;
    :cond_4
    nop

    .line 202
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 201
    const-string v2, "msg.arg.not.object"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 198
    :cond_5
    :goto_1
    return-object p2
.end method

.method static testIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "o"    # Ljava/lang/Object;
    .param p2, "level"    # Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    .line 77
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    .line 79
    .local v0, "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 81
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v6, v3, v5

    .line 82
    .local v6, "name":Ljava/lang/Object;
    invoke-virtual {v0, p0, v6}, Lorg/mozilla/javascript/ScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v7

    .line 83
    .local v7, "desc":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v9, "configurable"

    invoke-virtual {v7, v9}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    return v2

    .line 85
    :cond_1
    sget-object v8, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->FROZEN:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    if-ne p2, v8, :cond_2

    .line 86
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v8

    if-eqz v8, :cond_2

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 87
    const-string/jumbo v9, "writable"

    invoke-virtual {v7, v9}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    return v2

    .line 81
    .end local v6    # "name":Ljava/lang/Object;
    .end local v7    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 90
    :cond_3
    return v1
.end method

.method static validateAndApplyPropertyDescriptor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZLorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/ScriptableObject;)Z
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "o"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "p"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "extensible"    # Z
    .param p4, "desc"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p5, "current"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 383
    invoke-static {p5}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 384
    if-nez p3, :cond_0

    .line 385
    return v2

    .line 388
    :cond_0
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptableObject;->isGenericDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 389
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    .line 399
    :cond_1
    return v1

    .line 402
    :cond_2
    invoke-virtual {p4}, Lorg/mozilla/javascript/ScriptableObject;->getIds()[Ljava/lang/Object;

    move-result-object v0

    array-length v0, v0

    if-nez v0, :cond_3

    .line 403
    return v1

    .line 406
    :cond_3
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v3, "configurable"

    invoke-virtual {p5, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 407
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 408
    invoke-virtual {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 409
    return v2

    .line 412
    :cond_4
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "enumerable"

    invoke-static {p4, v4}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 413
    invoke-virtual {p4, v4}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p5, v4}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 414
    return v2

    .line 418
    :cond_5
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptableObject;->isGenericDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 419
    return v1

    .line 422
    :cond_6
    invoke-static {p5}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    invoke-static {p4}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v4

    if-eq v0, v4, :cond_8

    .line 423
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p5, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 424
    return v2

    .line 426
    :cond_7
    invoke-static {p5}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 427
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p5, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 439
    :cond_8
    invoke-static {p5}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 440
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 441
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p5, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 442
    const-string/jumbo v3, "writable"

    invoke-virtual {p5, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 443
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 444
    invoke-virtual {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 445
    return v2

    .line 447
    :cond_9
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string/jumbo v3, "value"

    invoke-static {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 448
    invoke-virtual {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p5, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 449
    return v2

    .line 451
    :cond_a
    return v1

    .line 454
    :cond_b
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p5, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 455
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string/jumbo v3, "set"

    invoke-static {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 456
    invoke-virtual {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p5, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 457
    return v2

    .line 459
    :cond_c
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "get"

    invoke-static {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 460
    invoke-virtual {p4, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p5, v3}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 461
    return v2

    .line 463
    :cond_d
    return v1

    .line 466
    :cond_e
    :goto_0
    return v1
.end method
