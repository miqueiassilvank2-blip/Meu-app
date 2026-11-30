.class public final Lorg/mozilla/javascript/ES6Generator;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "ES6Generator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/ES6Generator$State;,
        Lorg/mozilla/javascript/ES6Generator$YieldStarResult;
    }
.end annotation


# static fields
.field private static final GENERATOR_TAG:Ljava/lang/Object;

.field private static final Id_next:I = 0x1

.field private static final Id_return:I = 0x2

.field private static final Id_throw:I = 0x3

.field private static final MAX_PROTOTYPE_ID:I = 0x4

.field private static final SymbolId_iterator:I = 0x4

.field private static final serialVersionUID:J = 0x16d762746ec522c9L


# instance fields
.field private delegee:Ljava/lang/Object;

.field private function:Lorg/mozilla/javascript/NativeFunction;

.field private lineNumber:I

.field private lineSource:Ljava/lang/String;

.field private savedState:Ljava/lang/Object;

.field private state:Lorg/mozilla/javascript/ES6Generator$State;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    const-string v0, "Generator"

    sput-object v0, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 441
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_START:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 40
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeFunction;Ljava/lang/Object;)V
    .locals 2
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "function"    # Lorg/mozilla/javascript/NativeFunction;
    .param p3, "savedState"    # Ljava/lang/Object;

    .line 42
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 441
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_START:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 43
    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->function:Lorg/mozilla/javascript/NativeFunction;

    .line 44
    iput-object p3, p0, Lorg/mozilla/javascript/ES6Generator;->savedState:Ljava/lang/Object;

    .line 48
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 49
    .local v0, "top":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ES6Generator;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 50
    sget-object v1, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    .line 51
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getTopScopeValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ES6Generator;

    .line 52
    .local v1, "prototype":Lorg/mozilla/javascript/ES6Generator;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/ES6Generator;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 53
    return-void
.end method

