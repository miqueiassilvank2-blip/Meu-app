.class public Lorg/mozilla/javascript/NativeObject;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeObject.java"

# interfaces
.implements Ljava/util/Map;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/NativeObject$KeySet;,
        Lorg/mozilla/javascript/NativeObject$ValueCollection;,
        Lorg/mozilla/javascript/NativeObject$EntrySet;
    }
.end annotation


# static fields
.field private static final ConstructorId_assign:I = -0x10

.field private static final ConstructorId_create:I = -0xa

.field private static final ConstructorId_defineProperties:I = -0x9

.field private static final ConstructorId_defineProperty:I = -0x6

.field private static final ConstructorId_entries:I = -0x13

.field private static final ConstructorId_freeze:I = -0xe

.field private static final ConstructorId_fromEntries:I = -0x14

.field private static final ConstructorId_getOwnPropertyDescriptor:I = -0x4

.field private static final ConstructorId_getOwnPropertyDescriptors:I = -0x5

.field private static final ConstructorId_getOwnPropertyNames:I = -0x3

.field private static final ConstructorId_getOwnPropertySymbols:I = -0xf

.field private static final ConstructorId_getPrototypeOf:I = -0x1

.field private static final ConstructorId_groupBy:I = -0x17

.field private static final ConstructorId_hasOwn:I = -0x16

.field private static final ConstructorId_is:I = -0x11

.field private static final ConstructorId_isExtensible:I = -0x7

.field private static final ConstructorId_isFrozen:I = -0xc

.field private static final ConstructorId_isSealed:I = -0xb

.field private static final ConstructorId_keys:I = -0x2

.field private static final ConstructorId_preventExtensions:I = -0x8

.field private static final ConstructorId_seal:I = -0xd

.field private static final ConstructorId_setPrototypeOf:I = -0x12

.field private static final ConstructorId_values:I = -0x15

.field private static final Id___defineGetter__:I = 0x9

.field private static final Id___defineSetter__:I = 0xa

.field private static final Id___lookupGetter__:I = 0xb

.field private static final Id___lookupSetter__:I = 0xc

.field private static final Id_constructor:I = 0x1

.field private static final Id_hasOwnProperty:I = 0x5

.field private static final Id_isPrototypeOf:I = 0x7

.field private static final Id_propertyIsEnumerable:I = 0x6

.field private static final Id_toLocaleString:I = 0x3

.field private static final Id_toSource:I = 0x8

.field private static final Id_toString:I = 0x2

.field private static final Id_valueOf:I = 0x4

.field private static final MAX_PROTOTYPE_ID:I = 0xc

.field private static final OBJECT_TAG:Ljava/lang/Object;

.field private static final serialVersionUID:J = -0x580f0dd5006845f4L


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-string v0, "Object"

    sput-object v0, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    return-void
.end method

.method private static getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "arg"    # Ljava/lang/Object;

    .line 782
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    .line 783
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 784
    .local v0, "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    return-object v1

    .line 786
    .end local v0    # "s":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-static {p2}, Lorg/mozilla/javascript/NativeObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method static init(Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z

    .line 33
    new-instance v0, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 34
    .local v0, "obj":Lorg/mozilla/javascript/NativeObject;
    const/16 v1, 0xc

    invoke-virtual {v0, v1, p0, p1}, Lorg/mozilla/javascript/NativeObject;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 35
    return-void
.end method

.method private isEnumerable(ILjava/lang/Object;)Z
    .locals 4
    .param p1, "index"    # I
    .param p2, "obj"    # Ljava/lang/Object;

    .line 738
    instance-of v0, p2, Lorg/mozilla/javascript/ScriptableObject;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 739
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 741
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    :try_start_0
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(I)I

    move-result v2
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 742
    .local v2, "attrs":I
    and-int/lit8 v3, v2, 0x2

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 743
    .end local v2    # "attrs":I
    :catch_0
    move-exception v2

    .line 746
    .local v2, "re":Lorg/mozilla/javascript/RhinoException;
    return v1

    .line 749
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v2    # "re":Lorg/mozilla/javascript/RhinoException;
    :cond_1
    return v1
.end method

.method private isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "obj"    # Ljava/lang/Object;

    .line 754
    instance-of v0, p2, Lorg/mozilla/javascript/ScriptableObject;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 755
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 757
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    :try_start_0
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 758
    .local v2, "attrs":I
    and-int/lit8 v3, v2, 0x2

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 759
    .end local v2    # "attrs":I
    :catch_0
    move-exception v2

    .line 760
    .local v2, "re":Lorg/mozilla/javascript/RhinoException;
    return v1

    .line 763
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v2    # "re":Lorg/mozilla/javascript/RhinoException;
    :cond_1
    return v1
.end method

.method private isEnumerable(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;)Z
    .locals 4
    .param p1, "sym"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "obj"    # Ljava/lang/Object;

    .line 768
    instance-of v0, p2, Lorg/mozilla/javascript/ScriptableObject;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 769
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 771
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    :try_start_0
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(Lorg/mozilla/javascript/Symbol;)I

    move-result v2
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 772
    .local v2, "attrs":I
    and-int/lit8 v3, v2, 0x2

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 773
    .end local v2    # "attrs":I
    :catch_0
    move-exception v2

    .line 774
    .local v2, "re":Lorg/mozilla/javascript/RhinoException;
    return v1

    .line 777
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v2    # "re":Lorg/mozilla/javascript/RhinoException;
    :cond_1
    return v1
.end method

