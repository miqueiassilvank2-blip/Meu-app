.class public Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;
.super Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;
.source "NativeFloat64Array.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<",
        "Ljava/lang/Double;",
        ">;"
    }
.end annotation


# static fields
.field private static final BYTES_PER_ELEMENT:I = 0x8

.field private static final CLASS_NAME:Ljava/lang/String; = "Float64Array"

.field private static final serialVersionUID:J = -0x116c18c98c4965e7L


# direct methods
.method public static synthetic $r8$lambda$lFKcSfusv7KKyzzQQPQXbB1knfc(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 5
    .param p1, "len"    # I

    .line 34
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    int-to-double v1, p1

    const-wide/high16 v3, 0x4020000000000000L    # 8.0

    mul-double/2addr v1, v3

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>(D)V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;-><init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V

    .line 35
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V
    .locals 1
    .param p1, "ab"    # Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .param p2, "off"    # I
    .param p3, "len"    # I

    .line 30
    mul-int/lit8 v0, p3, 0x8

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;-><init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;III)V

    .line 31
    return-void
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 43
    new-instance v0, Lorg/mozilla/javascript/LambdaConstructor;

    new-instance v5, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array$$ExternalSyntheticLambda1;-><init>()V

    const-string v2, "Float64Array"

    const/4 v3, 0x3

    const/4 v4, 0x2

    move-object v1, p1

    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v1, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/LambdaConstructor;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;IILorg/mozilla/javascript/Constructable;)V

    .line 56
    .local v0, "constructor":Lorg/mozilla/javascript/LambdaConstructor;
    const/4 p1, 0x7

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/LambdaConstructor;->setPrototypePropertyAttributes(I)V

    .line 57
    new-instance v2, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p0, v1, v0, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/LambdaConstructor;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    .line 58
    nop

    .line 59
    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 58
    const-string v3, "BYTES_PER_ELEMENT"

    invoke-virtual {v0, v3, v2, p1}, Lorg/mozilla/javascript/LambdaConstructor;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 60
    nop

    .line 61
    nop

    .line 60
    invoke-virtual {v0, v3, v2, p1}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 63
    invoke-static {p0, v1, v0}, Lorg/mozilla/javascript/ScriptRuntimeES6;->addSymbolSpecies(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdScriptableObject;)V

    .line 65
    const-string p1, "Float64Array"

    const/4 v2, 0x2

    invoke-static {v1, p1, v0, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 66
    if-eqz p2, :cond_0

    .line 67
    invoke-virtual {v0}, Lorg/mozilla/javascript/LambdaConstructor;->sealObject()V

    .line 69
    :cond_0
    return-void
.end method

.method static synthetic lambda$init$0(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p1, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 50
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array$$ExternalSyntheticLambda0;-><init>()V

    const/16 v1, 0x8

    invoke-static {p0, p1, p2, v0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;I)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    return-object v0
.end method

.method private static realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 77
    const-class v0, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;

    invoke-static {p0, v0}, Lorg/mozilla/javascript/LambdaConstructor;->convertThisObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;

    return-object v0
.end method


# virtual methods
.method public get(I)Ljava/lang/Double;
    .locals 1
    .param p1, "i"    # I

    .line 107
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->checkIndex(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 110
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->js_get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    return-object v0

    .line 108
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 21
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->get(I)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public getBytesPerElement()I
    .locals 1

    .line 73
    const/16 v0, 0x8

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 39
    const-string v0, "Float64Array"

    return-object v0
.end method

.method protected js_get(I)Ljava/lang/Object;
    .locals 4
    .param p1, "index"    # I

    .line 82
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->checkIndex(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 85
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v0, v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    mul-int/lit8 v1, p1, 0x8

    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->offset:I

    add-int/2addr v1, v2

    .line 89
    invoke-static {}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->useLittleEndian()Z

    move-result v2

    .line 86
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/typedarrays/ByteIo;->readUint64Primitive([BIZ)J

    move-result-wide v0

    .line 90
    .local v0, "base":J
    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    return-object v2
.end method

.method protected js_set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p1, "index"    # I
    .param p2, "c"    # Ljava/lang/Object;

    .line 95
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->checkIndex(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0

    .line 98
    :cond_0
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v0

    .line 99
    .local v0, "val":D
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    .line 100
    .local v2, "base":J
    iget-object v4, p0, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v4, v4, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->buffer:[B

    mul-int/lit8 v5, p1, 0x8

    iget v6, p0, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->offset:I

    add-int/2addr v5, v6

    .line 101
    invoke-static {}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->useLittleEndian()Z

    move-result v6

    .line 100
    invoke-static {v4, v5, v2, v3, v6}, Lorg/mozilla/javascript/typedarrays/ByteIo;->writeUint64([BIJZ)V

    .line 102
    const/4 v4, 0x0

    return-object v4
.end method

.method public set(ILjava/lang/Double;)Ljava/lang/Double;
    .locals 1
    .param p1, "i"    # I
    .param p2, "aByte"    # Ljava/lang/Double;

    .line 115
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->checkIndex(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 118
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    return-object v0

    .line 116
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 21
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeFloat64Array;->set(ILjava/lang/Double;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