.method private callReturnOptionally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 383
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    .line 385
    .local v0, "retArgs":[Ljava/lang/Object;
    :goto_0
    iget-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 386
    const-string/jumbo v2, "return"

    invoke-static {v1, v2, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectPropNoWarn(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .line 387
    .local v1, "retFnObj":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 388
    instance-of v3, v1, Lorg/mozilla/javascript/Callable;

    if-eqz v3, :cond_1

    .line 394
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Callable;

    iget-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    invoke-static {v3}, Lorg/mozilla/javascript/ES6Generator;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    invoke-interface {v2, p1, p2, v3, v0}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 389
    :cond_1
    nop

    .line 392
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 389
    const-string v3, "msg.isnt.function"

    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 396
    :cond_2
    const/4 v2, 0x0

    return-object v2
.end method

.method static init(Lorg/mozilla/javascript/ScriptableObject;Z)Lorg/mozilla/javascript/ES6Generator;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p1, "sealed"    # Z

    .line 18
    new-instance v0, Lorg/mozilla/javascript/ES6Generator;

    invoke-direct {v0}, Lorg/mozilla/javascript/ES6Generator;-><init>()V

    .line 19
    .local v0, "prototype":Lorg/mozilla/javascript/ES6Generator;
    if-eqz p0, :cond_0

    .line 20
    invoke-virtual {v0, p0}, Lorg/mozilla/javascript/ES6Generator;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 21
    invoke-static {p0}, Lorg/mozilla/javascript/ES6Generator;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ES6Generator;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 23
    :cond_0
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ES6Generator;->activatePrototypeMap(I)V

    .line 24
    if-eqz p1, :cond_1

    .line 25
    invoke-virtual {v0}, Lorg/mozilla/javascript/ES6Generator;->sealObject()V

    .line 32
    :cond_1
    if-eqz p0, :cond_2

    .line 33
    sget-object v1, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/javascript/ScriptableObject;->associateValue(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    :cond_2
    return-object v0
.end method

.method private resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 11
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "op"    # I
    .param p4, "value"    # Ljava/lang/Object;

    .line 310
    const-string/jumbo v1, "value"

    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v2, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    if-eq v0, v2, :cond_a

    .line 313
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v2, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_START:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v2, :cond_0

    .line 315
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 318
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, p2, v0}, Lorg/mozilla/javascript/ES6Iterator;->makeIteratorResult(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Boolean;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 319
    .local v2, "result":Lorg/mozilla/javascript/Scriptable;
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    const-string v4, "done"

    if-ne v0, v3, :cond_2

    .line 320
    const/4 v0, 0x1

    if-eq p3, v0, :cond_1

    .line 323
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v4, v0}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 324
    return-object v2

    .line 321
    :cond_1
    new-instance v0, Lorg/mozilla/javascript/JavaScriptException;

    iget-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    iget v3, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    invoke-direct {v0, p4, v1, v3}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    throw v0

    .line 327
    :cond_2
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 329
    move-object v0, p4

    .line 330
    .local v0, "throwValue":Ljava/lang/Object;
    const/4 v3, 0x2

    if-ne p3, v3, :cond_3

    .line 331
    instance-of v3, p4, Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;

    if-nez v3, :cond_5

    .line 332
    new-instance v3, Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;

    invoke-direct {v3}, Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;-><init>()V

    move-object v0, v3

    move-object v10, v0

    goto :goto_0

    .line 335
    :cond_3
    instance-of v3, p4, Lorg/mozilla/javascript/JavaScriptException;

    if-eqz v3, :cond_4

    .line 336
    move-object v3, p4

    check-cast v3, Lorg/mozilla/javascript/JavaScriptException;

    invoke-virtual {v3}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    goto :goto_0

    .line 337
    :cond_4
    instance-of v3, p4, Lorg/mozilla/javascript/RhinoException;

    if-eqz v3, :cond_5

    .line 338
    move-object v3, p4

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v3, p2, p1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapException(Ljava/lang/Throwable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    move-object v10, v0

    goto :goto_0

    .line 343
    :cond_5
    move-object v10, v0

    .end local v0    # "throwValue":Ljava/lang/Object;
    .local v10, "throwValue":Ljava/lang/Object;
    :goto_0
    const/4 v3, 0x0

    :try_start_0
    iget-object v5, p0, Lorg/mozilla/javascript/ES6Generator;->function:Lorg/mozilla/javascript/NativeFunction;

    iget-object v9, p0, Lorg/mozilla/javascript/ES6Generator;->savedState:Ljava/lang/Object;
    :try_end_0
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "op":I
    .local v6, "cx":Lorg/mozilla/javascript/Context;
    .local v7, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v8, "op":I
    :try_start_1
    invoke-virtual/range {v5 .. v10}, Lorg/mozilla/javascript/NativeFunction;->resumeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 344
    .local p1, "r":Ljava/lang/Object;
    invoke-static {v2, v1, p1}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 346
    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;
    :try_end_1
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 373
    .end local p1    # "r":Ljava/lang/Object;
    iget-object p1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne p1, p2, :cond_8

    .line 374
    goto/16 :goto_4

    .line 365
    :catch_0
    move-exception v0

    move-object p1, v0

    goto :goto_1

    .line 350
    :catch_1
    move-exception v0

    move-object p1, v0

    goto :goto_2

    .line 348
    :catch_2
    move-exception v0

    move-object p1, v0

    goto/16 :goto_3

    .line 373
    .end local v6    # "cx":Lorg/mozilla/javascript/Context;
    .end local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "op":I
    .local p1, "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "op":I
    :catchall_0
    move-exception v0

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    move-object p1, v0

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "op":I
    .restart local v6    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v8    # "op":I
    goto/16 :goto_5

    .line 365
    .end local v6    # "cx":Lorg/mozilla/javascript/Context;
    .end local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "op":I
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "op":I
    :catch_3
    move-exception v0

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    move-object p1, v0

    .line 366
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "op":I
    .restart local v6    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v8    # "op":I
    .local p1, "re":Lorg/mozilla/javascript/RhinoException;
    :goto_1
    :try_start_2
    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 367
    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result p2

    iput p2, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    .line 368
    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->lineSource()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    .line 369
    nop

    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "cx":Lorg/mozilla/javascript/Context;
    .end local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "op":I
    .end local v10    # "throwValue":Ljava/lang/Object;
    .end local p4    # "value":Ljava/lang/Object;
    throw p1

    .line 350
    .restart local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v10    # "throwValue":Ljava/lang/Object;
    .local p1, "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "op":I
    .restart local p4    # "value":Ljava/lang/Object;
    :catch_4
    move-exception v0

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    move-object p1, v0

    .line 351
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "op":I
    .restart local v6    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v8    # "op":I
    .local p1, "jse":Lorg/mozilla/javascript/JavaScriptException;
    :goto_2
    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 352
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object p2

    instance-of p2, p2, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    if-eqz p2, :cond_6

    .line 353
    nop

    .line 356
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    invoke-virtual {p2}, Lorg/mozilla/javascript/NativeIterator$StopIteration;->getValue()Ljava/lang/Object;

    move-result-object p2

    .line 353
    invoke-static {v2, v1, p2}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 373
    .end local p1    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    iget-object p1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne p1, p2, :cond_8

    .line 374
    goto :goto_4

    .line 358
    .restart local p1    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    :cond_6
    :try_start_3
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->lineNumber()I

    move-result p2

    iput p2, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    .line 359
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->lineSource()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    .line 360
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object p2

    instance-of p2, p2, Lorg/mozilla/javascript/RhinoException;

    if-eqz p2, :cond_7

    .line 361
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/javascript/RhinoException;

    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "cx":Lorg/mozilla/javascript/Context;
    .end local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "op":I
    .end local v10    # "throwValue":Ljava/lang/Object;
    .end local p4    # "value":Ljava/lang/Object;
    throw p2

    .line 363
    .restart local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v6    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v8    # "op":I
    .restart local v10    # "throwValue":Ljava/lang/Object;
    .restart local p4    # "value":Ljava/lang/Object;
    :cond_7
    nop

    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "cx":Lorg/mozilla/javascript/Context;
    .end local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "op":I
    .end local v10    # "throwValue":Ljava/lang/Object;
    .end local p4    # "value":Ljava/lang/Object;
    throw p1

    .line 348
    .restart local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v10    # "throwValue":Ljava/lang/Object;
    .local p1, "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "op":I
    .restart local p4    # "value":Ljava/lang/Object;
    :catch_5
    move-exception v0

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    move-object p1, v0

    .line 349
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "op":I
    .restart local v6    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v8    # "op":I
    .local p1, "gce":Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;
    :goto_3
    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 373
    .end local p1    # "gce":Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;
    iget-object p1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne p1, p2, :cond_8

    .line 374
    :goto_4
    iput-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 375
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v4, p1}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 378
    :cond_8
    return-object v2

    .line 373
    :catchall_1
    move-exception v0

    move-object p1, v0

    :goto_5
    iget-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object p3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne p2, p3, :cond_9

    .line 374
    iput-object v3, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 375
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v4, p2}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 377
    :cond_9
    throw p1

    .line 311
    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "cx":Lorg/mozilla/javascript/Context;
    .end local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "op":I
    .end local v10    # "throwValue":Ljava/lang/Object;
    .local p1, "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "op":I
    :cond_a
    move-object v6, p1

    move-object v7, p2

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v6    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v7    # "scope":Lorg/mozilla/javascript/Scriptable;
    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "msg.generator.executing"

    invoke-static {p2, p1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object p1

    throw p1
.end method

.method private resumeDelegee(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 7
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 128
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-virtual {v1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 129
    sget-object v1, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    goto :goto_0

    .line 130
    :cond_0
    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object v1

    :goto_0
    nop

    .line 132
    .local v1, "nextArgs":[Ljava/lang/Object;
    iget-object v2, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    const-string v3, "next"

    .line 133
    invoke-static {v2, v3, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    .line 135
    .local v2, "nextFn":Lorg/mozilla/javascript/Callable;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 136
    .local v3, "nextThis":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v2, p1, p2, v3, v1}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 138
    .local v4, "nr":Ljava/lang/Object;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 139
    .local v5, "nextResult":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p1, v5}, Lorg/mozilla/javascript/ScriptRuntime;->isIteratorDone(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 141
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 143
    const-string/jumbo v6, "value"

    .line 146
    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 143
    invoke-direct {p0, p1, p2, v6}, Lorg/mozilla/javascript/ES6Generator;->resumeLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 149
    :cond_1
    return-object v5

    .line 151
    .end local v1    # "nextArgs":[Ljava/lang/Object;
    .end local v2    # "nextFn":Lorg/mozilla/javascript/Callable;
    .end local v3    # "nextThis":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "nr":Ljava/lang/Object;
    .end local v5    # "nextResult":Lorg/mozilla/javascript/Scriptable;
    :catch_0
    move-exception v1

    .line 154
    .local v1, "re":Lorg/mozilla/javascript/RhinoException;
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 155
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method private resumeDelegeeReturn(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 205
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/ES6Generator;->callReturnOptionally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 206
    .local v1, "retResult":Ljava/lang/Object;
    const/4 v2, 0x2

    if-eqz v1, :cond_1

    .line 207
    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptRuntime;->isIteratorDone(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 209
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 211
    const-string/jumbo v3, "value"

    .line 215
    invoke-static {v1, v3, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectPropNoWarn(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v3

    .line 211
    invoke-direct {p0, p1, p2, v2, v3}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 219
    :cond_0
    invoke-static {v1}, Lorg/mozilla/javascript/ES6Generator;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 224
    :cond_1
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 225
    invoke-direct {p0, p1, p2, v2, p3}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 227
    .end local v1    # "retResult":Ljava/lang/Object;
    :catch_0
    move-exception v1

    .line 230
    .local v1, "re":Lorg/mozilla/javascript/RhinoException;
    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 231
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method private resumeDelegeeThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 160
    const/4 v0, 0x0

    .line 163
    .local v0, "returnCalled":Z
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    const-string/jumbo v3, "throw"

    invoke-static {v2, v3, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v2

    .line 164
    .local v2, "throwFn":Lorg/mozilla/javascript/Callable;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 165
    .local v3, "nextThis":Lorg/mozilla/javascript/Scriptable;
    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, p1, p2, v3, v4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 167
    .local v4, "throwResult":Ljava/lang/Object;
    invoke-static {p1, v4}, Lorg/mozilla/javascript/ScriptRuntime;->isIteratorDone(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v5, :cond_0

    .line 171
    const/4 v0, 0x1

    .line 172
    :try_start_1
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-direct {p0, p1, p2, v5}, Lorg/mozilla/javascript/ES6Generator;->callReturnOptionally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 174
    :try_start_2
    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 175
    nop

    .line 176
    const-string/jumbo v5, "value"

    .line 179
    invoke-static {v4, v5, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    .line 176
    invoke-direct {p0, p1, p2, v5}, Lorg/mozilla/javascript/ES6Generator;->resumeLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    .line 174
    :catchall_0
    move-exception v5

    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 175
    nop

    .end local v0    # "returnCalled":Z
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    throw v5

    .line 183
    .restart local v0    # "returnCalled":Z
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :cond_0
    invoke-static {v4}, Lorg/mozilla/javascript/ES6Generator;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v1

    .line 185
    .end local v2    # "throwFn":Lorg/mozilla/javascript/Callable;
    .end local v3    # "nextThis":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "throwResult":Ljava/lang/Object;
    :catch_0
    move-exception v2

    .line 188
    .local v2, "re":Lorg/mozilla/javascript/RhinoException;
    const/4 v3, 0x1

    if-nez v0, :cond_1

    .line 190
    :try_start_3
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-direct {p0, p1, p2, v4}, Lorg/mozilla/javascript/ES6Generator;->callReturnOptionally(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 193
    goto :goto_1

    .line 196
    :catchall_1
    move-exception v3

    goto :goto_0

    .line 191
    :catch_1
    move-exception v4

    .line 192
    .local v4, "re2":Lorg/mozilla/javascript/RhinoException;
    :try_start_4
    invoke-direct {p0, p1, p2, v3, v4}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 196
    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 192
    return-object v3

    .line 196
    .end local v4    # "re2":Lorg/mozilla/javascript/RhinoException;
    :goto_0
    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 197
    throw v3

    .line 196
    :cond_1
    :goto_1
    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    .line 197
    nop

    .line 198
    invoke-direct {p0, p1, p2, v3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1
.end method

.method private resumeLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 10
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 236
    const-string/jumbo v1, "value"

    const-string v2, "done"

    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v3, :cond_0

    .line 237
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, p2, v0}, Lorg/mozilla/javascript/ES6Iterator;->makeIteratorResult(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Boolean;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 239
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v3, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    if-eq v0, v3, :cond_9

    .line 243
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, p2, v0}, Lorg/mozilla/javascript/ES6Iterator;->makeIteratorResult(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Boolean;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 244
    .local v3, "result":Lorg/mozilla/javascript/Scriptable;
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 247
    :try_start_0
    iget-object v4, p0, Lorg/mozilla/javascript/ES6Generator;->function:Lorg/mozilla/javascript/NativeFunction;

    iget-object v8, p0, Lorg/mozilla/javascript/ES6Generator;->savedState:Ljava/lang/Object;
    :try_end_0
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 248
    const/4 v7, 0x0

    move-object v5, p1

    move-object v6, p2

    move-object v9, p3

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    .local v5, "cx":Lorg/mozilla/javascript/Context;
    .local v6, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v9, "value":Ljava/lang/Object;
    :try_start_1
    invoke-virtual/range {v4 .. v9}, Lorg/mozilla/javascript/NativeFunction;->resumeGenerator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 251
    .local p1, "r":Ljava/lang/Object;
    instance-of p2, p1, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;

    if-eqz p2, :cond_4

    .line 253
    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 254
    move-object p2, p1

    check-cast p2, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;
    :try_end_1
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 256
    .local p2, "ysResult":Lorg/mozilla/javascript/ES6Generator$YieldStarResult;
    :try_start_2
    invoke-virtual {p2}, Lorg/mozilla/javascript/ES6Generator$YieldStarResult;->getResult()Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3, v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->callIterator(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object p3

    iput-object p3, p0, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 260
    nop

    .line 266
    :try_start_3
    sget-object p3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-direct {p0, v5, v6, p3}, Lorg/mozilla/javascript/ES6Generator;->resumeDelegee(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 268
    .local p3, "delResult":Lorg/mozilla/javascript/Scriptable;
    :try_start_4
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 269
    nop

    .line 270
    invoke-static {v5, p3}, Lorg/mozilla/javascript/ScriptRuntime;->isIteratorDone(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 271
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;
    :try_end_4
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 273
    :cond_1
    nop

    .line 300
    iget-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v1, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v0, v1, :cond_2

    .line 301
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v2, v0}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 303
    :cond_2
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 273
    :goto_0
    return-object p3

    .line 268
    .end local p3    # "delResult":Lorg/mozilla/javascript/Scriptable;
    :catchall_0
    move-exception v0

    move-object p3, v0

    :try_start_5
    sget-object v0, Lorg/mozilla/javascript/ES6Generator$State;->EXECUTING:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v0, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 269
    nop

    .end local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v5    # "cx":Lorg/mozilla/javascript/Context;
    .end local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "value":Ljava/lang/Object;
    throw p3

    .line 257
    .restart local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v9    # "value":Ljava/lang/Object;
    :catch_0
    move-exception v0

    move-object p3, v0

    .line 259
    .local p3, "re":Lorg/mozilla/javascript/RhinoException;
    const/4 v0, 0x1

    invoke-direct {p0, v5, v6, v0, p3}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0
    :try_end_5
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 300
    iget-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object v4, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne v1, v4, :cond_3

    .line 301
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v2, v1}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 303
    :cond_3
    sget-object v1, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object v1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 259
    :goto_1
    return-object v0

    .line 276
    .end local p2    # "ysResult":Lorg/mozilla/javascript/ES6Generator$YieldStarResult;
    .end local p3    # "re":Lorg/mozilla/javascript/RhinoException;
    :cond_4
    :try_start_6
    invoke-static {v3, v1, p1}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_6
    .catch Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Lorg/mozilla/javascript/JavaScriptException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 300
    .end local p1    # "r":Ljava/lang/Object;
    iget-object p1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne p1, p2, :cond_7

    .line 301
    goto/16 :goto_5

    .line 295
    :catch_1
    move-exception v0

    move-object p1, v0

    goto :goto_2

    .line 280
    :catch_2
    move-exception v0

    move-object p1, v0

    goto :goto_3

    .line 278
    :catch_3
    move-exception v0

    move-object p1, v0

    goto/16 :goto_4

    .line 300
    .end local v5    # "cx":Lorg/mozilla/javascript/Context;
    .end local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "value":Ljava/lang/Object;
    .local p1, "cx":Lorg/mozilla/javascript/Context;
    .local p2, "scope":Lorg/mozilla/javascript/Scriptable;
    .local p3, "value":Ljava/lang/Object;
    :catchall_1
    move-exception v0

    move-object v5, p1

    move-object v6, p2

    move-object v9, p3

    move-object p1, v0

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    .restart local v5    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v9    # "value":Ljava/lang/Object;
    goto/16 :goto_7

    .line 295
    .end local v5    # "cx":Lorg/mozilla/javascript/Context;
    .end local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "value":Ljava/lang/Object;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :catch_4
    move-exception v0

    move-object v5, p1

    move-object v6, p2

    move-object v9, p3

    move-object p1, v0

    .line 296
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    .restart local v5    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v9    # "value":Ljava/lang/Object;
    .local p1, "re":Lorg/mozilla/javascript/RhinoException;
    :goto_2
    :try_start_7
    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result p2

    iput p2, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    .line 297
    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->lineSource()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    .line 298
    nop

    .end local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v5    # "cx":Lorg/mozilla/javascript/Context;
    .end local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "value":Ljava/lang/Object;
    throw p1

    .line 280
    .restart local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    .local p1, "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :catch_5
    move-exception v0

    move-object v5, p1

    move-object v6, p2

    move-object v9, p3

    move-object p1, v0

    .line 281
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    .restart local v5    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v9    # "value":Ljava/lang/Object;
    .local p1, "jse":Lorg/mozilla/javascript/JavaScriptException;
    :goto_3
    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 282
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object p2

    instance-of p2, p2, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    if-eqz p2, :cond_5

    .line 283
    nop

    .line 286
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/javascript/NativeIterator$StopIteration;

    invoke-virtual {p2}, Lorg/mozilla/javascript/NativeIterator$StopIteration;->getValue()Ljava/lang/Object;

    move-result-object p2

    .line 283
    invoke-static {v3, v1, p2}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 300
    .end local p1    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    iget-object p1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne p1, p2, :cond_7

    .line 301
    goto :goto_5

    .line 288
    .restart local p1    # "jse":Lorg/mozilla/javascript/JavaScriptException;
    :cond_5
    :try_start_8
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->lineNumber()I

    move-result p2

    iput p2, p0, Lorg/mozilla/javascript/ES6Generator;->lineNumber:I

    .line 289
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->lineSource()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->lineSource:Ljava/lang/String;

    .line 290
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object p2

    instance-of p2, p2, Lorg/mozilla/javascript/RhinoException;

    if-eqz p2, :cond_6

    .line 291
    invoke-virtual {p1}, Lorg/mozilla/javascript/JavaScriptException;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/javascript/RhinoException;

    .end local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v5    # "cx":Lorg/mozilla/javascript/Context;
    .end local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "value":Ljava/lang/Object;
    throw p2

    .line 293
    .restart local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v9    # "value":Ljava/lang/Object;
    :cond_6
    nop

    .end local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v5    # "cx":Lorg/mozilla/javascript/Context;
    .end local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "value":Ljava/lang/Object;
    throw p1

    .line 278
    .restart local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    .local p1, "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :catch_6
    move-exception v0

    move-object v5, p1

    move-object v6, p2

    move-object v9, p3

    move-object p1, v0

    .line 279
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    .restart local v5    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v9    # "value":Ljava/lang/Object;
    .local p1, "gce":Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;
    :goto_4
    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 300
    .end local p1    # "gce":Lorg/mozilla/javascript/NativeGenerator$GeneratorClosedException;
    iget-object p1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne p1, p2, :cond_7

    .line 301
    :goto_5
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v2, p1}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_6

    .line 303
    :cond_7
    sget-object p1, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object p1, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 305
    nop

    .line 306
    :goto_6
    return-object v3

    .line 300
    :catchall_2
    move-exception v0

    move-object p1, v0

    :goto_7
    iget-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    sget-object p3, Lorg/mozilla/javascript/ES6Generator$State;->COMPLETED:Lorg/mozilla/javascript/ES6Generator$State;

    if-ne p2, p3, :cond_8

    .line 301
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v2, p2}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_8

    .line 303
    :cond_8
    sget-object p2, Lorg/mozilla/javascript/ES6Generator$State;->SUSPENDED_YIELD:Lorg/mozilla/javascript/ES6Generator$State;

    iput-object p2, p0, Lorg/mozilla/javascript/ES6Generator;->state:Lorg/mozilla/javascript/ES6Generator$State;

    .line 305
    :goto_8
    throw p1

    .line 240
    .end local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v5    # "cx":Lorg/mozilla/javascript/Context;
    .end local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v9    # "value":Ljava/lang/Object;
    .local p1, "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "value":Ljava/lang/Object;
    :cond_9
    move-object v5, p1

    move-object v6, p2

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v6    # "scope":Lorg/mozilla/javascript/Scriptable;
    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "msg.generator.executing"

    invoke-static {p2, p1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object p1

    throw p1
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 91
    sget-object v0, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 92
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 94
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 96
    .local v0, "id":I
    const-class v1, Lorg/mozilla/javascript/ES6Generator;

    invoke-static {p4, v1, p1}, Lorg/mozilla/javascript/ES6Generator;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/ES6Generator;

    .line 97
    .local v1, "generator":Lorg/mozilla/javascript/ES6Generator;
    array-length v2, p5

    const/4 v3, 0x1

    if-lt v2, v3, :cond_1

    const/4 v2, 0x0

    aget-object v2, p5, v2

    goto :goto_0

    :cond_1
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 99
    .local v2, "value":Ljava/lang/Object;
    :goto_0
    packed-switch v0, :pswitch_data_0

    .line 120
    new-instance v3, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 118
    :pswitch_0
    return-object p4

    .line 112
    :pswitch_1
    iget-object v4, v1, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    if-nez v4, :cond_2

    .line 113
    invoke-direct {v1, p2, p3, v3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 116
    :cond_2
    invoke-direct {v1, p2, p3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeDelegeeThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 101
    :pswitch_2
    iget-object v3, v1, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    if-nez v3, :cond_3

    .line 102
    const/4 v3, 0x2

    invoke-direct {v1, p2, p3, v3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeAbruptLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 105
    :cond_3
    invoke-direct {v1, p2, p3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeDelegeeReturn(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 107
    :pswitch_3
    iget-object v3, v1, Lorg/mozilla/javascript/ES6Generator;->delegee:Ljava/lang/Object;

    if-nez v3, :cond_4

    .line 108
    invoke-direct {v1, p2, p3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeLocal(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    .line 110
    :cond_4
    invoke-direct {v1, p2, p3, v2}, Lorg/mozilla/javascript/ES6Generator;->resumeDelegee(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 4
    .param p1, "s"    # Ljava/lang/String;

    .line 412
    const/4 v0, 0x0

    .line 413
    .local v0, "id":I
    const/4 v1, 0x0

    .line 414
    .local v1, "X":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 415
    .local v2, "s_length":I
    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    .line 416
    const-string v1, "next"

    .line 417
    const/4 v0, 0x1

    goto :goto_0

    .line 418
    :cond_0
    const/4 v3, 0x5

    if-ne v2, v3, :cond_1

    .line 419
    const-string/jumbo v1, "throw"

    .line 420
    const/4 v0, 0x3

    goto :goto_0

    .line 421
    :cond_1
    const/4 v3, 0x6

    if-ne v2, v3, :cond_2

    .line 422
    const-string/jumbo v1, "return"

    .line 423
    const/4 v0, 0x2

    .line 425
    :cond_2
    :goto_0
    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const/4 v0, 0x0

    .line 428
    .end local v1    # "X":Ljava/lang/String;
    .end local v2    # "s_length":I
    :cond_3
    return v0
.end method

.method protected findPrototypeId(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "k"    # Lorg/mozilla/javascript/Symbol;

    .line 401
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 402
    const/4 v0, 0x4

    return v0

    .line 404
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 57
    const-string v0, "Generator"

    return-object v0
.end method

.method protected initPrototypeId(I)V
    .locals 7
    .param p1, "id"    # I

    .line 62
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 63
    sget-object v2, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    sget-object v4, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    const-string v5, "[Symbol.iterator]"

    const/4 v6, 0x0

    move-object v1, p0

    move v3, p1

    .end local p1    # "id":I
    .local v3, "id":I
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/ES6Generator;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 64
    return-void

    .line 69
    .end local v3    # "id":I
    .restart local p1    # "id":I
    :cond_0
    move-object v1, p0

    move v3, p1

    .end local p1    # "id":I
    .restart local v3    # "id":I
    packed-switch v3, :pswitch_data_0

    .line 83
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 79
    :pswitch_0
    const/4 p1, 0x1

    .line 80
    .local p1, "arity":I
    const-string/jumbo v0, "throw"

    .line 81
    .local v0, "s":Ljava/lang/String;
    goto :goto_0

    .line 75
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_1
    const/4 p1, 0x1

    .line 76
    .restart local p1    # "arity":I
    const-string/jumbo v0, "return"

    .line 77
    .restart local v0    # "s":Ljava/lang/String;
    goto :goto_0

    .line 71
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_2
    const/4 p1, 0x1

    .line 72
    .restart local p1    # "arity":I
    const-string v0, "next"

    .line 73
    .restart local v0    # "s":Ljava/lang/String;
    nop

    .line 85
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/ES6Generator;->GENERATOR_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v2, v3, v0, p1}, Lorg/mozilla/javascript/ES6Generator;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 86
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
