.class public Lorg/mozilla/javascript/ArrayLikeAbstractOperations;
.super Ljava/lang/Object;
.source "ArrayLikeAbstractOperations.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;,
        Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;,
        Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ElementComparator;,
        Lorg/mozilla/javascript/ArrayLikeAbstractOperations$StringLikeComparator;
    }
.end annotation


# static fields
.field private static final DEFAULT_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static final STRING_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetSTRING_COMPARATOR()Ljava/util/Comparator;
    .locals 1

    sget-object v0, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->STRING_COMPARATOR:Ljava/util/Comparator;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 306
    new-instance v0, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$StringLikeComparator;

    invoke-direct {v0}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$StringLikeComparator;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->STRING_COMPARATOR:Ljava/util/Comparator;

    .line 307
    new-instance v0, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ElementComparator;

    invoke-direct {v0}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ElementComparator;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->DEFAULT_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # J
    .param p4, "value"    # Ljava/lang/Object;

    .line 198
    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p2, v0

    if-lez v0, :cond_0

    .line 199
    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    .line 200
    .local v0, "id":Ljava/lang/String;
    invoke-interface {p1, v0, p1, p4}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 201
    .end local v0    # "id":Ljava/lang/String;
    goto :goto_0

    .line 202
    :cond_0
    long-to-int v0, p2

    invoke-interface {p1, v0, p1, p4}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 204
    :goto_0
    return-void
.end method