.method static synthetic lambda$execIdCall$0(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "value"    # Ljava/lang/Object;

    .line 441
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 442
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, v0, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_0

    .line 443
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/Symbol;

    if-eqz v0, :cond_1

    instance-of v0, p0, Lorg/mozilla/javascript/SymbolScriptable;

    if-eqz v0, :cond_1

    .line 445
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/SymbolScriptable;

    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/Symbol;

    invoke-interface {v0, v1, p0, p2}, Lorg/mozilla/javascript/SymbolScriptable;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_0

    .line 447
    :cond_1
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 449
    :goto_0
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 849
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 793
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 794
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0, p0}, Lorg/mozilla/javascript/NativeObject;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0

    .line 795
    :cond_0
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_1

    .line 796
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0, p0}, Lorg/mozilla/javascript/NativeObject;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0

    .line 798
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .locals 3
    .param p1, "value"    # Ljava/lang/Object;

    .line 803
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeObject;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 804
    .local v1, "obj":Ljava/lang/Object;
    invoke-static {p1, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 805
    const/4 v0, 0x1

    return v0

    .line 807
    .end local v1    # "obj":Ljava/lang/Object;
    :cond_0
    goto :goto_0

    .line 808
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public entrySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 834
    new-instance v0, Lorg/mozilla/javascript/NativeObject$EntrySet;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/NativeObject$EntrySet;-><init>(Lorg/mozilla/javascript/NativeObject;)V

    return-object v0
.end method

.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 155
    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    sget-object v0, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    invoke-virtual {v4, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 156
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 158
    :cond_0
    invoke-virtual {v4}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v10

    .line 159
    .local v10, "id":I
    const-string v0, ".to.object"

    const-string v5, "msg."

    const-string/jumbo v6, "undef"

    const/16 v7, 0xb4

    const-string v12, "null"

    const/16 v13, 0xc8

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v11, 0x1

    packed-switch v10, :pswitch_data_0

    .line 733
    :pswitch_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 317
    :pswitch_1
    array-length v0, v9

    if-lt v0, v11, :cond_8

    instance-of v0, v8, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v0, :cond_1

    goto :goto_3

    .line 320
    :cond_1
    move-object v0, v8

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 321
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    aget-object v5, v9, v15

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v5

    .line 322
    .local v5, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v6, v5, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-eqz v6, :cond_2

    move v6, v15

    goto :goto_0

    :cond_2
    iget v6, v5, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    .line 323
    .local v6, "index":I
    :goto_0
    const/16 v7, 0xc

    if-ne v10, v7, :cond_3

    move v15, v11

    .line 326
    .local v15, "isSetter":Z
    :cond_3
    :goto_1
    iget-object v7, v5, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-virtual {v0, v7, v6, v1, v15}, Lorg/mozilla/javascript/ScriptableObject;->getGetterOrSetter(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Z)Ljava/lang/Object;

    move-result-object v7

    .line 327
    .local v7, "gs":Ljava/lang/Object;
    if-eqz v7, :cond_4

    .line 328
    goto :goto_2

    .line 332
    :cond_4
    invoke-virtual {v0}, Lorg/mozilla/javascript/ScriptableObject;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    .line 333
    .local v11, "v":Lorg/mozilla/javascript/Scriptable;
    if-nez v11, :cond_5

    .line 334
    goto :goto_2

    .line 336
    :cond_5
    instance-of v12, v11, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v12, :cond_6

    .line 337
    move-object v0, v11

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 341
    .end local v11    # "v":Lorg/mozilla/javascript/Scriptable;
    goto :goto_1

    .line 342
    :cond_6
    :goto_2
    if-eqz v7, :cond_7

    .line 343
    return-object v7

    .line 346
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v5    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    .end local v6    # "index":I
    .end local v7    # "gs":Ljava/lang/Object;
    .end local v15    # "isSetter":Z
    :cond_7
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 318
    :cond_8
    :goto_3
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 294
    :pswitch_2
    array-length v0, v9

    if-lt v0, v14, :cond_f

    aget-object v0, v9, v11

    instance-of v0, v0, Lorg/mozilla/javascript/Callable;

    if-nez v0, :cond_9

    goto :goto_7

    .line 298
    :cond_9
    instance-of v0, v8, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v0, :cond_b

    .line 299
    nop

    .line 301
    if-nez v8, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v12

    :goto_4
    aget-object v0, v9, v15

    .line 302
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v12, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 299
    const-string v5, "msg.extend.scriptable"

    invoke-static {v5, v0}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0

    .line 304
    :cond_b
    move-object v0, v8

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 305
    .restart local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    aget-object v5, v9, v15

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v5

    .line 306
    .restart local v5    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v6, v5, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-eqz v6, :cond_c

    move v6, v15

    goto :goto_5

    :cond_c
    iget v6, v5, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    .line 307
    .restart local v6    # "index":I
    :goto_5
    aget-object v7, v9, v11

    check-cast v7, Lorg/mozilla/javascript/Callable;

    .line 308
    .local v7, "getterOrSetter":Lorg/mozilla/javascript/Callable;
    const/16 v12, 0xa

    if-ne v10, v12, :cond_d

    goto :goto_6

    :cond_d
    move v11, v15

    .line 309
    .local v11, "isSetter":Z
    :goto_6
    iget-object v12, v5, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-virtual {v0, v12, v6, v7, v11}, Lorg/mozilla/javascript/ScriptableObject;->setGetterOrSetter(Ljava/lang/Object;ILorg/mozilla/javascript/Callable;Z)V

    .line 310
    instance-of v12, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v12, :cond_e

    move-object v12, v0

    check-cast v12, Lorg/mozilla/javascript/NativeArray;

    invoke-virtual {v12, v15}, Lorg/mozilla/javascript/NativeArray;->setDenseOnly(Z)V

    .line 312
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v5    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    .end local v6    # "index":I
    .end local v7    # "getterOrSetter":Lorg/mozilla/javascript/Callable;
    .end local v11    # "isSetter":Z
    :cond_e
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 295
    :cond_f
    :goto_7
    array-length v0, v9

    if-lt v0, v14, :cond_10

    aget-object v0, v9, v11

    goto :goto_8

    :cond_10
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 296
    .local v0, "badArg":Ljava/lang/Object;
    :goto_8
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 290
    .end local v0    # "badArg":Ljava/lang/Object;
    :pswitch_3
    invoke-static/range {p2 .. p5}, Lorg/mozilla/javascript/ScriptRuntime;->defaultObjectToSource(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 269
    :pswitch_4
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v11

    if-lt v11, v7, :cond_13

    if-eqz v8, :cond_11

    .line 270
    invoke-static {v8}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_13

    .line 272
    :cond_11
    if-nez v8, :cond_12

    move-object v6, v12

    :cond_12
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v5, v15, [Ljava/lang/Object;

    .line 271
    invoke-static {v0, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 275
    :cond_13
    const/4 v0, 0x0

    .line 276
    .local v0, "result":Z
    array-length v5, v9

    if-eqz v5, :cond_16

    aget-object v5, v9, v15

    instance-of v5, v5, Lorg/mozilla/javascript/Scriptable;

    if-eqz v5, :cond_16

    .line 277
    aget-object v5, v9, v15

    check-cast v5, Lorg/mozilla/javascript/Scriptable;

    .line 279
    .local v5, "v":Lorg/mozilla/javascript/Scriptable;
    :cond_14
    invoke-interface {v5}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 280
    if-ne v5, v8, :cond_15

    .line 281
    const/4 v0, 0x1

    .line 282
    goto :goto_9

    .line 284
    :cond_15
    if-nez v5, :cond_14

    .line 286
    .end local v5    # "v":Lorg/mozilla/javascript/Scriptable;
    :cond_16
    :goto_9
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v5

    return-object v5

    .line 225
    .end local v0    # "result":Z
    :pswitch_5
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v13

    if-lt v13, v7, :cond_19

    if-eqz v8, :cond_17

    .line 226
    invoke-static {v8}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_19

    .line 228
    :cond_17
    if-nez v8, :cond_18

    move-object v6, v12

    :cond_18
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v5, v15, [Ljava/lang/Object;

    .line 227
    invoke-static {v0, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 232
    :cond_19
    array-length v0, v9

    if-ge v0, v11, :cond_1a

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_a

    :cond_1a
    aget-object v0, v9, v15

    :goto_a
    move-object v5, v0

    .line 234
    .local v5, "arg":Ljava/lang/Object;
    nop

    instance-of v0, v5, Lorg/mozilla/javascript/Symbol;

    if-eqz v0, :cond_1c

    .line 235
    move-object v0, v8

    check-cast v0, Lorg/mozilla/javascript/SymbolScriptable;

    move-object v6, v5

    check-cast v6, Lorg/mozilla/javascript/Symbol;

    invoke-interface {v0, v6, v8}, Lorg/mozilla/javascript/SymbolScriptable;->has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    .line 236
    .restart local v0    # "result":Z
    if-eqz v0, :cond_1b

    move-object v6, v5

    check-cast v6, Lorg/mozilla/javascript/Symbol;

    invoke-direct {v1, v6, v8}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1b

    move v15, v11

    .end local v0    # "result":Z
    .local v15, "result":Z
    :cond_1b
    goto :goto_d

    .line 238
    .end local v15    # "result":Z
    :cond_1c
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v6

    .line 243
    .local v6, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    :try_start_0
    iget-object v0, v6, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v0, :cond_1e

    .line 244
    iget v0, v6, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-interface {v8, v0, v8}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    .line 245
    .restart local v0    # "result":Z
    if-eqz v0, :cond_1d

    iget v7, v6, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-direct {v1, v7, v8}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(ILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1d

    move v15, v11

    .end local v0    # "result":Z
    .restart local v15    # "result":Z
    :cond_1d
    goto :goto_b

    .line 247
    .end local v15    # "result":Z
    :cond_1e
    iget-object v0, v6, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-interface {v8, v0, v8}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    .line 248
    .restart local v0    # "result":Z
    if-eqz v0, :cond_1f

    iget-object v7, v6, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-direct {v1, v7, v8}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v7
    :try_end_0
    .catch Lorg/mozilla/javascript/EvaluatorException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v7, :cond_1f

    move v15, v11

    .line 262
    .end local v0    # "result":Z
    .restart local v15    # "result":Z
    :cond_1f
    :goto_b
    goto :goto_d

    .line 250
    .end local v15    # "result":Z
    :catch_0
    move-exception v0

    .line 251
    .local v0, "ee":Lorg/mozilla/javascript/EvaluatorException;
    invoke-virtual {v0}, Lorg/mozilla/javascript/EvaluatorException;->getMessage()Ljava/lang/String;

    move-result-object v7

    .line 255
    iget-object v11, v6, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v11, :cond_20

    .line 256
    iget v11, v6, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_c

    .line 257
    :cond_20
    iget-object v11, v6, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    :goto_c
    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    .line 253
    const-string v12, "msg.prop.not.found"

    invoke-static {v12, v11}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 252
    invoke-virtual {v7, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_21

    .line 258
    const/4 v15, 0x0

    .line 264
    .end local v0    # "ee":Lorg/mozilla/javascript/EvaluatorException;
    .end local v6    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    .restart local v15    # "result":Z
    :goto_d
    invoke-static {v15}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 260
    .end local v15    # "result":Z
    .restart local v0    # "ee":Lorg/mozilla/javascript/EvaluatorException;
    .restart local v6    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    :cond_21
    throw v0

    .line 212
    .end local v0    # "ee":Lorg/mozilla/javascript/EvaluatorException;
    .end local v5    # "arg":Ljava/lang/Object;
    .end local v6    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    :pswitch_6
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v13

    if-lt v13, v7, :cond_24

    if-eqz v8, :cond_22

    .line 213
    invoke-static {v8}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_24

    .line 215
    :cond_22
    if-nez v8, :cond_23

    move-object v6, v12

    :cond_23
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v5, v15, [Ljava/lang/Object;

    .line 214
    invoke-static {v0, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 218
    :cond_24
    array-length v0, v9

    if-ge v0, v11, :cond_25

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_e

    :cond_25
    aget-object v0, v9, v15

    .line 220
    .local v0, "arg":Ljava/lang/Object;
    :goto_e
    invoke-static {v2, v8, v0}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->hasOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    return-object v5

    .line 203
    .end local v0    # "arg":Ljava/lang/Object;
    :pswitch_7
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v11

    if-lt v11, v7, :cond_28

    if-eqz v8, :cond_26

    .line 204
    invoke-static {v8}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_28

    .line 206
    :cond_26
    if-nez v8, :cond_27

    move-object v6, v12

    :cond_27
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v5, v15, [Ljava/lang/Object;

    .line 205
    invoke-static {v0, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 208
    :cond_28
    return-object v8

    .line 174
    :pswitch_8
    if-eqz v8, :cond_2a

    .line 177
    const-string/jumbo v0, "toString"

    invoke-static {v8, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 178
    .local v0, "toString":Ljava/lang/Object;
    instance-of v5, v0, Lorg/mozilla/javascript/Callable;

    if-eqz v5, :cond_29

    .line 181
    move-object v5, v0

    check-cast v5, Lorg/mozilla/javascript/Callable;

    .line 182
    .local v5, "fun":Lorg/mozilla/javascript/Callable;
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-interface {v5, v2, v3, v8, v6}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    return-object v6

    .line 179
    .end local v5    # "fun":Lorg/mozilla/javascript/Callable;
    :cond_29
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v5

    throw v5

    .line 175
    .end local v0    # "toString":Ljava/lang/Object;
    :cond_2a
    invoke-static/range {v16 .. v16}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    .line 187
    :pswitch_9
    const/4 v0, 0x4

    invoke-virtual {v2, v0}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 188
    nop

    .line 189
    invoke-static/range {p2 .. p5}, Lorg/mozilla/javascript/ScriptRuntime;->defaultObjectToSource(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 192
    .local v0, "s":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    .line 193
    .local v5, "L":I
    if-eqz v5, :cond_2b

    invoke-virtual {v0, v15}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x28

    if-ne v6, v7, :cond_2b

    add-int/lit8 v6, v5, -0x1

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x29

    if-ne v6, v7, :cond_2b

    .line 195
    add-int/lit8 v6, v5, -0x1

    invoke-virtual {v0, v11, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 197
    :cond_2b
    return-object v0

    .line 199
    .end local v0    # "s":Ljava/lang/String;
    .end local v5    # "L":I
    :cond_2c
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->defaultObjectToString(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 162
    :pswitch_a
    if-eqz v8, :cond_2d

    .line 164
    invoke-virtual {v4, v2, v3, v9}, Lorg/mozilla/javascript/IdFunctionObject;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 166
    :cond_2d
    array-length v0, v9

    if-eqz v0, :cond_2f

    aget-object v0, v9, v15

    if-eqz v0, :cond_2f

    aget-object v0, v9, v15

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_f

    .line 169
    :cond_2e
    aget-object v0, v9, v15

    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 167
    :cond_2f
    :goto_f
    invoke-virtual/range {p2 .. p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 350
    :pswitch_b
    array-length v0, v9

    if-ge v0, v11, :cond_30

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_10

    :cond_30
    aget-object v0, v9, v15

    .line 351
    .local v0, "arg":Ljava/lang/Object;
    :goto_10
    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 352
    .local v5, "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v5}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    return-object v6

    .line 395
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    :pswitch_c
    array-length v0, v9

    if-ge v0, v11, :cond_31

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_11

    :cond_31
    aget-object v0, v9, v15

    .line 396
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_11
    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 397
    .restart local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v5}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v6

    .line 398
    .local v6, "ids":[Ljava/lang/Object;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_12
    array-length v11, v6

    if-ge v7, v11, :cond_32

    .line 399
    aget-object v11, v6, v7

    invoke-static {v11}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v6, v7

    .line 398
    add-int/lit8 v7, v7, 0x1

    goto :goto_12

    .line 401
    .end local v7    # "i":I
    :cond_32
    invoke-virtual {v2, v3, v6}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    return-object v7

    .line 485
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "ids":[Ljava/lang/Object;
    :pswitch_d
    array-length v0, v9

    if-ge v0, v11, :cond_33

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_13

    :cond_33
    aget-object v0, v9, v15

    .line 486
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_13
    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 487
    .local v5, "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v5}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v6

    .line 488
    .local v6, "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v6, v11, v15}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v7

    .line 489
    .local v7, "ids":[Ljava/lang/Object;
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_14
    array-length v12, v7

    if-ge v11, v12, :cond_34

    .line 490
    aget-object v12, v7, v11

    invoke-static {v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v7, v11

    .line 489
    add-int/lit8 v11, v11, 0x1

    goto :goto_14

    .line 492
    .end local v11    # "i":I
    :cond_34
    invoke-virtual {v2, v3, v7}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    return-object v11

    .line 510
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v7    # "ids":[Ljava/lang/Object;
    :pswitch_e
    array-length v0, v9

    if-ge v0, v11, :cond_35

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_15

    :cond_35
    aget-object v0, v9, v15

    .line 514
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_15
    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 515
    .restart local v5    # "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v5}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v6

    .line 516
    .restart local v6    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    array-length v7, v9

    if-ge v7, v14, :cond_36

    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_16

    :cond_36
    aget-object v7, v9, v11

    .line 517
    .local v7, "nameArg":Ljava/lang/Object;
    :goto_16
    invoke-virtual {v6, v2, v7}, Lorg/mozilla/javascript/ScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v11

    .line 518
    .local v11, "desc":Lorg/mozilla/javascript/Scriptable;
    if-nez v11, :cond_37

    sget-object v12, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_17

    :cond_37
    move-object v12, v11

    :goto_17
    return-object v12

    .line 522
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v7    # "nameArg":Ljava/lang/Object;
    .end local v11    # "desc":Lorg/mozilla/javascript/Scriptable;
    :pswitch_f
    array-length v0, v9

    if-ge v0, v11, :cond_38

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_18

    :cond_38
    aget-object v0, v9, v15

    .line 523
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_18
    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 524
    .restart local v5    # "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v5}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v6

    .line 526
    .restart local v6    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual/range {p2 .. p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/ScriptableObject;

    .line 527
    .local v7, "descs":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v6, v11, v11}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v11

    array-length v12, v11

    :goto_19
    if-ge v15, v12, :cond_3c

    aget-object v13, v11, v15

    .line 528
    .local v13, "key":Ljava/lang/Object;
    invoke-virtual {v6, v2, v13}, Lorg/mozilla/javascript/ScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v14

    .line 529
    .local v14, "desc":Lorg/mozilla/javascript/Scriptable;
    if-nez v14, :cond_39

    .line 530
    move-object/from16 v16, v0

    goto :goto_1a

    .line 531
    :cond_39
    move-object/from16 v16, v0

    .end local v0    # "arg":Ljava/lang/Object;
    .local v16, "arg":Ljava/lang/Object;
    instance-of v0, v13, Lorg/mozilla/javascript/Symbol;

    if-eqz v0, :cond_3a

    .line 532
    move-object v0, v13

    check-cast v0, Lorg/mozilla/javascript/Symbol;

    invoke-virtual {v7, v0, v7, v14}, Lorg/mozilla/javascript/ScriptableObject;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_1a

    .line 533
    :cond_3a
    instance-of v0, v13, Ljava/lang/Integer;

    if-eqz v0, :cond_3b

    .line 534
    move-object v0, v13

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v7, v0, v7, v14}, Lorg/mozilla/javascript/ScriptableObject;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_1a

    .line 536
    :cond_3b
    invoke-static {v13}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0, v7, v14}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 527
    .end local v13    # "key":Ljava/lang/Object;
    .end local v14    # "desc":Lorg/mozilla/javascript/Scriptable;
    :goto_1a
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v16

    goto :goto_19

    .line 539
    .end local v16    # "arg":Ljava/lang/Object;
    .restart local v0    # "arg":Ljava/lang/Object;
    :cond_3c
    return-object v7

    .line 543
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v7    # "descs":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_10
    array-length v0, v9

    if-ge v0, v11, :cond_3d

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1b

    :cond_3d
    aget-object v0, v9, v15

    .line 544
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_1b
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v5

    .line 545
    .local v5, "obj":Lorg/mozilla/javascript/ScriptableObject;
    array-length v6, v9

    if-ge v6, v14, :cond_3e

    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1c

    :cond_3e
    aget-object v6, v9, v11

    .line 546
    .local v6, "name":Ljava/lang/Object;
    :goto_1c
    array-length v7, v9

    const/4 v11, 0x3

    if-ge v7, v11, :cond_3f

    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1d

    :cond_3f
    aget-object v7, v9, v14

    .line 547
    .local v7, "descArg":Ljava/lang/Object;
    :goto_1d
    invoke-static {v7}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v11

    .line 548
    .local v11, "desc":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v5, v2, v6, v11}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)Z

    .line 549
    return-object v5

    .line 553
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v6    # "name":Ljava/lang/Object;
    .end local v7    # "descArg":Ljava/lang/Object;
    .end local v11    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_11
    array-length v0, v9

    if-ge v0, v11, :cond_40

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1e

    :cond_40
    aget-object v0, v9, v15

    .line 554
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_1e
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v5

    if-lt v5, v13, :cond_41

    instance-of v5, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v5, :cond_41

    .line 556
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v5

    .line 559
    :cond_41
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v5

    .line 560
    .restart local v5    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v5}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    return-object v6

    .line 564
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_12
    array-length v0, v9

    if-ge v0, v11, :cond_42

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_1f

    :cond_42
    aget-object v0, v9, v15

    .line 565
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_1f
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v5

    if-lt v5, v13, :cond_43

    instance-of v5, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v5, :cond_43

    .line 567
    return-object v0

    .line 570
    :cond_43
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v5

    .line 571
    .restart local v5    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v5}, Lorg/mozilla/javascript/ScriptableObject;->preventExtensions()Z

    move-result v6

    if-eqz v6, :cond_44

    .line 574
    return-object v5

    .line 572
    :cond_44
    const-string v6, "Object.preventExtensions is not allowed"

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6

    .line 578
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_13
    array-length v0, v9

    if-ge v0, v11, :cond_45

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_20

    :cond_45
    aget-object v0, v9, v15

    .line 579
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_20
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v5

    .line 580
    .restart local v5    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    array-length v6, v9

    if-ge v6, v14, :cond_46

    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_21

    :cond_46
    aget-object v6, v9, v11

    .line 581
    .local v6, "propsObj":Ljava/lang/Object;
    :goto_21
    invoke-static {v6, v3}, Lorg/mozilla/javascript/Context;->toObject(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 582
    .local v7, "props":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v7}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v11

    invoke-virtual {v5, v2, v11}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperties(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 583
    return-object v5

    .line 587
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v6    # "propsObj":Ljava/lang/Object;
    .end local v7    # "props":Lorg/mozilla/javascript/Scriptable;
    :pswitch_14
    array-length v0, v9

    if-ge v0, v11, :cond_47

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_22

    :cond_47
    aget-object v0, v9, v15

    .line 588
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_22
    if-nez v0, :cond_48

    goto :goto_23

    :cond_48
    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    move-object/from16 v16, v5

    :goto_23
    move-object/from16 v5, v16

    .line 590
    .local v5, "obj":Lorg/mozilla/javascript/Scriptable;
    new-instance v6, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v6}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 591
    .local v6, "newObject":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v6, v3}, Lorg/mozilla/javascript/ScriptableObject;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 592
    invoke-virtual {v6, v5}, Lorg/mozilla/javascript/ScriptableObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 594
    array-length v7, v9

    if-le v7, v11, :cond_49

    aget-object v7, v9, v11

    invoke-static {v7}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_49

    .line 595
    aget-object v7, v9, v11

    invoke-static {v7, v3}, Lorg/mozilla/javascript/Context;->toObject(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 596
    .restart local v7    # "props":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v7}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v11

    invoke-virtual {v6, v2, v11}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperties(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 599
    .end local v7    # "props":Lorg/mozilla/javascript/Scriptable;
    :cond_49
    return-object v6

    .line 603
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "newObject":Lorg/mozilla/javascript/ScriptableObject;
    :pswitch_15
    array-length v0, v9

    if-ge v0, v11, :cond_4a

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_24

    :cond_4a
    aget-object v0, v9, v15

    .line 604
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_24
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v5

    if-lt v5, v13, :cond_4b

    instance-of v5, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v5, :cond_4b

    .line 606
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v5

    .line 609
    :cond_4b
    sget-object v5, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->SEALED:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    invoke-static {v2, v0, v5}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->testIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    return-object v5

    .line 614
    .end local v0    # "arg":Ljava/lang/Object;
    :pswitch_16
    array-length v0, v9

    if-ge v0, v11, :cond_4c

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_25

    :cond_4c
    aget-object v0, v9, v15

    .line 615
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_25
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v5

    if-lt v5, v13, :cond_4d

    instance-of v5, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v5, :cond_4d

    .line 617
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v5

    .line 620
    :cond_4d
    sget-object v5, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->FROZEN:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    invoke-static {v2, v0, v5}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->testIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    return-object v5

    .line 625
    .end local v0    # "arg":Ljava/lang/Object;
    :pswitch_17
    array-length v0, v9

    if-ge v0, v11, :cond_4e

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_26

    :cond_4e
    aget-object v0, v9, v15

    .line 626
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_26
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v5

    if-lt v5, v13, :cond_4f

    instance-of v5, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v5, :cond_4f

    .line 628
    return-object v0

    .line 631
    :cond_4f
    sget-object v5, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->SEALED:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    .line 632
    invoke-static {v2, v0, v5}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->setIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z

    move-result v5

    .line 634
    .local v5, "status":Z
    if-eqz v5, :cond_50

    .line 637
    return-object v0

    .line 635
    :cond_50
    const-string v6, "Object is not sealable"

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6

    .line 641
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "status":Z
    :pswitch_18
    array-length v0, v9

    if-ge v0, v11, :cond_51

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_27

    :cond_51
    aget-object v0, v9, v15

    .line 642
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_27
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v5

    if-lt v5, v13, :cond_52

    instance-of v5, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v5, :cond_52

    .line 644
    return-object v0

    .line 647
    :cond_52
    sget-object v5, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;->FROZEN:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;

    .line 648
    invoke-static {v2, v0, v5}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->setIntegrityLevel(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$INTEGRITY_LEVEL;)Z

    move-result v5

    .line 650
    .restart local v5    # "status":Z
    if-eqz v5, :cond_53

    .line 654
    return-object v0

    .line 651
    :cond_53
    const-string v6, "Object is not freezable"

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6

    .line 496
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "status":Z
    :pswitch_19
    array-length v0, v9

    if-ge v0, v11, :cond_54

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_28

    :cond_54
    aget-object v0, v9, v15

    .line 497
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_28
    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 498
    .local v5, "s":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v5}, Lorg/mozilla/javascript/NativeObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v6

    .line 499
    .local v6, "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v6, v11, v11}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v7

    .line 500
    .local v7, "ids":[Ljava/lang/Object;
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 501
    .local v11, "syms":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    array-length v12, v7

    :goto_29
    if-ge v15, v12, :cond_56

    aget-object v13, v7, v15

    .line 502
    .local v13, "o":Ljava/lang/Object;
    instance-of v14, v13, Lorg/mozilla/javascript/Symbol;

    if-eqz v14, :cond_55

    .line 503
    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 501
    .end local v13    # "o":Ljava/lang/Object;
    :cond_55
    add-int/lit8 v15, v15, 0x1

    goto :goto_29

    .line 506
    :cond_56
    invoke-virtual {v11}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v2, v3, v12}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    return-object v12

    .line 660
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "s":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    .end local v7    # "ids":[Ljava/lang/Object;
    .end local v11    # "syms":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :pswitch_1a
    array-length v0, v9

    if-lez v0, :cond_57

    .line 661
    aget-object v0, v9, v15

    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .local v0, "targetObj":Lorg/mozilla/javascript/Scriptable;
    goto :goto_2a

    .line 663
    .end local v0    # "targetObj":Lorg/mozilla/javascript/Scriptable;
    :cond_57
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 665
    .restart local v0    # "targetObj":Lorg/mozilla/javascript/Scriptable;
    :goto_2a
    const/4 v5, 0x1

    .local v5, "i":I
    :goto_2b
    array-length v6, v9

    if-ge v5, v6, :cond_5f

    .line 666
    aget-object v6, v9, v5

    if-eqz v6, :cond_5e

    aget-object v6, v9, v5

    invoke-static {v6}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_58

    .line 667
    move/from16 v16, v5

    move/from16 v17, v15

    goto/16 :goto_2f

    .line 669
    :cond_58
    aget-object v6, v9, v5

    invoke-static {v2, v3, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 670
    .local v6, "sourceObj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v6}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v7

    .line 671
    .restart local v7    # "ids":[Ljava/lang/Object;
    array-length v12, v7

    move v13, v15

    :goto_2c
    if-ge v13, v12, :cond_5d

    aget-object v14, v7, v13

    .line 672
    .local v14, "key":Ljava/lang/Object;
    move/from16 v17, v15

    instance-of v15, v14, Ljava/lang/Integer;

    if-eqz v15, :cond_5b

    .line 673
    move-object v15, v14

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 674
    .local v15, "intId":I
    invoke-interface {v6, v15, v6}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v16

    if-eqz v16, :cond_5a

    .line 675
    invoke-direct {v1, v15, v6}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(ILjava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_59

    .line 676
    move/from16 v16, v5

    .end local v5    # "i":I
    .local v16, "i":I
    invoke-interface {v6, v15, v6}, Lorg/mozilla/javascript/Scriptable;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    .line 677
    .local v5, "val":Ljava/lang/Object;
    invoke-static {v2, v0, v15, v5, v11}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->put(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;Z)V

    goto :goto_2d

    .line 675
    .end local v16    # "i":I
    .local v5, "i":I
    :cond_59
    move/from16 v16, v5

    .end local v5    # "i":I
    .restart local v16    # "i":I
    goto :goto_2d

    .line 674
    .end local v16    # "i":I
    .restart local v5    # "i":I
    :cond_5a
    move/from16 v16, v5

    .line 680
    .end local v5    # "i":I
    .end local v15    # "intId":I
    .restart local v16    # "i":I
    :goto_2d
    goto :goto_2e

    .line 681
    .end local v16    # "i":I
    .restart local v5    # "i":I
    :cond_5b
    move/from16 v16, v5

    .end local v5    # "i":I
    .restart local v16    # "i":I
    invoke-static {v14}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 682
    .local v5, "stringId":Ljava/lang/String;
    invoke-interface {v6, v5, v6}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v15

    if-eqz v15, :cond_5c

    .line 683
    invoke-direct {v1, v5, v6}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_5c

    .line 684
    invoke-interface {v6, v5, v6}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v15

    .line 685
    .local v15, "val":Ljava/lang/Object;
    invoke-static {v2, v0, v5, v15, v11}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->put(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 671
    .end local v5    # "stringId":Ljava/lang/String;
    .end local v14    # "key":Ljava/lang/Object;
    .end local v15    # "val":Ljava/lang/Object;
    :cond_5c
    :goto_2e
    add-int/lit8 v13, v13, 0x1

    move/from16 v5, v16

    move/from16 v15, v17

    goto :goto_2c

    .end local v16    # "i":I
    .local v5, "i":I
    :cond_5d
    move/from16 v16, v5

    move/from16 v17, v15

    .end local v5    # "i":I
    .restart local v16    # "i":I
    goto :goto_2f

    .line 666
    .end local v6    # "sourceObj":Lorg/mozilla/javascript/Scriptable;
    .end local v7    # "ids":[Ljava/lang/Object;
    .end local v16    # "i":I
    .restart local v5    # "i":I
    :cond_5e
    move/from16 v16, v5

    move/from16 v17, v15

    .line 665
    .end local v5    # "i":I
    .restart local v16    # "i":I
    :goto_2f
    add-int/lit8 v5, v16, 0x1

    move/from16 v15, v17

    .end local v16    # "i":I
    .restart local v5    # "i":I
    goto :goto_2b

    .line 691
    .end local v5    # "i":I
    :cond_5f
    return-object v0

    .line 696
    .end local v0    # "targetObj":Lorg/mozilla/javascript/Scriptable;
    :pswitch_1b
    move/from16 v17, v15

    array-length v0, v9

    if-ge v0, v11, :cond_60

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_30

    :cond_60
    aget-object v0, v9, v17

    .line 697
    .local v0, "a1":Ljava/lang/Object;
    :goto_30
    array-length v5, v9

    if-ge v5, v14, :cond_61

    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_31

    :cond_61
    aget-object v5, v9, v11

    .line 698
    .local v5, "a2":Ljava/lang/Object;
    :goto_31
    invoke-static {v0, v5}, Lorg/mozilla/javascript/ScriptRuntime;->same(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v6

    return-object v6

    .line 356
    .end local v0    # "a1":Ljava/lang/Object;
    .end local v5    # "a2":Ljava/lang/Object;
    :pswitch_1c
    move/from16 v17, v15

    array-length v0, v9

    if-lt v0, v14, :cond_69

    .line 363
    aget-object v0, v9, v11

    if-nez v0, :cond_62

    move-object/from16 v11, v16

    goto :goto_32

    :cond_62
    aget-object v0, v9, v11

    invoke-static {v0}, Lorg/mozilla/javascript/NativeObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    .line 364
    .local v11, "proto":Lorg/mozilla/javascript/Scriptable;
    :goto_32
    instance-of v0, v11, Lorg/mozilla/javascript/Symbol;

    if-nez v0, :cond_68

    .line 369
    aget-object v0, v9, v17

    .line 370
    .local v0, "arg0":Ljava/lang/Object;
    invoke-virtual {v2}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v5

    if-lt v5, v13, :cond_63

    .line 371
    invoke-static {v2, v0, v4}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    .line 373
    :cond_63
    instance-of v5, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v5, :cond_64

    .line 374
    return-object v0

    .line 376
    :cond_64
    move-object v5, v0

    check-cast v5, Lorg/mozilla/javascript/ScriptableObject;

    .line 377
    .local v5, "obj":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v5}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v6

    if-eqz v6, :cond_67

    .line 382
    move-object v6, v11

    .line 383
    .local v6, "prototypeProto":Lorg/mozilla/javascript/Scriptable;
    :goto_33
    if-eqz v6, :cond_66

    .line 384
    if-eq v6, v5, :cond_65

    .line 388
    invoke-interface {v6}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    goto :goto_33

    .line 385
    :cond_65
    nop

    .line 386
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    .line 385
    const-string v12, "msg.object.cyclic.prototype"

    invoke-static {v12, v7}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v7

    throw v7

    .line 390
    :cond_66
    invoke-virtual {v5, v11}, Lorg/mozilla/javascript/ScriptableObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 391
    return-object v5

    .line 378
    .end local v6    # "prototypeProto":Lorg/mozilla/javascript/Scriptable;
    :cond_67
    const-string v6, "msg.not.extensible"

    move/from16 v7, v17

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6

    .line 365
    .end local v0    # "arg0":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/ScriptableObject;
    :cond_68
    nop

    .line 366
    invoke-static {v11}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 365
    const-string v5, "msg.arg.not.object"

    invoke-static {v5, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 357
    .end local v11    # "proto":Lorg/mozilla/javascript/Scriptable;
    :cond_69
    array-length v0, v9

    .line 361
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Object.setPrototypeOf"

    const-string v6, "2"

    filled-new-array {v5, v6, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 357
    const-string v5, "msg.method.missing.parameter"

    invoke-static {v5, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 406
    :pswitch_1d
    array-length v0, v9

    if-ge v0, v11, :cond_6a

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_34

    :cond_6a
    const/16 v17, 0x0

    aget-object v0, v9, v17

    .line 407
    .local v0, "arg":Ljava/lang/Object;
    :goto_34
    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 408
    .local v5, "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v5}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v6

    .line 409
    .local v6, "ids":[Ljava/lang/Object;
    const/4 v7, 0x0

    .line 410
    .local v7, "j":I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_35
    array-length v12, v6

    if-ge v11, v12, :cond_6e

    .line 411
    aget-object v12, v6, v11

    instance-of v12, v12, Ljava/lang/Integer;

    if-eqz v12, :cond_6c

    .line 412
    aget-object v12, v6, v11

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 413
    .local v12, "intId":I
    invoke-interface {v5, v12, v5}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v13

    if-eqz v13, :cond_6b

    invoke-direct {v1, v12, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(ILjava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6b

    .line 414
    aget-object v13, v6, v11

    invoke-static {v13}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    .line 415
    .local v13, "stringId":Ljava/lang/String;
    invoke-interface {v5, v12, v5}, Lorg/mozilla/javascript/Scriptable;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v14

    .line 416
    .local v14, "entry":[Ljava/lang/Object;
    add-int/lit8 v15, v7, 0x1

    .end local v7    # "j":I
    .local v15, "j":I
    invoke-virtual {v2, v3, v14}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v16

    aput-object v16, v6, v7

    move v7, v15

    .line 418
    .end local v12    # "intId":I
    .end local v13    # "stringId":Ljava/lang/String;
    .end local v14    # "entry":[Ljava/lang/Object;
    .end local v15    # "j":I
    .restart local v7    # "j":I
    :cond_6b
    goto :goto_36

    .line 419
    :cond_6c
    aget-object v12, v6, v11

    invoke-static {v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 420
    .local v12, "stringId":Ljava/lang/String;
    invoke-interface {v5, v12, v5}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v13

    if-eqz v13, :cond_6d

    invoke-direct {v1, v12, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6d

    .line 421
    invoke-interface {v5, v12, v5}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v13

    filled-new-array {v12, v13}, [Ljava/lang/Object;

    move-result-object v13

    .line 422
    .local v13, "entry":[Ljava/lang/Object;
    add-int/lit8 v14, v7, 0x1

    .end local v7    # "j":I
    .local v14, "j":I
    invoke-virtual {v2, v3, v13}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v15

    aput-object v15, v6, v7

    move v7, v14

    .line 410
    .end local v12    # "stringId":Ljava/lang/String;
    .end local v13    # "entry":[Ljava/lang/Object;
    .end local v14    # "j":I
    .restart local v7    # "j":I
    :cond_6d
    :goto_36
    add-int/lit8 v11, v11, 0x1

    goto :goto_35

    .line 426
    .end local v11    # "i":I
    :cond_6e
    array-length v11, v6

    if-eq v7, v11, :cond_6f

    .line 427
    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    .line 429
    :cond_6f
    invoke-virtual {v2, v3, v6}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    return-object v11

    .line 433
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "ids":[Ljava/lang/Object;
    .end local v7    # "j":I
    :pswitch_1e
    array-length v0, v9

    if-ge v0, v11, :cond_70

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_37

    :cond_70
    const/16 v17, 0x0

    aget-object v0, v9, v17

    .line 434
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_37
    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 435
    invoke-virtual/range {p2 .. p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 436
    .restart local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    new-instance v6, Lorg/mozilla/javascript/NativeObject$$ExternalSyntheticLambda0;

    invoke-direct {v6, v5}, Lorg/mozilla/javascript/NativeObject$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/Scriptable;)V

    invoke-static {v2, v3, v0, v6}, Lorg/mozilla/javascript/ScriptRuntime;->loadFromIterable(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/util/function/BiConsumer;)Z

    .line 450
    return-object v5

    .line 454
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    :pswitch_1f
    array-length v0, v9

    if-ge v0, v11, :cond_71

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_38

    :cond_71
    const/16 v17, 0x0

    aget-object v0, v9, v17

    .line 455
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_38
    invoke-static {v2, v3, v0}, Lorg/mozilla/javascript/NativeObject;->getCompatibleObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 456
    .restart local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v5}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v6

    .line 457
    .restart local v6    # "ids":[Ljava/lang/Object;
    const/4 v7, 0x0

    .line 458
    .restart local v7    # "j":I
    const/4 v11, 0x0

    .restart local v11    # "i":I
    :goto_39
    array-length v12, v6

    if-ge v11, v12, :cond_75

    .line 459
    aget-object v12, v6, v11

    instance-of v12, v12, Ljava/lang/Integer;

    if-eqz v12, :cond_73

    .line 460
    aget-object v12, v6, v11

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 461
    .local v12, "intId":I
    invoke-interface {v5, v12, v5}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v13

    if-eqz v13, :cond_72

    invoke-direct {v1, v12, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(ILjava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_72

    .line 462
    add-int/lit8 v13, v7, 0x1

    .end local v7    # "j":I
    .local v13, "j":I
    invoke-interface {v5, v12, v5}, Lorg/mozilla/javascript/Scriptable;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v14

    aput-object v14, v6, v7

    move v7, v13

    .line 464
    .end local v12    # "intId":I
    .end local v13    # "j":I
    .restart local v7    # "j":I
    :cond_72
    goto :goto_3a

    .line 465
    :cond_73
    aget-object v12, v6, v11

    invoke-static {v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 467
    .local v12, "stringId":Ljava/lang/String;
    invoke-interface {v5, v12, v5}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v13

    if-eqz v13, :cond_74

    invoke-direct {v1, v12, v5}, Lorg/mozilla/javascript/NativeObject;->isEnumerable(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_74

    .line 468
    add-int/lit8 v13, v7, 0x1

    .end local v7    # "j":I
    .restart local v13    # "j":I
    invoke-interface {v5, v12, v5}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v14

    aput-object v14, v6, v7

    move v7, v13

    .line 458
    .end local v12    # "stringId":Ljava/lang/String;
    .end local v13    # "j":I
    .restart local v7    # "j":I
    :cond_74
    :goto_3a
    add-int/lit8 v11, v11, 0x1

    goto :goto_39

    .line 472
    .end local v11    # "i":I
    :cond_75
    array-length v11, v6

    if-eq v7, v11, :cond_76

    .line 473
    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    .line 475
    :cond_76
    invoke-virtual {v2, v3, v6}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    return-object v11

    .line 479
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "ids":[Ljava/lang/Object;
    .end local v7    # "j":I
    :pswitch_20
    array-length v0, v9

    if-ge v0, v11, :cond_77

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_3b

    :cond_77
    const/16 v17, 0x0

    aget-object v0, v9, v17

    .line 480
    .restart local v0    # "arg":Ljava/lang/Object;
    :goto_3b
    array-length v5, v9

    if-ge v5, v14, :cond_78

    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_3c

    :cond_78
    aget-object v5, v9, v11

    .line 481
    .local v5, "propertyName":Ljava/lang/Object;
    :goto_3c
    invoke-static {v2, v0, v5}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->hasOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    return-object v6

    .line 703
    .end local v0    # "arg":Ljava/lang/Object;
    .end local v5    # "propertyName":Ljava/lang/Object;
    :pswitch_21
    array-length v0, v9

    if-ge v0, v11, :cond_79

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_3d

    :cond_79
    const/16 v17, 0x0

    aget-object v0, v9, v17

    :goto_3d
    move-object v5, v0

    .line 704
    .local v5, "items":Ljava/lang/Object;
    array-length v0, v9

    if-ge v0, v14, :cond_7a

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_3e

    :cond_7a
    aget-object v0, v9, v11

    :goto_3e
    move-object v6, v0

    .line 706
    .local v6, "callback":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;->PROPERTY:Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;

    .line 707
    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->groupBy(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/AbstractEcmaObjectOperations$KEY_COERCION;)Ljava/util/Map;

    move-result-object v0

    .line 715
    .local v0, "groups":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/util/List<Ljava/lang/Object;>;>;"
    invoke-virtual/range {p2 .. p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/NativeObject;

    .line 716
    .local v4, "obj":Lorg/mozilla/javascript/NativeObject;
    move-object/from16 v7, v16

    invoke-virtual {v4, v7}, Lorg/mozilla/javascript/NativeObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 718
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3f
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .line 719
    .local v11, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Object;Ljava/util/List<Ljava/lang/Object;>;>;"
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v2, v3, v12}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    .line 721
    .local v12, "elements":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual/range {p2 .. p3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v13

    check-cast v13, Lorg/mozilla/javascript/ScriptableObject;

    .line 722
    .local v13, "desc":Lorg/mozilla/javascript/ScriptableObject;
    const-string v14, "enumerable"

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v13, v14, v13, v15}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 723
    const-string v14, "configurable"

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v13, v14, v13, v15}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 724
    const-string/jumbo v14, "value"

    invoke-virtual {v13, v14, v13, v12}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 726
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v4, v2, v14, v13}, Lorg/mozilla/javascript/NativeObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)Z

    .line 727
    .end local v11    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Object;Ljava/util/List<Ljava/lang/Object;>;>;"
    .end local v12    # "elements":Lorg/mozilla/javascript/Scriptable;
    .end local v13    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    goto :goto_3f

    .line 729
    :cond_7b
    return-object v4

    :pswitch_data_0
    .packed-switch -0x17
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 12
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 50
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v4, "getPrototypeOf"

    const/4 v5, 0x1

    const/4 v3, -0x1

    move-object v0, p0

    move-object v1, p1

    .end local p1    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .local v1, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 51
    move-object v7, v1

    .end local v1    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .local v7, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object p1

    iget p1, p1, Lorg/mozilla/javascript/Context;->version:I

    const/16 v0, 0xc8

    if-lt p1, v0, :cond_0

    .line 52
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "setPrototypeOf"

    const/4 v11, 0x2

    const/16 v9, -0x12

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 54
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "entries"

    const/4 v11, 0x1

    const/16 v9, -0x13

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 55
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "fromEntries"

    const/16 v9, -0x14

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 56
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "values"

    const/16 v9, -0x15

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 57
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "hasOwn"

    const/16 v9, -0x16

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 59
    :cond_0
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "keys"

    const/4 v11, 0x1

    const/4 v9, -0x2

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 60
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "getOwnPropertyNames"

    const/4 v9, -0x3

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 62
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "getOwnPropertySymbols"

    const/16 v9, -0xf

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 64
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "getOwnPropertyDescriptor"

    const/4 v11, 0x2

    const/4 v9, -0x4

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 70
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "getOwnPropertyDescriptors"

    const/4 v11, 0x1

    const/4 v9, -0x5

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 76
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "defineProperty"

    const/4 v11, 0x3

    const/4 v9, -0x6

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 77
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "isExtensible"

    const/4 v11, 0x1

    const/4 v9, -0x7

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 78
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "preventExtensions"

    const/4 v9, -0x8

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 80
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "defineProperties"

    const/4 v11, 0x2

    const/16 v9, -0x9

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 82
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "create"

    const/16 v9, -0xa

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 83
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "isSealed"

    const/4 v11, 0x1

    const/16 v9, -0xb

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 84
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "isFrozen"

    const/16 v9, -0xc

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 85
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "seal"

    const/16 v9, -0xd

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 86
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "freeze"

    const/16 v9, -0xe

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 87
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "assign"

    const/4 v11, 0x2

    const/16 v9, -0x10

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 88
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "is"

    const/16 v9, -0x11

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 89
    sget-object v8, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    const-string v10, "groupBy"

    const/16 v9, -0x17

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeObject;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 90
    invoke-super {p0, v7}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 91
    return-void
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 1012
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "__defineGetter__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "__defineSetter__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "__lookupGetter__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto :goto_1

    :sswitch_3
    const-string v0, "__lookupSetter__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto :goto_1

    :sswitch_4
    const-string/jumbo v0, "valueOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_5
    const-string/jumbo v0, "propertyIsEnumerable"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_6
    const-string v0, "isPrototypeOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_7
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_8
    const-string/jumbo v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_9
    const-string/jumbo v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_a
    const-string v0, "hasOwnProperty"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_b
    const-string/jumbo v0, "toLocaleString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 1050
    const/4 v0, 0x0

    .local v0, "id":I
    goto :goto_2

    .line 1047
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0xc

    .line 1048
    .restart local v0    # "id":I
    goto :goto_2

    .line 1044
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0xb

    .line 1045
    .restart local v0    # "id":I
    goto :goto_2

    .line 1041
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0xa

    .line 1042
    .restart local v0    # "id":I
    goto :goto_2

    .line 1038
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0x9

    .line 1039
    .restart local v0    # "id":I
    goto :goto_2

    .line 1035
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x8

    .line 1036
    .restart local v0    # "id":I
    goto :goto_2

    .line 1032
    .end local v0    # "id":I
    :pswitch_5
    const/4 v0, 0x7

    .line 1033
    .restart local v0    # "id":I
    goto :goto_2

    .line 1029
    .end local v0    # "id":I
    :pswitch_6
    const/4 v0, 0x6

    .line 1030
    .restart local v0    # "id":I
    goto :goto_2

    .line 1026
    .end local v0    # "id":I
    :pswitch_7
    const/4 v0, 0x5

    .line 1027
    .restart local v0    # "id":I
    goto :goto_2

    .line 1023
    .end local v0    # "id":I
    :pswitch_8
    const/4 v0, 0x4

    .line 1024
    .restart local v0    # "id":I
    goto :goto_2

    .line 1020
    .end local v0    # "id":I
    :pswitch_9
    const/4 v0, 0x3

    .line 1021
    .restart local v0    # "id":I
    goto :goto_2

    .line 1017
    .end local v0    # "id":I
    :pswitch_a
    const/4 v0, 0x2

    .line 1018
    .restart local v0    # "id":I
    goto :goto_2

    .line 1014
    .end local v0    # "id":I
    :pswitch_b
    const/4 v0, 0x1

    .line 1015
    .restart local v0    # "id":I
    nop

    .line 1053
    :goto_2
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x7866ceda -> :sswitch_b
        -0x6aaca37f -> :sswitch_a
        -0x6a2ea58a -> :sswitch_9
        -0x69e9ad94 -> :sswitch_8
        -0x5ead2806 -> :sswitch_7
        -0x4ef0f4f1 -> :sswitch_6
        -0x22bb54f9 -> :sswitch_5
        0xdce0328 -> :sswitch_4
        0x3068b019 -> :sswitch_3
        0x51da95a5 -> :sswitch_2
        0x54610f5a -> :sswitch_1
        0x75d2f4e6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 39
    const-string v0, "Object"

    return-object v0
.end method

.method protected initPrototypeId(I)V
    .locals 3
    .param p1, "id"    # I

    .line 97
    packed-switch p1, :pswitch_data_0

    .line 147
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 143
    :pswitch_0
    const/4 v0, 0x1

    .line 144
    .local v0, "arity":I
    const-string v1, "__lookupSetter__"

    .line 145
    .local v1, "s":Ljava/lang/String;
    goto :goto_0

    .line 139
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x1

    .line 140
    .restart local v0    # "arity":I
    const-string v1, "__lookupGetter__"

    .line 141
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 135
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x2

    .line 136
    .restart local v0    # "arity":I
    const-string v1, "__defineSetter__"

    .line 137
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 131
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x2

    .line 132
    .restart local v0    # "arity":I
    const-string v1, "__defineGetter__"

    .line 133
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 127
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x0

    .line 128
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toSource"

    .line 129
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 123
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v0, 0x1

    .line 124
    .restart local v0    # "arity":I
    const-string v1, "isPrototypeOf"

    .line 125
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 119
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_6
    const/4 v0, 0x1

    .line 120
    .restart local v0    # "arity":I
    const-string/jumbo v1, "propertyIsEnumerable"

    .line 121
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 115
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_7
    const/4 v0, 0x1

    .line 116
    .restart local v0    # "arity":I
    const-string v1, "hasOwnProperty"

    .line 117
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 111
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_8
    const/4 v0, 0x0

    .line 112
    .restart local v0    # "arity":I
    const-string/jumbo v1, "valueOf"

    .line 113
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 107
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_9
    const/4 v0, 0x0

    .line 108
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toLocaleString"

    .line 109
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 103
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_a
    const/4 v0, 0x0

    .line 104
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toString"

    .line 105
    .restart local v1    # "s":Ljava/lang/String;
    goto :goto_0

    .line 99
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_b
    const/4 v0, 0x1

    .line 100
    .restart local v0    # "arity":I
    const-string v1, "constructor"

    .line 101
    .restart local v1    # "s":Ljava/lang/String;
    nop

    .line 149
    :goto_0
    sget-object v2, Lorg/mozilla/javascript/NativeObject;->OBJECT_TAG:Ljava/lang/Object;

    invoke-virtual {p0, v2, p1, v1, v0}, Lorg/mozilla/javascript/NativeObject;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 150
    return-void

    :pswitch_data_0
    .packed-switch 0x1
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
.end method

.method public keySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 824
    new-instance v0, Lorg/mozilla/javascript/NativeObject$KeySet;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/NativeObject$KeySet;-><init>(Lorg/mozilla/javascript/NativeObject;)V

    return-object v0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "value"    # Ljava/lang/Object;

    .line 839
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 1
    .param p1, "m"    # Ljava/util/Map;

    .line 844
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;

    .line 813
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/NativeObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 814
    .local v0, "value":Ljava/lang/Object;
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 815
    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeObject;->delete(Ljava/lang/String;)V

    goto :goto_0

    .line 816
    :cond_0
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_1

    .line 817
    move-object v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeObject;->delete(I)V

    .line 819
    :cond_1
    :goto_0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 44
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->defaultObjectToString(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public values()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 829
    new-instance v0, Lorg/mozilla/javascript/NativeObject$ValueCollection;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/NativeObject$ValueCollection;-><init>(Lorg/mozilla/javascript/NativeObject;)V

    return-object v0
.end method
