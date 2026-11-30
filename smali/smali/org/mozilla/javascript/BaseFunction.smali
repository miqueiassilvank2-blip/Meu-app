.class public Lorg/mozilla/javascript/BaseFunction;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "BaseFunction.java"

# interfaces
.implements Lorg/mozilla/javascript/Function;


# static fields
.field private static final FUNCTION_CLASS:Ljava/lang/String; = "Function"

.field private static final FUNCTION_TAG:Ljava/lang/Object;

.field static final GENERATOR_FUNCTION_CLASS:Ljava/lang/String; = "__GeneratorFunction"

.field private static final Id_apply:I = 0x4

.field protected static final Id_arguments:I = 0x5

.field protected static final Id_arity:I = 0x2

.field private static final Id_bind:I = 0x6

.field private static final Id_call:I = 0x5

.field private static final Id_constructor:I = 0x1

.field protected static final Id_length:I = 0x1

.field protected static final Id_name:I = 0x3

.field protected static final Id_prototype:I = 0x4

.field private static final Id_toSource:I = 0x3

.field private static final Id_toString:I = 0x2

.field protected static final MAX_INSTANCE_ID:I = 0x5

.field private static final MAX_PROTOTYPE_ID:I = 0x6

.field private static final serialVersionUID:J = 0x49b5dd1bb05c2ae3L


# instance fields
.field private argumentsAttributes:I

.field private argumentsObj:Ljava/lang/Object;

.field private arityPropertyAttributes:I

.field private homeObject:Lorg/mozilla/javascript/Scriptable;

.field private isGeneratorFunction:Z

.field private lengthPropertyAttributes:I

.field private namePropertyAttributes:I

.field private nameValue:Ljava/lang/String;

.field private prototypeProperty:Ljava/lang/Object;

.field private prototypePropertyAttributes:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-string v0, "Function"

    sput-object v0, Lorg/mozilla/javascript/BaseFunction;->FUNCTION_TAG:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 55
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 676
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsObj:Ljava/lang/Object;

    .line 677
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->nameValue:Ljava/lang/String;

    .line 678
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/javascript/BaseFunction;->isGeneratorFunction:Z

    .line 679
    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->homeObject:Lorg/mozilla/javascript/Scriptable;

    .line 684
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    .line 685
    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsAttributes:I

    .line 686
    const/4 v0, 0x7

    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->arityPropertyAttributes:I

    .line 687
    const/4 v1, 0x3

    iput v1, p0, Lorg/mozilla/javascript/BaseFunction;->namePropertyAttributes:I

    .line 688
    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->lengthPropertyAttributes:I

    .line 55
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V
    .locals 2
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "prototype"    # Lorg/mozilla/javascript/Scriptable;

    .line 62
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V

    .line 676
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsObj:Ljava/lang/Object;

    .line 677
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->nameValue:Ljava/lang/String;

    .line 678
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/javascript/BaseFunction;->isGeneratorFunction:Z

    .line 679
    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->homeObject:Lorg/mozilla/javascript/Scriptable;

    .line 684
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    .line 685
    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsAttributes:I

    .line 686
    const/4 v0, 0x7

    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->arityPropertyAttributes:I

    .line 687
    const/4 v1, 0x3

    iput v1, p0, Lorg/mozilla/javascript/BaseFunction;->namePropertyAttributes:I

    .line 688
    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->lengthPropertyAttributes:I

    .line 63
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 2
    .param p1, "isGenerator"    # Z

    .line 57
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 676
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsObj:Ljava/lang/Object;

    .line 677
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->nameValue:Ljava/lang/String;

    .line 678
    const/4 v1, 0x0

    iput-boolean v1, p0, Lorg/mozilla/javascript/BaseFunction;->isGeneratorFunction:Z

    .line 679
    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->homeObject:Lorg/mozilla/javascript/Scriptable;

    .line 684
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    .line 685
    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsAttributes:I

    .line 686
    const/4 v0, 0x7

    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->arityPropertyAttributes:I

    .line 687
    const/4 v1, 0x3

    iput v1, p0, Lorg/mozilla/javascript/BaseFunction;->namePropertyAttributes:I

    .line 688
    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->lengthPropertyAttributes:I

    .line 58
    iput-boolean p1, p0, Lorg/mozilla/javascript/BaseFunction;->isGeneratorFunction:Z

    .line 59
    return-void
.end method