.method static getCallbackArg(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "callbackArg"    # Ljava/lang/Object;

    .line 174
    instance-of v0, p1, Lorg/mozilla/javascript/Function;

    if-eqz v0, :cond_2

    .line 178
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/Function;

    .line 180
    .local v0, "f":Lorg/mozilla/javascript/Function;
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_1

    .line 181
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->getRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v1

    .line 182
    .local v1, "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    if-eqz v1, :cond_1

    invoke-interface {v1, v0}, Lorg/mozilla/javascript/RegExpProxy;->isRegExp(Lorg/mozilla/javascript/Scriptable;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 194
    .end local v1    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    :cond_1
    :goto_0
    return-object v0

    .line 175
    .end local v0    # "f":Lorg/mozilla/javascript/Function;
    :cond_2
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method static getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;
    .locals 2
    .param p0, "target"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # J

    .line 208
    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 209
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 211
    :cond_0
    long-to-int v0, p1

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static getSortComparator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/util/Comparator;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Lorg/mozilla/javascript/Scriptable;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 272
    array-length v0, p2

    if-lez v0, :cond_0

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v1, p2, v1

    if-eq v0, v1, :cond_0

    .line 273
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getSortComparatorFromArguments(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ElementComparator;

    move-result-object v0

    return-object v0

    .line 275
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->DEFAULT_COMPARATOR:Ljava/util/Comparator;

    return-object v0
.end method

.method public static getSortComparatorFromArguments(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ElementComparator;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 281
    const/4 v0, 0x0

    aget-object v0, p2, v0

    invoke-static {v0, p0}, Lorg/mozilla/javascript/ScriptRuntime;->getValueFunctionAndThis(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Callable;

    move-result-object v3

    .line 282
    .local v3, "jsCompareFunction":Lorg/mozilla/javascript/Callable;
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    .line 283
    .local v6, "funThis":Lorg/mozilla/javascript/Scriptable;
    const/4 v0, 0x2

    new-array v2, v0, [Ljava/lang/Object;

    .line 284
    .local v2, "cmpBuf":[Ljava/lang/Object;
    new-instance v0, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ElementComparator;

    new-instance v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$1;

    move-object v4, p0

    move-object v5, p1

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v4, "cx":Lorg/mozilla/javascript/Context;
    .local v5, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$1;-><init>([Ljava/lang/Object;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ElementComparator;-><init>(Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "operation"    # Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 39
    const/4 v1, 0x0

    const/4 v6, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "operation":Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;
    .end local p2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p4    # "args":[Ljava/lang/Object;
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    .local v2, "operation":Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;
    .local v3, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v4, "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v5, "args":[Ljava/lang/Object;
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "fun"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "operation"    # Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 53
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "fun":Lorg/mozilla/javascript/IdFunctionObject;
    .end local p2    # "operation":Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;
    .end local p3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p4    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p5    # "args":[Ljava/lang/Object;
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    .local v1, "fun":Lorg/mozilla/javascript/IdFunctionObject;
    .local v2, "operation":Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;
    .local v3, "scope":Lorg/mozilla/javascript/Scriptable;
    .local v4, "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v5, "args":[Ljava/lang/Object;
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Z)Ljava/lang/Object;
    .locals 30
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "fun"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "operation"    # Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;
    .param p6, "skipCoercibleCheck"    # Z

    .line 64
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    move-object/from16 v4, p4

    invoke-static {v0, v2, v4}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 66
    .local v5, "o":Lorg/mozilla/javascript/Scriptable;
    if-nez p6, :cond_2

    .line 67
    sget-object v6, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-eq v6, v1, :cond_1

    sget-object v6, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-eq v6, v1, :cond_1

    sget-object v6, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-eq v6, v1, :cond_1

    sget-object v6, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-ne v6, v1, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v6, p1

    goto :goto_1

    .line 71
    :cond_1
    :goto_0
    move-object/from16 v6, p1

    invoke-static {v0, v5, v6}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    goto :goto_1

    .line 66
    :cond_2
    move-object/from16 v6, p1

    .line 75
    :goto_1
    invoke-static {v0, v5}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v7

    .line 76
    .local v7, "length":J
    sget-object v9, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->MAP:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    const/4 v10, 0x0

    if-ne v1, v9, :cond_4

    const-wide/32 v11, 0x7fffffff

    cmp-long v9, v7, v11

    if-gtz v9, :cond_3

    goto :goto_2

    .line 77
    :cond_3
    const-string v9, "msg.arraylength.bad"

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v9, v10}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 78
    .local v9, "msg":Ljava/lang/String;
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v10

    throw v10

    .line 81
    .end local v9    # "msg":Ljava/lang/String;
    :cond_4
    :goto_2
    array-length v9, v3

    if-lez v9, :cond_5

    aget-object v9, v3, v10

    goto :goto_3

    :cond_5
    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 83
    .local v9, "callbackArg":Ljava/lang/Object;
    :goto_3
    invoke-static {v0, v9}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getCallbackArg(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Function;

    move-result-object v11

    .line 84
    .local v11, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v11}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    .line 86
    .local v12, "parent":Lorg/mozilla/javascript/Scriptable;
    array-length v13, v3

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-lt v13, v14, :cond_7

    aget-object v13, v3, v15

    if-eqz v13, :cond_7

    aget-object v13, v3, v15

    move/from16 v16, v10

    sget-object v10, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v13, v10, :cond_6

    goto :goto_4

    .line 89
    :cond_6
    aget-object v10, v3, v15

    invoke-static {v0, v2, v10}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    .local v10, "thisArg":Lorg/mozilla/javascript/Scriptable;
    goto :goto_5

    .line 86
    .end local v10    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    :cond_7
    move/from16 v16, v10

    .line 87
    :goto_4
    move-object v10, v12

    .line 92
    .restart local v10    # "thisArg":Lorg/mozilla/javascript/Scriptable;
    :goto_5
    const/4 v13, 0x0

    .line 93
    .local v13, "array":Lorg/mozilla/javascript/Scriptable;
    move/from16 v17, v14

    sget-object v14, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FILTER:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-eq v1, v14, :cond_8

    sget-object v14, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->MAP:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-ne v1, v14, :cond_a

    .line 94
    :cond_8
    sget-object v14, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->MAP:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-ne v1, v14, :cond_9

    long-to-int v14, v7

    goto :goto_6

    :cond_9
    move/from16 v14, v16

    .line 95
    .local v14, "resultLength":I
    :goto_6
    invoke-virtual {v0, v2, v14}, Lorg/mozilla/javascript/Context;->newArray(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v13

    .line 97
    .end local v14    # "resultLength":I
    :cond_a
    const-wide/16 v18, 0x0

    .line 99
    .local v18, "j":J
    sget-object v14, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    const-wide/16 v20, 0x1

    if-eq v1, v14, :cond_c

    sget-object v14, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-ne v1, v14, :cond_b

    goto :goto_7

    .line 102
    :cond_b
    const-wide/16 v22, 0x0

    goto :goto_8

    .line 101
    :cond_c
    :goto_7
    sub-long v22, v7, v20

    .line 102
    :goto_8
    nop

    .line 104
    .local v22, "start":J
    sget-object v14, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    const-wide/16 v24, -0x1

    if-eq v1, v14, :cond_e

    sget-object v14, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-ne v1, v14, :cond_d

    goto :goto_9

    .line 107
    :cond_d
    move-wide/from16 v26, v7

    goto :goto_a

    .line 106
    :cond_e
    :goto_9
    move-wide/from16 v26, v24

    .line 107
    :goto_a
    nop

    .line 109
    .local v26, "end":J
    sget-object v14, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-eq v1, v14, :cond_10

    sget-object v14, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-ne v1, v14, :cond_f

    goto :goto_b

    .line 112
    :cond_f
    move-wide/from16 v24, v20

    goto :goto_c

    .line 111
    :cond_10
    :goto_b
    nop

    .line 112
    :goto_c
    nop

    .line 113
    .local v24, "increment":J
    move-wide/from16 v28, v22

    move-wide/from16 v2, v18

    move-wide/from16 v18, v7

    move-wide/from16 v6, v28

    .end local v7    # "length":J
    .local v2, "j":J
    .local v6, "i":J
    .local v18, "length":J
    :goto_d
    cmp-long v8, v6, v26

    if-eqz v8, :cond_16

    .line 114
    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/Object;

    .line 115
    .local v8, "innerArgs":[Ljava/lang/Object;
    invoke-static {v5, v6, v7}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v14

    .line 116
    .local v14, "elem":Ljava/lang/Object;
    move/from16 v28, v15

    sget-object v15, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v14, v15, :cond_13

    .line 117
    sget-object v15, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-eq v1, v15, :cond_12

    sget-object v15, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-eq v1, v15, :cond_12

    sget-object v15, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-eq v1, v15, :cond_12

    sget-object v15, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    if-ne v1, v15, :cond_11

    goto :goto_e

    :cond_11
    move-object/from16 v29, v5

    goto/16 :goto_f

    .line 121
    :cond_12
    :goto_e
    sget-object v14, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 126
    :cond_13
    aput-object v14, v8, v16

    .line 127
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v8, v28

    .line 128
    aput-object v5, v8, v17

    .line 129
    invoke-interface {v11, v0, v12, v10, v8}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    .line 130
    .local v15, "result":Ljava/lang/Object;
    invoke-virtual {v1}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->ordinal()I

    move-result v29

    packed-switch v29, :pswitch_data_0

    move-object/from16 v29, v5

    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .local v29, "o":Lorg/mozilla/javascript/Scriptable;
    goto :goto_f

    .line 151
    .end local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    :pswitch_0
    invoke-static {v15}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v29

    if-eqz v29, :cond_14

    .line 152
    move-object/from16 v29, v5

    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    long-to-double v4, v6

    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v4

    return-object v4

    .line 151
    .end local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    :cond_14
    move-object/from16 v29, v5

    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    goto :goto_f

    .line 147
    .end local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    :pswitch_1
    move-object/from16 v29, v5

    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v15}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    return-object v14

    .line 143
    .end local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    :pswitch_2
    move-object/from16 v29, v5

    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v15}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v4

    .line 140
    .end local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    :pswitch_3
    move-object/from16 v29, v5

    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v13, v6, v7, v15}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    .line 141
    goto :goto_f

    .line 138
    .end local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    :pswitch_4
    move-object/from16 v29, v5

    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    goto :goto_f

    .line 135
    .end local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    :pswitch_5
    move-object/from16 v29, v5

    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v15}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    add-long v4, v2, v20

    .end local v2    # "j":J
    .local v4, "j":J
    aget-object v1, v8, v16

    invoke-static {v0, v13, v2, v3, v1}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->defineElem(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;JLjava/lang/Object;)V

    move-wide v2, v4

    goto :goto_f

    .line 132
    .end local v4    # "j":J
    .end local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v2    # "j":J
    .restart local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    :pswitch_6
    move-object/from16 v29, v5

    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v15}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    .line 113
    .end local v8    # "innerArgs":[Ljava/lang/Object;
    .end local v14    # "elem":Ljava/lang/Object;
    .end local v15    # "result":Ljava/lang/Object;
    :cond_15
    :goto_f
    add-long v6, v6, v24

    move-object/from16 v1, p2

    move-object/from16 v4, p4

    move/from16 v15, v28

    move-object/from16 v5, v29

    goto/16 :goto_d

    .end local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    .restart local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    :cond_16
    move-object/from16 v29, v5

    .line 156
    .end local v5    # "o":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "i":J
    .restart local v29    # "o":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual/range {p2 .. p2}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_1

    .line 169
    :pswitch_7
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 166
    :pswitch_8
    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v1

    return-object v1

    .line 163
    :pswitch_9
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    .line 161
    :pswitch_a
    return-object v13

    .line 158
    :pswitch_b
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_7
        :pswitch_a
        :pswitch_9
        :pswitch_7
        :pswitch_8
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method public static reduceMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "operation"    # Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 237
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-static {v0, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v4

    .line 239
    .local v4, "o":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v0, v4}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v5

    .line 240
    .local v5, "length":J
    array-length v7, v1

    const/4 v8, 0x0

    if-lez v7, :cond_0

    aget-object v7, v1, v8

    goto :goto_0

    :cond_0
    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 241
    .local v7, "callbackArg":Ljava/lang/Object;
    :goto_0
    if-eqz v7, :cond_8

    instance-of v9, v7, Lorg/mozilla/javascript/Function;

    if-eqz v9, :cond_8

    .line 244
    move-object v9, v7

    check-cast v9, Lorg/mozilla/javascript/Function;

    .line 245
    .local v9, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    .line 247
    .local v10, "parent":Lorg/mozilla/javascript/Scriptable;
    sget-object v11, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;->REDUCE:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;

    const/4 v12, 0x1

    move-object/from16 v13, p1

    if-ne v13, v11, :cond_1

    move v11, v12

    goto :goto_1

    :cond_1
    move v11, v8

    .line 248
    .local v11, "movingLeft":Z
    :goto_1
    array-length v14, v1

    if-le v14, v12, :cond_2

    aget-object v12, v1, v12

    goto :goto_2

    :cond_2
    sget-object v12, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    .line 249
    .local v12, "value":Ljava/lang/Object;
    :goto_2
    const-wide/16 v14, 0x0

    .local v14, "i":J
    :goto_3
    cmp-long v16, v14, v5

    if-gez v16, :cond_6

    .line 250
    const-wide/16 v16, 0x1

    if-eqz v11, :cond_3

    move-wide/from16 v18, v14

    goto :goto_4

    :cond_3
    sub-long v18, v5, v16

    sub-long v18, v18, v14

    :goto_4
    move-wide/from16 v20, v18

    .line 251
    .local v20, "index":J
    move-object/from16 v19, v9

    move-wide/from16 v8, v20

    .end local v9    # "f":Lorg/mozilla/javascript/Function;
    .end local v20    # "index":J
    .local v8, "index":J
    .local v19, "f":Lorg/mozilla/javascript/Function;
    invoke-static {v4, v8, v9}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getRawElem(Lorg/mozilla/javascript/Scriptable;J)Ljava/lang/Object;

    move-result-object v1

    .line 252
    .local v1, "elem":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v1, v2, :cond_4

    .line 253
    move-object/from16 v1, v19

    goto :goto_5

    .line 255
    :cond_4
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v12, v2, :cond_5

    .line 257
    move-object v2, v1

    move-object v12, v2

    move-object/from16 v1, v19

    .end local v12    # "value":Ljava/lang/Object;
    .local v2, "value":Ljava/lang/Object;
    goto :goto_5

    .line 259
    .end local v2    # "value":Ljava/lang/Object;
    .restart local v12    # "value":Ljava/lang/Object;
    :cond_5
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v12, v1, v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    .line 260
    .local v2, "innerArgs":[Ljava/lang/Object;
    move-object/from16 v20, v1

    move-object/from16 v1, v19

    .end local v19    # "f":Lorg/mozilla/javascript/Function;
    .local v1, "f":Lorg/mozilla/javascript/Function;
    .local v20, "elem":Ljava/lang/Object;
    invoke-interface {v1, v0, v10, v10, v2}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 249
    .end local v2    # "innerArgs":[Ljava/lang/Object;
    .end local v8    # "index":J
    .end local v20    # "elem":Ljava/lang/Object;
    :goto_5
    add-long v14, v14, v16

    move-object/from16 v2, p2

    move-object v9, v1

    const/4 v8, 0x0

    move-object/from16 v1, p4

    goto :goto_3

    .end local v1    # "f":Lorg/mozilla/javascript/Function;
    .restart local v9    # "f":Lorg/mozilla/javascript/Function;
    :cond_6
    move-object v1, v9

    .line 263
    .end local v9    # "f":Lorg/mozilla/javascript/Function;
    .end local v14    # "i":J
    .restart local v1    # "f":Lorg/mozilla/javascript/Function;
    sget-object v2, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v12, v2, :cond_7

    .line 267
    return-object v12

    .line 265
    :cond_7
    const-string v2, "msg.empty.array.reduce"

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v2, v8}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 241
    .end local v1    # "f":Lorg/mozilla/javascript/Function;
    .end local v10    # "parent":Lorg/mozilla/javascript/Scriptable;
    .end local v11    # "movingLeft":Z
    .end local v12    # "value":Ljava/lang/Object;
    :cond_8
    move-object/from16 v13, p1

    .line 242
    invoke-static {v7}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static toSliceIndex(DJ)J
    .locals 4
    .param p0, "value"    # D
    .param p2, "length"    # J

    .line 216
    const-wide/16 v0, 0x0

    cmpg-double v2, p0, v0

    if-gez v2, :cond_1

    .line 217
    long-to-double v2, p2

    add-double/2addr v2, p0

    cmpg-double v0, v2, v0

    if-gez v0, :cond_0

    .line 218
    const-wide/16 v0, 0x0

    .local v0, "result":J
    goto :goto_0

    .line 220
    .end local v0    # "result":J
    :cond_0
    long-to-double v0, p2

    add-double/2addr v0, p0

    double-to-long v0, v0

    .restart local v0    # "result":J
    goto :goto_0

    .line 222
    .end local v0    # "result":J
    :cond_1
    long-to-double v0, p2

    cmpl-double v0, p0, v0

    if-lez v0, :cond_2

    .line 223
    move-wide v0, p2

    .restart local v0    # "result":J
    goto :goto_0

    .line 225
    .end local v0    # "result":J
    :cond_2
    double-to-long v0, p0

    .line 227
    .restart local v0    # "result":J
    :goto_0
    return-wide v0
.end method
