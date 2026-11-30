.class public Lorg/mozilla/javascript/NativeArray;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeArray.java"

# interfaces
.implements Ljava/util/List;


# static fields
.field private static final ARRAY_TAG:Ljava/lang/Object;

.field private static final ConstructorId_concat:I = -0xd

.field private static final ConstructorId_every:I = -0x11

.field private static final ConstructorId_filter:I = -0x12

.field private static final ConstructorId_find:I = -0x16

.field private static final ConstructorId_findIndex:I = -0x17

.field private static final ConstructorId_findLast:I = -0x18

.field private static final ConstructorId_findLastIndex:I = -0x19

.field private static final ConstructorId_forEach:I = -0x13

.field private static final ConstructorId_from:I = -0x1e

.field private static final ConstructorId_indexOf:I = -0xf

.field private static final ConstructorId_isArray:I = -0x1c

.field private static final ConstructorId_join:I = -0x5

.field private static final ConstructorId_lastIndexOf:I = -0x10

.field private static final ConstructorId_map:I = -0x14

.field private static final ConstructorId_of:I = -0x1d

.field private static final ConstructorId_pop:I = -0x9

.field private static final ConstructorId_push:I = -0x8

.field private static final ConstructorId_reduce:I = -0x1a

.field private static final ConstructorId_reduceRight:I = -0x1b

.field private static final ConstructorId_reverse:I = -0x6

.field private static final ConstructorId_shift:I = -0xa

.field private static final ConstructorId_slice:I = -0xe

.field private static final ConstructorId_some:I = -0x15

.field private static final ConstructorId_sort:I = -0x7

.field private static final ConstructorId_splice:I = -0xc

.field private static final ConstructorId_unshift:I = -0xb

.field private static final DEFAULT_INITIAL_CAPACITY:I = 0xa

.field private static final GROW_FACTOR:D = 1.5

.field private static final Id_at:I = 0x22

.field private static final Id_concat:I = 0xd

.field private static final Id_constructor:I = 0x1

.field private static final Id_copyWithin:I = 0x21

.field private static final Id_entries:I = 0x1f

.field private static final Id_every:I = 0x11

.field private static final Id_fill:I = 0x1c

.field private static final Id_filter:I = 0x12

.field private static final Id_find:I = 0x16

.field private static final Id_findIndex:I = 0x17

.field private static final Id_findLast:I = 0x18

.field private static final Id_findLastIndex:I = 0x19

.field private static final Id_flat:I = 0x23

.field private static final Id_flatMap:I = 0x24

.field private static final Id_forEach:I = 0x13

.field private static final Id_includes:I = 0x20

.field private static final Id_indexOf:I = 0xf

.field private static final Id_join:I = 0x5

.field private static final Id_keys:I = 0x1d

.field private static final Id_lastIndexOf:I = 0x10

.field private static final Id_length:I = 0x1

.field private static final Id_map:I = 0x14

.field private static final Id_pop:I = 0x9

.field private static final Id_push:I = 0x8

.field private static final Id_reduce:I = 0x1a

.field private static final Id_reduceRight:I = 0x1b

.field private static final Id_reverse:I = 0x6

.field private static final Id_shift:I = 0xa

.field private static final Id_slice:I = 0xe

.field private static final Id_some:I = 0x15

.field private static final Id_sort:I = 0x7

.field private static final Id_splice:I = 0xc

.field private static final Id_toLocaleString:I = 0x3

.field private static final Id_toReversed:I = 0x25

.field private static final Id_toSorted:I = 0x26

.field private static final Id_toSource:I = 0x4

.field private static final Id_toSpliced:I = 0x27

.field private static final Id_toString:I = 0x2

.field private static final Id_unshift:I = 0xb

.field private static final Id_values:I = 0x1e

.field private static final Id_with:I = 0x28

.field private static final MAX_INSTANCE_ID:I = 0x1

.field private static final MAX_PRE_GROW_SIZE:I = 0x55555554

.field private static final MAX_PROTOTYPE_ID:I = 0x29

.field private static final NEGATIVE_ONE:Ljava/lang/Long;

.field private static final SymbolId_unscopables:I = 0x29