.method private getArguments()Ljava/lang/Object;
    .locals 4

    .line 557
    const-string v0, "arguments"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/BaseFunction;->defaultHas(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/BaseFunction;->defaultGet(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsObj:Ljava/lang/Object;

    .line 558
    .local v1, "value":Ljava/lang/Object;
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_1

    .line 564
    return-object v1

    .line 566
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v2

    .line 567
    .local v2, "cx":Lorg/mozilla/javascript/Context;
    invoke-static {v2, p0}, Lorg/mozilla/javascript/ScriptRuntime;->findFunctionActivation(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Function;)Lorg/mozilla/javascript/NativeCall;

    move-result-object v3

    .line 568
    .local v3, "activation":Lorg/mozilla/javascript/NativeCall;
    if-nez v3, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    invoke-virtual {v3, v0, v3}, Lorg/mozilla/javascript/NativeCall;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 28
    new-instance v0, Lorg/mozilla/javascript/BaseFunction;

    invoke-direct {v0}, Lorg/mozilla/javascript/BaseFunction;-><init>()V

    .line 30
    .local v0, "obj":Lorg/mozilla/javascript/BaseFunction;
    const/4 v1, 0x7

    iput v1, v0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    .line 31
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_0

    .line 32
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/BaseFunction;->setStandardPropertyAttributes(I)V

    .line 34
    :cond_0
    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/javascript/BaseFunction;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 35
    return-void
.end method

.method static init(Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 1
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 42
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lorg/mozilla/javascript/BaseFunction;->init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V

    .line 43
    return-void
.end method

.method static initAsGeneratorFunction(Lorg/mozilla/javascript/Scriptable;Z)Ljava/lang/Object;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z

    .line 46
    new-instance v0, Lorg/mozilla/javascript/BaseFunction;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/BaseFunction;-><init>(Z)V

    .line 48
    .local v0, "obj":Lorg/mozilla/javascript/BaseFunction;
    const/4 v1, 0x5

    iput v1, v0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    .line 49
    const/4 v1, 0x6

    invoke-virtual {v0, v1, p0, p1}, Lorg/mozilla/javascript/BaseFunction;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 52
    const-string v1, "__GeneratorFunction"

    invoke-static {p0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static isApply(Lorg/mozilla/javascript/IdFunctionObject;)Z
    .locals 2
    .param p0, "f"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 302
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->FUNCTION_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static isApplyOrCall(Lorg/mozilla/javascript/IdFunctionObject;)Z
    .locals 1
    .param p0, "f"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 306
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->FUNCTION_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 307
    invoke-virtual {p0}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 310
    :pswitch_0
    const/4 v0, 0x1

    return v0

    .line 313
    :cond_0
    :goto_0
    const/4 v0, 0x0

    return v0

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private jsConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 572
    array-length v0, p3

    .line 573
    .local v0, "arglen":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 575
    .local v1, "sourceBuf":Ljava/lang/StringBuilder;
    const-string v2, "function "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 576
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->isGeneratorFunction()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 577
    const-string v2, "* "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 585
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    const/16 v3, 0x78

    if-eq v2, v3, :cond_1

    .line 586
    const-string v2, "anonymous"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 588
    :cond_1
    const/16 v2, 0x28

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 591
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    add-int/lit8 v3, v0, -0x1

    if-ge v2, v3, :cond_3

    .line 592
    if-lez v2, :cond_2

    .line 593
    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 595
    :cond_2
    aget-object v3, p3, v2

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 591
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 597
    .end local v2    # "i":I
    :cond_3
    const-string v2, ") {"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 598
    if-eqz v0, :cond_4

    .line 600
    add-int/lit8 v2, v0, -0x1

    aget-object v2, p3, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 601
    .local v2, "funBody":Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 603
    .end local v2    # "funBody":Ljava/lang/String;
    :cond_4
    const-string v2, "\n}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 604
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 606
    .local v5, "source":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v11, v2, [I

    .line 607
    .local v11, "linep":[I
    invoke-static {v11}, Lorg/mozilla/javascript/Context;->getSourcePositionFromStack([I)Ljava/lang/String;

    move-result-object v3

    .line 608
    .local v3, "filename":Ljava/lang/String;
    const/4 v4, 0x0

    if-nez v3, :cond_5

    .line 609
    const-string v3, "<eval\'ed string>"

    .line 610
    aput v2, v11, v4

    move-object v2, v3

    goto :goto_1

    .line 608
    :cond_5
    move-object v2, v3

    .line 613
    .end local v3    # "filename":Ljava/lang/String;
    .local v2, "filename":Ljava/lang/String;
    :goto_1
    aget v3, v11, v4

    invoke-static {v4, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->makeUrlForGeneratedScript(ZLjava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 615
    .local v8, "sourceURI":Ljava/lang/String;
    move v3, v4

    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 618
    .local v4, "global":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getErrorReporter()Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v6

    invoke-static {v6}, Lorg/mozilla/javascript/DefaultErrorReporter;->forEval(Lorg/mozilla/javascript/ErrorReporter;)Lorg/mozilla/javascript/ErrorReporter;

    move-result-object v7

    .line 620
    .local v7, "reporter":Lorg/mozilla/javascript/ErrorReporter;
    invoke-static {}, Lorg/mozilla/javascript/Context;->createInterpreter()Lorg/mozilla/javascript/Evaluator;

    move-result-object v6

    .line 621
    .local v6, "evaluator":Lorg/mozilla/javascript/Evaluator;
    if-eqz v6, :cond_6

    .line 627
    const/4 v9, 0x1

    const/4 v10, 0x0

    move-object v3, p1

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .local v3, "cx":Lorg/mozilla/javascript/Context;
    invoke-virtual/range {v3 .. v10}, Lorg/mozilla/javascript/Context;->compileFunction(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Evaluator;Lorg/mozilla/javascript/ErrorReporter;Ljava/lang/String;ILjava/lang/Object;)Lorg/mozilla/javascript/Function;

    move-result-object p1

    move-object v9, v6

    move-object v6, v4

    move-object v4, v3

    .end local v3    # "cx":Lorg/mozilla/javascript/Context;
    .local v4, "cx":Lorg/mozilla/javascript/Context;
    .local v6, "global":Lorg/mozilla/javascript/Scriptable;
    .local v9, "evaluator":Lorg/mozilla/javascript/Evaluator;
    return-object p1

    .line 622
    .end local v9    # "evaluator":Lorg/mozilla/javascript/Evaluator;
    .local v4, "global":Lorg/mozilla/javascript/Scriptable;
    .local v6, "evaluator":Lorg/mozilla/javascript/Evaluator;
    .restart local p1    # "cx":Lorg/mozilla/javascript/Context;
    :cond_6
    move-object v9, v6

    move-object v6, v4

    move-object v4, p1

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .local v4, "cx":Lorg/mozilla/javascript/Context;
    .local v6, "global":Lorg/mozilla/javascript/Scriptable;
    .restart local v9    # "evaluator":Lorg/mozilla/javascript/Evaluator;
    new-instance p1, Lorg/mozilla/javascript/JavaScriptException;

    const-string v10, "Interpreter not present"

    aget v3, v11, v3

    invoke-direct {p1, v10, v2, v3}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    throw p1
.end method

.method private static realFunction(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/BaseFunction;
    .locals 2
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 376
    if-eqz p0, :cond_1

    .line 379
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->FunctionClass:Ljava/lang/Class;

    invoke-interface {p0, v0}, Lorg/mozilla/javascript/Scriptable;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    .line 380
    .local v0, "x":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/Delegator;

    if-eqz v1, :cond_0

    .line 381
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Delegator;

    invoke-virtual {v1}, Lorg/mozilla/javascript/Delegator;->getDelegee()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 383
    :cond_0
    const-class v1, Lorg/mozilla/javascript/BaseFunction;

    invoke-static {v0, v1, p1}, Lorg/mozilla/javascript/BaseFunction;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/BaseFunction;

    return-object v1

    .line 377
    .end local v0    # "x":Ljava/lang/Object;
    :cond_1
    const/4 v0, 0x0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method


# virtual methods
.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 406
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method

.method public construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 7
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 411
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/BaseFunction;->createObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 412
    .local v0, "result":Lorg/mozilla/javascript/Scriptable;
    if-eqz v0, :cond_1

    .line 413
    invoke-virtual {p0, p1, p2, v0, p3}, Lorg/mozilla/javascript/BaseFunction;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 414
    .local v1, "val":Ljava/lang/Object;
    instance-of v2, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v2, :cond_0

    .line 415
    move-object v0, v1

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    .line 417
    .end local v1    # "val":Ljava/lang/Object;
    :cond_0
    goto :goto_0

    .line 418
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1, p3}, Lorg/mozilla/javascript/BaseFunction;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 419
    .restart local v1    # "val":Ljava/lang/Object;
    instance-of v2, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v2, :cond_4

    .line 428
    move-object v0, v1

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    .line 429
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    if-nez v2, :cond_2

    .line 430
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getClassPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 431
    .local v2, "proto":Lorg/mozilla/javascript/Scriptable;
    if-eq v0, v2, :cond_2

    .line 432
    invoke-interface {v0, v2}, Lorg/mozilla/javascript/Scriptable;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 435
    .end local v2    # "proto":Lorg/mozilla/javascript/Scriptable;
    :cond_2
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    if-nez v2, :cond_3

    .line 436
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 437
    .local v2, "parent":Lorg/mozilla/javascript/Scriptable;
    if-eq v0, v2, :cond_3

    .line 438
    invoke-interface {v0, v2}, Lorg/mozilla/javascript/Scriptable;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 442
    .end local v1    # "val":Ljava/lang/Object;
    .end local v2    # "parent":Lorg/mozilla/javascript/Scriptable;
    :cond_3
    :goto_0
    return-object v0

    .line 422
    .restart local v1    # "val":Ljava/lang/Object;
    :cond_4
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 424
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getFunctionName()Ljava/lang/String;

    move-result-object v3

    .line 426
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Bad implementation of call as constructor, name="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " in "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public createObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 453
    new-instance v0, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 454
    .local v0, "newInstance":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getClassPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/mozilla/javascript/Scriptable;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 455
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/mozilla/javascript/Scriptable;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 456
    return-object v0
.end method

.method decompile(ILjava/util/EnumSet;)Ljava/lang/String;
    .locals 3
    .param p1, "indent"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/EnumSet<",
            "Lorg/mozilla/javascript/DecompilerFlag;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 466
    .local p2, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lorg/mozilla/javascript/DecompilerFlag;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 467
    .local v0, "sb":Ljava/lang/StringBuilder;
    sget-object v1, Lorg/mozilla/javascript/DecompilerFlag;->ONLY_BODY:Lorg/mozilla/javascript/DecompilerFlag;

    invoke-virtual {p2, v1}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 468
    .local v1, "justbody":Z
    if-nez v1, :cond_0

    .line 469
    const-string v2, "function "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 470
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getFunctionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    const-string v2, "() {\n\t"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 473
    :cond_0
    const-string v2, "[native code, arity="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getArity()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 475
    const-string v2, "]\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    if-nez v1, :cond_1

    .line 477
    const-string/jumbo v2, "}\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 319
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->FUNCTION_TAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 320
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, p2

    move-object p2, p1

    move-object p1, p0

    .end local p1    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .local v2, "cx":Lorg/mozilla/javascript/Context;
    .local p2, "f":Lorg/mozilla/javascript/IdFunctionObject;
    return-object v0

    .line 322
    .end local v2    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .local p2, "cx":Lorg/mozilla/javascript/Context;
    :cond_0
    move-object v2, p2

    move-object p2, p1

    move-object p1, p0

    .end local p1    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local v2    # "cx":Lorg/mozilla/javascript/Context;
    .local p2, "f":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-virtual {p2}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    .line 323
    .local v0, "id":I
    const/4 v1, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    .line 372
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 355
    :pswitch_0
    instance-of v4, p4, Lorg/mozilla/javascript/Callable;

    if-eqz v4, :cond_2

    .line 358
    move-object v4, p4

    check-cast v4, Lorg/mozilla/javascript/Callable;

    .line 359
    .local v4, "targetFunction":Lorg/mozilla/javascript/Callable;
    array-length v7, p5

    .line 362
    .local v7, "argc":I
    if-lez v7, :cond_1

    .line 363
    aget-object v5, p5, v3

    invoke-static {v2, v5, p3}, Lorg/mozilla/javascript/ScriptRuntime;->toObjectOrNull(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 364
    .local v5, "boundThis":Lorg/mozilla/javascript/Scriptable;
    add-int/lit8 v6, v7, -0x1

    new-array v6, v6, [Ljava/lang/Object;

    .line 365
    .local v6, "boundArgs":[Ljava/lang/Object;
    add-int/lit8 v8, v7, -0x1

    invoke-static {p5, v1, v6, v3, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 367
    .end local v5    # "boundThis":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "boundArgs":[Ljava/lang/Object;
    :cond_1
    const/4 v5, 0x0

    .line 368
    .restart local v5    # "boundThis":Lorg/mozilla/javascript/Scriptable;
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .line 370
    .restart local v6    # "boundArgs":[Ljava/lang/Object;
    :goto_0
    new-instance v1, Lorg/mozilla/javascript/BoundFunction;

    move-object v3, p3

    .end local p3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v3, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/BoundFunction;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)V

    .end local v3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p3    # "scope":Lorg/mozilla/javascript/Scriptable;
    return-object v1

    .line 356
    .end local v4    # "targetFunction":Lorg/mozilla/javascript/Callable;
    .end local v5    # "boundThis":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "boundArgs":[Ljava/lang/Object;
    .end local v7    # "argc":I
    :cond_2
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 352
    :pswitch_1
    const/4 v4, 0x4

    if-ne v0, v4, :cond_3

    goto :goto_1

    :cond_3
    move v1, v3

    :goto_1
    invoke-static {v1, v2, p3, p4, p5}, Lorg/mozilla/javascript/ScriptRuntime;->applyOrCall(ZLorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 336
    :pswitch_2
    invoke-static {p4, p2}, Lorg/mozilla/javascript/BaseFunction;->realFunction(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/BaseFunction;

    move-result-object v1

    .line 337
    .local v1, "realf":Lorg/mozilla/javascript/BaseFunction;
    const/4 v4, 0x0

    .line 338
    .local v4, "indent":I
    sget-object v5, Lorg/mozilla/javascript/DecompilerFlag;->TO_SOURCE:Lorg/mozilla/javascript/DecompilerFlag;

    invoke-static {v5}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v5

    .line 339
    .local v5, "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lorg/mozilla/javascript/DecompilerFlag;>;"
    array-length v6, p5

    if-eqz v6, :cond_5

    .line 340
    aget-object v3, p5, v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v4

    .line 341
    if-ltz v4, :cond_4

    .line 342
    const-class v3, Lorg/mozilla/javascript/DecompilerFlag;

    invoke-static {v3}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v5

    goto :goto_2

    .line 344
    :cond_4
    const/4 v4, 0x0

    .line 347
    :cond_5
    :goto_2
    invoke-virtual {v1, v4, v5}, Lorg/mozilla/javascript/BaseFunction;->decompile(ILjava/util/EnumSet;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 329
    .end local v1    # "realf":Lorg/mozilla/javascript/BaseFunction;
    .end local v4    # "indent":I
    .end local v5    # "flags":Ljava/util/EnumSet;, "Ljava/util/EnumSet<Lorg/mozilla/javascript/DecompilerFlag;>;"
    :pswitch_3
    invoke-static {p4, p2}, Lorg/mozilla/javascript/BaseFunction;->realFunction(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/BaseFunction;

    move-result-object v1

    .line 330
    .restart local v1    # "realf":Lorg/mozilla/javascript/BaseFunction;
    invoke-static {p5, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32([Ljava/lang/Object;I)I

    move-result v3

    .line 331
    .local v3, "indent":I
    const-class v4, Lorg/mozilla/javascript/DecompilerFlag;

    invoke-static {v4}, Ljava/util/EnumSet;->noneOf(Ljava/lang/Class;)Ljava/util/EnumSet;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/mozilla/javascript/BaseFunction;->decompile(ILjava/util/EnumSet;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 325
    .end local v1    # "realf":Lorg/mozilla/javascript/BaseFunction;
    .end local v3    # "indent":I
    :pswitch_4
    invoke-direct {p0, v2, p3, p5}, Lorg/mozilla/javascript/BaseFunction;->jsConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 0
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 262
    invoke-virtual {p1, p0}, Lorg/mozilla/javascript/IdFunctionObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 263
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 264
    return-void
.end method

.method protected findInstanceIdInfo(Ljava/lang/String;)I
    .locals 5
    .param p1, "s"    # Ljava/lang/String;

    .line 126
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x4

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "arity"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :sswitch_1
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_2
    const-string/jumbo v0, "prototype"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_3
    const-string v0, "length"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_4
    const-string v0, "arguments"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    goto :goto_2

    .line 148
    :pswitch_0
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsAttributes:I

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lorg/mozilla/javascript/BaseFunction;->instanceIdInfo(II)I

    move-result v0

    return v0

    .line 143
    :pswitch_1
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->hasPrototypeProperty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 144
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    invoke-static {v0, v4}, Lorg/mozilla/javascript/BaseFunction;->instanceIdInfo(II)I

    move-result v0

    return v0

    .line 138
    :pswitch_2
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->namePropertyAttributes:I

    if-ltz v0, :cond_1

    .line 139
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->namePropertyAttributes:I

    invoke-static {v0, v3}, Lorg/mozilla/javascript/BaseFunction;->instanceIdInfo(II)I

    move-result v0

    return v0

    .line 133
    :pswitch_3
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->arityPropertyAttributes:I

    if-ltz v0, :cond_1

    .line 134
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->arityPropertyAttributes:I

    invoke-static {v0, v2}, Lorg/mozilla/javascript/BaseFunction;->instanceIdInfo(II)I

    move-result v0

    return v0

    .line 128
    :pswitch_4
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->lengthPropertyAttributes:I

    if-ltz v0, :cond_1

    .line 129
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->lengthPropertyAttributes:I

    invoke-static {v0, v1}, Lorg/mozilla/javascript/BaseFunction;->instanceIdInfo(II)I

    move-result v0

    return v0

    .line 153
    :cond_1
    :goto_2
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->findInstanceIdInfo(Ljava/lang/String;)I

    move-result v0

    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x795386aa -> :sswitch_4
        -0x41f1c51a -> :sswitch_3
        -0x23b0dade -> :sswitch_2
        0x337a8b -> :sswitch_1
        0x58c52dd -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 633
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "apply"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v0, "call"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "bind"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_3
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_4
    const-string/jumbo v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_5
    const-string/jumbo v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 653
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 650
    .end local v0    # "id":I
    :pswitch_0
    const/4 v0, 0x6

    .line 651
    .restart local v0    # "id":I
    goto :goto_2

    .line 647
    .end local v0    # "id":I
    :pswitch_1
    const/4 v0, 0x5

    .line 648
    .restart local v0    # "id":I
    goto :goto_2

    .line 644
    .end local v0    # "id":I
    :pswitch_2
    const/4 v0, 0x4

    .line 645
    .restart local v0    # "id":I
    goto :goto_2

    .line 641
    .end local v0    # "id":I
    :pswitch_3
    const/4 v0, 0x3

    .line 642
    .restart local v0    # "id":I
    goto :goto_2

    .line 638
    .end local v0    # "id":I
    :pswitch_4
    const/4 v0, 0x2

    .line 639
    .restart local v0    # "id":I
    goto :goto_2

    .line 635
    .end local v0    # "id":I
    :pswitch_5
    const/4 v0, 0x1

    .line 636
    .restart local v0    # "id":I
    nop

    .line 656
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6a2ea58a -> :sswitch_5
        -0x69e9ad94 -> :sswitch_4
        -0x5ead2806 -> :sswitch_3
        0x2e243d -> :sswitch_2
        0x2e7a5e -> :sswitch_1
        0x58b836e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getArity()I
    .locals 1

    .line 483
    const/4 v0, 0x0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 67
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->isGeneratorFunction()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "__GeneratorFunction"

    goto :goto_0

    :cond_0
    const-string v0, "Function"

    :goto_0
    return-object v0
.end method

.method protected getClassPrototype()Lorg/mozilla/javascript/Scriptable;
    .locals 2

    .line 396
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getPrototypeProperty()Ljava/lang/Object;

    move-result-object v0

    .line 397
    .local v0, "protoVal":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v1, :cond_0

    .line 398
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    return-object v1

    .line 400
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1
.end method

.method public getFunctionName()Ljava/lang/String;
    .locals 1

    .line 491
    const-string v0, ""

    return-object v0
.end method

.method public getHomeObject()Lorg/mozilla/javascript/Scriptable;
    .locals 1

    .line 664
    iget-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->homeObject:Lorg/mozilla/javascript/Scriptable;

    return-object v0
.end method

.method protected getInstanceIdName(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .line 158
    packed-switch p1, :pswitch_data_0

    .line 170
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 168
    :pswitch_0
    const-string v0, "arguments"

    return-object v0

    .line 166
    :pswitch_1
    const-string/jumbo v0, "prototype"

    return-object v0

    .line 164
    :pswitch_2
    const-string v0, "name"

    return-object v0

    .line 162
    :pswitch_3
    const-string v0, "arity"

    return-object v0

    .line 160
    :pswitch_4
    const-string v0, "length"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected getInstanceIdValue(I)Ljava/lang/Object;
    .locals 1
    .param p1, "id"    # I

    .line 175
    packed-switch p1, :pswitch_data_0

    .line 189
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdValue(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 187
    :pswitch_0
    invoke-direct {p0}, Lorg/mozilla/javascript/BaseFunction;->getArguments()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 185
    :pswitch_1
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getPrototypeProperty()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 181
    :pswitch_2
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->namePropertyAttributes:I

    if-ltz v0, :cond_1

    .line 182
    iget-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->nameValue:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->nameValue:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getFunctionName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 183
    :cond_1
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    .line 181
    :goto_0
    return-object v0

    .line 179
    :pswitch_3
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->arityPropertyAttributes:I

    if-ltz v0, :cond_2

    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getArity()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_2
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    :goto_1
    return-object v0

    .line 177
    :pswitch_4
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->lengthPropertyAttributes:I

    if-ltz v0, :cond_3

    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getLength()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    :cond_3
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    :goto_2
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getLength()I
    .locals 1

    .line 487
    const/4 v0, 0x0

    return v0
.end method

.method protected getMaxInstanceId()I
    .locals 1

    .line 121
    const/4 v0, 0x5

    return v0
.end method

.method public getPrototypeProperty()Ljava/lang/Object;
    .locals 2

    .line 513
    iget-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypeProperty:Ljava/lang/Object;

    .line 514
    .local v0, "result":Ljava/lang/Object;
    if-nez v0, :cond_1

    .line 517
    instance-of v1, p0, Lorg/mozilla/javascript/NativeFunction;

    if-eqz v1, :cond_0

    .line 518
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->setupDefaultPrototype()Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 520
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_0

    .line 522
    :cond_1
    sget-object v1, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    if-ne v0, v1, :cond_2

    .line 523
    const/4 v0, 0x0

    .line 525
    :cond_2
    :goto_0
    return-object v0
.end method

.method public getTypeOf()Ljava/lang/String;
    .locals 1

    .line 89
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->avoidObjectDetection()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "undefined"

    goto :goto_0

    :cond_0
    const-string v0, "function"

    :goto_0
    return-object v0
.end method

.method protected hasDefaultParameters()Z
    .locals 1

    .line 77
    const/4 v0, 0x0

    return v0
.end method

.method public hasInstance(Lorg/mozilla/javascript/Scriptable;)Z
    .locals 3
    .param p1, "instance"    # Lorg/mozilla/javascript/Scriptable;

    .line 105
    const-string/jumbo v0, "prototype"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 106
    .local v0, "protoProp":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v1, :cond_0

    .line 107
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptRuntime;->jsDelegatesTo(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    return v1

    .line 109
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getFunctionName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.instanceof.bad.prototype"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method protected hasPrototypeProperty()Z
    .locals 1

    .line 509
    iget-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypeProperty:Ljava/lang/Object;

    if-nez v0, :cond_1

    instance-of v0, p0, Lorg/mozilla/javascript/NativeFunction;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method protected initPrototypeId(I)V
    .locals 3
    .param p1, "id"    # I

    .line 270
    packed-switch p1, :pswitch_data_0

    .line 296
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 292
    :pswitch_0
    const/4 v0, 0x1

    .line 293
    .local v0, "arity":I
    const-string v1, "bind"

    .line 294
    .local v1, "s":Ljava/lang/String;
    goto :goto_0

    .line 288
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x1

    .line 289
    .restart local v0    # "arity":I
    const-string v1, "call"

    .line 290
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 284
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x2

    .line 285
    .restart local v0    # "arity":I
    const-string v1, "apply"

    .line 286
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 280
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x1

    .line 281
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toSource"

    .line 282
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 276
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x0

    .line 277
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toString"

    .line 278
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 272
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v0, 0x1

    .line 273
    .restart local v0    # "arity":I
    const-string v1, "constructor"

    .line 274
    .restart local v1    # "s":Ljava/lang/String;
    nop

    .line 298
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/BaseFunction;->FUNCTION_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v2, p1, v1, v0}, Lorg/mozilla/javascript/BaseFunction;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 299
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected isGeneratorFunction()Z
    .locals 1

    .line 72
    iget-boolean v0, p0, Lorg/mozilla/javascript/BaseFunction;->isGeneratorFunction:Z

    return v0
.end method

.method public setHomeObject(Lorg/mozilla/javascript/Scriptable;)V
    .locals 0
    .param p1, "homeObject"    # Lorg/mozilla/javascript/Scriptable;

    .line 660
    iput-object p1, p0, Lorg/mozilla/javascript/BaseFunction;->homeObject:Lorg/mozilla/javascript/Scriptable;

    .line 661
    return-void
.end method

.method public setImmunePrototypeProperty(Ljava/lang/Object;)V
    .locals 1
    .param p1, "value"    # Ljava/lang/Object;

    .line 388
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_1

    .line 391
    if-eqz p1, :cond_0

    move-object v0, p1

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    :goto_0
    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypeProperty:Ljava/lang/Object;

    .line 392
    const/4 v0, 0x7

    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    .line 393
    return-void

    .line 389
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method protected setInstanceIdAttributes(II)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "attr"    # I

    .line 237
    packed-switch p1, :pswitch_data_0

    .line 254
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->setInstanceIdAttributes(II)V

    .line 255
    return-void

    .line 242
    :pswitch_0
    iput p2, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsAttributes:I

    .line 243
    return-void

    .line 239
    :pswitch_1
    iput p2, p0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    .line 240
    return-void

    .line 248
    :pswitch_2
    iput p2, p0, Lorg/mozilla/javascript/BaseFunction;->namePropertyAttributes:I

    .line 249
    return-void

    .line 245
    :pswitch_3
    iput p2, p0, Lorg/mozilla/javascript/BaseFunction;->arityPropertyAttributes:I

    .line 246
    return-void

    .line 251
    :pswitch_4
    iput p2, p0, Lorg/mozilla/javascript/BaseFunction;->lengthPropertyAttributes:I

    .line 252
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected setInstanceIdValue(ILjava/lang/Object;)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 194
    const/4 v0, -0x1

    packed-switch p1, :pswitch_data_0

    .line 232
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->setInstanceIdValue(ILjava/lang/Object;)V

    .line 233
    return-void

    .line 201
    :pswitch_0
    sget-object v0, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    if-ne p2, v0, :cond_0

    .line 203
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    .line 205
    :cond_0
    const-string v0, "arguments"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/BaseFunction;->defaultHas(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 206
    invoke-virtual {p0, v0, p2}, Lorg/mozilla/javascript/BaseFunction;->defaultPut(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    .line 207
    :cond_1
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsAttributes:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_2

    .line 208
    iput-object p2, p0, Lorg/mozilla/javascript/BaseFunction;->argumentsObj:Ljava/lang/Object;

    .line 210
    :cond_2
    :goto_0
    return-void

    .line 196
    :pswitch_1
    iget v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_4

    .line 197
    if-eqz p2, :cond_3

    move-object v0, p2

    goto :goto_1

    :cond_3
    sget-object v0, Lorg/mozilla/javascript/UniqueTag;->NULL_VALUE:Lorg/mozilla/javascript/UniqueTag;

    :goto_1
    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypeProperty:Ljava/lang/Object;

    .line 199
    :cond_4
    return-void

    .line 212
    :pswitch_2
    sget-object v1, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    if-ne p2, v1, :cond_5

    .line 213
    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->namePropertyAttributes:I

    .line 214
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->nameValue:Ljava/lang/String;

    goto :goto_2

    .line 215
    :cond_5
    instance-of v0, p2, Ljava/lang/CharSequence;

    if-eqz v0, :cond_6

    .line 216
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->nameValue:Ljava/lang/String;

    goto :goto_2

    .line 218
    :cond_6
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->nameValue:Ljava/lang/String;

    .line 220
    :goto_2
    return-void

    .line 222
    :pswitch_3
    sget-object v1, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    if-ne p2, v1, :cond_7

    .line 223
    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->arityPropertyAttributes:I

    .line 225
    :cond_7
    return-void

    .line 227
    :pswitch_4
    sget-object v1, Lorg/mozilla/javascript/BaseFunction;->NOT_FOUND:Ljava/lang/Object;

    if-ne p2, v1, :cond_8

    .line 228
    iput v0, p0, Lorg/mozilla/javascript/BaseFunction;->lengthPropertyAttributes:I

    .line 230
    :cond_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected setPrototypeProperty(Ljava/lang/Object;)V
    .locals 0
    .param p1, "prototype"    # Ljava/lang/Object;

    .line 529
    iput-object p1, p0, Lorg/mozilla/javascript/BaseFunction;->prototypeProperty:Ljava/lang/Object;

    .line 530
    return-void
.end method

.method public setPrototypePropertyAttributes(I)V
    .locals 0
    .param p1, "attributes"    # I

    .line 505
    iput p1, p0, Lorg/mozilla/javascript/BaseFunction;->prototypePropertyAttributes:I

    .line 506
    return-void
.end method

.method public setStandardPropertyAttributes(I)V
    .locals 0
    .param p1, "attributes"    # I

    .line 499
    iput p1, p0, Lorg/mozilla/javascript/BaseFunction;->namePropertyAttributes:I

    .line 500
    iput p1, p0, Lorg/mozilla/javascript/BaseFunction;->lengthPropertyAttributes:I

    .line 501
    iput p1, p0, Lorg/mozilla/javascript/BaseFunction;->arityPropertyAttributes:I

    .line 502
    return-void
.end method

.method protected declared-synchronized setupDefaultPrototype()Ljava/lang/Object;
    .locals 4

    monitor-enter p0

    .line 533
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypeProperty:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 534
    iget-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypeProperty:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 536
    .end local p0    # "this":Lorg/mozilla/javascript/BaseFunction;
    :cond_0
    :try_start_1
    new-instance v0, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 537
    .local v0, "obj":Lorg/mozilla/javascript/NativeObject;
    invoke-virtual {p0}, Lorg/mozilla/javascript/BaseFunction;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/NativeObject;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 542
    iput-object v0, p0, Lorg/mozilla/javascript/BaseFunction;->prototypeProperty:Ljava/lang/Object;

    .line 543
    invoke-static {p0}, Lorg/mozilla/javascript/BaseFunction;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 544
    .local v1, "proto":Lorg/mozilla/javascript/Scriptable;
    if-eq v1, v0, :cond_1

    .line 546
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/NativeObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 549
    :cond_1
    const-string v2, "constructor"

    const/4 v3, 0x2

    invoke-virtual {v0, v2, p0, v3}, Lorg/mozilla/javascript/NativeObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 550
    monitor-exit p0

    return-object v0

    .line 532
    .end local v0    # "obj":Lorg/mozilla/javascript/NativeObject;
    .end local v1    # "proto":Lorg/mozilla/javascript/Scriptable;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
