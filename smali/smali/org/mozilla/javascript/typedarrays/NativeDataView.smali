.class public Lorg/mozilla/javascript/typedarrays/NativeDataView;
.super Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;
.source "NativeDataView.java"


# static fields
.field public static final CLASS_NAME:Ljava/lang/String; = "DataView"

.field private static final serialVersionUID:J = 0x13d128f92f39bdf8L


# direct methods
.method public static synthetic $r8$lambda$GHapYcpJPLiP9E4kPlAhEzV3Sjc(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeDataView;
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;-><init>()V

    .line 29
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V
    .locals 0
    .param p1, "ab"    # Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 32
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;-><init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V

    .line 33
    return-void
.end method

.method private static determinePos([Ljava/lang/Object;)I
    .locals 3
    .param p0, "args"    # [Ljava/lang/Object;

    .line 218
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 219
    aget-object v0, p0, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    .line 220
    .local v0, "doublePos":D
    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-nez v2, :cond_0

    .line 223
    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v2

    return v2

    .line 221
    :cond_0
    const-string v2, "offset out of range"

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 225
    .end local v0    # "doublePos":D
    :cond_1
    return v0
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 13
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 41
    new-instance v0, Lorg/mozilla/javascript/LambdaConstructor;

    new-instance v5, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda0;-><init>()V

    const-string v2, "DataView"

    const/4 v3, 0x1

    const/4 v4, 0x2

    move-object v1, p1

    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v1, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/LambdaConstructor;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;IILorg/mozilla/javascript/Constructable;)V

    move-object v6, v0

    move-object v7, v1

    .line 48
    .end local v1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v6, "constructor":Lorg/mozilla/javascript/LambdaConstructor;
    .local v7, "scope":Lorg/mozilla/javascript/Scriptable;
    const/4 p1, 0x7

    invoke-virtual {v6, p1}, Lorg/mozilla/javascript/LambdaConstructor;->setPrototypePropertyAttributes(I)V

    .line 50
    new-instance p1, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda2;-><init>()V

    const-string v0, "buffer"

    const/4 v1, 0x3

    invoke-virtual {v6, p0, v0, p1, v1}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;I)V

    .line 55
    new-instance p1, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda3;-><init>()V

    const-string v0, "byteLength"

    invoke-virtual {v6, p0, v0, p1, v1}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;I)V

    .line 60
    new-instance p1, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda4;

    invoke-direct {p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda4;-><init>()V

    const-string v0, "byteOffset"

    invoke-virtual {v6, p0, v0, p1, v1}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;I)V

    .line 66
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda5;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda5;-><init>()V

    const/4 v11, 0x2

    const/4 v12, 0x3

    const-string v8, "getFloat32"

    const/4 v9, 0x1

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 74
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda6;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda6;-><init>()V

    const-string v8, "getFloat64"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 82
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda7;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda7;-><init>()V

    const-string v8, "getInt8"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 90
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda8;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda8;-><init>()V

    const-string v8, "getInt16"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 98
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda9;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda9;-><init>()V

    const-string v8, "getInt32"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 106
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda10;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda10;-><init>()V

    const-string v8, "getUint8"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 114
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda11;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda11;-><init>()V

    const-string v8, "getUint16"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 122
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda12;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda12;-><init>()V

    const-string v8, "getUint32"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 130
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda13;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda13;-><init>()V

    const-string/jumbo v8, "setFloat32"

    const/4 v9, 0x2

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 140
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda14;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda14;-><init>()V

    const-string/jumbo v8, "setFloat64"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 150
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda15;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda15;-><init>()V

    const-string/jumbo v8, "setInt8"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 160
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda16;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda16;-><init>()V

    const-string/jumbo v8, "setInt16"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 170
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda17;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda17;-><init>()V

    const-string/jumbo v8, "setInt32"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 180
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda18;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda18;-><init>()V

    const-string/jumbo v8, "setUint8"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 190
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda19;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda19;-><init>()V

    const-string/jumbo v8, "setUint16"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 200
    new-instance v10, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda1;

    invoke-direct {v10}, Lorg/mozilla/javascript/typedarrays/NativeDataView$$ExternalSyntheticLambda1;-><init>()V

    const-string/jumbo v8, "setUint32"

    invoke-virtual/range {v6 .. v12}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 211
    const-string p1, "DataView"

    const/4 v0, 0x2

    invoke-static {v7, p1, v6, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 212
    if-eqz p2, :cond_0

    .line 213
    invoke-virtual {v6}, Lorg/mozilla/javascript/LambdaConstructor;->sealObject()V

    .line 215
    :cond_0
    return-void
.end method

.method private static js_constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/typedarrays/NativeDataView;
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 239
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_6

    aget-object v1, p2, v0

    instance-of v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    if-eqz v1, :cond_6

    .line 243
    aget-object v0, p2, v0

    check-cast v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 246
    .local v0, "ab":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    const/4 v1, 0x1

    invoke-static {p2, v1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    const-string v3, "offset out of range"

    if-eqz v2, :cond_1

    .line 247
    aget-object v1, p2, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v1

    .line 248
    .local v1, "doublePos":D
    invoke-static {v1, v2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v4

    if-nez v4, :cond_0

    .line 251
    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v1

    .line 252
    .local v1, "pos":I
    goto :goto_0

    .line 249
    .local v1, "doublePos":D
    :cond_0
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 253
    .end local v1    # "doublePos":D
    :cond_1
    const/4 v1, 0x0

    .line 257
    .local v1, "pos":I
    :goto_0
    const/4 v2, 0x2

    invoke-static {p2, v2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 258
    aget-object v2, p2, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v4

    .line 259
    .local v4, "doublePos":D
    invoke-static {v4, v5}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-nez v2, :cond_2

    .line 262
    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(D)I

    move-result v2

    .line 263
    .end local v4    # "doublePos":D
    .local v2, "len":I
    goto :goto_1

    .line 260
    .end local v2    # "len":I
    .restart local v4    # "doublePos":D
    :cond_2
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 264
    .end local v4    # "doublePos":D
    :cond_3
    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v2

    sub-int/2addr v2, v1

    .line 267
    .restart local v2    # "len":I
    :goto_1
    if-ltz v2, :cond_5

    .line 270
    if-ltz v1, :cond_4

    add-int v4, v1, v2

    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v5

    if-gt v4, v5, :cond_4

    .line 273
    new-instance v3, Lorg/mozilla/javascript/typedarrays/NativeDataView;

    invoke-direct {v3, v0, v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;-><init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V

    return-object v3

    .line 271
    :cond_4
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 268
    :cond_5
    const-string v3, "length out of range"

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 240
    .end local v0    # "ab":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .end local v1    # "pos":I
    .end local v2    # "len":I
    :cond_6
    const-string v0, "TypeError"

    const-string v1, "Missing parameters"

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private js_getFloat(I[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "bytes"    # I
    .param p2, "args"    # [Ljava/lang/Object;

    .line 305
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->determinePos([Ljava/lang/Object;)I

    move-result v0

    .line 306
    .local v0, "pos":I
    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->rangeCheck(II)V

    .line 308
    const/4 v1, 0x1

    invoke-static {p2, v1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_0

    if-le p1, v1, :cond_0

    aget-object v2, p2, v1

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 310
    .local v1, "littleEndian":Z
    :goto_0
    sparse-switch p1, :sswitch_data_0

    .line 316
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 314
    :sswitch_0
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readFloat64([BIZ)Ljava/lang/Double;

    move-result-object v2

    return-object v2

    .line 312
    :sswitch_1
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readFloat32([BIZ)Ljava/lang/Float;

    move-result-object v2

    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method private js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "bytes"    # I
    .param p2, "signed"    # Z
    .param p3, "args"    # [Ljava/lang/Object;

    .line 277
    invoke-static {p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->determinePos([Ljava/lang/Object;)I

    move-result v0

    .line 278
    .local v0, "pos":I
    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->rangeCheck(II)V

    .line 280
    const/4 v1, 0x1

    invoke-static {p3, v1}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_0

    if-le p1, v1, :cond_0

    aget-object v2, p3, v1

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 282
    .local v1, "littleEndian":Z
    :goto_0
    packed-switch p1, :pswitch_data_0

    .line 300
    :pswitch_0
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 296
    :pswitch_1
    if-eqz p2, :cond_1

    .line 297
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readInt32([BIZ)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_1

    .line 298
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readUint32([BIZ)Ljava/lang/Object;

    move-result-object v2

    .line 296
    :goto_1
    return-object v2

    .line 290
    :pswitch_2
    if-eqz p2, :cond_2

    .line 291
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readInt16([BIZ)Ljava/lang/Short;

    move-result-object v2

    return-object v2

    .line 293
    :cond_2
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3, v1}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readUint16([BIZ)Ljava/lang/Integer;

    move-result-object v2

    return-object v2

    .line 284
    :pswitch_3
    if-eqz p2, :cond_3

    .line 285
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readInt8([BI)Ljava/lang/Byte;

    move-result-object v2

    return-object v2

    .line 287
    :cond_3
    iget-object v2, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v2, v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v2, v3}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readUint8([BI)Ljava/lang/Integer;

    move-result-object v2

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private js_setFloat(I[Ljava/lang/Object;)V
    .locals 7
    .param p1, "bytes"    # I
    .param p2, "args"    # [Ljava/lang/Object;

    .line 385
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->determinePos([Ljava/lang/Object;)I

    move-result v0

    .line 386
    .local v0, "pos":I
    const-string v1, "offset out of range"

    if-ltz v0, :cond_3

    .line 390
    const/4 v2, 0x2

    invoke-static {p2, v2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    if-le p1, v4, :cond_0

    aget-object v2, p2, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 392
    .local v2, "littleEndian":Z
    :goto_0
    const-wide/high16 v5, 0x7ff8000000000000L    # Double.NaN

    .line 393
    .local v5, "val":D
    array-length v3, p2

    if-le v3, v4, :cond_1

    .line 394
    aget-object v3, p2, v4

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v5

    .line 397
    :cond_1
    add-int v3, v0, p1

    iget v4, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v3, v4, :cond_2

    .line 401
    sparse-switch p1, :sswitch_data_0

    .line 409
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 406
    :sswitch_0
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v1, v3, v5, v6, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeFloat64([BIDZ)V

    .line 407
    goto :goto_1

    .line 403
    :sswitch_1
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v3, v0

    invoke-static {v1, v3, v5, v6, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeFloat32([BIDZ)V

    .line 404
    nop

    .line 411
    :goto_1
    return-void

    .line 398
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 387
    .end local v2    # "littleEndian":Z
    .end local v5    # "val":D
    :cond_3
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_1
        0x8 -> :sswitch_0
    .end sparse-switch
.end method

.method private js_setInt(IZ[Ljava/lang/Object;)V
    .locals 8
    .param p1, "bytes"    # I
    .param p2, "signed"    # Z
    .param p3, "args"    # [Ljava/lang/Object;

    .line 321
    invoke-static {p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->determinePos([Ljava/lang/Object;)I

    move-result v0

    .line 322
    .local v0, "pos":I
    const-string v1, "offset out of range"

    if-ltz v0, :cond_b

    .line 326
    const/4 v2, 0x2

    invoke-static {p3, v2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->isArg([Ljava/lang/Object;I)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    if-le p1, v4, :cond_0

    aget-object v2, p3, v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 328
    .local v2, "littleEndian":Z
    :goto_0
    sget-object v3, Lorg/mozilla/javascript/ScriptRuntime;->zeroObj:Ljava/lang/Integer;

    .line 329
    .local v3, "val":Ljava/lang/Object;
    array-length v5, p3

    if-le v5, v4, :cond_1

    .line 330
    aget-object v3, p3, v4

    .line 333
    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 380
    :pswitch_0
    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1

    .line 365
    :pswitch_1
    if-eqz p2, :cond_3

    .line 366
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toInt32(Ljava/lang/Object;)I

    move-result v4

    .line 367
    .local v4, "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_2

    .line 370
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeInt32([BIIZ)V

    .line 371
    .end local v4    # "value":I
    goto/16 :goto_1

    .line 368
    .restart local v4    # "value":I
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 372
    .end local v4    # "value":I
    :cond_3
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toUint32(Ljava/lang/Object;)J

    move-result-wide v4

    .line 373
    .local v4, "value":J
    add-int v6, v0, p1

    iget v7, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v6, v7, :cond_4

    .line 376
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v6, v0

    invoke-static {v1, v6, v4, v5, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeUint32([BIJZ)V

    .line 378
    .end local v4    # "value":J
    goto :goto_1

    .line 374
    .restart local v4    # "value":J
    :cond_4
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 350
    .end local v4    # "value":J
    :pswitch_2
    if-eqz p2, :cond_6

    .line 351
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toInt16(Ljava/lang/Object;)I

    move-result v4

    .line 352
    .local v4, "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_5

    .line 355
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeInt16([BIIZ)V

    .line 356
    .end local v4    # "value":I
    goto :goto_1

    .line 353
    .restart local v4    # "value":I
    :cond_5
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 357
    .end local v4    # "value":I
    :cond_6
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toUint16(Ljava/lang/Object;)I

    move-result v4

    .line 358
    .restart local v4    # "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_7

    .line 361
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeUint16([BIIZ)V

    .line 363
    .end local v4    # "value":I
    goto :goto_1

    .line 359
    .restart local v4    # "value":I
    :cond_7
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 335
    .end local v4    # "value":I
    :pswitch_3
    if-eqz p2, :cond_9

    .line 336
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toInt8(Ljava/lang/Object;)I

    move-result v4

    .line 337
    .restart local v4    # "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_8

    .line 340
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeInt8([BII)V

    .line 341
    .end local v4    # "value":I
    goto :goto_1

    .line 338
    .restart local v4    # "value":I
    :cond_8
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 342
    .end local v4    # "value":I
    :cond_9
    invoke-static {v3}, Lorg/mozilla/javascript/typedarrays/Conversions;->toUint8(Ljava/lang/Object;)I

    move-result v4

    .line 343
    .restart local v4    # "value":I
    add-int v5, v0, p1

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v5, v6, :cond_a

    .line 346
    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    iget v5, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    add-int/2addr v5, v0

    invoke-static {v1, v5, v4}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeUint8([BII)V

    .line 348
    .end local v4    # "value":I
    nop

    .line 382
    :goto_1
    return-void

    .line 344
    .restart local v4    # "value":I
    :cond_a
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 323
    .end local v2    # "littleEndian":Z
    .end local v3    # "val":Ljava/lang/Object;
    .end local v4    # "value":I
    :cond_b
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method static synthetic lambda$init$0(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 53
    invoke-static {p0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    return-object v0
.end method

.method static synthetic lambda$init$1(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 58
    invoke-static {p0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$10(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 127
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$11(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 135
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-direct {v0, v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setFloat(I[Ljava/lang/Object;)V

    .line 136
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic lambda$init$12(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 145
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-direct {v0, v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setFloat(I[Ljava/lang/Object;)V

    .line 146
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic lambda$init$13(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 155
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 156
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic lambda$init$14(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 165
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 166
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic lambda$init$15(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 175
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 176
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic lambda$init$16(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 185
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 186
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic lambda$init$17(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 195
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 196
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic lambda$init$18(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 205
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_setInt(IZ[Ljava/lang/Object;)V

    .line 206
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic lambda$init$2(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 63
    invoke-static {p0}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    iget v0, v0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->offset:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$3(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 71
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-direct {v0, v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getFloat(I[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$4(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 79
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-direct {v0, v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getFloat(I[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$5(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 87
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$6(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 95
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$7(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 103
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$8(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 111
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$9(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 119
    invoke-static {p2}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p3}, Lorg/mozilla/javascript/typedarrays/NativeDataView;->js_getInt(IZ[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private rangeCheck(II)V
    .locals 2
    .param p1, "pos"    # I
    .param p2, "len"    # I

    .line 229
    if-ltz p1, :cond_0

    add-int v0, p1, p2

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeDataView;->byteLength:I

    if-gt v0, v1, :cond_0

    .line 232
    return-void

    .line 230
    :cond_0
    const-string v0, "offset out of range"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeDataView;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 235
    const-class v0, Lorg/mozilla/javascript/typedarrays/NativeDataView;

    invoke-static {p0, v0}, Lorg/mozilla/javascript/LambdaConstructor;->convertThisObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/typedarrays/NativeDataView;

    return-object v0
.end method


# virtual methods
.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 37
    const-string v0, "DataView"

    return-object v0
.end method