.field private static final UNSCOPABLES:[Ljava/lang/String;

.field private static maximumInitialCapacity:I = 0x0

.field private static final serialVersionUID:J = 0x65be3f5055db7c6aL


# instance fields
.field private dense:[Ljava/lang/Object;

.field private denseOnly:Z

.field private length:J

.field private lengthAttr:I

.field private transient modCount:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmodCount(Lorg/mozilla/javascript/NativeArray;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckModCount(Lorg/mozilla/javascript/NativeArray;I)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/javascript/NativeArray;->checkModCount(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 17

    .line 47
    const-string v0, "Array"

    sput-object v0, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    .line 48
    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    .line 49
    const-string/jumbo v15, "toSpliced"

    const-string/jumbo v16, "values"

    const-string v1, "at"

    const-string v2, "copyWithin"

    const-string v3, "entries"

    const-string v4, "fill"

    const-string v5, "find"

    const-string v6, "findIndex"

    const-string v7, "findLast"

    const-string v8, "findLastIndex"

    const-string v9, "flat"

    const-string v10, "flatMap"

    const-string v11, "includes"

    const-string v12, "keys"

    const-string/jumbo v13, "toReversed"

    const-string/jumbo v14, "toSorted"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/NativeArray;->UNSCOPABLES:[Ljava/lang/String;

    .line 2836
    const/16 v0, 0x2710

    sput v0, Lorg/mozilla/javascript/NativeArray;->maximumInitialCapacity:I

    return-void
.end method

.method public constructor <init>(J)V
    .locals 3
    .param p1, "lengthArg"    # J

    .line 83
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 2821
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    .line 84
    sget v0, Lorg/mozilla/javascript/NativeArray;->maximumInitialCapacity:I

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 85
    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v0, :cond_2

    .line 86
    long-to-int v0, p1

    .line 87
    .local v0, "intLength":I
    const/16 v1, 0xa

    if-ge v0, v1, :cond_1

    const/16 v0, 0xa

    .line 88
    :cond_1
    new-array v1, v0, [Ljava/lang/Object;

    iput-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 89
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 91
    .end local v0    # "intLength":I
    :cond_2
    iput-wide p1, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 92
    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;)V
    .locals 2
    .param p1, "array"    # [Ljava/lang/Object;

    .line 94
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 2821
    const/4 v0, 0x6

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    .line 95
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 96
    iput-object p1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 97
    array-length v0, p1

    int-to-long v0, v0

    iput-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 98
    return-void
.end method

.method private static callConstructorOrCreateArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;JZ)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "arg"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "length"    # J
    .param p5, "lengthAlways"    # Z

    .line 907
    const/4 v0, 0x0

    .line 909
    .local v0, "result":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, p2, Lorg/mozilla/javascript/Constructable;

    if-eqz v1, :cond_3

    .line 912
    if-nez p5, :cond_1

    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-lez v1, :cond_0

    goto :goto_0

    .line 914
    :cond_0
    :try_start_0
    sget-object v1, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    goto :goto_1

    .line 913
    :cond_1
    :goto_0
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 914
    :goto_1
    nop

    .line 915
    .local v1, "args":[Ljava/lang/Object;
    move-object v2, p2

    check-cast v2, Lorg/mozilla/javascript/Constructable;

    invoke-interface {v2, p0, p1, v1}, Lorg/mozilla/javascript/Constructable;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2
    :try_end_0
    .catch Lorg/mozilla/javascript/EcmaError; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v2

    .line 922
    .end local v1    # "args":[Ljava/lang/Object;
    goto :goto_2

    .line 916
    :catch_0
    move-exception v1

    .line 917
    .local v1, "ee":Lorg/mozilla/javascript/EcmaError;
    const-string v2, "TypeError"

    invoke-virtual {v1}, Lorg/mozilla/javascript/EcmaError;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    .line 918
    :cond_2
    throw v1

    .line 925
    .end local v1    # "ee":Lorg/mozilla/javascript/EcmaError;
    :cond_3
    :goto_2
    if-nez v0, :cond_5

    .line 927
    const-wide/32 v1, 0x7fffffff

    cmp-long v1, p3, v1

    if-lez v1, :cond_4

    const/4 v1, 0x0

    goto :goto_3

    :cond_4
    long-to-int v1, p3

    :goto_3
    invoke-virtual {p0, p1, v1}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 930
    :cond_5
    return-object v0
.end method

.method private checkModCount(I)V
    .locals 1
    .param p1, "modCount"    # I

    .line 2599
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    if-ne v0, p1, :cond_0

    .line 2602
    return-void

    .line 2600
    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method private static concatSpreadArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;J)J
    .locals 11
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "result"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "arg"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "offset"    # J

    .line 1738
    invoke-static {p0, p2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v0

    .line 1739
    .local v0, "srclen":J
    add-long v2, v0, p3

    .line 1741
    .local v2, "newlen":J
    long-to-double v4, v2

    const-wide v6, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v4, v4, v6

    if-gtz v4, :cond_3

    .line 1746
    const-wide/32 v4, 0x7fffffff

    cmp-long v4, v2, v4

    if-gtz v4, :cond_0

    instance-of v4, p1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v4, :cond_0

    .line 1747
    move-object v4, p1

    check-cast v4, Lorg/mozilla/javascript/NativeArray;

    .line 1748
    .local v4, "denseResult":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v5, v4, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v5, :cond_0

    instance-of v5, p2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v5, :cond_0

    .line 1749
    move-object v5, p2

    check-cast v5, Lorg/mozilla/javascript/NativeArray;

    .line 1750
    .local v5, "denseArg":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v6, v5, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v6, :cond_0

    .line 1752
    long-to-int v6, v2

    invoke-direct {v4, v6}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    .line 1753
    iget-object v6, v5, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v7, v4, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v8, p3

    long-to-int v9, v0

    const/4 v10, 0x0

    invoke-static {v6, v10, v7, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1755
    return-wide v2

    .line 1764
    .end local v4    # "denseResult":Lorg/mozilla/javascript/NativeArray;
    .end local v5    # "denseArg":Lorg/mozilla/javascript/NativeArray;
    :cond_0
    move-wide v4, p3

    .line 1765
    .local v4, "dstpos":J
    const-wide/16 v6, 0x0

    .local v6, "srcpos":J
    :goto_0
    cmp-long v8, v6, v0

    if-gez v8, :cond_2

    .line 1766
    invoke-static {p2, v6, v7}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v8

    .line 1767
    .local v8, "temp":Ljava/lang/Object;
    sget-object v9, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v8, v9, :cond_1

    .line 1768
    invoke-static {p0, p1, v4, v5, v8}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1765
    .end local v8    # "temp":Ljava/lang/Object;
    :cond_1
    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    add-long/2addr v4, v8

    goto :goto_0

    .line 1771
    .end local v6    # "srcpos":J
    :cond_2
    return-wide v2

    .line 1742
    .end local v4    # "dstpos":J
    :cond_3
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "msg.arraylength.too.big"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4
.end method

.method private defaultIndexPropertyDescriptor(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 5
    .param p1, "value"    # Ljava/lang/Object;

    .line 817
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 818
    .local v0, "scope":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 819
    :cond_0
    new-instance v1, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v1}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 820
    .local v1, "desc":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v2, Lorg/mozilla/javascript/TopLevel$Builtins;->Object:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v1, v0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->setBuiltinProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)V

    .line 821
    const-string/jumbo v2, "value"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 822
    const-string/jumbo v2, "writable"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 823
    const-string v2, "enumerable"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 824
    const-string v2, "configurable"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 825
    return-object v1
.end method

.method private static defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J
    .param p4, "value"    # Ljava/lang/Object;

    .line 1164
    long-to-double v0, p2

    const-wide v2, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_0

    .line 1167
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1169
    return-void

    .line 1165
    :cond_0
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arraylength.too.big"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static deleteElem(Lorg/mozilla/javascript/Scriptable;J)V
    .locals 3
    .param p0, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # J

    .line 1150
    long-to-int v0, p1

    .line 1151
    .local v0, "i":I
    int-to-long v1, v0

    cmp-long v1, v1, p1

    if-nez v1, :cond_0

    .line 1152
    invoke-interface {p0, v0}, Lorg/mozilla/javascript/Scriptable;->delete(I)V

    goto :goto_0

    .line 1154
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Lorg/mozilla/javascript/Scriptable;->delete(Ljava/lang/String;)V

    .line 1156
    :goto_0
    return-void
.end method

.method private static doConcat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;J)J
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "result"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "arg"    # Ljava/lang/Object;
    .param p4, "offset"    # J

    .line 1776
    invoke-static {p0, p1, p3}, Lorg/mozilla/javascript/NativeArray;->isConcatSpreadable(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1777
    move-object v0, p3

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    invoke-static {p0, p2, v0, p4, p5}, Lorg/mozilla/javascript/NativeArray;->concatSpreadArg(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;J)J

    move-result-wide v0

    return-wide v0

    .line 1779
    :cond_0
    invoke-static {p0, p2, p4, p5, p3}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1780
    const-wide/16 v0, 0x1

    add-long/2addr v0, p4

    return-wide v0
.end method

.method private ensureCapacity(I)Z
    .locals 6
    .param p1, "capacity"    # I

    .line 694
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-le p1, v0, :cond_1

    .line 695
    const v0, 0x55555554

    const/4 v1, 0x0

    if-le p1, v0, :cond_0

    .line 696
    iput-boolean v1, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 697
    return v1

    .line 699
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    int-to-double v2, v0

    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v2, v4

    double-to-int v0, v2

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 700
    new-array v0, p1, [Ljava/lang/Object;

    .line 701
    .local v0, "newDense":[Ljava/lang/Object;
    iget-object v2, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v3, v3

    invoke-static {v2, v1, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 702
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v1, v1

    array-length v2, v0

    sget-object v3, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    invoke-static {v0, v1, v2, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    .line 703
    iput-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 705
    .end local v0    # "newDense":[Ljava/lang/Object;
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private static flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;D)Lorg/mozilla/javascript/Scriptable;
    .locals 20
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "source"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "depth"    # D

    .line 2134
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v3

    .line 2137
    .local v3, "length":J
    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 2138
    .local v5, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v6, 0x0

    .line 2139
    .local v6, "j":J
    const-wide/16 v8, 0x0

    .local v8, "i":J
    :goto_0
    cmp-long v10, v8, v3

    if-gez v10, :cond_3

    .line 2140
    invoke-static {v2, v8, v9}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v10

    .line 2141
    .local v10, "elem":Ljava/lang/Object;
    sget-object v11, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v10, v11, :cond_0

    .line 2142
    const-wide/16 v16, 0x1

    goto :goto_2

    .line 2144
    :cond_0
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    cmpl-double v11, p3, v14

    if-ltz v11, :cond_2

    invoke-static {v10}, Lorg/mozilla/javascript/NativeArray;->js_isArray(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 2145
    move-object v11, v10

    check-cast v11, Lorg/mozilla/javascript/Scriptable;

    sub-double v14, p3, v14

    invoke-static {v0, v1, v11, v14, v15}, Lorg/mozilla/javascript/NativeArray;->flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;D)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    .line 2146
    .local v11, "arr":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v11}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v14

    .line 2147
    .local v14, "arrLength":J
    const-wide/16 v16, 0x0

    move-wide/from16 v12, v16

    const-wide/16 v16, 0x1

    .local v12, "k":J
    :goto_1
    cmp-long v18, v12, v14

    if-gez v18, :cond_1

    .line 2148
    invoke-static {v11, v12, v13}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 2149
    .local v1, "temp":Ljava/lang/Object;
    add-long v18, v6, v16

    .end local v6    # "j":J
    .local v18, "j":J
    invoke-static {v0, v5, v6, v7, v1}, Lorg/mozilla/javascript/NativeArray;->defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2147
    .end local v1    # "temp":Ljava/lang/Object;
    add-long v12, v12, v16

    move-object/from16 v1, p1

    move-wide/from16 v6, v18

    goto :goto_1

    .line 2151
    .end local v11    # "arr":Lorg/mozilla/javascript/Scriptable;
    .end local v12    # "k":J
    .end local v14    # "arrLength":J
    .end local v18    # "j":J
    .restart local v6    # "j":J
    :cond_1
    goto :goto_2

    .line 2144
    :cond_2
    const-wide/16 v16, 0x1

    .line 2152
    add-long v12, v6, v16

    .end local v6    # "j":J
    .local v12, "j":J
    invoke-static {v0, v5, v6, v7, v10}, Lorg/mozilla/javascript/NativeArray;->defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    move-wide v6, v12

    .line 2139
    .end local v10    # "elem":Ljava/lang/Object;
    .end local v12    # "j":J
    .restart local v6    # "j":J
    :goto_2
    add-long v8, v8, v16

    move-object/from16 v1, p1

    goto :goto_0

    .line 2155
    .end local v8    # "i":J
    :cond_3
    invoke-static {v0, v5, v6, v7}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 2156
    return-object v5
.end method

.method private static getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J

    .line 1159
    invoke-static {p1, p2, p3}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v0

    .line 1160
    .local v0, "elem":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    :goto_0
    return-object v1
.end method

.method static getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "obj"    # Lorg/mozilla/javascript/Scriptable;

    .line 1109
    instance-of v0, p1, Lorg/mozilla/javascript/NativeString;

    if-eqz v0, :cond_0

    .line 1110
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/NativeString;

    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeString;->getLength()I

    move-result v0

    int-to-long v0, v0

    return-wide v0

    .line 1112
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v0, :cond_1

    .line 1113
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/NativeArray;

    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeArray;->getLength()J

    move-result-wide v0

    return-wide v0

    .line 1115
    :cond_1
    instance-of v0, p1, Lorg/mozilla/javascript/xml/XMLObject;

    const-string v1, "length"

    if-eqz v0, :cond_2

    .line 1116
    invoke-interface {p1, v1, p1}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/Callable;

    .line 1117
    .local v0, "lengthFunc":Lorg/mozilla/javascript/Callable;
    sget-object v1, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-interface {v0, p0, p1, p1, v1}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    return-wide v1

    .line 1120
    .end local v0    # "lengthFunc":Lorg/mozilla/javascript/Callable;
    :cond_2
    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1121
    .local v0, "len":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    if-ne v0, v1, :cond_3

    .line 1123
    return-wide v2

    .line 1126
    :cond_3
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v4

    .line 1129
    .local v4, "doubleLen":D
    const-wide v6, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v1, v4, v6

    if-lez v1, :cond_4

    .line 1130
    const-wide v1, 0x1fffffffffffffL

    return-wide v1

    .line 1132
    :cond_4
    const-wide/16 v6, 0x0

    cmpg-double v1, v4, v6

    if-gez v1, :cond_5

    .line 1133
    return-wide v2

    .line 1135
    :cond_5
    double-to-long v1, v4

    return-wide v1
.end method

.method static getMaximumInitialCapacity()I
    .locals 1

    .line 76
    sget v0, Lorg/mozilla/javascript/NativeArray;->maximumInitialCapacity:I

    return v0
.end method

.method static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 69
    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;-><init>(J)V

    .line 70
    .local v0, "obj":Lorg/mozilla/javascript/NativeArray;
    const/16 v1, 0x29

    invoke-virtual {v0, v1, p1, p2}, Lorg/mozilla/javascript/NativeArray;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    move-result-object v1

    .line 71
    .local v1, "constructor":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-static {p0, p1, v1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->addSymbolSpecies(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdScriptableObject;)V

    .line 72
    invoke-static {p0, p1, v1}, Lorg/mozilla/javascript/ScriptRuntimeES6;->addSymbolUnscopables(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdScriptableObject;)V

    .line 73
    return-void
.end method

.method private static isConcatSpreadable(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Z
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "val"    # Ljava/lang/Object;

    .line 1710
    instance-of v0, p2, Lorg/mozilla/javascript/Scriptable;

    if-eqz v0, :cond_0

    .line 1711
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    sget-object v1, Lorg/mozilla/javascript/SymbolKey;->IS_CONCAT_SPREADABLE:Lorg/mozilla/javascript/SymbolKey;

    .line 1712
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;

    move-result-object v0

    .line 1713
    .local v0, "spreadable":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1717
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v1

    return v1

    .line 1721
    .end local v0    # "spreadable":Ljava/lang/Object;
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_1

    .line 1724
    const-string v0, "Array"

    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getExistingCtor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Function;

    move-result-object v0

    .line 1725
    .local v0, "ctor":Lorg/mozilla/javascript/Constructable;
    invoke-static {p2, v0, p0}, Lorg/mozilla/javascript/ScriptRuntime;->instanceOf(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1726
    const/4 v1, 0x1

    return v1

    .line 1731
    .end local v0    # "ctor":Lorg/mozilla/javascript/Constructable;
    :cond_1
    invoke-static {p2}, Lorg/mozilla/javascript/NativeArray;->js_isArray(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static jsConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 885
    array-length v0, p2

    if-nez v0, :cond_0

    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;-><init>(J)V

    return-object v0

    .line 890
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v1, 0x78

    if-ne v0, v1, :cond_1

    .line 891
    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/NativeArray;-><init>([Ljava/lang/Object;)V

    return-object v0

    .line 893
    :cond_1
    const/4 v0, 0x0

    aget-object v1, p2, v0

    .line 894
    .local v1, "arg0":Ljava/lang/Object;
    array-length v2, p2

    const/4 v3, 0x1

    if-gt v2, v3, :cond_4

    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_2

    goto :goto_0

    .line 897
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(Ljava/lang/Object;)J

    move-result-wide v2

    .line 898
    .local v2, "len":J
    long-to-double v4, v2

    move-object v6, v1

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    cmpl-double v4, v4, v6

    if-nez v4, :cond_3

    .line 902
    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    invoke-direct {v0, v2, v3}, Lorg/mozilla/javascript/NativeArray;-><init>(J)V

    return-object v0

    .line 899
    :cond_3
    const-string v4, "msg.arraylength.bad"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v4, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 900
    .local v0, "msg":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 895
    .end local v0    # "msg":Ljava/lang/String;
    .end local v2    # "len":J
    :cond_4
    :goto_0
    new-instance v0, Lorg/mozilla/javascript/NativeArray;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/NativeArray;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method

.method private static js_at(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2107
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2108
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 2110
    .local v1, "len":J
    const-wide/16 v3, 0x0

    .line 2111
    .local v3, "relativeIndex":J
    array-length v5, p3

    const/4 v6, 0x1

    if-lt v5, v6, :cond_0

    .line 2112
    const/4 v5, 0x0

    aget-object v5, p3, v5

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v5

    double-to-long v3, v5

    .line 2114
    :cond_0
    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_1

    move-wide v7, v3

    goto :goto_0

    :cond_1
    add-long v7, v1, v3

    .line 2115
    .local v7, "k":J
    :goto_0
    cmp-long v5, v7, v5

    if-ltz v5, :cond_3

    cmp-long v5, v7, v1

    if-ltz v5, :cond_2

    goto :goto_1

    .line 2118
    :cond_2
    invoke-static {p0, p2, v7, v8}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v5

    return-object v5

    .line 2116
    :cond_3
    :goto_1
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v5
.end method

.method private static js_concat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1788
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 1791
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p1}, Lorg/mozilla/javascript/NativeArray;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 1792
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v1, "scope":Lorg/mozilla/javascript/Scriptable;
    const/4 p1, 0x0

    invoke-virtual {p0, v1, p1}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1794
    .local v2, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v4, 0x0

    move-object v0, p0

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->doConcat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;J)J

    move-result-wide v4

    .line 1795
    .local v4, "length":J
    array-length p0, p3

    move-wide v8, v4

    .end local v4    # "length":J
    .local v8, "length":J
    :goto_0
    if-ge p1, p0, :cond_0

    aget-object v7, p3, p1

    .line 1796
    .local v7, "arg":Ljava/lang/Object;
    move-object v4, v0

    move-object v5, v1

    move-object v6, v2

    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .end local v1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    .local v4, "cx":Lorg/mozilla/javascript/Context;
    .local v5, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v6, "result":Lorg/mozilla/javascript/Scriptable;
    invoke-static/range {v4 .. v9}, Lorg/mozilla/javascript/NativeArray;->doConcat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;J)J

    move-result-wide v8

    .line 1795
    .end local v4    # "cx":Lorg/mozilla/javascript/Context;
    .end local v5    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v7    # "arg":Ljava/lang/Object;
    .restart local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v2    # "result":Lorg/mozilla/javascript/Scriptable;
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1799
    :cond_0
    invoke-static {v0, v2, v8, v9}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1800
    return-object v2
.end method

.method private static js_copyWithin(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2036
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 2037
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v3

    .line 2039
    .local v3, "len":J
    array-length v5, v1

    const/4 v6, 0x1

    if-lt v5, v6, :cond_0

    const/4 v5, 0x0

    aget-object v5, v1, v5

    goto :goto_0

    :cond_0
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 2040
    .local v5, "targetArg":Ljava/lang/Object;
    :goto_0
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v7

    double-to-long v7, v7

    .line 2042
    .local v7, "relativeTarget":J
    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-gez v11, :cond_1

    .line 2043
    add-long v11, v3, v7

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    .local v11, "to":J
    goto :goto_1

    .line 2045
    .end local v11    # "to":J
    :cond_1
    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    .line 2048
    .restart local v11    # "to":J
    :goto_1
    array-length v13, v1

    const/4 v14, 0x2

    if-lt v13, v14, :cond_2

    aget-object v6, v1, v6

    goto :goto_2

    :cond_2
    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 2049
    .local v6, "startArg":Ljava/lang/Object;
    :goto_2
    move v13, v14

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v14

    double-to-long v14, v14

    .line 2051
    .local v14, "relativeStart":J
    cmp-long v16, v14, v9

    if-gez v16, :cond_3

    .line 2052
    move/from16 v16, v13

    move-wide/from16 v17, v14

    .end local v14    # "relativeStart":J
    .local v17, "relativeStart":J
    add-long v13, v3, v17

    invoke-static {v13, v14, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    move-wide/from16 v30, v17

    move-wide/from16 v17, v13

    move-wide/from16 v13, v30

    .local v13, "from":J
    goto :goto_3

    .line 2054
    .end local v13    # "from":J
    .end local v17    # "relativeStart":J
    .restart local v14    # "relativeStart":J
    :cond_3
    move/from16 v16, v13

    move-wide/from16 v17, v14

    .end local v14    # "relativeStart":J
    .restart local v17    # "relativeStart":J
    move-wide/from16 v13, v17

    .end local v17    # "relativeStart":J
    .local v13, "relativeStart":J
    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v17

    .line 2057
    .local v17, "from":J
    :goto_3
    move-wide/from16 v19, v3

    .line 2058
    .local v19, "relativeEnd":J
    array-length v15, v1

    move-wide/from16 v21, v9

    const/4 v9, 0x3

    if-lt v15, v9, :cond_4

    aget-object v9, v1, v16

    invoke-static {v9}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    .line 2059
    aget-object v9, v1, v16

    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v9

    double-to-long v9, v9

    .end local v19    # "relativeEnd":J
    .local v9, "relativeEnd":J
    goto :goto_4

    .line 2062
    .end local v9    # "relativeEnd":J
    .restart local v19    # "relativeEnd":J
    :cond_4
    move-wide/from16 v9, v19

    .end local v19    # "relativeEnd":J
    .restart local v9    # "relativeEnd":J
    :goto_4
    cmp-long v15, v9, v21

    if-gez v15, :cond_5

    .line 2063
    move-object v15, v5

    move-object/from16 v16, v6

    .end local v5    # "targetArg":Ljava/lang/Object;
    .end local v6    # "startArg":Ljava/lang/Object;
    .local v15, "targetArg":Ljava/lang/Object;
    .local v16, "startArg":Ljava/lang/Object;
    add-long v5, v3, v9

    move-wide/from16 v19, v7

    move-wide/from16 v7, v21

    .end local v7    # "relativeTarget":J
    .local v19, "relativeTarget":J
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    .local v5, "fin":J
    goto :goto_5

    .line 2065
    .end local v15    # "targetArg":Ljava/lang/Object;
    .end local v16    # "startArg":Ljava/lang/Object;
    .end local v19    # "relativeTarget":J
    .local v5, "targetArg":Ljava/lang/Object;
    .restart local v6    # "startArg":Ljava/lang/Object;
    .restart local v7    # "relativeTarget":J
    :cond_5
    move-object v15, v5

    move-object/from16 v16, v6

    move-wide/from16 v19, v7

    .end local v5    # "targetArg":Ljava/lang/Object;
    .end local v6    # "startArg":Ljava/lang/Object;
    .end local v7    # "relativeTarget":J
    .restart local v15    # "targetArg":Ljava/lang/Object;
    .restart local v16    # "startArg":Ljava/lang/Object;
    .restart local v19    # "relativeTarget":J
    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 2068
    .local v5, "fin":J
    :goto_5
    sub-long v7, v5, v17

    move-wide/from16 v23, v3

    .end local v3    # "len":J
    .local v23, "len":J
    sub-long v3, v23, v11

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    .line 2069
    .local v3, "count":J
    const/4 v7, 0x1

    .line 2070
    .local v7, "direction":I
    cmp-long v8, v17, v11

    const-wide/16 v25, 0x1

    if-gez v8, :cond_6

    add-long v27, v17, v3

    cmp-long v8, v11, v27

    if-gez v8, :cond_6

    .line 2071
    const/4 v7, -0x1

    .line 2072
    add-long v27, v17, v3

    sub-long v17, v27, v25

    .line 2073
    add-long v27, v11, v3

    sub-long v11, v27, v25

    .line 2078
    :cond_6
    instance-of v8, v2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v8, :cond_8

    const-wide/32 v27, 0x7fffffff

    cmp-long v8, v3, v27

    if-gtz v8, :cond_8

    .line 2079
    move-object v8, v2

    check-cast v8, Lorg/mozilla/javascript/NativeArray;

    .line 2080
    .local v8, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v1, v8, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v1, :cond_8

    move-wide/from16 v30, v17

    move-wide/from16 v17, v3

    move-wide/from16 v3, v30

    .line 2081
    .local v3, "from":J
    .local v17, "count":J
    :goto_6
    const-wide/16 v21, 0x0

    cmp-long v1, v17, v21

    if-lez v1, :cond_7

    .line 2082
    iget-object v1, v8, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    move-object/from16 v27, v1

    long-to-int v1, v11

    move/from16 v28, v1

    iget-object v1, v8, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    move-object/from16 v29, v1

    long-to-int v1, v3

    aget-object v1, v29, v1

    aput-object v1, v27, v28

    .line 2083
    move-wide/from16 v27, v3

    .end local v3    # "from":J
    .local v27, "from":J
    int-to-long v3, v7

    add-long v3, v27, v3

    .line 2084
    .end local v27    # "from":J
    .restart local v3    # "from":J
    move-wide/from16 v27, v3

    .end local v3    # "from":J
    .restart local v27    # "from":J
    int-to-long v3, v7

    add-long/2addr v11, v3

    .line 2081
    sub-long v17, v17, v25

    move-wide/from16 v3, v27

    goto :goto_6

    .line 2087
    .end local v27    # "from":J
    .restart local v3    # "from":J
    :cond_7
    return-object p2

    .line 2091
    .end local v8    # "na":Lorg/mozilla/javascript/NativeArray;
    .local v3, "count":J
    .local v17, "from":J
    :cond_8
    move-wide/from16 v30, v17

    move-wide/from16 v17, v3

    move-wide/from16 v3, v30

    .local v3, "from":J
    .local v17, "count":J
    :goto_7
    const-wide/16 v21, 0x0

    cmp-long v1, v17, v21

    if-lez v1, :cond_b

    .line 2092
    invoke-static {v2, v3, v4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 2093
    .local v1, "temp":Ljava/lang/Object;
    sget-object v8, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v8, :cond_a

    invoke-static {v1}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    goto :goto_8

    .line 2096
    :cond_9
    invoke-static {v0, v2, v11, v12, v1}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    goto :goto_9

    .line 2094
    :cond_a
    :goto_8
    invoke-static {v2, v11, v12}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    .line 2099
    :goto_9
    move-object v8, v1

    .end local v1    # "temp":Ljava/lang/Object;
    .local v8, "temp":Ljava/lang/Object;
    int-to-long v0, v7

    add-long/2addr v3, v0

    .line 2100
    int-to-long v0, v7

    add-long/2addr v11, v0

    .line 2091
    .end local v8    # "temp":Ljava/lang/Object;
    sub-long v17, v17, v25

    move-object/from16 v0, p0

    goto :goto_7

    .line 2103
    :cond_b
    return-object p2
.end method

.method private static js_fill(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2001
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 2002
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v3}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 2004
    .local v4, "len":J
    const-wide/16 v6, 0x0

    .line 2005
    .local v6, "relativeStart":J
    array-length v8, v2

    const/4 v9, 0x2

    if-lt v8, v9, :cond_0

    .line 2006
    const/4 v8, 0x1

    aget-object v8, v2, v8

    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v10

    double-to-long v6, v10

    .line 2009
    :cond_0
    const-wide/16 v10, 0x0

    cmp-long v8, v6, v10

    if-gez v8, :cond_1

    .line 2010
    add-long v12, v4, v6

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .local v12, "k":J
    goto :goto_0

    .line 2012
    .end local v12    # "k":J
    :cond_1
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    .line 2015
    .restart local v12    # "k":J
    :goto_0
    move-wide v14, v4

    .line 2016
    .local v14, "relativeEnd":J
    array-length v8, v2

    move/from16 v16, v9

    const/4 v9, 0x3

    if-lt v8, v9, :cond_2

    aget-object v8, v2, v16

    invoke-static {v8}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 2017
    aget-object v8, v2, v16

    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v8

    double-to-long v14, v8

    .line 2020
    :cond_2
    cmp-long v8, v14, v10

    if-gez v8, :cond_3

    .line 2021
    add-long v8, v4, v14

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    .local v8, "fin":J
    goto :goto_1

    .line 2023
    .end local v8    # "fin":J
    :cond_3
    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    .line 2026
    .restart local v8    # "fin":J
    :goto_1
    array-length v10, v2

    if-lez v10, :cond_4

    const/4 v10, 0x0

    aget-object v10, v2, v10

    goto :goto_2

    :cond_4
    sget-object v10, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 2027
    .local v10, "value":Ljava/lang/Object;
    :goto_2
    move-wide/from16 v16, v12

    move-object v11, v3

    move-wide/from16 v2, v16

    .end local v3    # "o":Lorg/mozilla/javascript/Scriptable;
    .local v2, "i":J
    .local v11, "o":Lorg/mozilla/javascript/Scriptable;
    :goto_3
    cmp-long v16, v2, v8

    if-gez v16, :cond_5

    .line 2028
    invoke-static {v0, v1, v2, v3, v10}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2027
    const-wide/16 v16, 0x1

    add-long v2, v2, v16

    goto :goto_3

    .line 2031
    .end local v2    # "i":J
    :cond_5
    return-object v1
.end method

.method private static js_flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2122
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2124
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    array-length v1, p3

    const/4 v2, 0x1

    if-lt v1, v2, :cond_1

    const/4 v1, 0x0

    aget-object v2, p3, v1

    invoke-static {v2}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2127
    :cond_0
    aget-object v1, p3, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v1

    .local v1, "depth":D
    goto :goto_1

    .line 2125
    .end local v1    # "depth":D
    :cond_1
    :goto_0
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 2130
    .restart local v1    # "depth":D
    :goto_1
    invoke-static {p0, p1, v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;->flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;D)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    return-object v3
.end method

.method private static js_flatMap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 28
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2161
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 2162
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    array-length v4, v2

    const/4 v5, 0x0

    if-lez v4, :cond_0

    aget-object v4, v2, v5

    goto :goto_0

    :cond_0
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 2164
    .local v4, "callbackArg":Ljava/lang/Object;
    :goto_0
    invoke-static {v0, v4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getCallbackArg(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;

    move-result-object v6

    .line 2165
    .local v6, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 2167
    .local v7, "parent":Lorg/mozilla/javascript/Scriptable;
    array-length v8, v2

    const/4 v9, 0x2

    if-lt v8, v9, :cond_2

    const/4 v8, 0x1

    aget-object v9, v2, v8

    if-eqz v9, :cond_2

    aget-object v9, v2, v8

    sget-object v10, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v9, v10, :cond_1

    goto :goto_1

    .line 2170
    :cond_1
    aget-object v8, v2, v8

    invoke-static {v0, v1, v8}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .local v8, "thisArg":Lorg/mozilla/javascript/Scriptable;
    goto :goto_2

    .line 2168
    .end local v8    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    :cond_2
    :goto_1
    move-object v8, v7

    .line 2173
    .restart local v8    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    :goto_2
    invoke-static {v0, v3}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v9

    .line 2176
    .local v9, "length":J
    invoke-virtual {v0, v1, v5}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 2177
    .local v5, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v11, 0x0

    .line 2178
    .local v11, "j":J
    const-wide/16 v13, 0x0

    .local v13, "i":J
    :goto_3
    cmp-long v15, v13, v9

    if-gez v15, :cond_6

    .line 2179
    invoke-static {v3, v13, v14}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v15

    .line 2180
    .local v15, "elem":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    const-wide/16 v16, 0x1

    if-ne v15, v1, :cond_3

    .line 2181
    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v23, v6

    goto :goto_5

    .line 2183
    :cond_3
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v15, v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 2184
    .local v1, "innerArgs":[Ljava/lang/Object;
    invoke-interface {v6, v0, v7, v8, v1}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2185
    .local v2, "mapCall":Ljava/lang/Object;
    invoke-static {v2}, Lorg/mozilla/javascript/NativeArray;->js_isArray(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_5

    .line 2186
    move-object/from16 v18, v1

    .end local v1    # "innerArgs":[Ljava/lang/Object;
    .local v18, "innerArgs":[Ljava/lang/Object;
    move-object v1, v2

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    .line 2187
    .local v1, "arr":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v19

    .line 2188
    .local v19, "arrLength":J
    const-wide/16 v21, 0x0

    move-wide/from16 v26, v21

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-wide/from16 v3, v26

    .end local v4    # "callbackArg":Ljava/lang/Object;
    .local v3, "k":J
    .local v21, "o":Lorg/mozilla/javascript/Scriptable;
    .local v22, "callbackArg":Ljava/lang/Object;
    :goto_4
    cmp-long v23, v3, v19

    if-gez v23, :cond_4

    .line 2189
    move-object/from16 v23, v6

    .end local v6    # "f":Lorg/mozilla/javascript/Function;
    .local v23, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v1, v3, v4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v6

    .line 2190
    .local v6, "temp":Ljava/lang/Object;
    add-long v24, v11, v16

    .end local v11    # "j":J
    .local v24, "j":J
    invoke-static {v0, v5, v11, v12, v6}, Lorg/mozilla/javascript/NativeArray;->defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2188
    .end local v6    # "temp":Ljava/lang/Object;
    add-long v3, v3, v16

    move-object/from16 v6, v23

    move-wide/from16 v11, v24

    goto :goto_4

    .end local v23    # "f":Lorg/mozilla/javascript/Function;
    .end local v24    # "j":J
    .local v6, "f":Lorg/mozilla/javascript/Function;
    .restart local v11    # "j":J
    :cond_4
    move-object/from16 v23, v6

    .line 2192
    .end local v1    # "arr":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "k":J
    .end local v6    # "f":Lorg/mozilla/javascript/Function;
    .end local v19    # "arrLength":J
    .restart local v23    # "f":Lorg/mozilla/javascript/Function;
    goto :goto_5

    .line 2193
    .end local v18    # "innerArgs":[Ljava/lang/Object;
    .end local v21    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v22    # "callbackArg":Ljava/lang/Object;
    .end local v23    # "f":Lorg/mozilla/javascript/Function;
    .local v1, "innerArgs":[Ljava/lang/Object;
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v4    # "callbackArg":Ljava/lang/Object;
    .restart local v6    # "f":Lorg/mozilla/javascript/Function;
    :cond_5
    move-object/from16 v18, v1

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object/from16 v23, v6

    .end local v1    # "innerArgs":[Ljava/lang/Object;
    .end local v3    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "callbackArg":Ljava/lang/Object;
    .end local v6    # "f":Lorg/mozilla/javascript/Function;
    .restart local v18    # "innerArgs":[Ljava/lang/Object;
    .restart local v21    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v22    # "callbackArg":Ljava/lang/Object;
    .restart local v23    # "f":Lorg/mozilla/javascript/Function;
    add-long v3, v11, v16

    .end local v11    # "j":J
    .local v3, "j":J
    invoke-static {v0, v5, v11, v12, v2}, Lorg/mozilla/javascript/NativeArray;->defineElemOrThrow(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    move-wide v11, v3

    .line 2178
    .end local v2    # "mapCall":Ljava/lang/Object;
    .end local v3    # "j":J
    .end local v15    # "elem":Ljava/lang/Object;
    .end local v18    # "innerArgs":[Ljava/lang/Object;
    .restart local v11    # "j":J
    :goto_5
    add-long v13, v13, v16

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move-object/from16 v6, v23

    goto :goto_3

    .line 2196
    .end local v13    # "i":J
    .end local v21    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v22    # "callbackArg":Ljava/lang/Object;
    .end local v23    # "f":Lorg/mozilla/javascript/Function;
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v4    # "callbackArg":Ljava/lang/Object;
    .restart local v6    # "f":Lorg/mozilla/javascript/Function;
    :cond_6
    invoke-static {v0, v5, v11, v12}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 2197
    return-object v5
.end method

.method private static js_from(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 934
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v7, p3

    .line 935
    array-length v0, v7

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lt v0, v4, :cond_0

    aget-object v0, v7, v3

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    :goto_0
    invoke-static {v2, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 936
    .local v8, "items":Lorg/mozilla/javascript/Scriptable;
    array-length v0, v7

    const/4 v5, 0x2

    if-lt v0, v5, :cond_1

    aget-object v0, v7, v4

    goto :goto_1

    :cond_1
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    :goto_1
    move-object v9, v0

    .line 937
    .local v9, "mapArg":Ljava/lang/Object;
    sget-object v0, Lorg/mozilla/javascript/Undefined;->SCRIPTABLE_UNDEFINED:Lorg/mozilla/javascript/Scriptable;

    .line 938
    .local v0, "thisArg":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v9}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v6

    xor-int/2addr v4, v6

    move v10, v4

    .line 939
    .local v10, "mapping":Z
    const/4 v4, 0x0

    .line 941
    .local v4, "mapFn":Lorg/mozilla/javascript/Function;
    if-eqz v10, :cond_4

    .line 942
    instance-of v6, v9, Lorg/mozilla/javascript/Function;

    if-eqz v6, :cond_3

    .line 945
    move-object v4, v9

    check-cast v4, Lorg/mozilla/javascript/Function;

    .line 946
    array-length v3, v7

    const/4 v6, 0x3

    if-lt v3, v6, :cond_2

    .line 947
    aget-object v3, v7, v5

    invoke-static {v3}, Lorg/mozilla/javascript/NativeArray;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    move-object v11, v0

    move-object v12, v4

    goto :goto_2

    .line 946
    :cond_2
    move-object v11, v0

    move-object v12, v4

    goto :goto_2

    .line 943
    :cond_3
    const-string v5, "msg.map.function.not"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v5, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 941
    :cond_4
    move-object v11, v0

    move-object v12, v4

    .line 951
    .end local v0    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    .end local v4    # "mapFn":Lorg/mozilla/javascript/Function;
    .local v11, "thisArg":Lorg/mozilla/javascript/Scriptable;
    .local v12, "mapFn":Lorg/mozilla/javascript/Function;
    :goto_2
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-static {v8, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;

    move-result-object v13

    .line 952
    .local v13, "iteratorProp":Ljava/lang/Object;
    instance-of v0, v8, Lorg/mozilla/javascript/NativeArray;

    if-nez v0, :cond_9

    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v13, v0, :cond_9

    .line 954
    invoke-static {v13}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 955
    invoke-static {v8, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->callIterator(Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v3

    .line 956
    .local v3, "iterator":Ljava/lang/Object;
    invoke-static {v3}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 957
    nop

    .line 958
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-object v14, v3

    const-wide/16 v16, 0x1

    move-object/from16 v3, p2

    .end local v3    # "iterator":Ljava/lang/Object;
    .local v14, "iterator":Ljava/lang/Object;
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeArray;->callConstructorOrCreateArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;JZ)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 959
    .local v4, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v5, 0x0

    .line 960
    .local v5, "k":J
    new-instance v0, Lorg/mozilla/javascript/IteratorLikeIterable;

    invoke-direct {v0, v1, v2, v14}, Lorg/mozilla/javascript/IteratorLikeIterable;-><init>(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    move-object v3, v0

    .line 961
    .local v3, "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    :try_start_0
    invoke-virtual {v3}, Lorg/mozilla/javascript/IteratorLikeIterable;->iterator()Lorg/mozilla/javascript/IteratorLikeIterable$Itr;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 962
    .local v15, "temp":Ljava/lang/Object;
    if-eqz v10, :cond_5

    .line 963
    nop

    .line 968
    move-object/from16 v18, v0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v15, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 964
    invoke-interface {v12, v1, v2, v11, v0}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    goto :goto_4

    .line 962
    :cond_5
    move-object/from16 v18, v0

    .line 970
    :goto_4
    invoke-static {v1, v4, v5, v6, v15}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 971
    add-long v5, v5, v16

    .line 972
    .end local v15    # "temp":Ljava/lang/Object;
    move-object/from16 v0, v18

    goto :goto_3

    .line 973
    :cond_6
    invoke-virtual {v3}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V

    .line 974
    .end local v3    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 975
    return-object v4

    .line 960
    .restart local v3    # "it":Lorg/mozilla/javascript/IteratorLikeIterable;
    :catchall_0
    move-exception v0

    move-wide v15, v5

    move-object v5, v0

    .end local v5    # "k":J
    .local v15, "k":J
    :try_start_1
    invoke-virtual {v3}, Lorg/mozilla/javascript/IteratorLikeIterable;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    invoke-virtual {v5, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v5

    .line 956
    .end local v4    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v14    # "iterator":Ljava/lang/Object;
    .end local v15    # "k":J
    .local v3, "iterator":Ljava/lang/Object;
    :cond_7
    move-object v14, v3

    const-wide/16 v16, 0x1

    .end local v3    # "iterator":Ljava/lang/Object;
    .restart local v14    # "iterator":Ljava/lang/Object;
    goto :goto_6

    .line 954
    .end local v14    # "iterator":Ljava/lang/Object;
    :cond_8
    const-wide/16 v16, 0x1

    goto :goto_6

    .line 952
    :cond_9
    const-wide/16 v16, 0x1

    .line 979
    :goto_6
    invoke-static {v1, v8}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 980
    .local v4, "length":J
    const/4 v6, 0x1

    move-object/from16 v3, p2

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeArray;->callConstructorOrCreateArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;JZ)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 981
    .local v0, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v14, 0x0

    .local v14, "k":J
    :goto_7
    cmp-long v3, v14, v4

    if-gez v3, :cond_b

    .line 982
    invoke-static {v1, v8, v14, v15}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v3

    .line 983
    .local v3, "temp":Ljava/lang/Object;
    if-eqz v10, :cond_a

    .line 984
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v3, v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v12, v1, v2, v11, v6}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 986
    :cond_a
    invoke-static {v1, v0, v14, v15, v3}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 981
    .end local v3    # "temp":Ljava/lang/Object;
    add-long v14, v14, v16

    goto :goto_7

    .line 989
    .end local v14    # "k":J
    :cond_b
    invoke-static {v1, v0, v4, v5}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 990
    return-object v0
.end method

.method private static js_includes(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 11
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1952
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1953
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 1954
    .local v1, "len":J
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v3

    .line 1957
    :cond_0
    array-length v5, p3

    const/4 v6, 0x2

    const-wide/16 v7, 0x1

    if-ge v5, v6, :cond_1

    .line 1958
    const-wide/16 v3, 0x0

    .local v3, "k":J
    goto :goto_1

    .line 1960
    .end local v3    # "k":J
    :cond_1
    const/4 v5, 0x1

    aget-object v5, p3, v5

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v5

    double-to-long v5, v5

    .line 1961
    .local v5, "k":J
    cmp-long v9, v5, v3

    if-gez v9, :cond_3

    .line 1962
    add-long/2addr v5, v1

    .line 1963
    cmp-long v3, v5, v3

    if-gez v3, :cond_2

    const-wide/16 v3, 0x0

    .end local v5    # "k":J
    .restart local v3    # "k":J
    goto :goto_0

    .end local v3    # "k":J
    .restart local v5    # "k":J
    :cond_2
    move-wide v3, v5

    goto :goto_0

    .line 1961
    :cond_3
    move-wide v3, v5

    .line 1965
    .end local v5    # "k":J
    .restart local v3    # "k":J
    :goto_0
    sub-long v5, v1, v7

    cmp-long v5, v3, v5

    if-lez v5, :cond_4

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v5

    .line 1968
    :cond_4
    :goto_1
    array-length v5, p3

    if-lez v5, :cond_5

    const/4 v5, 0x0

    aget-object v5, p3, v5

    goto :goto_2

    :cond_5
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1969
    .local v5, "compareTo":Ljava/lang/Object;
    :goto_2
    instance-of v6, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v6, :cond_a

    .line 1970
    move-object v6, v0

    check-cast v6, Lorg/mozilla/javascript/NativeArray;

    .line 1971
    .local v6, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v9, v6, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v9, :cond_a

    .line 1972
    invoke-virtual {v6}, Lorg/mozilla/javascript/NativeArray;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 1973
    .local v7, "proto":Lorg/mozilla/javascript/Scriptable;
    long-to-int v8, v3

    .local v8, "i":I
    :goto_3
    int-to-long v9, v8

    cmp-long v9, v9, v1

    if-gez v9, :cond_9

    .line 1974
    iget-object v9, v6, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v9, v9, v8

    .line 1975
    .local v9, "elementK":Ljava/lang/Object;
    sget-object v10, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v9, v10, :cond_6

    if-eqz v7, :cond_6

    .line 1976
    invoke-static {v7, v8}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v9

    .line 1978
    :cond_6
    sget-object v10, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v9, v10, :cond_7

    .line 1979
    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1981
    :cond_7
    invoke-static {v9, v5}, Lorg/mozilla/javascript/ScriptRuntime;->sameZero(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 1982
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v10

    .line 1973
    .end local v9    # "elementK":Ljava/lang/Object;
    :cond_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 1985
    .end local v8    # "i":I
    :cond_9
    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v8

    .line 1988
    .end local v6    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v7    # "proto":Lorg/mozilla/javascript/Scriptable;
    :cond_a
    :goto_4
    cmp-long v6, v3, v1

    if-gez v6, :cond_d

    .line 1989
    invoke-static {v0, v3, v4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v6

    .line 1990
    .local v6, "elementK":Ljava/lang/Object;
    sget-object v9, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v6, v9, :cond_b

    .line 1991
    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1993
    :cond_b
    invoke-static {v6, v5}, Lorg/mozilla/javascript/ScriptRuntime;->sameZero(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 1994
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v7

    .line 1988
    .end local v6    # "elementK":Ljava/lang/Object;
    :cond_c
    add-long/2addr v3, v7

    goto :goto_4

    .line 1997
    :cond_d
    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v6
.end method

.method private static js_indexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1843
    array-length v0, p3

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p3, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1845
    .local v0, "compareTo":Ljava/lang/Object;
    :goto_0
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 1846
    .local v1, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v1}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v2

    .line 1858
    .local v2, "length":J
    array-length v4, p3

    const/4 v5, 0x2

    const-wide/16 v6, 0x1

    if-ge v4, v5, :cond_1

    .line 1860
    const-wide/16 v4, 0x0

    .local v4, "start":J
    goto :goto_1

    .line 1862
    .end local v4    # "start":J
    :cond_1
    const/4 v4, 0x1

    aget-object v4, p3, v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v4

    double-to-long v4, v4

    .line 1863
    .restart local v4    # "start":J
    const-wide/16 v8, 0x0

    cmp-long v10, v4, v8

    if-gez v10, :cond_2

    .line 1864
    add-long/2addr v4, v2

    .line 1865
    cmp-long v8, v4, v8

    if-gez v8, :cond_2

    const-wide/16 v4, 0x0

    .line 1867
    :cond_2
    sub-long v8, v2, v6

    cmp-long v8, v4, v8

    if-lez v8, :cond_3

    sget-object v6, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v6

    .line 1869
    :cond_3
    :goto_1
    instance-of v8, v1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v8, :cond_7

    .line 1870
    move-object v8, v1

    check-cast v8, Lorg/mozilla/javascript/NativeArray;

    .line 1871
    .local v8, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v9, v8, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v9, :cond_7

    .line 1872
    invoke-virtual {v8}, Lorg/mozilla/javascript/NativeArray;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 1873
    .local v6, "proto":Lorg/mozilla/javascript/Scriptable;
    long-to-int v7, v4

    .local v7, "i":I
    :goto_2
    int-to-long v9, v7

    cmp-long v9, v9, v2

    if-gez v9, :cond_6

    .line 1874
    iget-object v9, v8, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v9, v9, v7

    .line 1875
    .local v9, "val":Ljava/lang/Object;
    sget-object v10, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v9, v10, :cond_4

    if-eqz v6, :cond_4

    .line 1876
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v9

    .line 1878
    :cond_4
    sget-object v10, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v9, v10, :cond_5

    invoke-static {v9, v0}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 1879
    int-to-long v10, v7

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    return-object v10

    .line 1873
    .end local v9    # "val":Ljava/lang/Object;
    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1882
    .end local v7    # "i":I
    :cond_6
    sget-object v7, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v7

    .line 1885
    .end local v6    # "proto":Lorg/mozilla/javascript/Scriptable;
    .end local v8    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_7
    move-wide v8, v4

    .local v8, "i":J
    :goto_3
    cmp-long v10, v8, v2

    if-gez v10, :cond_9

    .line 1886
    invoke-static {v1, v8, v9}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v10

    .line 1887
    .local v10, "val":Ljava/lang/Object;
    sget-object v11, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v10, v11, :cond_8

    invoke-static {v10, v0}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 1888
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    return-object v6

    .line 1885
    .end local v10    # "val":Ljava/lang/Object;
    :cond_8
    add-long/2addr v8, v6

    goto :goto_3

    .line 1891
    .end local v8    # "i":J
    :cond_9
    sget-object v6, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v6
.end method

.method private static js_isArray(Ljava/lang/Object;)Z
    .locals 2
    .param p0, "o"    # Ljava/lang/Object;

    .line 2201
    instance-of v0, p0, Lorg/mozilla/javascript/Scriptable;

    if-nez v0, :cond_0

    .line 2202
    const/4 v0, 0x0

    return v0

    .line 2204
    :cond_0
    instance-of v0, p0, Lorg/mozilla/javascript/NativeProxy;

    if-eqz v0, :cond_1

    .line 2205
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/NativeProxy;

    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeProxy;->getTargetThrowIfRevoked()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/NativeArray;->js_isArray(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 2207
    :cond_1
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Array"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static js_join(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 11
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1284
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1286
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 1287
    .local v1, "llength":J
    long-to-int v3, v1

    .line 1288
    .local v3, "length":I
    int-to-long v4, v3

    cmp-long v4, v1, v4

    if-nez v4, :cond_c

    .line 1294
    array-length v4, p3

    const/4 v5, 0x1

    if-lt v4, v5, :cond_1

    const/4 v4, 0x0

    aget-object v5, p3, v4

    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v5, v6, :cond_0

    goto :goto_0

    .line 1296
    :cond_0
    aget-object v4, p3, v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 1295
    :cond_1
    :goto_0
    const-string v4, ","

    .line 1296
    :goto_1
    nop

    .line 1297
    .local v4, "separator":Ljava/lang/String;
    instance-of v5, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v5, :cond_5

    .line 1298
    move-object v5, v0

    check-cast v5, Lorg/mozilla/javascript/NativeArray;

    .line 1299
    .local v5, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v6, v5, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v6, :cond_5

    .line 1300
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 1301
    .local v6, "sb":Ljava/lang/StringBuilder;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_2
    if-ge v7, v3, :cond_4

    .line 1302
    if-eqz v7, :cond_2

    .line 1303
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1305
    :cond_2
    iget-object v8, v5, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v8, v8

    if-ge v7, v8, :cond_3

    .line 1306
    iget-object v8, v5, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v8, v8, v7

    .line 1307
    .local v8, "temp":Ljava/lang/Object;
    if-eqz v8, :cond_3

    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v8, v9, :cond_3

    sget-object v9, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v8, v9, :cond_3

    .line 1310
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1301
    .end local v8    # "temp":Ljava/lang/Object;
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1314
    .end local v7    # "i":I
    :cond_4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 1317
    .end local v5    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v6    # "sb":Ljava/lang/StringBuilder;
    :cond_5
    if-nez v3, :cond_6

    .line 1318
    const-string v5, ""

    return-object v5

    .line 1320
    :cond_6
    new-array v5, v3, [Ljava/lang/String;

    .line 1321
    .local v5, "buf":[Ljava/lang/String;
    const/4 v6, 0x0

    .line 1322
    .local v6, "total_size":I
    const/4 v7, 0x0

    .restart local v7    # "i":I
    :goto_3
    if-eq v7, v3, :cond_8

    .line 1323
    int-to-long v8, v7

    invoke-static {p0, v0, v8, v9}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v8

    .line 1324
    .restart local v8    # "temp":Ljava/lang/Object;
    if-eqz v8, :cond_7

    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v8, v9, :cond_7

    .line 1325
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 1326
    .local v9, "str":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v6, v10

    .line 1327
    aput-object v9, v5, v7

    .line 1322
    .end local v8    # "temp":Ljava/lang/Object;
    .end local v9    # "str":Ljava/lang/String;
    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 1330
    .end local v7    # "i":I
    :cond_8
    add-int/lit8 v7, v3, -0x1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    mul-int/2addr v7, v8

    add-int/2addr v6, v7

    .line 1331
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1332
    .local v7, "sb":Ljava/lang/StringBuilder;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_4
    if-eq v8, v3, :cond_b

    .line 1333
    if-eqz v8, :cond_9

    .line 1334
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1336
    :cond_9
    aget-object v9, v5, v8

    .line 1337
    .restart local v9    # "str":Ljava/lang/String;
    if-eqz v9, :cond_a

    .line 1339
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1332
    .end local v9    # "str":Ljava/lang/String;
    :cond_a
    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    .line 1342
    .end local v8    # "i":I
    :cond_b
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    return-object v8

    .line 1289
    .end local v4    # "separator":Ljava/lang/String;
    .end local v5    # "buf":[Ljava/lang/String;
    .end local v6    # "total_size":I
    .end local v7    # "sb":Ljava/lang/StringBuilder;
    :cond_c
    nop

    .line 1290
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 1289
    const-string v5, "msg.arraylength.too.big"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v4

    throw v4
.end method

.method private static js_lastIndexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1896
    move-object/from16 v0, p3

    array-length v1, v0

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1898
    .local v1, "compareTo":Ljava/lang/Object;
    :goto_0
    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1899
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    move-object/from16 v3, p0

    invoke-static {v3, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 1912
    .local v4, "length":J
    array-length v6, v0

    const/4 v7, 0x2

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x1

    if-ge v6, v7, :cond_1

    .line 1914
    sub-long v6, v4, v10

    .local v6, "start":J
    goto :goto_2

    .line 1916
    .end local v6    # "start":J
    :cond_1
    const/4 v6, 0x1

    aget-object v6, v0, v6

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    double-to-long v6, v6

    .line 1917
    .restart local v6    # "start":J
    cmp-long v12, v6, v4

    if-ltz v12, :cond_2

    sub-long v6, v4, v10

    goto :goto_1

    .line 1918
    :cond_2
    cmp-long v12, v6, v8

    if-gez v12, :cond_3

    add-long/2addr v6, v4

    .line 1919
    :cond_3
    :goto_1
    cmp-long v12, v6, v8

    if-gez v12, :cond_4

    sget-object v8, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v8

    .line 1921
    :cond_4
    :goto_2
    instance-of v12, v2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v12, :cond_8

    .line 1922
    move-object v12, v2

    check-cast v12, Lorg/mozilla/javascript/NativeArray;

    .line 1923
    .local v12, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v13, v12, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v13, :cond_8

    .line 1924
    invoke-virtual {v12}, Lorg/mozilla/javascript/NativeArray;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v8

    .line 1925
    .local v8, "proto":Lorg/mozilla/javascript/Scriptable;
    long-to-int v9, v6

    .local v9, "i":I
    :goto_3
    if-ltz v9, :cond_7

    .line 1926
    iget-object v10, v12, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v10, v10, v9

    .line 1927
    .local v10, "val":Ljava/lang/Object;
    sget-object v11, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v10, v11, :cond_5

    if-eqz v8, :cond_5

    .line 1928
    invoke-static {v8, v9}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v10

    .line 1930
    :cond_5
    sget-object v11, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v10, v11, :cond_6

    invoke-static {v10, v1}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 1931
    int-to-long v13, v9

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    return-object v11

    .line 1925
    .end local v10    # "val":Ljava/lang/Object;
    :cond_6
    add-int/lit8 v9, v9, -0x1

    goto :goto_3

    .line 1934
    .end local v9    # "i":I
    :cond_7
    sget-object v9, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v9

    .line 1937
    .end local v8    # "proto":Lorg/mozilla/javascript/Scriptable;
    .end local v12    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_8
    move-wide v12, v6

    .local v12, "i":J
    :goto_4
    cmp-long v14, v12, v8

    if-ltz v14, :cond_a

    .line 1938
    invoke-static {v2, v12, v13}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v14

    .line 1939
    .local v14, "val":Ljava/lang/Object;
    sget-object v15, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v14, v15, :cond_9

    invoke-static {v14, v1}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    .line 1940
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    return-object v8

    .line 1937
    .end local v14    # "val":Ljava/lang/Object;
    :cond_9
    sub-long/2addr v12, v10

    goto :goto_4

    .line 1943
    .end local v12    # "i":J
    :cond_a
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->NEGATIVE_ONE:Ljava/lang/Long;

    return-object v8
.end method

.method private static js_of(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 994
    array-length v0, p3

    int-to-long v4, v0

    .line 995
    const/4 v6, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v3, "thisObj":Lorg/mozilla/javascript/Scriptable;
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/NativeArray;->callConstructorOrCreateArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;JZ)Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 997
    .local p0, "result":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result p1

    const/16 p2, 0xc8

    if-lt p1, p2, :cond_1

    instance-of p1, p0, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz p1, :cond_1

    .line 998
    const/4 p1, 0x0

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->buildDataDescriptor(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object p1

    .line 999
    .local p1, "desc":Lorg/mozilla/javascript/ScriptableObject;
    const/4 p2, 0x0

    .local p2, "i":I
    :goto_0
    array-length v0, p3

    if-ge p2, v0, :cond_0

    .line 1000
    const-string/jumbo v0, "value"

    aget-object v4, p3, p2

    invoke-virtual {p1, v0, p1, v4}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1001
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v1, v4, p1}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)Z

    .line 999
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1003
    .end local p1    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    .end local p2    # "i":I
    :cond_0
    goto :goto_2

    .line 1004
    :cond_1
    const/4 p1, 0x0

    .local p1, "i":I
    :goto_1
    array-length p2, p3

    if-ge p1, p2, :cond_2

    .line 1005
    int-to-long v4, p1

    aget-object p2, p3, p1

    invoke-static {v1, p0, v4, v5, p2}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1004
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 1008
    .end local p1    # "i":I
    :cond_2
    :goto_2
    array-length p1, p3

    int-to-long p1, p1

    invoke-static {v1, p0, p1, p2}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1010
    return-object p0
.end method

.method private static js_pop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1451
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1454
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, v0, Lorg/mozilla/javascript/NativeArray;

    const-wide/16 v2, 0x1

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_0

    .line 1455
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    .line 1456
    .local v1, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v6, v1, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v6, :cond_0

    iget-wide v6, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v6, v6, v4

    if-lez v6, :cond_0

    .line 1457
    iget-wide v4, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    sub-long/2addr v4, v2

    iput-wide v4, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1458
    iget v2, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1459
    iget-object v2, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v3, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v3, v3

    aget-object v2, v2, v3

    .line 1460
    .local v2, "result":Ljava/lang/Object;
    iget-object v3, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v4, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v4, v4

    sget-object v5, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    aput-object v5, v3, v4

    .line 1461
    return-object v2

    .line 1464
    .end local v1    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v2    # "result":Ljava/lang/Object;
    :cond_0
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v6

    .line 1465
    .local v6, "length":J
    cmp-long v1, v6, v4

    if-lez v1, :cond_1

    .line 1466
    sub-long/2addr v6, v2

    .line 1469
    invoke-static {p0, v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 1473
    .local v1, "result":Ljava/lang/Object;
    invoke-static {v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    goto :goto_0

    .line 1475
    .end local v1    # "result":Ljava/lang/Object;
    :cond_1
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1479
    .restart local v1    # "result":Ljava/lang/Object;
    :goto_0
    invoke-static {p0, v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1481
    return-object v1
.end method

.method private static js_push(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1419
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1421
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v1, :cond_1

    .line 1422
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    .line 1423
    .local v1, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v2, v1, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v2, :cond_1

    iget-wide v2, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v2, v2

    array-length v3, p3

    add-int/2addr v2, v3

    invoke-direct {v1, v2}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1424
    array-length v2, p3

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p3, v3

    .line 1425
    .local v4, "arg":Ljava/lang/Object;
    iget-object v5, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v6, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    const-wide/16 v8, 0x1

    add-long/2addr v8, v6

    iput-wide v8, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v6, v6

    aput-object v4, v5, v6

    .line 1426
    iget v5, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1424
    .end local v4    # "arg":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1428
    :cond_0
    iget-wide v2, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-double v2, v2

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v2

    return-object v2

    .line 1431
    .end local v1    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_1
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 1432
    .local v1, "length":J
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    array-length v4, p3

    if-ge v3, v4, :cond_2

    .line 1433
    int-to-long v4, v3

    add-long/2addr v4, v1

    aget-object v6, p3, v3

    invoke-static {p0, v0, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1432
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1436
    .end local v3    # "i":I
    :cond_2
    array-length v3, p3

    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 1437
    invoke-static {p0, v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v3

    .line 1443
    .local v3, "lengthObj":Ljava/lang/Object;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v4

    const/16 v5, 0x78

    if-ne v4, v5, :cond_4

    .line 1445
    array-length v4, p3

    if-nez v4, :cond_3

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_2

    :cond_3
    array-length v4, p3

    add-int/lit8 v4, v4, -0x1

    aget-object v4, p3, v4

    :goto_2
    return-object v4

    .line 1447
    :cond_4
    return-object v3
.end method

.method private static js_reverse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 13
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1348
    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1350
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, v0, Lorg/mozilla/javascript/NativeArray;

    if-eqz v1, :cond_1

    .line 1351
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    .line 1352
    .local v1, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v2, v1, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v2, :cond_1

    .line 1353
    const/4 v2, 0x0

    .local v2, "i":I
    iget-wide v3, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v3, v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "j":I
    :goto_0
    if-ge v2, v3, :cond_0

    .line 1354
    iget-object v4, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v4, v4, v2

    .line 1355
    .local v4, "temp":Ljava/lang/Object;
    iget-object v5, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v6, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v6, v6, v3

    aput-object v6, v5, v2

    .line 1356
    iget-object v5, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aput-object v4, v5, v3

    .line 1353
    .end local v4    # "temp":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    .line 1358
    .end local v2    # "i":I
    .end local v3    # "j":I
    :cond_0
    return-object v0

    .line 1361
    .end local v1    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_1
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 1363
    .local v1, "len":J
    const-wide/16 v3, 0x2

    div-long v3, v1, v3

    .line 1364
    .local v3, "half":J
    const-wide/16 v5, 0x0

    .local v5, "i":J
    :goto_1
    cmp-long v7, v5, v3

    if-gez v7, :cond_2

    .line 1365
    sub-long v7, v1, v5

    const-wide/16 v9, 0x1

    sub-long/2addr v7, v9

    .line 1366
    .local v7, "j":J
    invoke-static {v0, v5, v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v11

    .line 1367
    .local v11, "temp1":Ljava/lang/Object;
    invoke-static {v0, v7, v8}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v12

    .line 1368
    .local v12, "temp2":Ljava/lang/Object;
    invoke-static {p0, v0, v5, v6, v12}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1369
    invoke-static {p0, v0, v7, v8, v11}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1364
    .end local v7    # "j":J
    .end local v11    # "temp1":Ljava/lang/Object;
    .end local v12    # "temp2":Ljava/lang/Object;
    add-long/2addr v5, v9

    goto :goto_1

    .line 1371
    .end local v5    # "i":J
    :cond_2
    return-object v0
.end method

.method private static js_shift(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1486
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1488
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v1, v0, Lorg/mozilla/javascript/NativeArray;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1

    if-eqz v1, :cond_1

    .line 1489
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    .line 1490
    .local v1, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v6, v1, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v6, :cond_1

    iget-wide v6, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v6, v6, v2

    if-lez v6, :cond_1

    .line 1491
    iget-wide v2, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    sub-long/2addr v2, v4

    iput-wide v2, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1492
    iget v2, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1493
    iget-object v2, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    const/4 v4, 0x0

    aget-object v2, v2, v4

    .line 1494
    .local v2, "result":Ljava/lang/Object;
    iget-object v5, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v6, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v7, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v7, v7

    invoke-static {v5, v3, v6, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1495
    iget-object v3, v1, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-wide v4, v1, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v4, v4

    sget-object v5, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    aput-object v5, v3, v4

    .line 1496
    sget-object v3, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne v2, v3, :cond_0

    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    return-object v3

    .line 1500
    .end local v1    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v2    # "result":Ljava/lang/Object;
    :cond_1
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v6

    .line 1501
    .local v6, "length":J
    cmp-long v1, v6, v2

    if-lez v1, :cond_3

    .line 1502
    const-wide/16 v8, 0x0

    .line 1503
    .local v8, "i":J
    sub-long/2addr v6, v4

    .line 1506
    invoke-static {p0, v0, v8, v9}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 1512
    .local v1, "result":Ljava/lang/Object;
    cmp-long v2, v6, v2

    if-lez v2, :cond_2

    .line 1513
    const-wide/16 v2, 0x1

    move-wide v8, v2

    :goto_1
    cmp-long v2, v8, v6

    if-gtz v2, :cond_2

    .line 1514
    invoke-static {v0, v8, v9}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v2

    .line 1515
    .local v2, "temp":Ljava/lang/Object;
    sub-long v10, v8, v4

    invoke-static {p0, v0, v10, v11, v2}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1513
    .end local v2    # "temp":Ljava/lang/Object;
    add-long/2addr v8, v4

    goto :goto_1

    .line 1520
    :cond_2
    invoke-static {v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    .line 1521
    .end local v8    # "i":J
    goto :goto_2

    .line 1522
    .end local v1    # "result":Ljava/lang/Object;
    :cond_3
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1524
    .restart local v1    # "result":Ljava/lang/Object;
    :goto_2
    invoke-static {p0, v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1525
    return-object v1
.end method

.method private static js_slice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1805
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1807
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v3

    .line 1810
    .local v3, "len":J
    array-length v5, v1

    const/4 v6, 0x0

    if-nez v5, :cond_0

    .line 1811
    const-wide/16 v7, 0x0

    .line 1812
    .local v7, "begin":J
    move-wide v9, v3

    .local v9, "end":J
    goto :goto_1

    .line 1814
    .end local v7    # "begin":J
    .end local v9    # "end":J
    :cond_0
    aget-object v5, v1, v6

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v7

    invoke-static {v7, v8, v3, v4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->toSliceIndex(DJ)J

    move-result-wide v7

    .line 1815
    .restart local v7    # "begin":J
    array-length v5, v1

    const/4 v9, 0x1

    if-eq v5, v9, :cond_2

    aget-object v5, v1, v9

    sget-object v10, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v5, v10, :cond_1

    goto :goto_0

    .line 1818
    :cond_1
    aget-object v5, v1, v9

    .line 1820
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v9

    .line 1819
    invoke-static {v9, v10, v3, v4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->toSliceIndex(DJ)J

    move-result-wide v9

    .restart local v9    # "end":J
    goto :goto_1

    .line 1816
    .end local v9    # "end":J
    :cond_2
    :goto_0
    move-wide v9, v3

    .line 1824
    .restart local v9    # "end":J
    :goto_1
    sub-long v11, v9, v7

    const-wide/32 v13, 0x7fffffff

    cmp-long v5, v11, v13

    if-gtz v5, :cond_5

    .line 1829
    move-object/from16 v5, p1

    invoke-virtual {v0, v5, v6}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 1830
    .local v6, "result":Lorg/mozilla/javascript/Scriptable;
    move-wide v11, v7

    .local v11, "slot":J
    :goto_2
    cmp-long v13, v11, v9

    if-gez v13, :cond_4

    .line 1831
    invoke-static {v2, v11, v12}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v13

    .line 1832
    .local v13, "temp":Ljava/lang/Object;
    sget-object v14, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v13, v14, :cond_3

    .line 1833
    sub-long v14, v11, v7

    invoke-static {v0, v6, v14, v15, v13}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1830
    .end local v13    # "temp":Ljava/lang/Object;
    :cond_3
    const-wide/16 v13, 0x1

    add-long/2addr v11, v13

    goto :goto_2

    .line 1836
    .end local v11    # "slot":J
    :cond_4
    const-wide/16 v11, 0x0

    sub-long v13, v9, v7

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    invoke-static {v0, v6, v11, v12}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1838
    return-object v6

    .line 1825
    .end local v6    # "result":Lorg/mozilla/javascript/Scriptable;
    :cond_5
    move-object/from16 v5, p1

    const-string v11, "msg.arraylength.bad"

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v11, v6}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 1826
    .local v6, "msg":Ljava/lang/String;
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v11

    throw v11
.end method

.method private static js_sort(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1380
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1381
    .local v0, "o":Lorg/mozilla/javascript/Scriptable;
    nop

    .line 1382
    invoke-static {p0, p1, p3}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getSortComparator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/util/Comparator;

    move-result-object v1

    .line 1383
    .local v1, "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/Object;>;"
    invoke-static {p0, v0, v1}, Lorg/mozilla/javascript/NativeArray;->sort(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/util/Comparator;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    return-object v2
.end method

.method private static js_splice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1570
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1572
    .local v2, "o":Lorg/mozilla/javascript/Scriptable;
    const/4 v3, 0x0

    .line 1573
    .local v3, "na":Lorg/mozilla/javascript/NativeArray;
    const/4 v4, 0x0

    .line 1574
    .local v4, "denseMode":Z
    instance-of v5, v2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v5, :cond_0

    .line 1575
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/NativeArray;

    .line 1576
    iget-boolean v4, v3, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 1580
    :cond_0
    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/NativeArray;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 1581
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v5, "scope":Lorg/mozilla/javascript/Scriptable;
    array-length v6, v1

    .line 1582
    .local v6, "argc":I
    const/4 v7, 0x0

    if-nez v6, :cond_1

    invoke-virtual {v0, v5, v7}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    return-object v7

    .line 1583
    :cond_1
    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v8

    .line 1586
    .local v8, "length":J
    aget-object v10, v1, v7

    .line 1587
    invoke-static {v10}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v10

    invoke-static {v10, v11, v8, v9}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->toSliceIndex(DJ)J

    move-result-wide v10

    .line 1588
    .local v10, "begin":J
    add-int/lit8 v6, v6, -0x1

    .line 1592
    array-length v12, v1

    const/4 v13, 0x1

    if-ne v12, v13, :cond_2

    .line 1593
    sub-long v14, v8, v10

    move-wide/from16 v16, v8

    .local v14, "actualDeleteCount":J
    goto :goto_1

    .line 1595
    .end local v14    # "actualDeleteCount":J
    :cond_2
    aget-object v12, v1, v13

    invoke-static {v12}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v14

    .line 1596
    .local v14, "dcount":D
    const-wide/16 v16, 0x0

    cmpg-double v12, v14, v16

    if-gez v12, :cond_3

    .line 1597
    const-wide/16 v16, 0x0

    move-wide/from16 v30, v16

    move-wide/from16 v16, v8

    move-wide/from16 v7, v30

    .local v16, "actualDeleteCount":J
    goto :goto_0

    .line 1598
    .end local v16    # "actualDeleteCount":J
    :cond_3
    move-wide/from16 v16, v8

    .end local v8    # "length":J
    .local v16, "length":J
    sub-long v7, v16, v10

    long-to-double v7, v7

    cmpl-double v7, v14, v7

    if-lez v7, :cond_4

    .line 1599
    sub-long v8, v16, v10

    move-wide v7, v8

    .local v8, "actualDeleteCount":J
    goto :goto_0

    .line 1601
    .end local v8    # "actualDeleteCount":J
    :cond_4
    double-to-long v7, v14

    .line 1603
    .local v7, "actualDeleteCount":J
    :goto_0
    add-int/lit8 v6, v6, -0x1

    move-wide v14, v7

    .line 1606
    .end local v7    # "actualDeleteCount":J
    .local v14, "actualDeleteCount":J
    :goto_1
    add-long v7, v10, v14

    .line 1607
    .local v7, "end":J
    move v9, v13

    move-wide/from16 v18, v14

    .end local v14    # "actualDeleteCount":J
    .local v18, "actualDeleteCount":J
    int-to-long v13, v6

    sub-long v13, v13, v18

    .line 1609
    .local v13, "delta":J
    move-wide/from16 v20, v10

    move v11, v9

    .end local v10    # "begin":J
    .local v20, "begin":J
    add-long v9, v16, v13

    long-to-double v9, v9

    const-wide v22, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v9, v9, v22

    if-gtz v9, :cond_15

    .line 1612
    const-wide/32 v9, 0x7fffffff

    cmp-long v12, v18, v9

    if-gtz v12, :cond_14

    .line 1619
    const-wide/16 v22, 0x0

    cmp-long v12, v18, v22

    const/16 v15, 0x78

    const-wide/16 v24, 0x1

    if-eqz v12, :cond_9

    .line 1620
    cmp-long v12, v18, v24

    if-nez v12, :cond_5

    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v12

    if-ne v12, v15, :cond_5

    .line 1632
    move-wide/from16 v26, v9

    move-wide/from16 v9, v20

    .end local v20    # "begin":J
    .local v9, "begin":J
    invoke-static {v0, v2, v9, v10}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v12

    move/from16 v21, v4

    move/from16 v20, v11

    move-wide/from16 v28, v13

    .local v12, "result":Ljava/lang/Object;
    goto :goto_3

    .line 1620
    .end local v9    # "begin":J
    .end local v12    # "result":Ljava/lang/Object;
    .restart local v20    # "begin":J
    :cond_5
    move-wide/from16 v26, v9

    move-wide/from16 v9, v20

    .line 1634
    .end local v20    # "begin":J
    .restart local v9    # "begin":J
    if-eqz v4, :cond_6

    .line 1635
    move/from16 v20, v11

    sub-long v11, v7, v9

    long-to-int v11, v11

    .line 1636
    .local v11, "intLen":I
    new-array v12, v11, [Ljava/lang/Object;

    .line 1637
    .local v12, "copy":[Ljava/lang/Object;
    iget-object v15, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    move/from16 v21, v4

    .end local v4    # "denseMode":Z
    .local v21, "denseMode":Z
    long-to-int v4, v9

    move-wide/from16 v28, v13

    const/4 v13, 0x0

    .end local v13    # "delta":J
    .local v28, "delta":J
    invoke-static {v15, v4, v12, v13, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1638
    invoke-virtual {v0, v5, v12}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    .line 1639
    .end local v11    # "intLen":I
    .local v12, "result":Ljava/lang/Object;
    goto :goto_3

    .line 1640
    .end local v12    # "result":Ljava/lang/Object;
    .end local v21    # "denseMode":Z
    .end local v28    # "delta":J
    .restart local v4    # "denseMode":Z
    .restart local v13    # "delta":J
    :cond_6
    move/from16 v21, v4

    move/from16 v20, v11

    move-wide/from16 v28, v13

    const/4 v13, 0x0

    .end local v4    # "denseMode":Z
    .end local v13    # "delta":J
    .restart local v21    # "denseMode":Z
    .restart local v28    # "delta":J
    invoke-virtual {v0, v5, v13}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 1641
    .local v4, "resultArray":Lorg/mozilla/javascript/Scriptable;
    move-wide v11, v9

    .local v11, "last":J
    :goto_2
    cmp-long v13, v11, v7

    if-eqz v13, :cond_8

    .line 1642
    invoke-static {v2, v11, v12}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v13

    .line 1643
    .local v13, "temp":Ljava/lang/Object;
    sget-object v14, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v13, v14, :cond_7

    .line 1644
    sub-long v14, v11, v9

    invoke-static {v0, v4, v14, v15, v13}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1641
    .end local v13    # "temp":Ljava/lang/Object;
    :cond_7
    add-long v11, v11, v24

    goto :goto_2

    .line 1648
    .end local v11    # "last":J
    :cond_8
    sub-long v11, v7, v9

    invoke-static {v0, v4, v11, v12}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1649
    move-object v12, v4

    .line 1650
    .end local v4    # "resultArray":Lorg/mozilla/javascript/Scriptable;
    .restart local v12    # "result":Ljava/lang/Object;
    goto :goto_3

    .line 1653
    .end local v9    # "begin":J
    .end local v12    # "result":Ljava/lang/Object;
    .end local v21    # "denseMode":Z
    .end local v28    # "delta":J
    .local v4, "denseMode":Z
    .local v13, "delta":J
    .restart local v20    # "begin":J
    :cond_9
    move-wide/from16 v26, v9

    move-wide/from16 v28, v13

    move-wide/from16 v9, v20

    move/from16 v21, v4

    move/from16 v20, v11

    .end local v4    # "denseMode":Z
    .end local v13    # "delta":J
    .end local v20    # "begin":J
    .restart local v9    # "begin":J
    .restart local v21    # "denseMode":Z
    .restart local v28    # "delta":J
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v4

    if-ne v4, v15, :cond_a

    .line 1655
    sget-object v12, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .restart local v12    # "result":Ljava/lang/Object;
    goto :goto_3

    .line 1657
    .end local v12    # "result":Ljava/lang/Object;
    :cond_a
    const/4 v13, 0x0

    invoke-virtual {v0, v5, v13}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    .line 1662
    .restart local v12    # "result":Ljava/lang/Object;
    :goto_3
    if-eqz v21, :cond_e

    add-long v13, v16, v28

    cmp-long v4, v13, v26

    if-gez v4, :cond_e

    add-long v13, v16, v28

    long-to-int v4, v13

    .line 1664
    invoke-direct {v3, v4}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 1665
    iget-object v4, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v11, v7

    iget-object v13, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    int-to-long v14, v6

    add-long/2addr v14, v9

    long-to-int v14, v14

    move-wide/from16 v26, v7

    .end local v7    # "end":J
    .local v26, "end":J
    sub-long v7, v16, v26

    long-to-int v7, v7

    invoke-static {v4, v11, v13, v14, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1667
    if-lez v6, :cond_b

    .line 1668
    iget-object v4, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v7, v9

    const/4 v8, 0x2

    invoke-static {v1, v8, v4, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1670
    :cond_b
    cmp-long v4, v28, v22

    if-gez v4, :cond_c

    .line 1671
    iget-object v4, v3, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    add-long v7, v16, v28

    long-to-int v7, v7

    move-wide/from16 v13, v16

    .end local v16    # "length":J
    .local v13, "length":J
    long-to-int v8, v13

    sget-object v11, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    invoke-static {v4, v7, v8, v11}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    goto :goto_4

    .line 1670
    .end local v13    # "length":J
    .restart local v16    # "length":J
    :cond_c
    move-wide/from16 v13, v16

    .line 1673
    .end local v16    # "length":J
    .restart local v13    # "length":J
    :goto_4
    add-long v7, v13, v28

    iput-wide v7, v3, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1674
    iget v4, v3, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v3, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1675
    return-object v12

    .line 1664
    .end local v13    # "length":J
    .end local v26    # "end":J
    .restart local v7    # "end":J
    .restart local v16    # "length":J
    :cond_d
    move-wide/from16 v26, v7

    move-wide/from16 v13, v16

    .end local v7    # "end":J
    .end local v16    # "length":J
    .restart local v13    # "length":J
    .restart local v26    # "end":J
    goto :goto_5

    .line 1662
    .end local v13    # "length":J
    .end local v26    # "end":J
    .restart local v7    # "end":J
    .restart local v16    # "length":J
    :cond_e
    move-wide/from16 v26, v7

    move-wide/from16 v13, v16

    .line 1678
    .end local v7    # "end":J
    .end local v16    # "length":J
    .restart local v13    # "length":J
    .restart local v26    # "end":J
    :goto_5
    cmp-long v4, v28, v22

    if-lez v4, :cond_10

    .line 1679
    sub-long v7, v13, v24

    .local v7, "last":J
    :goto_6
    cmp-long v4, v7, v26

    if-ltz v4, :cond_f

    .line 1680
    invoke-static {v2, v7, v8}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v4

    .line 1681
    .local v4, "temp":Ljava/lang/Object;
    move-wide v15, v7

    .end local v7    # "last":J
    .local v15, "last":J
    add-long v7, v15, v28

    invoke-static {v0, v2, v7, v8, v4}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1679
    .end local v4    # "temp":Ljava/lang/Object;
    sub-long v7, v15, v24

    .end local v15    # "last":J
    .restart local v7    # "last":J
    goto :goto_6

    :cond_f
    move-wide v15, v7

    .end local v7    # "last":J
    goto :goto_9

    .line 1683
    :cond_10
    cmp-long v4, v28, v22

    if-gez v4, :cond_12

    .line 1684
    move-wide/from16 v7, v26

    .restart local v7    # "last":J
    :goto_7
    cmp-long v4, v7, v13

    if-gez v4, :cond_11

    .line 1685
    invoke-static {v2, v7, v8}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v4

    .line 1686
    .restart local v4    # "temp":Ljava/lang/Object;
    move-wide v15, v7

    .end local v7    # "last":J
    .restart local v15    # "last":J
    add-long v7, v15, v28

    invoke-static {v0, v2, v7, v8, v4}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1684
    .end local v4    # "temp":Ljava/lang/Object;
    add-long v7, v15, v24

    .end local v15    # "last":J
    .restart local v7    # "last":J
    goto :goto_7

    :cond_11
    move-wide v15, v7

    .line 1692
    .end local v7    # "last":J
    sub-long v7, v13, v24

    .local v7, "k":J
    :goto_8
    add-long v15, v13, v28

    cmp-long v4, v7, v15

    if-ltz v4, :cond_12

    .line 1693
    invoke-static {v2, v7, v8}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    .line 1692
    sub-long v7, v7, v24

    goto :goto_8

    .line 1698
    .end local v7    # "k":J
    :cond_12
    :goto_9
    array-length v4, v1

    sub-int/2addr v4, v6

    .line 1699
    .local v4, "argoffset":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_a
    if-ge v7, v6, :cond_13

    .line 1700
    move-object v8, v3

    move/from16 p1, v4

    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v4    # "argoffset":I
    .local v8, "na":Lorg/mozilla/javascript/NativeArray;
    .local p1, "argoffset":I
    int-to-long v3, v7

    add-long/2addr v3, v9

    add-int v11, v7, p1

    aget-object v11, v1, v11

    invoke-static {v0, v2, v3, v4, v11}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1699
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, p1

    move-object v3, v8

    goto :goto_a

    .end local v8    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local p1    # "argoffset":I
    .restart local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .restart local v4    # "argoffset":I
    :cond_13
    move-object v8, v3

    .line 1704
    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v7    # "i":I
    .restart local v8    # "na":Lorg/mozilla/javascript/NativeArray;
    add-long v3, v13, v28

    invoke-static {v0, v2, v3, v4}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    .line 1705
    return-object v12

    .line 1613
    .end local v8    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v9    # "begin":J
    .end local v12    # "result":Ljava/lang/Object;
    .end local v21    # "denseMode":Z
    .end local v26    # "end":J
    .end local v28    # "delta":J
    .restart local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .local v4, "denseMode":Z
    .local v7, "end":J
    .local v13, "delta":J
    .restart local v16    # "length":J
    .restart local v20    # "begin":J
    :cond_14
    move-object v8, v3

    move/from16 v21, v4

    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v4    # "denseMode":Z
    .restart local v8    # "na":Lorg/mozilla/javascript/NativeArray;
    .restart local v21    # "denseMode":Z
    const-string v3, "msg.arraylength.bad"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 1614
    .local v3, "msg":Ljava/lang/String;
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 1610
    .end local v8    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v21    # "denseMode":Z
    .local v3, "na":Lorg/mozilla/javascript/NativeArray;
    .restart local v4    # "denseMode":Z
    :cond_15
    move-wide/from16 v28, v13

    move-wide/from16 v13, v16

    move-object v8, v3

    move/from16 v21, v4

    .end local v3    # "na":Lorg/mozilla/javascript/NativeArray;
    .end local v4    # "denseMode":Z
    .end local v16    # "length":J
    .restart local v8    # "na":Lorg/mozilla/javascript/NativeArray;
    .local v13, "length":J
    .restart local v21    # "denseMode":Z
    .restart local v28    # "delta":J
    add-long v3, v13, v28

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "msg.arraylength.too.big"

    invoke-static {v4, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3
.end method

.method private static js_toReversed(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2235
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2236
    .local v0, "source":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v0}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v1

    .line 2238
    .local v1, "len":J
    const-wide/32 v3, 0x7fffffff

    cmp-long v3, v1, v3

    if-gtz v3, :cond_1

    .line 2242
    long-to-int v3, v1

    invoke-virtual {p0, p1, v3}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 2244
    .local v3, "result":Lorg/mozilla/javascript/Scriptable;
    const/4 v4, 0x0

    .local v4, "k":I
    :goto_0
    int-to-long v5, v4

    cmp-long v5, v5, v1

    if-gez v5, :cond_0

    .line 2245
    long-to-int v5, v1

    sub-int/2addr v5, v4

    add-int/lit8 v5, v5, -0x1

    .line 2246
    .local v5, "from":I
    int-to-long v6, v5

    invoke-static {p0, v0, v6, v7}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v6

    .line 2247
    .local v6, "fromValue":Ljava/lang/Object;
    int-to-long v7, v4

    invoke-static {p0, v3, v7, v8, v6}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2244
    .end local v5    # "from":I
    .end local v6    # "fromValue":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2250
    .end local v4    # "k":I
    :cond_0
    return-object v3

    .line 2239
    .end local v3    # "result":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "msg.arraylength.bad"

    invoke-static {v4, v3}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 2240
    .local v3, "msg":Ljava/lang/String;
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4
.end method

.method private static js_toSorted(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2212
    nop

    .line 2213
    invoke-static {p0, p1, p3}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getSortComparator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/util/Comparator;

    move-result-object v0

    .line 2215
    .local v0, "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/Object;>;"
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 2216
    .local v1, "source":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v1}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v2

    .line 2218
    .local v2, "len":J
    const-wide/32 v4, 0x7fffffff

    cmp-long v4, v2, v4

    if-gtz v4, :cond_1

    .line 2222
    long-to-int v4, v2

    invoke-virtual {p0, p1, v4}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 2224
    .local v4, "result":Lorg/mozilla/javascript/Scriptable;
    const/4 v5, 0x0

    .local v5, "k":I
    :goto_0
    int-to-long v6, v5

    cmp-long v6, v6, v2

    if-gez v6, :cond_0

    .line 2225
    int-to-long v6, v5

    invoke-static {p0, v1, v6, v7}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v6

    .line 2226
    .local v6, "fromValue":Ljava/lang/Object;
    int-to-long v7, v5

    invoke-static {p0, v4, v7, v8, v6}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2224
    .end local v6    # "fromValue":Ljava/lang/Object;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 2229
    .end local v5    # "k":I
    :cond_0
    invoke-static {p0, v4, v0}, Lorg/mozilla/javascript/NativeArray;->sort(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/util/Comparator;)Lorg/mozilla/javascript/Scriptable;

    .line 2230
    return-object v4

    .line 2219
    .end local v4    # "result":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "msg.arraylength.bad"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 2220
    .local v4, "msg":Ljava/lang/String;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5
.end method

.method private static js_toSpliced(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2255
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 2256
    .local v2, "source":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v3

    .line 2258
    .local v3, "len":J
    const-wide/16 v5, 0x0

    .line 2259
    .local v5, "actualStart":J
    array-length v7, v1

    const/4 v8, 0x0

    if-lez v7, :cond_0

    .line 2260
    aget-object v7, v1, v8

    .line 2261
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v9

    invoke-static {v9, v10, v3, v4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->toSliceIndex(DJ)J

    move-result-wide v5

    .line 2264
    :cond_0
    array-length v7, v1

    const-wide/16 v9, 0x0

    const/4 v11, 0x2

    if-le v7, v11, :cond_1

    array-length v7, v1

    sub-int/2addr v7, v11

    int-to-long v11, v7

    goto :goto_0

    :cond_1
    move-wide v11, v9

    .line 2267
    .local v11, "insertCount":J
    :goto_0
    array-length v7, v1

    if-nez v7, :cond_2

    .line 2268
    const-wide/16 v9, 0x0

    move-wide v15, v3

    .local v9, "actualSkipCount":J
    goto :goto_1

    .line 2269
    .end local v9    # "actualSkipCount":J
    :cond_2
    array-length v7, v1

    const/4 v13, 0x1

    if-ne v7, v13, :cond_3

    .line 2270
    sub-long v9, v3, v5

    move-wide v15, v3

    .restart local v9    # "actualSkipCount":J
    goto :goto_1

    .line 2272
    .end local v9    # "actualSkipCount":J
    :cond_3
    invoke-static {v1, v13}, Lorg/mozilla/javascript/ScriptRuntime;->toLength([Ljava/lang/Object;I)J

    move-result-wide v13

    .line 2273
    .local v13, "sc":J
    move-wide v15, v3

    .end local v3    # "len":J
    .local v15, "len":J
    sub-long v3, v15, v5

    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 2276
    .end local v13    # "sc":J
    .restart local v9    # "actualSkipCount":J
    :goto_1
    add-long v3, v15, v11

    sub-long/2addr v3, v9

    .line 2277
    .local v3, "newLen":J
    long-to-double v13, v3

    const-wide v17, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v7, v13, v17

    if-gtz v7, :cond_8

    .line 2280
    const-wide/32 v13, 0x7fffffff

    cmp-long v7, v3, v13

    if-gtz v7, :cond_7

    .line 2285
    long-to-int v7, v3

    move-object/from16 v13, p1

    invoke-virtual {v0, v13, v7}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v7

    .line 2287
    .local v7, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v17, 0x0

    .line 2288
    .local v17, "i":J
    add-long v19, v5, v9

    move-wide/from16 v21, v3

    move-wide/from16 v3, v17

    .line 2290
    .end local v17    # "i":J
    .local v3, "i":J
    .local v19, "r":J
    .local v21, "newLen":J
    :goto_2
    cmp-long v8, v3, v5

    const-wide/16 v17, 0x1

    if-gez v8, :cond_4

    .line 2291
    invoke-static {v0, v2, v3, v4}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v8

    .line 2292
    .local v8, "e":Ljava/lang/Object;
    invoke-static {v0, v7, v3, v4, v8}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2293
    add-long v3, v3, v17

    .line 2294
    .end local v8    # "e":Ljava/lang/Object;
    goto :goto_2

    .line 2296
    :cond_4
    const/4 v8, 0x2

    .local v8, "j":I
    :goto_3
    array-length v14, v1

    if-ge v8, v14, :cond_5

    .line 2297
    aget-object v14, v1, v8

    invoke-static {v0, v7, v3, v4, v14}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2298
    add-long v3, v3, v17

    .line 2296
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_5
    move-wide/from16 v23, v19

    move-wide/from16 v19, v5

    move-wide/from16 v5, v23

    .line 2301
    .end local v8    # "j":I
    .local v5, "r":J
    .local v19, "actualStart":J
    :goto_4
    cmp-long v8, v3, v21

    if-gez v8, :cond_6

    .line 2302
    invoke-static {v0, v2, v5, v6}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v8

    .line 2303
    .local v8, "e":Ljava/lang/Object;
    invoke-static {v0, v7, v3, v4, v8}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2304
    add-long v3, v3, v17

    .line 2305
    add-long v5, v5, v17

    .line 2306
    .end local v8    # "e":Ljava/lang/Object;
    goto :goto_4

    .line 2308
    :cond_6
    return-object v7

    .line 2281
    .end local v7    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v19    # "actualStart":J
    .end local v21    # "newLen":J
    .local v3, "newLen":J
    .local v5, "actualStart":J
    :cond_7
    move-wide/from16 v21, v3

    .end local v3    # "newLen":J
    .restart local v21    # "newLen":J
    const-string v3, "msg.arraylength.bad"

    new-array v4, v8, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 2282
    .local v3, "msg":Ljava/lang/String;
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 2278
    .end local v21    # "newLen":J
    .local v3, "newLen":J
    :cond_8
    move-wide/from16 v21, v3

    .end local v3    # "newLen":J
    .restart local v21    # "newLen":J
    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "msg.arraylength.too.big"

    invoke-static {v4, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3
.end method

.method private static js_unshift(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1530
    move-object/from16 v0, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 1532
    .local v1, "o":Lorg/mozilla/javascript/Scriptable;
    instance-of v2, v1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v2, :cond_0

    .line 1533
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/NativeArray;

    .line 1534
    .local v2, "na":Lorg/mozilla/javascript/NativeArray;
    iget-boolean v3, v2, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v3, :cond_0

    iget-wide v3, v2, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v3, v3

    array-length v4, v0

    add-int/2addr v3, v4

    invoke-direct {v2, v3}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1535
    iget-object v3, v2, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    iget-object v4, v2, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v5, v0

    iget-wide v6, v2, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-int v6, v6

    const/4 v7, 0x0

    invoke-static {v3, v7, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1536
    iget-object v3, v2, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v4, v0

    invoke-static {v0, v7, v3, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1537
    iget-wide v3, v2, Lorg/mozilla/javascript/NativeArray;->length:J

    array-length v5, v0

    int-to-long v5, v5

    add-long/2addr v3, v5

    iput-wide v3, v2, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1538
    iget v3, v2, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1539
    iget-wide v3, v2, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-double v3, v3

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v3

    return-object v3

    .line 1542
    .end local v2    # "na":Lorg/mozilla/javascript/NativeArray;
    :cond_0
    invoke-static {p0, v1}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v2

    .line 1543
    .local v2, "length":J
    array-length v4, v0

    .line 1545
    .local v4, "argc":I
    if-lez v4, :cond_3

    .line 1546
    int-to-long v5, v4

    add-long/2addr v5, v2

    long-to-double v5, v5

    const-wide v7, 0x433fffffffffffffL    # 9.007199254740991E15

    cmpl-double v5, v5, v7

    if-gtz v5, :cond_2

    .line 1551
    const-wide/16 v5, 0x0

    cmp-long v7, v2, v5

    if-lez v7, :cond_1

    .line 1552
    const-wide/16 v7, 0x1

    sub-long v9, v2, v7

    .local v9, "last":J
    :goto_0
    cmp-long v11, v9, v5

    if-ltz v11, :cond_1

    .line 1553
    invoke-static {v1, v9, v10}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v11

    .line 1554
    .local v11, "temp":Ljava/lang/Object;
    int-to-long v12, v4

    add-long/2addr v12, v9

    invoke-static {p0, v1, v12, v13, v11}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1552
    .end local v11    # "temp":Ljava/lang/Object;
    sub-long/2addr v9, v7

    goto :goto_0

    .line 1559
    .end local v9    # "last":J
    :cond_1
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    array-length v6, v0

    if-ge v5, v6, :cond_3

    .line 1560
    int-to-long v6, v5

    aget-object v8, v0, v5

    invoke-static {p0, v1, v6, v7, v8}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1559
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1547
    .end local v5    # "i":I
    :cond_2
    int-to-long v5, v4

    add-long/2addr v5, v2

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "msg.arraylength.too.big"

    invoke-static {v6, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 1564
    :cond_3
    int-to-long v5, v4

    add-long/2addr v2, v5

    .line 1565
    invoke-static {p0, v1, v2, v3}, Lorg/mozilla/javascript/NativeArray;->setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v5

    return-object v5
.end method

.method private static js_with(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2312
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 2314
    .local v2, "source":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v2}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v3

    .line 2315
    .local v3, "len":J
    array-length v5, v1

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    if-lez v5, :cond_0

    aget-object v5, v1, v6

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v9

    double-to-int v5, v9

    int-to-long v9, v5

    goto :goto_0

    :cond_0
    move-wide v9, v7

    .line 2316
    .local v9, "relativeIndex":J
    :goto_0
    cmp-long v5, v9, v7

    if-ltz v5, :cond_1

    move-wide v11, v9

    goto :goto_1

    :cond_1
    add-long v11, v3, v9

    .line 2318
    .local v11, "actualIndex":J
    :goto_1
    cmp-long v5, v11, v7

    if-ltz v5, :cond_6

    cmp-long v5, v11, v3

    if-gez v5, :cond_6

    .line 2321
    const-wide/32 v7, 0x7fffffff

    cmp-long v5, v3, v7

    if-gtz v5, :cond_5

    .line 2326
    long-to-int v5, v3

    move-object/from16 v7, p1

    invoke-virtual {v0, v7, v5}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 2327
    .local v5, "result":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v13, 0x0

    .local v13, "k":J
    :goto_2
    cmp-long v6, v13, v3

    if-gez v6, :cond_4

    .line 2329
    cmp-long v6, v13, v11

    if-nez v6, :cond_3

    .line 2330
    array-length v6, v1

    const/4 v8, 0x1

    if-le v6, v8, :cond_2

    aget-object v6, v1, v8

    goto :goto_3

    :cond_2
    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .local v6, "value":Ljava/lang/Object;
    :goto_3
    goto :goto_4

    .line 2332
    .end local v6    # "value":Ljava/lang/Object;
    :cond_3
    invoke-static {v0, v2, v13, v14}, Lorg/mozilla/javascript/NativeArray;->getElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v6

    .line 2334
    .restart local v6    # "value":Ljava/lang/Object;
    :goto_4
    invoke-static {v0, v5, v13, v14, v6}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 2327
    .end local v6    # "value":Ljava/lang/Object;
    const-wide/16 v15, 0x1

    add-long/2addr v13, v15

    goto :goto_2

    .line 2337
    .end local v13    # "k":J
    :cond_4
    return-object v5

    .line 2322
    .end local v5    # "result":Lorg/mozilla/javascript/Scriptable;
    :cond_5
    move-object/from16 v7, p1

    const-string v5, "msg.arraylength.bad"

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 2323
    .local v5, "msg":Ljava/lang/String;
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6

    .line 2318
    .end local v5    # "msg":Ljava/lang/String;
    :cond_6
    move-object/from16 v7, p1

    .line 2319
    const-string v5, "index out of range"

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5
.end method

.method private makeUnscopables()Ljava/lang/Object;
    .locals 7

    .line 575
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 578
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_0

    .line 579
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 580
    .local v1, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    move-object v1, v2

    check-cast v1, Lorg/mozilla/javascript/NativeObject;

    .line 581
    .local v1, "obj":Lorg/mozilla/javascript/NativeObject;
    goto :goto_0

    .line 582
    .end local v1    # "obj":Lorg/mozilla/javascript/NativeObject;
    :cond_0
    new-instance v1, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v1}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 585
    .restart local v1    # "obj":Lorg/mozilla/javascript/NativeObject;
    :goto_0
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lorg/mozilla/javascript/ScriptableObject;->buildDataDescriptor(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v2

    .line 586
    .local v2, "desc":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v4, Lorg/mozilla/javascript/NativeArray;->UNSCOPABLES:[Ljava/lang/String;

    array-length v5, v4

    :goto_1
    if-ge v3, v5, :cond_1

    aget-object v6, v4, v3

    .line 587
    .local v6, "k":Ljava/lang/String;
    invoke-virtual {v1, v0, v6, v2}, Lorg/mozilla/javascript/NativeObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)Z

    .line 586
    .end local v6    # "k":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 589
    :cond_1
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lorg/mozilla/javascript/NativeObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 590
    return-object v1
.end method

.method private static setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J
    .param p4, "value"    # Ljava/lang/Object;

    .line 1172
    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p2, v0

    if-lez v0, :cond_0

    .line 1173
    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    .line 1174
    .local v0, "id":Ljava/lang/String;
    invoke-static {p1, v0, p4}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1175
    .end local v0    # "id":Ljava/lang/String;
    goto :goto_0

    .line 1176
    :cond_0
    long-to-int v0, p2

    invoke-static {p1, v0, p4}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)V

    .line 1178
    :goto_0
    return-void
.end method

.method private setLength(Ljava/lang/Object;)V
    .locals 12
    .param p1, "val"    # Ljava/lang/Object;

    .line 1046
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 1047
    return-void

    .line 1050
    :cond_0
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    .line 1051
    .local v0, "d":D
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(D)J

    move-result-wide v2

    .line 1052
    .local v2, "longVal":J
    long-to-double v4, v2

    cmpl-double v4, v4, v0

    const/4 v5, 0x0

    if-nez v4, :cond_a

    .line 1057
    iget-boolean v4, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v4, :cond_3

    .line 1058
    iget-wide v6, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v4, v2, v6

    if-gez v4, :cond_1

    .line 1060
    iget-object v4, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    long-to-int v5, v2

    iget-object v6, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v6, v6

    sget-object v7, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    invoke-static {v4, v5, v6, v7}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    .line 1061
    iput-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1062
    iget v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1063
    return-void

    .line 1064
    :cond_1
    const-wide/32 v6, 0x55555554

    cmp-long v4, v2, v6

    if-gez v4, :cond_2

    long-to-double v6, v2

    iget-wide v8, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-double v8, v8

    const-wide/high16 v10, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v8, v10

    cmpg-double v4, v6, v8

    if-gez v4, :cond_2

    long-to-int v4, v2

    .line 1066
    invoke-direct {p0, v4}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1067
    iput-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1068
    iget v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1069
    return-void

    .line 1071
    :cond_2
    iput-boolean v5, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 1074
    :cond_3
    iget-wide v6, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v4, v2, v6

    if-gez v4, :cond_9

    .line 1076
    iget-wide v6, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    sub-long/2addr v6, v2

    const-wide/16 v8, 0x1000

    cmp-long v4, v6, v8

    if-lez v4, :cond_8

    .line 1078
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->getIds()[Ljava/lang/Object;

    move-result-object v4

    .line 1079
    .local v4, "e":[Ljava/lang/Object;
    array-length v6, v4

    :goto_0
    if-ge v5, v6, :cond_7

    aget-object v7, v4, v5

    .line 1080
    .local v7, "id":Ljava/lang/Object;
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_5

    .line 1082
    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    .line 1083
    .local v8, "strId":Ljava/lang/String;
    invoke-static {v8}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/String;)J

    move-result-wide v9

    .line 1084
    .local v9, "index":J
    cmp-long v11, v9, v2

    if-ltz v11, :cond_4

    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/NativeArray;->delete(Ljava/lang/String;)V

    .line 1085
    .end local v8    # "strId":Ljava/lang/String;
    .end local v9    # "index":J
    :cond_4
    goto :goto_1

    .line 1086
    :cond_5
    move-object v8, v7

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 1087
    .local v8, "index":I
    int-to-long v9, v8

    cmp-long v9, v9, v2

    if-ltz v9, :cond_6

    invoke-virtual {p0, v8}, Lorg/mozilla/javascript/NativeArray;->delete(I)V

    .line 1079
    .end local v7    # "id":Ljava/lang/Object;
    .end local v8    # "index":I
    :cond_6
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1090
    .end local v4    # "e":[Ljava/lang/Object;
    :cond_7
    goto :goto_3

    .line 1092
    :cond_8
    move-wide v4, v2

    .local v4, "i":J
    :goto_2
    iget-wide v6, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v6, v4, v6

    if-gez v6, :cond_9

    .line 1093
    invoke-static {p0, v4, v5}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    .line 1092
    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    goto :goto_2

    .line 1097
    .end local v4    # "i":J
    :cond_9
    :goto_3
    iput-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 1098
    iget v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 1099
    return-void

    .line 1053
    :cond_a
    const-string v4, "msg.arraylength.bad"

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1054
    .local v4, "msg":Ljava/lang/String;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5
.end method

.method private static setLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "length"    # J

    .line 1139
    long-to-double v0, p2

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    .line 1140
    .local v0, "len":Ljava/lang/Object;
    const-string v1, "length"

    invoke-static {p1, v1, v0}, Lorg/mozilla/javascript/ScriptableObject;->putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1141
    return-object v0
.end method

.method static setMaximumInitialCapacity(I)V
    .locals 0
    .param p0, "maximumInitialCapacity"    # I

    .line 80
    sput p0, Lorg/mozilla/javascript/NativeArray;->maximumInitialCapacity:I

    .line 81
    return-void
.end method

.method private static setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    .locals 1
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J
    .param p4, "value"    # Ljava/lang/Object;

    .line 1182
    sget-object v0, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-ne p4, v0, :cond_0

    .line 1183
    invoke-static {p1, p2, p3}, Lorg/mozilla/javascript/NativeArray;->deleteElem(Lorg/mozilla/javascript/Scriptable;J)V

    goto :goto_0

    .line 1185
    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/NativeArray;->setElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1187
    :goto_0
    return-void
.end method

.method private static sort(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/util/Comparator;)Lorg/mozilla/javascript/Scriptable;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "o"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;)",
            "Lorg/mozilla/javascript/Scriptable;"
        }
    .end annotation

    .line 1387
    .local p2, "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/Object;>;"
    invoke-static {p0, p1}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v0

    .line 1388
    .local v0, "llength":J
    long-to-int v2, v0

    .line 1389
    .local v2, "length":I
    int-to-long v3, v2

    cmp-long v3, v0, v3

    if-nez v3, :cond_2

    .line 1395
    new-array v3, v2, [Ljava/lang/Object;

    .line 1396
    .local v3, "working":[Ljava/lang/Object;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-eq v4, v2, :cond_0

    .line 1397
    int-to-long v5, v4

    invoke-static {p1, v5, v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v3, v4

    .line 1396
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1405
    .end local v4    # "i":I
    :cond_0
    :try_start_0
    invoke-static {v3, p2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1408
    nop

    .line 1411
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_1
    if-ge v4, v2, :cond_1

    .line 1412
    int-to-long v5, v4

    aget-object v7, v3, v4

    invoke-static {p0, p1, v5, v6, v7}, Lorg/mozilla/javascript/NativeArray;->setRawElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 1411
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1415
    .end local v4    # "i":I
    :cond_1
    return-object p1

    .line 1406
    :catch_0
    move-exception v4

    .line 1407
    .local v4, "e":Ljava/lang/IllegalArgumentException;
    return-object p1

    .line 1390
    .end local v3    # "working":[Ljava/lang/Object;
    .end local v4    # "e":Ljava/lang/IllegalArgumentException;
    :cond_2
    nop

    .line 1391
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 1390
    const-string v4, "msg.arraylength.too.big"

    invoke-static {v4, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v3

    throw v3
.end method

.method private static toArrayIndex(D)J
    .locals 4
    .param p0, "d"    # D

    .line 665
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_0

    .line 666
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->toUint32(D)J

    move-result-wide v0

    .line 667
    .local v0, "index":J
    long-to-double v2, v0

    cmpl-double v2, v2, p0

    if-nez v2, :cond_0

    const-wide v2, 0xffffffffL

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 668
    return-wide v0

    .line 671
    .end local v0    # "index":J
    :cond_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static toArrayIndex(Ljava/lang/Object;)J
    .locals 2
    .param p0, "id"    # Ljava/lang/Object;

    .line 644
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 645
    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0

    .line 646
    :cond_0
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_1

    .line 647
    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(D)J

    move-result-wide v0

    return-wide v0

    .line 649
    :cond_1
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static toArrayIndex(Ljava/lang/String;)J
    .locals 4
    .param p0, "id"    # Ljava/lang/String;

    .line 655
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(D)J

    move-result-wide v0

    .line 658
    .local v0, "index":J
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 659
    return-wide v0

    .line 661
    :cond_0
    const-wide/16 v2, -0x1

    return-wide v2
.end method

.method private static toDenseIndex(Ljava/lang/Object;)I
    .locals 4
    .param p0, "id"    # Ljava/lang/Object;

    .line 675
    invoke-static {p0}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/Object;)J

    move-result-wide v0

    .line 676
    .local v0, "index":J
    const-wide/16 v2, 0x0

    cmp-long v2, v2, v0

    if-gtz v2, :cond_0

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    long-to-int v2, v0

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    :goto_0
    return v2
.end method

.method private static toStringHelper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZZ)Ljava/lang/String;
    .locals 21
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "toSource"    # Z
    .param p4, "toLocale"    # Z

    .line 1191
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static/range {p0 .. p2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 1196
    .local v3, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v1, v3}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 1198
    .local v4, "length":J
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v6, 0x100

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v6, v0

    .line 1203
    .local v6, "result":Ljava/lang/StringBuilder;
    if-eqz p3, :cond_0

    .line 1204
    const/16 v0, 0x5b

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1205
    const-string v0, ", "

    move-object v7, v0

    .local v0, "separator":Ljava/lang/String;
    goto :goto_0

    .line 1207
    .end local v0    # "separator":Ljava/lang/String;
    :cond_0
    const-string v0, ","

    move-object v7, v0

    .line 1210
    .local v7, "separator":Ljava/lang/String;
    :goto_0
    const/4 v8, 0x0

    .line 1211
    .local v8, "haslast":Z
    const-wide/16 v9, 0x0

    .line 1214
    .local v9, "i":J
    iget-object v0, v1, Lorg/mozilla/javascript/Context;->iterating:Ljava/util/Set;

    if-nez v0, :cond_1

    .line 1215
    const/4 v0, 0x1

    .line 1216
    .local v0, "toplevel":Z
    const/4 v11, 0x0

    .line 1217
    .local v11, "iterating":Z
    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    iput-object v12, v1, Lorg/mozilla/javascript/Context;->iterating:Ljava/util/Set;

    move v12, v11

    move v11, v0

    goto :goto_1

    .line 1219
    .end local v0    # "toplevel":Z
    .end local v11    # "iterating":Z
    :cond_1
    const/4 v0, 0x0

    .line 1220
    .restart local v0    # "toplevel":Z
    iget-object v11, v1, Lorg/mozilla/javascript/Context;->iterating:Ljava/util/Set;

    invoke-interface {v11, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    move v12, v11

    move v11, v0

    .line 1226
    .end local v0    # "toplevel":Z
    .local v11, "toplevel":Z
    .local v12, "iterating":Z
    :goto_1
    if-nez v12, :cond_d

    .line 1228
    :try_start_0
    iget-object v0, v1, Lorg/mozilla/javascript/Context;->iterating:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1231
    if-eqz p3, :cond_3

    .line 1232
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const-wide/16 v16, 0x0

    const/16 v13, 0x96

    if-ge v0, v13, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    goto :goto_3

    .line 1231
    :cond_3
    const-wide/16 v16, 0x0

    .line 1232
    :goto_2
    const/4 v0, 0x1

    .line 1233
    .local v0, "skipUndefinedAndNull":Z
    :goto_3
    const-wide/16 v9, 0x0

    :goto_4
    cmp-long v13, v9, v4

    if-gez v13, :cond_b

    .line 1234
    cmp-long v13, v9, v16

    if-lez v13, :cond_4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1235
    :cond_4
    invoke-static {v3, v9, v10}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v13

    .line 1236
    .local v13, "elem":Ljava/lang/Object;
    sget-object v14, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v13, v14, :cond_a

    if-eqz v0, :cond_6

    if-eqz v13, :cond_5

    sget-object v14, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v13, v14, :cond_6

    :cond_5
    move/from16 v20, v0

    goto :goto_6

    .line 1242
    :cond_6
    const/4 v8, 0x1

    .line 1244
    if-eqz p3, :cond_7

    .line 1245
    invoke-static {v1, v2, v13}, Lorg/mozilla/javascript/ScriptRuntime;->uneval(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v20, v0

    goto :goto_7

    .line 1247
    :cond_7
    instance-of v14, v13, Ljava/lang/String;

    if-eqz v14, :cond_8

    .line 1248
    move-object v14, v13

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v20, v0

    goto :goto_7

    .line 1251
    :cond_8
    if-eqz p4, :cond_9

    .line 1254
    const-string/jumbo v14, "toLocaleString"

    .line 1255
    invoke-static {v13, v14, v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v14

    .line 1257
    .local v14, "fun":Lorg/mozilla/javascript/Callable;
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v18

    move-object/from16 v19, v18

    .line 1258
    .local v19, "funThis":Lorg/mozilla/javascript/Scriptable;
    sget-object v15, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    move/from16 v20, v0

    move-object/from16 v0, v19

    .end local v19    # "funThis":Lorg/mozilla/javascript/Scriptable;
    .local v0, "funThis":Lorg/mozilla/javascript/Scriptable;
    .local v20, "skipUndefinedAndNull":Z
    invoke-interface {v14, v1, v2, v0, v15}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    move-object v13, v15

    goto :goto_5

    .line 1251
    .end local v14    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v20    # "skipUndefinedAndNull":Z
    .local v0, "skipUndefinedAndNull":Z
    :cond_9
    move/from16 v20, v0

    .line 1260
    .end local v0    # "skipUndefinedAndNull":Z
    .restart local v20    # "skipUndefinedAndNull":Z
    :goto_5
    invoke-static {v13}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 1236
    .end local v20    # "skipUndefinedAndNull":Z
    .restart local v0    # "skipUndefinedAndNull":Z
    :cond_a
    move/from16 v20, v0

    .line 1239
    .end local v0    # "skipUndefinedAndNull":Z
    .restart local v20    # "skipUndefinedAndNull":Z
    :goto_6
    const/4 v0, 0x0

    .line 1240
    .end local v8    # "haslast":Z
    .local v0, "haslast":Z
    move v8, v0

    .line 1233
    .end local v0    # "haslast":Z
    .end local v13    # "elem":Ljava/lang/Object;
    .restart local v8    # "haslast":Z
    :goto_7
    const-wide/16 v13, 0x1

    add-long/2addr v9, v13

    move/from16 v0, v20

    goto :goto_4

    .line 1266
    .end local v20    # "skipUndefinedAndNull":Z
    .local v0, "skipUndefinedAndNull":Z
    :cond_b
    move/from16 v20, v0

    .end local v0    # "skipUndefinedAndNull":Z
    .restart local v20    # "skipUndefinedAndNull":Z
    iget-object v0, v1, Lorg/mozilla/javascript/Context;->iterating:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v13, 0x0

    goto :goto_8

    .line 1269
    .end local v20    # "skipUndefinedAndNull":Z
    :catchall_0
    move-exception v0

    if-eqz v11, :cond_c

    .line 1270
    const/4 v13, 0x0

    iput-object v13, v1, Lorg/mozilla/javascript/Context;->iterating:Ljava/util/Set;

    .line 1272
    :cond_c
    throw v0

    .line 1226
    :cond_d
    const/4 v13, 0x0

    const-wide/16 v16, 0x0

    .line 1269
    :goto_8
    if-eqz v11, :cond_e

    .line 1270
    iput-object v13, v1, Lorg/mozilla/javascript/Context;->iterating:Ljava/util/Set;

    .line 1274
    :cond_e
    if-eqz p3, :cond_10

    .line 1276
    if-nez v8, :cond_f

    cmp-long v0, v9, v16

    if-lez v0, :cond_f

    const-string v0, ", ]"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 1277
    :cond_f
    const/16 v0, 0x5d

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1279
    :cond_10
    :goto_9
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "element"    # Ljava/lang/Object;

    .line 2555
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public add(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 2525
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public addAll(ILjava/util/Collection;)Z
    .locals 1
    .param p1, "index"    # I
    .param p2, "c"    # Ljava/util/Collection;

    .line 2560
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 1
    .param p1, "c"    # Ljava/util/Collection;

    .line 2535
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public clear()V
    .locals 1

    .line 2550
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .line 2344
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/NativeArray;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 3
    .param p1, "c"    # Ljava/util/Collection;

    .line 2369
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .local v1, "aC":Ljava/lang/Object;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return v0

    .end local v1    # "aC":Ljava/lang/Object;
    :cond_0
    goto :goto_0

    .line 2370
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method protected defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)Z
    .locals 8
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;
    .param p3, "desc"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p4, "checkValid"    # Z

    .line 851
    invoke-static {p2}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/Object;)J

    move-result-wide v0

    .line 852
    .local v0, "index":J
    iget-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v2, v0, v2

    const/4 v3, 0x1

    if-ltz v2, :cond_0

    .line 853
    const-wide/16 v4, 0x1

    add-long/2addr v4, v0

    iput-wide v4, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 854
    iget v2, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/2addr v2, v3

    iput v2, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 857
    :cond_0
    const-wide/16 v4, -0x1

    cmp-long v2, v0, v4

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v2, :cond_3

    .line 858
    iget-object v2, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 859
    .local v2, "values":[Ljava/lang/Object;
    const/4 v4, 0x0

    iput-object v4, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    .line 860
    const/4 v4, 0x0

    iput-boolean v4, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 861
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    array-length v6, v2

    if-ge v5, v6, :cond_3

    .line 862
    aget-object v6, v2, v5

    sget-object v7, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v6, v7, :cond_2

    .line 863
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->isExtensible()Z

    move-result v6

    if-nez v6, :cond_1

    .line 867
    invoke-virtual {p0, v5, v4}, Lorg/mozilla/javascript/NativeArray;->setAttributes(II)V

    .line 869
    :cond_1
    aget-object v6, v2, v5

    invoke-virtual {p0, v5, p0, v6}, Lorg/mozilla/javascript/NativeArray;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 861
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 874
    .end local v2    # "values":[Ljava/lang/Object;
    .end local v5    # "i":I
    :cond_3
    invoke-super {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/IdScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)Z

    .line 876
    const-string v2, "length"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 877
    nop

    .line 878
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/NativeArray;->getAttributes(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    .line 880
    :cond_4
    return v3
.end method

.method public delete(I)V
    .locals 2
    .param p1, "index"    # I

    .line 748
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-ge p1, v0, :cond_1

    .line 751
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->isSealed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-nez v0, :cond_0

    .line 752
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Lorg/mozilla/javascript/NativeArray;->isGetterOrSetter(Ljava/lang/String;IZ)Z

    move-result v0

    if-nez v0, :cond_1

    .line 753
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    sget-object v1, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    aput-object v1, v0, p1

    goto :goto_0

    .line 755
    :cond_1
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->delete(I)V

    .line 757
    :goto_0
    return-void
.end method

.method public delete(Lorg/mozilla/javascript/Symbol;)V
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 636
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 637
    const-string/jumbo v0, "values"

    invoke-super {p0, v0}, Lorg/mozilla/javascript/IdScriptableObject;->delete(Ljava/lang/String;)V

    .line 640
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->delete(Lorg/mozilla/javascript/Symbol;)V

    .line 641
    return-void
.end method

.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 363
    sget-object v0, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 364
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, p1

    move-object v1, p2

    move-object v4, p3

    .end local p1    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .end local p2    # "cx":Lorg/mozilla/javascript/Context;
    .end local p3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    .local v2, "f":Lorg/mozilla/javascript/IdFunctionObject;
    .local v4, "scope":Lorg/mozilla/javascript/Scriptable;
    return-object v0

    .line 366
    .end local v1    # "cx":Lorg/mozilla/javascript/Context;
    .end local v2    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .end local v4    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p1    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local p2    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p3    # "scope":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    move-object v2, p1

    move-object v1, p2

    move-object v4, p3

    .end local p1    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .end local p2    # "cx":Lorg/mozilla/javascript/Context;
    .end local p3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local v1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v2    # "f":Lorg/mozilla/javascript/IdFunctionObject;
    .restart local v4    # "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {v2}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result p1

    move-object v5, p4

    move-object v6, p5

    .line 369
    .end local p4    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p5    # "args":[Ljava/lang/Object;
    .local v5, "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v6, "args":[Ljava/lang/Object;
    .local p1, "id":I
    :goto_0
    const/4 p2, 0x1

    const/4 p3, 0x0

    packed-switch p1, :pswitch_data_0

    .line 561
    :pswitch_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 562
    invoke-virtual {v2}, Lorg/mozilla/javascript/IdFunctionObject;->getFunctionName()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "Array.prototype has no method: "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 559
    :pswitch_1
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_with(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 557
    :pswitch_2
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_toSpliced(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 555
    :pswitch_3
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_toSorted(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 553
    :pswitch_4
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_toReversed(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 498
    :pswitch_5
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_flatMap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 495
    :pswitch_6
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_flat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 492
    :pswitch_7
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_at(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 489
    :pswitch_8
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_copyWithin(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 483
    :pswitch_9
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_includes(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p2

    return-object p2

    .line 543
    :pswitch_a
    invoke-static {v1, v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p2

    .line 544
    .end local v5    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local p2, "thisObj":Lorg/mozilla/javascript/Scriptable;
    new-instance p3, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object p4, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->ENTRIES:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {p3, v4, p2, p4}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object p3

    .line 548
    .end local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    :pswitch_b
    invoke-static {v1, v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p2

    .line 549
    .end local v5    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    new-instance p3, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object p4, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->VALUES:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {p3, v4, p2, p4}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object p3

    .line 538
    .end local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    :pswitch_c
    invoke-static {v1, v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p2

    .line 539
    .end local v5    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    new-instance p3, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object p4, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->KEYS:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {p3, v4, p2, p4}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object p3

    .line 486
    .end local p2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    :pswitch_d
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_fill(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 534
    :pswitch_e
    sget-object p2, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;->REDUCE_RIGHT:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;

    invoke-static {v1, p2, v4, v5, v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->reduceMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 531
    :pswitch_f
    sget-object p2, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;->REDUCE:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;

    invoke-static {v1, p2, v4, v5, v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->reduceMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 527
    :pswitch_10
    sget-object v3, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 524
    :pswitch_11
    sget-object v3, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 521
    :pswitch_12
    sget-object v3, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 518
    :pswitch_13
    sget-object v3, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 515
    :pswitch_14
    sget-object v3, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->SOME:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 511
    :pswitch_15
    sget-object v3, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->MAP:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 508
    :pswitch_16
    sget-object v3, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FOR_EACH:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 505
    :pswitch_17
    sget-object v3, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FILTER:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 501
    :pswitch_18
    sget-object v3, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->EVERY:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 480
    :pswitch_19
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_lastIndexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 477
    :pswitch_1a
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_indexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 474
    :pswitch_1b
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_slice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p2

    return-object p2

    .line 471
    :pswitch_1c
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_concat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p2

    return-object p2

    .line 468
    :pswitch_1d
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_splice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 465
    :pswitch_1e
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_unshift(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 462
    :pswitch_1f
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_shift(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 459
    :pswitch_20
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_pop(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 456
    :pswitch_21
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_push(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 453
    :pswitch_22
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_sort(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p2

    return-object p2

    .line 450
    :pswitch_23
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_reverse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p2

    return-object p2

    .line 447
    :pswitch_24
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_join(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    return-object p2

    .line 444
    :pswitch_25
    invoke-static {v1, v4, v5, p2, p3}, Lorg/mozilla/javascript/NativeArray;->toStringHelper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZZ)Ljava/lang/String;

    move-result-object p2

    return-object p2

    .line 441
    :pswitch_26
    invoke-static {v1, v4, v5, p3, p2}, Lorg/mozilla/javascript/NativeArray;->toStringHelper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZZ)Ljava/lang/String;

    move-result-object p2

    return-object p2

    .line 433
    :pswitch_27
    nop

    .line 437
    const/4 p2, 0x4

    invoke-virtual {v1, p2}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result p2

    .line 433
    invoke-static {v1, v4, v5, p2, p3}, Lorg/mozilla/javascript/NativeArray;->toStringHelper(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ZZ)Ljava/lang/String;

    move-result-object p2

    return-object p2

    .line 424
    :pswitch_28
    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    move p2, p3

    .line 425
    .local p2, "inNewExpr":Z
    :goto_1
    if-nez p2, :cond_2

    .line 427
    invoke-virtual {v2, v1, v4, v6}, Lorg/mozilla/javascript/IdFunctionObject;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p3

    return-object p3

    .line 429
    :cond_2
    invoke-static {v1, v4, v6}, Lorg/mozilla/javascript/NativeArray;->jsConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    return-object p3

    .line 399
    .end local p2    # "inNewExpr":Z
    :pswitch_29
    array-length p4, v6

    if-lez p4, :cond_3

    .line 400
    aget-object p4, v6, p3

    invoke-static {v1, v4, p4}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p4

    .line 401
    .end local v5    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p4    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    array-length p5, v6

    sub-int/2addr p5, p2

    new-array p5, p5, [Ljava/lang/Object;

    .line 402
    .local p5, "newArgs":[Ljava/lang/Object;
    array-length v0, p5

    invoke-static {v6, p2, p5, p3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 403
    move-object p2, p5

    move-object v6, p2

    move-object v5, p4

    .line 405
    .end local p4    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p5    # "newArgs":[Ljava/lang/Object;
    .restart local v5    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    :cond_3
    neg-int p1, p1

    .line 406
    goto/16 :goto_0

    .line 410
    :pswitch_2a
    array-length p4, v6

    if-lez p4, :cond_4

    aget-object p4, v6, p3

    invoke-static {p4}, Lorg/mozilla/javascript/NativeArray;->js_isArray(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_4

    goto :goto_2

    :cond_4
    move p2, p3

    :goto_2
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    return-object p2

    .line 414
    :pswitch_2b
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_of(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    .line 419
    :pswitch_2c
    invoke-static {v1, v4, v5, v6}, Lorg/mozilla/javascript/NativeArray;->js_from(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    return-object p2

    :pswitch_data_0
    .packed-switch -0x1e
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_29
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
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
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 12
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 154
    sget-object v2, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v4, "join"

    const/4 v5, 0x1

    const/4 v3, -0x5

    move-object v0, p0

    move-object v1, p1

    .end local p1    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .local v1, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 155
    move-object v7, v1

    .end local v1    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .local v7, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "reverse"

    const/4 v11, 0x0

    const/4 v9, -0x6

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 156
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "sort"

    const/4 v11, 0x1

    const/4 v9, -0x7

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 157
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "push"

    const/4 v9, -0x8

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 158
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "pop"

    const/4 v11, 0x0

    const/16 v9, -0x9

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 159
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "shift"

    const/16 v9, -0xa

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 160
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "unshift"

    const/4 v11, 0x1

    const/16 v9, -0xb

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 161
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "splice"

    const/4 v11, 0x2

    const/16 v9, -0xc

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 162
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "concat"

    const/4 v11, 0x1

    const/16 v9, -0xd

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 163
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "slice"

    const/4 v11, 0x2

    const/16 v9, -0xe

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 164
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "indexOf"

    const/4 v11, 0x1

    const/16 v9, -0xf

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 165
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "lastIndexOf"

    const/16 v9, -0x10

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 166
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "every"

    const/16 v9, -0x11

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 167
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "filter"

    const/16 v9, -0x12

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 168
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "forEach"

    const/16 v9, -0x13

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 169
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "map"

    const/16 v9, -0x14

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 170
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "some"

    const/16 v9, -0x15

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 171
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "find"

    const/16 v9, -0x16

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 172
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "findIndex"

    const/16 v9, -0x17

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 173
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "findLast"

    const/16 v9, -0x18

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 174
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "findLastIndex"

    const/16 v9, -0x19

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 175
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "reduce"

    const/16 v9, -0x1a

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 176
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "reduceRight"

    const/16 v9, -0x1b

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 177
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "isArray"

    const/16 v9, -0x1c

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 178
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "of"

    const/4 v11, 0x0

    const/16 v9, -0x1d

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 179
    sget-object v8, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    const-string v10, "from"

    const/4 v11, 0x1

    const/16 v9, -0x1e

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeArray;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 180
    invoke-super {p0, v7}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 181
    return-void
.end method

.method protected findInstanceIdInfo(Ljava/lang/String;)I
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 121
    const-string v0, "length"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeArray;->instanceIdInfo(II)I

    move-result v0

    return v0

    .line 124
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->findInstanceIdInfo(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 2620
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "indexOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_1
    const-string/jumbo v0, "reverse"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_2
    const-string/jumbo v0, "reduceRight"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_3
    const-string/jumbo v0, "toSpliced"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x26

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "findIndex"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_5
    const-string/jumbo v0, "slice"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_6
    const-string/jumbo v0, "shift"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "every"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "includes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_9
    const-string/jumbo v0, "with"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x27

    goto/16 :goto_1

    :sswitch_a
    const-string/jumbo v0, "sort"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_b
    const-string/jumbo v0, "some"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_c
    const-string/jumbo v0, "push"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "keys"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "join"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "flat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "find"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "fill"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1b

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "pop"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "map"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "at"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_15
    const-string/jumbo v0, "unshift"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_16
    const-string/jumbo v0, "toReversed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x24

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "lastIndexOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "forEach"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "findLast"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "flatMap"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x23

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "copyWithin"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_1c
    const-string/jumbo v0, "values"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_1d
    const-string/jumbo v0, "splice"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_1e
    const-string/jumbo v0, "reduce"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    goto :goto_1

    :sswitch_1f
    const-string v0, "filter"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto :goto_1

    :sswitch_20
    const-string v0, "concat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto :goto_1

    :sswitch_21
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_22
    const-string v0, "entries"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto :goto_1

    :sswitch_23
    const-string/jumbo v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_24
    const-string/jumbo v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_25
    const-string/jumbo v0, "toSorted"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x25

    goto :goto_1

    :sswitch_26
    const-string/jumbo v0, "toLocaleString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_27
    const-string v0, "findLastIndex"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 2742
    const/4 v0, 0x0

    .local v0, "id":I
    goto/16 :goto_2

    .line 2739
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x28

    .line 2740
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2736
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0x27

    .line 2737
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2733
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0x26

    .line 2734
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2730
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0x25

    .line 2731
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2727
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x24

    .line 2728
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2724
    .end local v0    # "id":I
    :pswitch_5
    const/16 v0, 0x23

    .line 2725
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2721
    .end local v0    # "id":I
    :pswitch_6
    const/16 v0, 0x22

    .line 2722
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2718
    .end local v0    # "id":I
    :pswitch_7
    const/16 v0, 0x21

    .line 2719
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2715
    .end local v0    # "id":I
    :pswitch_8
    const/16 v0, 0x20

    .line 2716
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2712
    .end local v0    # "id":I
    :pswitch_9
    const/16 v0, 0x1f

    .line 2713
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2709
    .end local v0    # "id":I
    :pswitch_a
    const/16 v0, 0x1e

    .line 2710
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2706
    .end local v0    # "id":I
    :pswitch_b
    const/16 v0, 0x1d

    .line 2707
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2703
    .end local v0    # "id":I
    :pswitch_c
    const/16 v0, 0x1c

    .line 2704
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 2700
    .end local v0    # "id":I
    :pswitch_d
    const/16 v0, 0x1b

    .line 2701
    .restart local v0    # "id":I
    goto :goto_2

    .line 2697
    .end local v0    # "id":I
    :pswitch_e
    const/16 v0, 0x1a

    .line 2698
    .restart local v0    # "id":I
    goto :goto_2

    .line 2694
    .end local v0    # "id":I
    :pswitch_f
    const/16 v0, 0x19

    .line 2695
    .restart local v0    # "id":I
    goto :goto_2

    .line 2691
    .end local v0    # "id":I
    :pswitch_10
    const/16 v0, 0x18

    .line 2692
    .restart local v0    # "id":I
    goto :goto_2

    .line 2688
    .end local v0    # "id":I
    :pswitch_11
    const/16 v0, 0x17

    .line 2689
    .restart local v0    # "id":I
    goto :goto_2

    .line 2685
    .end local v0    # "id":I
    :pswitch_12
    const/16 v0, 0x16

    .line 2686
    .restart local v0    # "id":I
    goto :goto_2

    .line 2682
    .end local v0    # "id":I
    :pswitch_13
    const/16 v0, 0x15

    .line 2683
    .restart local v0    # "id":I
    goto :goto_2

    .line 2679
    .end local v0    # "id":I
    :pswitch_14
    const/16 v0, 0x14

    .line 2680
    .restart local v0    # "id":I
    goto :goto_2

    .line 2676
    .end local v0    # "id":I
    :pswitch_15
    const/16 v0, 0x13

    .line 2677
    .restart local v0    # "id":I
    goto :goto_2

    .line 2673
    .end local v0    # "id":I
    :pswitch_16
    const/16 v0, 0x12

    .line 2674
    .restart local v0    # "id":I
    goto :goto_2

    .line 2670
    .end local v0    # "id":I
    :pswitch_17
    const/16 v0, 0x11

    .line 2671
    .restart local v0    # "id":I
    goto :goto_2

    .line 2667
    .end local v0    # "id":I
    :pswitch_18
    const/16 v0, 0x10

    .line 2668
    .restart local v0    # "id":I
    goto :goto_2

    .line 2664
    .end local v0    # "id":I
    :pswitch_19
    const/16 v0, 0xf

    .line 2665
    .restart local v0    # "id":I
    goto :goto_2

    .line 2661
    .end local v0    # "id":I
    :pswitch_1a
    const/16 v0, 0xe

    .line 2662
    .restart local v0    # "id":I
    goto :goto_2

    .line 2658
    .end local v0    # "id":I
    :pswitch_1b
    const/16 v0, 0xd

    .line 2659
    .restart local v0    # "id":I
    goto :goto_2

    .line 2655
    .end local v0    # "id":I
    :pswitch_1c
    const/16 v0, 0xc

    .line 2656
    .restart local v0    # "id":I
    goto :goto_2

    .line 2652
    .end local v0    # "id":I
    :pswitch_1d
    const/16 v0, 0xb

    .line 2653
    .restart local v0    # "id":I
    goto :goto_2

    .line 2649
    .end local v0    # "id":I
    :pswitch_1e
    const/16 v0, 0xa

    .line 2650
    .restart local v0    # "id":I
    goto :goto_2

    .line 2646
    .end local v0    # "id":I
    :pswitch_1f
    const/16 v0, 0x9

    .line 2647
    .restart local v0    # "id":I
    goto :goto_2

    .line 2643
    .end local v0    # "id":I
    :pswitch_20
    const/16 v0, 0x8

    .line 2644
    .restart local v0    # "id":I
    goto :goto_2

    .line 2640
    .end local v0    # "id":I
    :pswitch_21
    const/4 v0, 0x7

    .line 2641
    .restart local v0    # "id":I
    goto :goto_2

    .line 2637
    .end local v0    # "id":I
    :pswitch_22
    const/4 v0, 0x6

    .line 2638
    .restart local v0    # "id":I
    goto :goto_2

    .line 2634
    .end local v0    # "id":I
    :pswitch_23
    const/4 v0, 0x5

    .line 2635
    .restart local v0    # "id":I
    goto :goto_2

    .line 2631
    .end local v0    # "id":I
    :pswitch_24
    const/4 v0, 0x4

    .line 2632
    .restart local v0    # "id":I
    goto :goto_2

    .line 2628
    .end local v0    # "id":I
    :pswitch_25
    const/4 v0, 0x3

    .line 2629
    .restart local v0    # "id":I
    goto :goto_2

    .line 2625
    .end local v0    # "id":I
    :pswitch_26
    const/4 v0, 0x2

    .line 2626
    .restart local v0    # "id":I
    goto :goto_2

    .line 2622
    .end local v0    # "id":I
    :pswitch_27
    const/4 v0, 0x1

    .line 2623
    .restart local v0    # "id":I
    nop

    .line 2745
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7abfa1dd -> :sswitch_27
        -0x7866ceda -> :sswitch_26
        -0x6a2ffae8 -> :sswitch_25
        -0x6a2ea58a -> :sswitch_24
        -0x69e9ad94 -> :sswitch_23
        -0x5edd7b70 -> :sswitch_22
        -0x5ead2806 -> :sswitch_21
        -0x50c088ec -> :sswitch_20
        -0x4bf73488 -> :sswitch_1f
        -0x37b90a9a -> :sswitch_1e
        -0x3565b984 -> :sswitch_1d
        -0x311a62de -> :sswitch_1c
        -0x3023ebc0 -> :sswitch_1b
        -0x2e6c30dd -> :sswitch_1a
        -0x287f8811 -> :sswitch_19
        -0x28732996 -> :sswitch_18
        -0x1bdda92d -> :sswitch_17
        -0x10f62ea3 -> :sswitch_16
        -0x108c6a77 -> :sswitch_15
        0xc33 -> :sswitch_14
        0x1a55c -> :sswitch_13
        0x1b251 -> :sswitch_12
        0x2ff583 -> :sswitch_11
        0x2ff5b9 -> :sswitch_10
        0x2fff79 -> :sswitch_f
        0x31dd2a -> :sswitch_e
        0x322df4 -> :sswitch_d
        0x34af1a -> :sswitch_c
        0x35f4f4 -> :sswitch_b
        0x35f59e -> :sswitch_a
        0x37b0c6 -> :sswitch_9
        0x56140cb -> :sswitch_8
        0x5c6731b -> :sswitch_7
        0x6856c82 -> :sswitch_6
        0x6873d92 -> :sswitch_5
        0x1869ee99 -> :sswitch_4
        0x258be26d -> :sswitch_3
        0x398d4c56 -> :sswitch_2
        0x418e52e2 -> :sswitch_1
        0x73d44649 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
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

.method protected findPrototypeId(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "k"    # Lorg/mozilla/javascript/Symbol;

    .line 2606
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2610
    const/16 v0, 0x1e

    return v0

    .line 2611
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->UNSCOPABLES:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2612
    const/16 v0, 0x29

    return v0

    .line 2614
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public get(I)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # I

    .line 2404
    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/NativeArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 595
    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lorg/mozilla/javascript/NativeArray;->isGetterOrSetter(Ljava/lang/String;IZ)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 596
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v0, v0, p1

    return-object v0

    .line 597
    :cond_1
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public get(J)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # J

    .line 2389
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_3

    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v0, p1, v0

    if-gez v0, :cond_3

    .line 2392
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v0

    .line 2393
    .local v0, "value":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_2

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 2395
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/Wrapper;

    if-eqz v1, :cond_1

    .line 2396
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v1}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 2398
    :cond_1
    return-object v0

    .line 2394
    :cond_2
    :goto_0
    const/4 v1, 0x0

    return-object v1

    .line 2390
    .end local v0    # "value":Ljava/lang/Object;
    :cond_3
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 618
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 619
    const-string/jumbo v0, "values"

    invoke-super {p0, v0, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 622
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getAttributes(I)I
    .locals 2
    .param p1, "index"    # I

    .line 830
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v0, v0, p1

    sget-object v1, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_0

    .line 831
    const/4 v0, 0x0

    return v0

    .line 833
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getAttributes(I)I

    move-result v0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 102
    const-string v0, "Array"

    return-object v0
.end method

.method public getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 809
    .local p1, "hint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->NumberClass:Ljava/lang/Class;

    if-ne p1, v0, :cond_0

    .line 810
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 811
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0x78

    if-ne v1, v2, :cond_0

    iget-wide v1, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    return-object v1

    .line 813
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getIds(ZZ)[Ljava/lang/Object;
    .locals 10
    .param p1, "nonEnumerable"    # Z
    .param p2, "getSymbols"    # Z

    .line 761
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v0

    .line 762
    .local v0, "superIds":[Ljava/lang/Object;
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-nez v1, :cond_0

    .line 763
    return-object v0

    .line 765
    :cond_0
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v1, v1

    .line 766
    .local v1, "N":I
    iget-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 767
    .local v2, "currentLength":J
    int-to-long v4, v1

    cmp-long v4, v4, v2

    if-lez v4, :cond_1

    .line 768
    long-to-int v1, v2

    .line 770
    :cond_1
    if-nez v1, :cond_2

    .line 771
    return-object v0

    .line 773
    :cond_2
    array-length v4, v0

    .line 774
    .local v4, "superLength":I
    add-int v5, v1, v4

    new-array v5, v5, [Ljava/lang/Object;

    .line 776
    .local v5, "ids":[Ljava/lang/Object;
    const/4 v6, 0x0

    .line 777
    .local v6, "presentCount":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    if-eq v7, v1, :cond_4

    .line 779
    iget-object v8, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v8, v8, v7

    sget-object v9, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v8, v9, :cond_3

    .line 780
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v6

    .line 781
    add-int/lit8 v6, v6, 0x1

    .line 777
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 784
    .end local v7    # "i":I
    :cond_4
    const/4 v7, 0x0

    if-eq v6, v1, :cond_5

    .line 786
    add-int v8, v6, v4

    new-array v8, v8, [Ljava/lang/Object;

    .line 787
    .local v8, "tmp":[Ljava/lang/Object;
    invoke-static {v5, v7, v8, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 788
    move-object v5, v8

    .line 790
    .end local v8    # "tmp":[Ljava/lang/Object;
    :cond_5
    invoke-static {v0, v7, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 791
    return-object v5
.end method

.method public getIndexIds()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 795
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->getIds()[Ljava/lang/Object;

    move-result-object v0

    .line 796
    .local v0, "ids":[Ljava/lang/Object;
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 797
    .local v1, "indices":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 798
    .local v4, "id":Ljava/lang/Object;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v5

    .line 799
    .local v5, "int32Id":I
    if-ltz v5, :cond_0

    int-to-double v6, v5

    .line 800
    invoke-static {v6, v7}, Lorg/mozilla/javascript/ScriptRuntime;->toString(D)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 801
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 797
    .end local v4    # "id":Ljava/lang/Object;
    .end local v5    # "int32Id":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 804
    :cond_1
    return-object v1
.end method

.method protected getInstanceIdName(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .line 129
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 130
    const-string v0, "length"

    return-object v0

    .line 132
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getInstanceIdValue(I)Ljava/lang/Object;
    .locals 2
    .param p1, "id"    # I

    .line 137
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 138
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    long-to-double v0, v0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v0

    return-object v0

    .line 140
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdValue(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getLength()J
    .locals 2

    .line 1014
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    return-wide v0
.end method

.method protected getMaxInstanceId()I
    .locals 1

    .line 109
    const/4 v0, 0x1

    return v0
.end method

.method protected getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 3
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;

    .line 838
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 839
    invoke-static {p2}, Lorg/mozilla/javascript/NativeArray;->toDenseIndex(Ljava/lang/Object;)I

    move-result v0

    .line 840
    .local v0, "index":I
    if-ltz v0, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v1, v1, v0

    sget-object v2, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_0

    .line 841
    iget-object v1, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v1, v1, v0

    .line 842
    .local v1, "value":Ljava/lang/Object;
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/NativeArray;->defaultIndexPropertyDescriptor(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v2

    return-object v2

    .line 845
    .end local v0    # "index":I
    .end local v1    # "value":Ljava/lang/Object;
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    return-object v0
.end method

.method public has(ILorg/mozilla/javascript/Scriptable;)Z
    .locals 3
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 602
    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lorg/mozilla/javascript/NativeArray;->isGetterOrSetter(Ljava/lang/String;IZ)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0

    .line 603
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v0, :cond_2

    if-ltz p1, :cond_2

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v0, v0

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aget-object v0, v0, p1

    sget-object v2, Lorg/mozilla/javascript/NativeArray;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 604
    :cond_2
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0
.end method

.method public has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 609
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 610
    const-string/jumbo v0, "values"

    invoke-super {p0, v0, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0

    .line 613
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 2409
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    .line 2410
    .local v0, "len":I
    if-nez p1, :cond_2

    .line 2411
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_1

    .line 2412
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 2413
    return v1

    .line 2411
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .end local v1    # "i":I
    :cond_1
    goto :goto_2

    .line 2417
    :cond_2
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_1
    if-ge v1, v0, :cond_4

    .line 2418
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2419
    return v1

    .line 2417
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 2423
    .end local v1    # "i":I
    :cond_4
    :goto_2
    const/4 v1, -0x1

    return v1
.end method

.method protected initPrototypeId(I)V
    .locals 9
    .param p1, "id"    # I

    .line 185
    const/16 v0, 0x29

    if-ne p1, v0, :cond_0

    .line 186
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->UNSCOPABLES:Lorg/mozilla/javascript/SymbolKey;

    invoke-direct {p0}, Lorg/mozilla/javascript/NativeArray;->makeUnscopables()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, p1, v0, v1, v2}, Lorg/mozilla/javascript/NativeArray;->initPrototypeValue(ILorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V

    .line 187
    return-void

    .line 190
    :cond_0
    const/4 v7, 0x0

    .line 192
    .local v7, "fnName":Ljava/lang/String;
    packed-switch p1, :pswitch_data_0

    .line 354
    move v5, p1

    .end local p1    # "id":I
    .local v5, "id":I
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 350
    .end local v5    # "id":I
    .restart local p1    # "id":I
    :pswitch_0
    const/4 v0, 0x2

    .line 351
    .local v0, "arity":I
    const-string/jumbo v1, "with"

    .line 352
    .local v1, "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 346
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1
    const/4 v0, 0x2

    .line 347
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toSpliced"

    .line 348
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 342
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_2
    const/4 v0, 0x1

    .line 343
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toSorted"

    .line 344
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 338
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_3
    const/4 v0, 0x0

    .line 339
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toReversed"

    .line 340
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 334
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_4
    const/4 v0, 0x1

    .line 335
    .restart local v0    # "arity":I
    const-string v1, "flatMap"

    .line 336
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 330
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_5
    const/4 v0, 0x0

    .line 331
    .restart local v0    # "arity":I
    const-string v1, "flat"

    .line 332
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 326
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_6
    const/4 v0, 0x1

    .line 327
    .restart local v0    # "arity":I
    const-string v1, "at"

    .line 328
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 322
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_7
    const/4 v0, 0x2

    .line 323
    .restart local v0    # "arity":I
    const-string v1, "copyWithin"

    .line 324
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 318
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_8
    const/4 v0, 0x1

    .line 319
    .restart local v0    # "arity":I
    const-string v1, "includes"

    .line 320
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 314
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_9
    const/4 v0, 0x0

    .line 315
    .restart local v0    # "arity":I
    const-string v1, "entries"

    .line 316
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 310
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_a
    const/4 v0, 0x0

    .line 311
    .restart local v0    # "arity":I
    const-string/jumbo v1, "values"

    .line 312
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 306
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_b
    const/4 v0, 0x0

    .line 307
    .restart local v0    # "arity":I
    const-string v1, "keys"

    .line 308
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 302
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_c
    const/4 v0, 0x1

    .line 303
    .restart local v0    # "arity":I
    const-string v1, "fill"

    .line 304
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 298
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_d
    const/4 v0, 0x1

    .line 299
    .restart local v0    # "arity":I
    const-string/jumbo v1, "reduceRight"

    .line 300
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 294
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_e
    const/4 v0, 0x1

    .line 295
    .restart local v0    # "arity":I
    const-string/jumbo v1, "reduce"

    .line 296
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 290
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_f
    const/4 v0, 0x1

    .line 291
    .restart local v0    # "arity":I
    const-string v1, "findLastIndex"

    .line 292
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 286
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_10
    const/4 v0, 0x1

    .line 287
    .restart local v0    # "arity":I
    const-string v1, "findLast"

    .line 288
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 282
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_11
    const/4 v0, 0x1

    .line 283
    .restart local v0    # "arity":I
    const-string v1, "findIndex"

    .line 284
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 278
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_12
    const/4 v0, 0x1

    .line 279
    .restart local v0    # "arity":I
    const-string v1, "find"

    .line 280
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 274
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_13
    const/4 v0, 0x1

    .line 275
    .restart local v0    # "arity":I
    const-string/jumbo v1, "some"

    .line 276
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 270
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_14
    const/4 v0, 0x1

    .line 271
    .restart local v0    # "arity":I
    const-string v1, "map"

    .line 272
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 266
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_15
    const/4 v0, 0x1

    .line 267
    .restart local v0    # "arity":I
    const-string v1, "forEach"

    .line 268
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 262
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_16
    const/4 v0, 0x1

    .line 263
    .restart local v0    # "arity":I
    const-string v1, "filter"

    .line 264
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 258
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_17
    const/4 v0, 0x1

    .line 259
    .restart local v0    # "arity":I
    const-string v1, "every"

    .line 260
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 254
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_18
    const/4 v0, 0x1

    .line 255
    .restart local v0    # "arity":I
    const-string v1, "lastIndexOf"

    .line 256
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 250
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_19
    const/4 v0, 0x1

    .line 251
    .restart local v0    # "arity":I
    const-string v1, "indexOf"

    .line 252
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 246
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1a
    const/4 v0, 0x2

    .line 247
    .restart local v0    # "arity":I
    const-string/jumbo v1, "slice"

    .line 248
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 242
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1b
    const/4 v0, 0x1

    .line 243
    .restart local v0    # "arity":I
    const-string v1, "concat"

    .line 244
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 238
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1c
    const/4 v0, 0x2

    .line 239
    .restart local v0    # "arity":I
    const-string/jumbo v1, "splice"

    .line 240
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto/16 :goto_0

    .line 234
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1d
    const/4 v0, 0x1

    .line 235
    .restart local v0    # "arity":I
    const-string/jumbo v1, "unshift"

    .line 236
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 230
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1e
    const/4 v0, 0x0

    .line 231
    .restart local v0    # "arity":I
    const-string/jumbo v1, "shift"

    .line 232
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 226
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_1f
    const/4 v0, 0x0

    .line 227
    .restart local v0    # "arity":I
    const-string v1, "pop"

    .line 228
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 222
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_20
    const/4 v0, 0x1

    .line 223
    .restart local v0    # "arity":I
    const-string/jumbo v1, "push"

    .line 224
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 218
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_21
    const/4 v0, 0x1

    .line 219
    .restart local v0    # "arity":I
    const-string/jumbo v1, "sort"

    .line 220
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 214
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_22
    const/4 v0, 0x0

    .line 215
    .restart local v0    # "arity":I
    const-string/jumbo v1, "reverse"

    .line 216
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 210
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_23
    const/4 v0, 0x1

    .line 211
    .restart local v0    # "arity":I
    const-string v1, "join"

    .line 212
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 206
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_24
    const/4 v0, 0x0

    .line 207
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toSource"

    .line 208
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 202
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_25
    const/4 v0, 0x0

    .line 203
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toLocaleString"

    .line 204
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 198
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_26
    const/4 v0, 0x0

    .line 199
    .restart local v0    # "arity":I
    const-string/jumbo v1, "toString"

    .line 200
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    goto :goto_0

    .line 194
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    :pswitch_27
    const/4 v0, 0x1

    .line 195
    .restart local v0    # "arity":I
    const-string v1, "constructor"

    .line 196
    .restart local v1    # "s":Ljava/lang/String;
    move v8, v0

    move-object v6, v1

    .line 357
    .end local v0    # "arity":I
    .end local v1    # "s":Ljava/lang/String;
    .local v6, "s":Ljava/lang/String;
    .local v8, "arity":I
    :goto_0
    sget-object v4, Lorg/mozilla/javascript/NativeArray;->ARRAY_TAG:Ljava/lang/Object;

    move-object v3, p0

    move v5, p1

    .end local p1    # "id":I
    .restart local v5    # "id":I
    invoke-virtual/range {v3 .. v8}, Lorg/mozilla/javascript/NativeArray;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 358
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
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

.method public isEmpty()Z
    .locals 4

    .line 2385
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1

    .line 2447
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/NativeArray;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public jsGet_length()J
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1022
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->getLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 3
    .param p1, "o"    # Ljava/lang/Object;

    .line 2428
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    .line 2429
    .local v0, "len":I
    if-nez p1, :cond_2

    .line 2430
    add-int/lit8 v1, v0, -0x1

    .local v1, "i":I
    :goto_0
    if-ltz v1, :cond_1

    .line 2431
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 2432
    return v1

    .line 2430
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .end local v1    # "i":I
    :cond_1
    goto :goto_2

    .line 2436
    :cond_2
    add-int/lit8 v1, v0, -0x1

    .restart local v1    # "i":I
    :goto_1
    if-ltz v1, :cond_4

    .line 2437
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2438
    return v1

    .line 2436
    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 2442
    .end local v1    # "i":I
    :cond_4
    :goto_2
    const/4 v1, -0x1

    return v1
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 1

    .line 2452
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/NativeArray;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 4
    .param p1, "start"    # I

    .line 2457
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    .line 2459
    .local v0, "len":I
    if-ltz p1, :cond_0

    if-gt p1, v0, :cond_0

    .line 2463
    new-instance v1, Lorg/mozilla/javascript/NativeArray$1;

    invoke-direct {v1, p0, p1, v0}, Lorg/mozilla/javascript/NativeArray$1;-><init>(Lorg/mozilla/javascript/NativeArray;II)V

    return-object v1

    .line 2460
    :cond_0
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Index: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 9
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 710
    const-wide/16 v0, 0x1

    const/4 v2, 0x1

    if-ne p2, p0, :cond_5

    .line 711
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->isSealed()Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    if-eqz v3, :cond_5

    if-ltz p1, :cond_5

    iget-boolean v3, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-nez v3, :cond_0

    .line 714
    const/4 v3, 0x0

    invoke-virtual {p0, v3, p1, v2}, Lorg/mozilla/javascript/NativeArray;->isGetterOrSetter(Ljava/lang/String;IZ)Z

    move-result v3

    if-nez v3, :cond_5

    .line 715
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->isExtensible()Z

    move-result v3

    if-nez v3, :cond_1

    iget-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    int-to-long v5, p1

    cmp-long v3, v3, v5

    if-gtz v3, :cond_1

    .line 716
    return-void

    .line 717
    :cond_1
    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v3, v3

    if-ge p1, v3, :cond_3

    .line 718
    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aput-object p3, v3, p1

    .line 719
    iget-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    int-to-long v5, p1

    cmp-long v3, v3, v5

    if-gtz v3, :cond_2

    .line 720
    int-to-long v3, p1

    add-long/2addr v3, v0

    iput-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 721
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 723
    :cond_2
    return-void

    .line 724
    :cond_3
    iget-boolean v3, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v3, :cond_4

    int-to-double v3, p1

    iget-object v5, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    array-length v5, v5

    int-to-double v5, v5

    const-wide/high16 v7, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v5, v7

    cmpg-double v3, v3, v5

    if-gez v3, :cond_4

    add-int/lit8 v3, p1, 0x1

    .line 726
    invoke-direct {p0, v3}, Lorg/mozilla/javascript/NativeArray;->ensureCapacity(I)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 727
    iget-object v3, p0, Lorg/mozilla/javascript/NativeArray;->dense:[Ljava/lang/Object;

    aput-object p3, v3, p1

    .line 728
    int-to-long v3, p1

    add-long/2addr v3, v0

    iput-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 729
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 730
    return-void

    .line 732
    :cond_4
    const/4 v3, 0x0

    iput-boolean v3, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 735
    :cond_5
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 736
    if-ne p2, p0, :cond_6

    iget v3, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    and-int/2addr v3, v2

    if-nez v3, :cond_6

    .line 738
    iget-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    int-to-long v5, p1

    cmp-long v3, v3, v5

    if-gtz v3, :cond_6

    .line 740
    int-to-long v3, p1

    add-long/2addr v3, v0

    iput-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 741
    iget v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 744
    :cond_6
    return-void
.end method

.method public put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 4
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 681
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 682
    if-ne p2, p0, :cond_0

    .line 684
    invoke-static {p1}, Lorg/mozilla/javascript/NativeArray;->toArrayIndex(Ljava/lang/String;)J

    move-result-wide v0

    .line 685
    .local v0, "index":J
    iget-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    .line 686
    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 687
    iget v2, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/mozilla/javascript/NativeArray;->modCount:I

    .line 688
    const/4 v2, 0x0

    iput-boolean v2, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 691
    .end local v0    # "index":J
    :cond_0
    return-void
.end method

.method public put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 627
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 628
    const-string/jumbo v0, "values"

    invoke-super {p0, v0, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 631
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 632
    return-void
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I

    .line 2570
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 2530
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 1
    .param p1, "c"    # Ljava/util/Collection;

    .line 2540
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 1
    .param p1, "c"    # Ljava/util/Collection;

    .line 2545
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I
    .param p2, "element"    # Ljava/lang/Object;

    .line 2565
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method setDenseOnly(Z)V
    .locals 1
    .param p1, "denseOnly"    # Z

    .line 1035
    if-eqz p1, :cond_1

    iget-boolean v0, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 1036
    :cond_1
    :goto_0
    iput-boolean p1, p0, Lorg/mozilla/javascript/NativeArray;->denseOnly:Z

    .line 1037
    return-void
.end method

.method protected setInstanceIdAttributes(II)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "attr"    # I

    .line 114
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 115
    iput p2, p0, Lorg/mozilla/javascript/NativeArray;->lengthAttr:I

    .line 117
    :cond_0
    return-void
.end method

.method protected setInstanceIdValue(ILjava/lang/Object;)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 145
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 146
    invoke-direct {p0, p2}, Lorg/mozilla/javascript/NativeArray;->setLength(Ljava/lang/Object;)V

    .line 147
    return-void

    .line 149
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->setInstanceIdValue(ILjava/lang/Object;)V

    .line 150
    return-void
.end method

.method public setPrototype(Lorg/mozilla/javascript/Scriptable;)V
    .locals 1
    .param p1, "p"    # Lorg/mozilla/javascript/Scriptable;

    .line 568
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 569
    instance-of v0, p1, Lorg/mozilla/javascript/NativeArray;

    if-nez v0, :cond_0

    .line 570
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/NativeArray;->setDenseOnly(Z)V

    .line 572
    :cond_0
    return-void
.end method

.method public size()I
    .locals 7

    .line 2375
    iget-wide v0, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    .line 2376
    .local v0, "longLen":J
    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    .line 2380
    long-to-int v2, v0

    return v2

    .line 2377
    :cond_0
    new-instance v2, Ljava/lang/IllegalStateException;

    iget-wide v3, p0, Lorg/mozilla/javascript/NativeArray;->length:J

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "list.length ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") exceeds Integer.MAX_VALUE"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public subList(II)Ljava/util/List;
    .locals 3
    .param p1, "fromIndex"    # I
    .param p2, "toIndex"    # I

    .line 2575
    if-ltz p1, :cond_2

    .line 2576
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    if-gt p2, v0, :cond_1

    .line 2577
    if-gt p1, p2, :cond_0

    .line 2581
    new-instance v0, Lorg/mozilla/javascript/NativeArray$2;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/javascript/NativeArray$2;-><init>(Lorg/mozilla/javascript/NativeArray;II)V

    return-object v0

    .line 2578
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fromIndex("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") > toIndex("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2576
    :cond_1
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "toIndex = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2575
    :cond_2
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fromIndex = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 1

    .line 2349
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/NativeArray;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 4
    .param p1, "a"    # [Ljava/lang/Object;

    .line 2354
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    .line 2356
    .local v0, "len":I
    array-length v1, p1

    if-lt v1, v0, :cond_0

    .line 2357
    move-object v1, p1

    goto :goto_0

    .line 2358
    :cond_0
    nop

    .line 2360
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    .line 2359
    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    :goto_0
    nop

    .line 2361
    .local v1, "array":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v0, :cond_1

    .line 2362
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/NativeArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    .line 2361
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2364
    .end local v2    # "i":I
    :cond_1
    return-object v1
.end method
