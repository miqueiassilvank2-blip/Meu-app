.class public Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
.super Lorg/mozilla/javascript/ScriptableObject;
.source "NativeArrayBuffer.java"


# static fields
.field public static final CLASS_NAME:Ljava/lang/String; = "ArrayBuffer"

.field private static final EMPTY_BUF:[B

.field private static final serialVersionUID:J = 0x2b2a67072621073dL


# instance fields
.field final buffer:[B


# direct methods
.method public static synthetic $r8$lambda$A3QhOlMh2U7WH5X3T8bbKGtd0Hs(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->js_isView(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EsHfdcqH5xu4IHOcGHLO8gOE3Ew(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->js_byteLength(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oGpf0Co-BamV6TB4mAysKQE1b2Q(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->js_constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 27
    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->EMPTY_BUF:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 66
    invoke-direct {p0}, Lorg/mozilla/javascript/ScriptableObject;-><init>()V

    .line 67
    sget-object v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->EMPTY_BUF:[B

    iput-object v0, p0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    .line 68
    return-void
.end method

.method public constructor <init>(D)V
    .locals 4
    .param p1, "len"    # D

    .line 71
    invoke-direct {p0}, Lorg/mozilla/javascript/ScriptableObject;-><init>()V

    .line 72
    const-wide v0, 0x41dfffffffc00000L    # 2.147483647E9

    cmpl-double v0, p1, v0

    if-gez v0, :cond_4

    .line 75
    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    cmpl-double v0, p1, v0

    const-string v1, "Negative array length "

    if-eqz v0, :cond_3

    .line 80
    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    cmpg-double v0, p1, v2

    if-lez v0, :cond_2

    .line 84
    invoke-static {p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v0

    .line 85
    .local v0, "intLen":I
    if-ltz v0, :cond_1

    .line 88
    if-nez v0, :cond_0

    .line 89
    sget-object v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->EMPTY_BUF:[B

    iput-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    goto :goto_0

    .line 91
    :cond_0
    new-array v1, v0, [B

    iput-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    .line 93
    :goto_0
    return-void

    .line 86
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 81
    .end local v0    # "intLen":I
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 76
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 73
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "length parameter ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") is too large "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static getSelf(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 134
    const-class v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    invoke-static {p0, v0}, Lorg/mozilla/javascript/LambdaConstructor;->convertThisObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    return-object v0
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 13
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 37
    new-instance v0, Lorg/mozilla/javascript/LambdaConstructor;

    new-instance v5, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer$$ExternalSyntheticLambda0;-><init>()V

    const-string v2, "ArrayBuffer"

    const/4 v3, 0x1

    const/4 v4, 0x2

    move-object v1, p1

    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v1, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/LambdaConstructor;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;IILorg/mozilla/javascript/Constructable;)V

    move-object v6, v0

    move-object v7, v1

    .line 44
    .end local v1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v6, "constructor":Lorg/mozilla/javascript/LambdaConstructor;
    .local v7, "scope":Lorg/mozilla/javascript/Scriptable;
    const/4 p1, 0x7

    invoke-virtual {v6, p1}, Lorg/mozilla/javascript/LambdaConstructor;->setPrototypePropertyAttributes(I)V

    .line 46
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer$$ExternalSyntheticLambda1;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer$$ExternalSyntheticLambda1;-><init>()V

    const/4 v11, 0x2

    const/4 v12, 0x3

    const-string v8, "isView"

    const/4 v9, 0x1

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->defineConstructorMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 48
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer$$ExternalSyntheticLambda2;

    invoke-direct {v10, v6}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/javascript/LambdaConstructor;)V

    const-string/jumbo v8, "slice"

    const/4 v9, 0x2

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 56
    new-instance p1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer$$ExternalSyntheticLambda3;-><init>()V

    const/4 v0, 0x3

    const-string v1, "byteLength"

    invoke-virtual {v6, p0, v1, p1, v0}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;I)V

    .line 59
    const-string p1, "ArrayBuffer"

    const/4 v0, 0x2

    invoke-static {v7, p1, v6, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 60
    if-eqz p2, :cond_0

    .line 61
    invoke-virtual {v6}, Lorg/mozilla/javascript/LambdaConstructor;->sealObject()V

    .line 63
    :cond_0
    return-void
.end method

.method private static isArg([Ljava/lang/Object;I)Z
    .locals 2
    .param p0, "args"    # [Ljava/lang/Object;
    .param p1, "i"    # I

    .line 195
    array-length v0, p0

    if-le v0, p1, :cond_0

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    aget-object v1, p0, p1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static js_byteLength(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 191
    invoke-static {p0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getSelf(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method private static js_constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .locals 3
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 138
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->isArg([Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_0

    aget-object v0, p2, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    .line 139
    .local v0, "length":D
    :goto_0
    new-instance v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    invoke-direct {v2, v0, v1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>(D)V

    return-object v2
.end method

.method private static js_isView(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 2
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 144
    const/4 v0, 0x0

    invoke-static {p3, v0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->isArg([Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_0

    aget-object v1, p3, v0

    instance-of v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private static js_slice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/LambdaConstructor;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .locals 18
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "defaultConstructor"    # Lorg/mozilla/javascript/LambdaConstructor;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 153
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-static/range {p2 .. p2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getSelf(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v2

    .line 154
    .local v2, "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    const/4 v3, 0x0

    invoke-static {v1, v3}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->isArg([Ljava/lang/Object;I)Z

    move-result v4

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_0

    aget-object v4, v1, v3

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v7

    goto :goto_0

    :cond_0
    move-wide v7, v5

    .line 155
    .local v7, "start":D
    :goto_0
    const/4 v4, 0x1

    invoke-static {v1, v4}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->isArg([Ljava/lang/Object;I)Z

    move-result v9

    if-eqz v9, :cond_1

    aget-object v4, v1, v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v9

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v4

    int-to-double v9, v4

    .line 156
    .local v9, "end":D
    :goto_1
    nop

    .line 161
    invoke-virtual {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v4

    int-to-double v11, v4

    .line 162
    cmpg-double v4, v9, v5

    if-gez v4, :cond_2

    invoke-virtual {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v4

    int-to-double v13, v4

    add-double/2addr v13, v9

    goto :goto_2

    :cond_2
    move-wide v13, v9

    .line 160
    :goto_2
    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v11

    .line 158
    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v11

    .line 157
    invoke-static {v11, v12}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v4

    .line 163
    .local v4, "endI":I
    int-to-double v11, v4

    .line 166
    cmpg-double v13, v7, v5

    if-gez v13, :cond_3

    invoke-virtual {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v13

    int-to-double v13, v13

    add-double/2addr v13, v7

    goto :goto_3

    :cond_3
    move-wide v13, v7

    :goto_3
    invoke-static {v5, v6, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    .line 165
    invoke-static {v11, v12, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    .line 164
    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v5

    .line 167
    .local v5, "startI":I
    sub-int v6, v4, v5

    .line 169
    .local v6, "len":I
    nop

    .line 170
    move-object/from16 v11, p2

    move-object/from16 v12, p3

    invoke-static {v0, v11, v12}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->speciesConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Constructable;)Lorg/mozilla/javascript/Constructable;

    move-result-object v13

    .line 171
    .local v13, "constructor":Lorg/mozilla/javascript/Constructable;
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v15, p1

    invoke-interface {v13, v0, v15, v14}, Lorg/mozilla/javascript/Constructable;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v14

    .line 172
    .local v14, "newBuf":Lorg/mozilla/javascript/Scriptable;
    instance-of v3, v14, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    if-eqz v3, :cond_6

    .line 175
    move-object v3, v14

    check-cast v3, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 177
    .local v3, "buf":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    if-eq v3, v2, :cond_5

    .line 181
    invoke-virtual {v3}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v0

    .line 182
    .local v0, "actualLength":I
    if-lt v0, v6, :cond_4

    .line 186
    move/from16 v16, v0

    .end local v0    # "actualLength":I
    .local v16, "actualLength":I
    iget-object v0, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget-object v1, v3, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    move-object/from16 v17, v2

    const/4 v2, 0x0

    .end local v2    # "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .local v17, "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    invoke-static {v0, v5, v1, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 187
    return-object v3

    .line 183
    .end local v16    # "actualLength":I
    .end local v17    # "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .restart local v0    # "actualLength":I
    .restart local v2    # "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    :cond_4
    move/from16 v16, v0

    .end local v0    # "actualLength":I
    .restart local v16    # "actualLength":I
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arraybuf.smaller.len"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 178
    .end local v16    # "actualLength":I
    :cond_5
    move-object/from16 v17, v2

    .end local v2    # "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .restart local v17    # "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    const-string v0, "msg.arraybuf.same"

    const/4 v2, 0x0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 173
    .end local v3    # "buf":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .end local v17    # "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .restart local v2    # "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    :cond_6
    move-object/from16 v17, v2

    const/4 v2, 0x0

    .end local v2    # "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .restart local v17    # "self":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    const-string v0, "msg.species.invalid.ctor"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method static synthetic lambda$init$0(Lorg/mozilla/javascript/LambdaConstructor;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "constructor"    # Lorg/mozilla/javascript/LambdaConstructor;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 53
    invoke-static {p1, p2, p3, p0, p4}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->js_slice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/LambdaConstructor;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getBuffer()[B
    .locals 1

    .line 105
    iget-object v0, p0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    return-object v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 33
    const-string v0, "ArrayBuffer"

    return-object v0
.end method

.method public getLength()I
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    array-length v0, v0

    return v0
.end method

.method public slice(DD)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .locals 8
    .param p1, "s"    # D
    .param p3, "e"    # D

    .line 121
    iget-object v0, p0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    array-length v0, v0

    int-to-double v0, v0

    .line 123
    const-wide/16 v2, 0x0

    cmpg-double v4, p3, v2

    if-gez v4, :cond_0

    iget-object v4, p0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    array-length v4, v4

    int-to-double v4, v4

    add-double/2addr v4, p3

    goto :goto_0

    :cond_0
    move-wide v4, p3

    :goto_0
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    .line 122
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v0

    .line 124
    .local v0, "end":I
    int-to-double v4, v0

    .line 125
    cmpg-double v1, p1, v2

    if-gez v1, :cond_1

    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    array-length v1, v1

    int-to-double v6, v1

    add-double/2addr v6, p1

    goto :goto_1

    :cond_1
    move-wide v6, p1

    :goto_1
    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v1

    .line 126
    .local v1, "start":I
    sub-int v2, v0, v1

    .line 128
    .local v2, "len":I
    new-instance v3, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    int-to-double v4, v2

    invoke-direct {v3, v4, v5}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>(D)V

    .line 129
    .local v3, "newBuf":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    iget-object v4, p0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget-object v5, v3, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    const/4 v6, 0x0

    invoke-static {v4, v1, v5, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 130
    return-object v3
.end method
