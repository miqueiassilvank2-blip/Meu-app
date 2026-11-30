.class public abstract Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;
.super Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;
.source "NativeTypedArrayView.java"

# interfaces
.implements Ljava/util/List;
.implements Ljava/util/RandomAccess;
.implements Lorg/mozilla/javascript/ExternalArrayData;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;,
        Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;",
        "Ljava/util/List<",
        "TT;>;",
        "Ljava/util/RandomAccess;",
        "Lorg/mozilla/javascript/ExternalArrayData;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x44e04f1c7de6ed8aL


# instance fields
.field protected final length:I


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 50
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-direct {p0}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;-><init>()V

    .line 51
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    .line 52
    return-void
.end method

.method protected constructor <init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;III)V
    .locals 0
    .param p1, "ab"    # Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .param p2, "off"    # I
    .param p3, "len"    # I
    .param p4, "byteLen"    # I

    .line 55
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-direct {p0, p1, p2, p4}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;-><init>(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)V

    .line 56
    iput p3, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    .line 57
    return-void
.end method

.method private getElemForToString(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;IZ)Ljava/lang/Object;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "index"    # I
    .param p4, "useLocale"    # Z

    .line 704
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v0

    .line 705
    .local v0, "elem":Ljava/lang/Object;
    if-eqz p4, :cond_0

    .line 706
    const-string/jumbo v1, "toLocaleString"

    invoke-static {v0, v1, p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->getPropFunctionAndThis(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Callable;

    move-result-object v1

    .line 707
    .local v1, "fun":Lorg/mozilla/javascript/Callable;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->lastStoredScriptable(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 708
    .local v2, "funThis":Lorg/mozilla/javascript/Scriptable;
    sget-object v3, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-interface {v1, p1, p2, v2, v3}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 710
    .end local v1    # "fun":Lorg/mozilla/javascript/Callable;
    .end local v2    # "funThis":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    return-object v0
.end method

.method static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/LambdaConstructor;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "constructor"    # Lorg/mozilla/javascript/LambdaConstructor;
    .param p3, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 155
    new-instance v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda11;

    invoke-direct {v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "buffer"

    const/4 v3, 0x3

    invoke-virtual {p2, p0, v2, v1, v3}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;I)V

    .line 160
    new-instance v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda3;

    invoke-direct {v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "byteLength"

    invoke-virtual {p2, p0, v2, v1, v3}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;I)V

    .line 165
    new-instance v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda15;

    invoke-direct {v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda15;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "byteOffset"

    invoke-virtual {p2, p0, v2, v1, v3}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;I)V

    .line 170
    new-instance v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda23;

    invoke-direct {v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda23;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "length"

    invoke-virtual {p2, p0, v2, v1, v3}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;I)V

    .line 176
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda24;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda24;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const/4 v5, 0x2

    const/4 v6, 0x3

    const-string v2, "at"

    const/4 v3, 0x1

    move-object v1, p1

    move-object v0, p2

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 184
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda25;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda25;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "copyWithin"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 192
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda26;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda26;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "entries"

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 202
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda27;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda27;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "every"

    const/4 v3, 0x1

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 213
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda28;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda28;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "fill"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 221
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda29;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda29;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "filter"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 235
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda22;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda22;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "find"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 246
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda30;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda30;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "findIndex"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 257
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda31;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda31;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "findLast"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 268
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda32;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda32;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "findLastIndex"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 279
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda33;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda33;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "forEach"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 290
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda34;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda34;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "includes"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 298
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda35;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda35;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "indexOf"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 306
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda36;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda36;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "join"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 314
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda1;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "keys"

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 324
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda2;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "lastIndexOf"

    const/4 v3, 0x1

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 332
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda4;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string v2, "map"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 345
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda5;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "reduce"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 356
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda6;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "reduceRight"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 367
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda7;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "reverse"

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 375
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda8;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "set"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 383
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda9;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "slice"

    const/4 v3, 0x2

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 391
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda10;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "some"

    const/4 v3, 0x1

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 402
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda12;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda12;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "sort"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 410
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda13;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda13;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "subarray"

    const/4 v3, 0x2

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 418
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda14;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda14;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "toLocaleString"

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 426
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda16;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda16;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "toReversed"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 434
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda17;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "toSorted"

    const/4 v3, 0x1

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 442
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda18;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda18;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "toString"

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 450
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda19;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda19;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "values"

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 460
    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda20;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda20;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const-string/jumbo v2, "with"

    const/4 v3, 0x2

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V

    .line 468
    sget-object v2, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    new-instance v4, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda21;

    invoke-direct {v4, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda21;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)V

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/javascript/LambdaConstructor;->definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/SymbolKey;ILorg/mozilla/javascript/Callable;II)V

    .line 478
    return-void
.end method

.method private static js_at(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 1051
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 1053
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    const-wide/16 v1, 0x0

    .line 1054
    .local v1, "relativeIndex":J
    array-length v3, p3

    const/4 v4, 0x1

    if-lt v3, v4, :cond_0

    .line 1055
    const/4 v3, 0x0

    aget-object v3, p3, v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v3

    double-to-long v1, v3

    .line 1058
    :cond_0
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-ltz v5, :cond_1

    move-wide v5, v1

    goto :goto_0

    :cond_1
    iget v5, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v5, v5

    add-long/2addr v5, v1

    .line 1060
    .local v5, "k":J
    :goto_0
    cmp-long v3, v5, v3

    if-ltz v3, :cond_3

    iget v3, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v3, v3

    cmp-long v3, v5, v3

    if-ltz v3, :cond_2

    goto :goto_1

    .line 1064
    :cond_2
    long-to-int v3, v5

    invoke-static {p2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 1061
    :cond_3
    :goto_1
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v3
.end method

.method private static js_buffer(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 664
    invoke-interface {p1, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    iget-object v0, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    return-object v0
.end method

.method private static js_byteLength(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 2
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 668
    invoke-interface {p1, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 669
    .local v0, "o":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    iget v1, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->byteLength:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1
.end method

.method private static js_byteOffset(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 2
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 673
    invoke-interface {p1, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 674
    .local v0, "o":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    iget v1, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->offset:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1
.end method

.method protected static js_constructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;I)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "constructable"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;
    .param p4, "bytesPerElement"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Lorg/mozilla/javascript/Scriptable;",
            "[",
            "Ljava/lang/Object;",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;",
            "I)",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<",
            "*>;"
        }
    .end annotation

    .line 517
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v1

    if-nez v1, :cond_0

    .line 518
    new-instance v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    invoke-direct {v1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>()V

    invoke-interface {p3, v1, v0, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    return-object v0

    .line 521
    :cond_0
    aget-object v1, p2, v0

    .line 522
    .local v1, "arg0":Ljava/lang/Object;
    if-nez v1, :cond_1

    .line 523
    new-instance v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    invoke-direct {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>()V

    invoke-interface {p3, v2, v0, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    return-object v0

    .line 526
    :cond_1
    instance-of v2, v1, Ljava/lang/Number;

    if-nez v2, :cond_13

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_2

    goto/16 :goto_6

    .line 533
    :cond_2
    instance-of v2, v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    if-eqz v2, :cond_4

    .line 535
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    .line 536
    .local v2, "src":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    iget v3, v2, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {p0, p1, v3, p4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;II)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v3

    .line 537
    .local v3, "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    iget v4, v2, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-interface {p3, v3, v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 539
    .local v0, "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    iget v5, v2, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v4, v5, :cond_3

    .line 540
    invoke-virtual {v2, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 539
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 542
    .end local v4    # "i":I
    :cond_3
    return-object v0

    .line 545
    .end local v0    # "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    .end local v2    # "src":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    .end local v3    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    :cond_4
    instance-of v2, v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    if-eqz v2, :cond_b

    .line 547
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 548
    .local v2, "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    const/4 v3, 0x1

    invoke-static {p2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_5

    aget-object v0, p2, v3

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v0

    .line 551
    .local v0, "byteOff":I
    :cond_5
    const/4 v3, 0x2

    invoke-static {p2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 552
    aget-object v3, p2, v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v3

    mul-int/2addr v3, p4

    .local v3, "byteLen":I
    goto :goto_1

    .line 554
    .end local v3    # "byteLen":I
    :cond_6
    invoke-virtual {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v3

    sub-int/2addr v3, v0

    .line 557
    .restart local v3    # "byteLen":I
    :goto_1
    if-ltz v0, :cond_a

    invoke-virtual {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v4

    if-gt v0, v4, :cond_a

    .line 561
    if-ltz v3, :cond_9

    add-int v4, v0, v3

    invoke-virtual {v2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v5

    if-gt v4, v5, :cond_9

    .line 565
    rem-int v4, v0, p4

    if-nez v4, :cond_8

    .line 571
    rem-int v4, v3, p4

    if-nez v4, :cond_7

    .line 580
    div-int v4, v3, p4

    invoke-interface {p3, v2, v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v4

    return-object v4

    .line 572
    :cond_7
    nop

    .line 575
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 576
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 573
    const-string v5, "msg.typed.array.bad.buffer.length.byte.size"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 577
    .local v4, "msg":Ljava/lang/String;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 566
    .end local v4    # "msg":Ljava/lang/String;
    :cond_8
    nop

    .line 568
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 567
    const-string v5, "msg.typed.array.bad.offset.byte.size"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 569
    .restart local v4    # "msg":Ljava/lang/String;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 562
    .end local v4    # "msg":Ljava/lang/String;
    :cond_9
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "msg.typed.array.bad.length"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 563
    .restart local v4    # "msg":Ljava/lang/String;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 558
    .end local v4    # "msg":Ljava/lang/String;
    :cond_a
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "msg.typed.array.bad.offset"

    invoke-static {v5, v4}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 559
    .restart local v4    # "msg":Ljava/lang/String;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5

    .line 583
    .end local v0    # "byteOff":I
    .end local v2    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .end local v3    # "byteLen":I
    .end local v4    # "msg":Ljava/lang/String;
    :cond_b
    instance-of v2, v1, Lorg/mozilla/javascript/NativeArray;

    if-eqz v2, :cond_10

    .line 585
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/NativeArray;

    .line 587
    .local v2, "array":Lorg/mozilla/javascript/NativeArray;
    invoke-virtual {v2}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v3

    invoke-static {p0, p1, v3, p4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;II)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v3

    .line 588
    .local v3, "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    invoke-virtual {v2}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v4

    invoke-interface {p3, v3, v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 589
    .local v0, "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_2
    invoke-virtual {v2}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_f

    .line 592
    invoke-virtual {v2, v4, v2}, Lorg/mozilla/javascript/NativeArray;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v5

    .line 593
    .local v5, "value":Ljava/lang/Object;
    sget-object v6, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v5, v6, :cond_e

    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v5, v6, :cond_c

    goto :goto_3

    .line 595
    :cond_c
    instance-of v6, v5, Lorg/mozilla/javascript/Wrapper;

    if-eqz v6, :cond_d

    .line 596
    move-object v6, v5

    check-cast v6, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v6}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 598
    :cond_d
    invoke-virtual {v0, v4, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 594
    :cond_e
    :goto_3
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    invoke-virtual {v0, v4, v6}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 589
    .end local v5    # "value":Ljava/lang/Object;
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 601
    .end local v4    # "i":I
    :cond_f
    return-object v0

    .line 604
    .end local v0    # "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    .end local v2    # "array":Lorg/mozilla/javascript/NativeArray;
    .end local v3    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    :cond_10
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->isArrayObject(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 606
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Scriptable;

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->getArrayElements(Lorg/mozilla/javascript/Scriptable;)[Ljava/lang/Object;

    move-result-object v2

    .line 608
    .local v2, "arrayElements":[Ljava/lang/Object;
    array-length v3, v2

    .line 609
    invoke-static {p0, p1, v3, p4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;II)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v3

    .line 610
    .restart local v3    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    array-length v4, v2

    invoke-interface {p3, v3, v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 611
    .restart local v0    # "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_5
    array-length v5, v2

    if-ge v4, v5, :cond_11

    .line 612
    aget-object v5, v2, v4

    invoke-virtual {v0, v4, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 611
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 614
    .end local v4    # "i":I
    :cond_11
    return-object v0

    .line 616
    .end local v0    # "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    .end local v2    # "arrayElements":[Ljava/lang/Object;
    .end local v3    # "na":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    :cond_12
    const-string v0, "Error"

    const-string v2, "invalid argument"

    invoke-static {v0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 528
    :cond_13
    :goto_6
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    .line 529
    .local v2, "length":I
    invoke-static {p0, p1, v2, p4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;II)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    move-result-object v3

    .line 530
    .local v3, "buffer":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    invoke-interface {p3, v3, v0, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$TypedArrayConstructable;->construct(Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;II)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    return-object v0
.end method

.method private static js_copyWithin(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 26
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 949
    move-object/from16 v0, p3

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    invoke-interface {v2, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v3

    .line 951
    .local v3, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    array-length v4, v0

    const/4 v5, 0x1

    if-lt v4, v5, :cond_0

    const/4 v4, 0x0

    aget-object v4, v0, v4

    goto :goto_0

    :cond_0
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 952
    .local v4, "targetArg":Ljava/lang/Object;
    :goto_0
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    double-to-long v6, v6

    .line 954
    .local v6, "relativeTarget":J
    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-gez v10, :cond_1

    .line 955
    iget v10, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v10, v10

    add-long/2addr v10, v6

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    .local v10, "to":J
    goto :goto_1

    .line 957
    .end local v10    # "to":J
    :cond_1
    iget v10, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v10, v10

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    .line 960
    .restart local v10    # "to":J
    :goto_1
    array-length v12, v0

    const/4 v13, 0x2

    if-lt v12, v13, :cond_2

    aget-object v5, v0, v5

    goto :goto_2

    :cond_2
    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 961
    .local v5, "startArg":Ljava/lang/Object;
    :goto_2
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v14

    double-to-long v14, v14

    .line 963
    .local v14, "relativeStart":J
    cmp-long v12, v14, v8

    if-gez v12, :cond_3

    .line 964
    iget v12, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    move/from16 v16, v13

    move-wide/from16 v17, v14

    .end local v14    # "relativeStart":J
    .local v17, "relativeStart":J
    int-to-long v13, v12

    add-long v13, v13, v17

    invoke-static {v13, v14, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    move-wide/from16 v14, v17

    .local v12, "from":J
    goto :goto_3

    .line 966
    .end local v12    # "from":J
    .end local v17    # "relativeStart":J
    .restart local v14    # "relativeStart":J
    :cond_3
    move/from16 v16, v13

    move-wide/from16 v17, v14

    .end local v14    # "relativeStart":J
    .restart local v17    # "relativeStart":J
    iget v12, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v12, v12

    .end local v17    # "relativeStart":J
    .restart local v14    # "relativeStart":J
    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    .line 969
    .restart local v12    # "from":J
    :goto_3
    move-wide/from16 v17, v8

    iget v8, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v8, v8

    .line 970
    .local v8, "relativeEnd":J
    array-length v1, v0

    const/4 v0, 0x3

    if-lt v1, v0, :cond_4

    aget-object v0, p3, v16

    invoke-static {v0}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 971
    aget-object v0, p3, v16

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v0

    double-to-long v8, v0

    .line 974
    :cond_4
    cmp-long v0, v8, v17

    if-gez v0, :cond_5

    .line 975
    iget v0, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v0, v0

    add-long/2addr v0, v8

    move-object/from16 v16, v4

    move-object/from16 v19, v5

    move-wide/from16 v4, v17

    .end local v4    # "targetArg":Ljava/lang/Object;
    .end local v5    # "startArg":Ljava/lang/Object;
    .local v16, "targetArg":Ljava/lang/Object;
    .local v19, "startArg":Ljava/lang/Object;
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .local v0, "fin":J
    goto :goto_4

    .line 977
    .end local v0    # "fin":J
    .end local v16    # "targetArg":Ljava/lang/Object;
    .end local v19    # "startArg":Ljava/lang/Object;
    .restart local v4    # "targetArg":Ljava/lang/Object;
    .restart local v5    # "startArg":Ljava/lang/Object;
    :cond_5
    move-object/from16 v16, v4

    move-object/from16 v19, v5

    .end local v4    # "targetArg":Ljava/lang/Object;
    .end local v5    # "startArg":Ljava/lang/Object;
    .restart local v16    # "targetArg":Ljava/lang/Object;
    .restart local v19    # "startArg":Ljava/lang/Object;
    iget v0, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v0, v0

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 980
    .restart local v0    # "fin":J
    :goto_4
    sub-long v4, v0, v12

    move-wide/from16 v20, v0

    .end local v0    # "fin":J
    .local v20, "fin":J
    iget v0, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v0, v0

    sub-long/2addr v0, v10

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 981
    .local v0, "count":J
    const/4 v4, 0x1

    .line 982
    .local v4, "direction":I
    cmp-long v5, v12, v10

    const-wide/16 v22, 0x1

    if-gez v5, :cond_6

    add-long v24, v12, v0

    cmp-long v5, v10, v24

    if-gez v5, :cond_6

    .line 983
    const/4 v4, -0x1

    .line 984
    add-long v24, v12, v0

    sub-long v12, v24, v22

    .line 985
    add-long v24, v10, v0

    sub-long v10, v24, v22

    .line 988
    :cond_6
    :goto_5
    const-wide/16 v17, 0x0

    cmp-long v5, v0, v17

    if-lez v5, :cond_7

    .line 989
    long-to-int v5, v12

    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v5

    .line 990
    .local v5, "temp":Ljava/lang/Object;
    move-wide/from16 v24, v0

    .end local v0    # "count":J
    .local v24, "count":J
    long-to-int v0, v10

    invoke-virtual {v3, v0, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 991
    int-to-long v0, v4

    add-long/2addr v12, v0

    .line 992
    int-to-long v0, v4

    add-long/2addr v10, v0

    .line 988
    .end local v5    # "temp":Ljava/lang/Object;
    sub-long v0, v24, v22

    .end local v24    # "count":J
    .restart local v0    # "count":J
    goto :goto_5

    .line 995
    :cond_7
    return-object v3
.end method

.method private static js_fill(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Lorg/mozilla/javascript/Scriptable;",
            "Lorg/mozilla/javascript/Scriptable;",
            "[",
            "Ljava/lang/Object;",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;",
            ")",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<",
            "*>;"
        }
    .end annotation

    .line 885
    move-object/from16 v0, p3

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    invoke-interface {v2, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v3

    .line 887
    .local v3, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    const-wide/16 v4, 0x0

    .line 888
    .local v4, "relativeStart":J
    array-length v6, v0

    const/4 v7, 0x2

    if-lt v6, v7, :cond_0

    .line 889
    const/4 v6, 0x1

    aget-object v6, v0, v6

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v8

    double-to-long v4, v8

    .line 892
    :cond_0
    const-wide/16 v8, 0x0

    cmp-long v6, v4, v8

    if-gez v6, :cond_1

    .line 893
    iget v6, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v10, v6

    add-long/2addr v10, v4

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    .local v10, "k":J
    goto :goto_0

    .line 895
    .end local v10    # "k":J
    :cond_1
    iget v6, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v10, v6

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    .line 898
    .restart local v10    # "k":J
    :goto_0
    iget v6, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v12, v6

    .line 899
    .local v12, "relativeEnd":J
    array-length v6, v0

    const/4 v14, 0x3

    if-lt v6, v14, :cond_2

    aget-object v6, v0, v7

    invoke-static {v6}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 900
    aget-object v6, v0, v7

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    double-to-long v12, v6

    .line 903
    :cond_2
    cmp-long v6, v12, v8

    if-gez v6, :cond_3

    .line 904
    iget v6, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v6, v6

    add-long/2addr v6, v12

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .local v6, "fin":J
    goto :goto_1

    .line 906
    .end local v6    # "fin":J
    :cond_3
    iget v6, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v6, v6

    invoke-static {v12, v13, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    .line 909
    .restart local v6    # "fin":J
    :goto_1
    array-length v8, v0

    if-lez v8, :cond_4

    const/4 v8, 0x0

    aget-object v8, v0, v8

    goto :goto_2

    :cond_4
    sget-object v8, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 910
    .local v8, "value":Ljava/lang/Object;
    :goto_2
    long-to-int v9, v10

    .local v9, "i":I
    :goto_3
    int-to-long v14, v9

    cmp-long v14, v14, v6

    if-gez v14, :cond_5

    .line 911
    invoke-virtual {v3, v9, v8}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 910
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 914
    .end local v9    # "i":I
    :cond_5
    return-object v3
.end method

.method private static js_includes(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Boolean;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 716
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 717
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    array-length v1, p3

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v1, p3, v1

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 719
    .local v1, "compareTo":Ljava/lang/Object;
    :goto_0
    iget v2, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-nez v2, :cond_1

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v2

    .line 722
    :cond_1
    array-length v2, p3

    const/4 v3, 0x2

    if-ge v2, v3, :cond_2

    .line 723
    const-wide/16 v2, 0x0

    .local v2, "start":J
    goto :goto_1

    .line 725
    .end local v2    # "start":J
    :cond_2
    const/4 v2, 0x1

    aget-object v3, p3, v2

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v3

    double-to-long v3, v3

    .line 726
    .local v3, "start":J
    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-gez v7, :cond_3

    .line 727
    iget v7, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v7, v7

    add-long/2addr v3, v7

    .line 728
    cmp-long v5, v3, v5

    if-gez v5, :cond_3

    const-wide/16 v3, 0x0

    .line 730
    :cond_3
    iget v5, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    sub-int/2addr v5, v2

    int-to-long v5, v5

    cmp-long v2, v3, v5

    if-lez v2, :cond_4

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v2

    :cond_4
    move-wide v2, v3

    .line 732
    .end local v3    # "start":J
    .restart local v2    # "start":J
    :goto_1
    long-to-int v4, v2

    .local v4, "i":I
    :goto_2
    iget v5, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v4, v5, :cond_6

    .line 733
    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v5

    .line 734
    .local v5, "val":Ljava/lang/Object;
    invoke-static {v5, v1}, Lorg/mozilla/javascript/ScriptRuntime;->sameZero(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 735
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v6

    .line 732
    .end local v5    # "val":Ljava/lang/Object;
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 738
    .end local v4    # "i":I
    :cond_6
    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v4
.end method

.method private static js_indexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 10
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 743
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 745
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    array-length v1, p3

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v1, p3, v1

    goto :goto_0

    :cond_0
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 747
    .local v1, "compareTo":Ljava/lang/Object;
    :goto_0
    iget v2, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    const/4 v3, -0x1

    if-nez v2, :cond_1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    return-object v2

    .line 750
    :cond_1
    array-length v2, p3

    const/4 v4, 0x2

    if-ge v2, v4, :cond_2

    .line 752
    const-wide/16 v4, 0x0

    .local v4, "start":J
    goto :goto_1

    .line 754
    .end local v4    # "start":J
    :cond_2
    const/4 v2, 0x1

    aget-object v4, p3, v2

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v4

    double-to-long v4, v4

    .line 755
    .restart local v4    # "start":J
    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-gez v8, :cond_3

    .line 756
    iget v8, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v8, v8

    add-long/2addr v4, v8

    .line 757
    cmp-long v6, v4, v6

    if-gez v6, :cond_3

    const-wide/16 v4, 0x0

    .line 759
    :cond_3
    iget v6, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    sub-int/2addr v6, v2

    int-to-long v6, v6

    cmp-long v2, v4, v6

    if-lez v2, :cond_4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    return-object v2

    .line 761
    :cond_4
    :goto_1
    long-to-int v2, v4

    .local v2, "i":I
    :goto_2
    iget v6, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v2, v6, :cond_6

    .line 762
    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v6

    .line 763
    .local v6, "val":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->NOT_FOUND:Ljava/lang/Object;

    if-eq v6, v7, :cond_5

    invoke-static {v6, v1}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 764
    int-to-long v7, v2

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    return-object v3

    .line 761
    .end local v6    # "val":Ljava/lang/Object;
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 767
    .end local v2    # "i":I
    :cond_6
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    return-object v2
.end method

.method private static js_join(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/String;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 836
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 840
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    array-length v1, p3

    const/4 v2, 0x1

    if-lt v1, v2, :cond_1

    const/4 v1, 0x0

    aget-object v3, p3, v1

    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v3, v4, :cond_0

    goto :goto_0

    .line 842
    :cond_0
    aget-object v1, p3, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 841
    :cond_1
    :goto_0
    const-string v1, ","

    .line 842
    :goto_1
    nop

    .line 843
    .local v1, "separator":Ljava/lang/String;
    iget v3, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-nez v3, :cond_2

    .line 844
    const-string v2, ""

    return-object v2

    .line 846
    :cond_2
    iget v3, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    new-array v3, v3, [Ljava/lang/String;

    .line 847
    .local v3, "buf":[Ljava/lang/String;
    const/4 v4, 0x0

    .line 848
    .local v4, "total_size":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    iget v6, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-eq v5, v6, :cond_4

    .line 849
    invoke-virtual {v0, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v6

    .line 850
    .local v6, "temp":Ljava/lang/Object;
    if-eqz v6, :cond_3

    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v6, v7, :cond_3

    .line 851
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 852
    .local v7, "str":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v4, v8

    .line 853
    aput-object v7, v3, v5

    .line 848
    .end local v6    # "temp":Ljava/lang/Object;
    .end local v7    # "str":Ljava/lang/String;
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 856
    .end local v5    # "i":I
    :cond_4
    iget v5, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    sub-int/2addr v5, v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/2addr v5, v2

    add-int/2addr v4, v5

    .line 857
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 858
    .local v2, "sb":Ljava/lang/StringBuilder;
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_3
    iget v6, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-eq v5, v6, :cond_7

    .line 859
    if-eqz v5, :cond_5

    .line 860
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 862
    :cond_5
    aget-object v6, v3, v5

    .line 863
    .local v6, "str":Ljava/lang/String;
    if-eqz v6, :cond_6

    .line 865
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 858
    .end local v6    # "str":Ljava/lang/String;
    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 868
    .end local v5    # "i":I
    :cond_7
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5
.end method

.method private static js_lastIndexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 772
    move-object/from16 v0, p3

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    invoke-interface {v2, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v3

    .line 774
    .local v3, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    array-length v4, v0

    if-lez v4, :cond_0

    const/4 v4, 0x0

    aget-object v4, v0, v4

    goto :goto_0

    :cond_0
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 776
    .local v4, "compareTo":Ljava/lang/Object;
    :goto_0
    iget v5, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    const/4 v6, -0x1

    if-nez v5, :cond_1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    return-object v5

    .line 779
    :cond_1
    array-length v5, v0

    const/4 v7, 0x2

    const-wide/16 v8, 0x1

    if-ge v5, v7, :cond_2

    .line 781
    iget v5, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v10, v5

    sub-long/2addr v10, v8

    .local v10, "start":J
    goto :goto_2

    .line 783
    .end local v10    # "start":J
    :cond_2
    const/4 v5, 0x1

    aget-object v5, v0, v5

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v10

    double-to-long v10, v10

    .line 784
    .restart local v10    # "start":J
    iget v5, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v12, v5

    cmp-long v5, v10, v12

    const-wide/16 v12, 0x0

    if-ltz v5, :cond_3

    iget v5, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v14, v5

    sub-long/2addr v14, v8

    move-wide v10, v14

    .end local v10    # "start":J
    .local v14, "start":J
    goto :goto_1

    .line 785
    .end local v14    # "start":J
    .restart local v10    # "start":J
    :cond_3
    cmp-long v5, v10, v12

    if-gez v5, :cond_4

    iget v5, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v7, v5

    add-long/2addr v10, v7

    .line 786
    :cond_4
    :goto_1
    cmp-long v5, v10, v12

    if-gez v5, :cond_5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    return-object v5

    .line 788
    :cond_5
    :goto_2
    long-to-int v5, v10

    .local v5, "i":I
    :goto_3
    if-ltz v5, :cond_7

    .line 789
    invoke-virtual {v3, v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v7

    .line 790
    .local v7, "val":Ljava/lang/Object;
    sget-object v8, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->NOT_FOUND:Ljava/lang/Object;

    if-eq v7, v8, :cond_6

    invoke-static {v7, v4}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 791
    int-to-long v8, v5

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    return-object v6

    .line 788
    .end local v7    # "val":Ljava/lang/Object;
    :cond_6
    add-int/lit8 v5, v5, -0x1

    goto :goto_3

    .line 794
    .end local v5    # "i":I
    :cond_7
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    return-object v5
.end method

.method private static js_length(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 2
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 678
    invoke-interface {p1, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 679
    .local v0, "o":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    iget v1, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1
.end method

.method private static js_reverse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Lorg/mozilla/javascript/Scriptable;",
            "Lorg/mozilla/javascript/Scriptable;",
            "[",
            "Ljava/lang/Object;",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;",
            ")",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<",
            "*>;"
        }
    .end annotation

    .line 873
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 875
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    const/4 v1, 0x0

    .local v1, "i":I
    iget v2, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    add-int/lit8 v2, v2, -0x1

    .local v2, "j":I
    :goto_0
    if-ge v1, v2, :cond_0

    .line 876
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v3

    .line 877
    .local v3, "temp":Ljava/lang/Object;
    invoke-virtual {v0, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 878
    invoke-virtual {v0, v2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 875
    .end local v3    # "temp":Ljava/lang/Object;
    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 880
    .end local v1    # "i":I
    .end local v2    # "j":I
    :cond_0
    return-object v0
.end method

.method private static js_set(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 1000
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 1001
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    array-length v1, p3

    if-lez v1, :cond_5

    .line 1002
    const/4 v1, 0x0

    aget-object v2, p3, v1

    instance-of v2, v2, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 1003
    invoke-static {p3, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_0

    aget-object v2, p3, v3

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v1

    .line 1004
    .local v2, "offset":I
    :goto_0
    aget-object v1, p3, v1

    check-cast v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    .line 1005
    .local v1, "nativeView":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->setRange(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V

    .line 1006
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v3

    .line 1008
    .end local v1    # "nativeView":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    .end local v2    # "offset":I
    :cond_1
    aget-object v2, p3, v1

    instance-of v2, v2, Lorg/mozilla/javascript/NativeArray;

    if-eqz v2, :cond_3

    .line 1009
    invoke-static {p3, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_2

    aget-object v2, p3, v3

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    goto :goto_1

    :cond_2
    move v2, v1

    .line 1010
    .restart local v2    # "offset":I
    :goto_1
    aget-object v1, p3, v1

    check-cast v1, Lorg/mozilla/javascript/NativeArray;

    invoke-direct {v0, v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->setRange(Lorg/mozilla/javascript/NativeArray;I)V

    .line 1011
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 1013
    .end local v2    # "offset":I
    :cond_3
    aget-object v2, p3, v1

    instance-of v2, v2, Lorg/mozilla/javascript/Scriptable;

    if-eqz v2, :cond_4

    .line 1015
    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v1

    .line 1017
    :cond_4
    const/4 v2, 0x2

    invoke-static {p3, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1018
    aget-object v1, p3, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v1

    aget-object v2, p3, v3

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 1021
    :cond_5
    const-string v1, "Error"

    const-string v2, "invalid arguments"

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private static js_slice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Lorg/mozilla/javascript/Scriptable;
    .locals 16
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 799
    move-object/from16 v0, p3

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    invoke-interface {v2, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v3

    .line 802
    .local v3, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    array-length v4, v0

    const/4 v5, 0x0

    if-nez v4, :cond_0

    .line 803
    const-wide/16 v6, 0x0

    .line 804
    .local v6, "begin":J
    iget v4, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v8, v4

    .local v8, "end":J
    goto :goto_1

    .line 806
    .end local v6    # "begin":J
    .end local v8    # "end":J
    :cond_0
    aget-object v4, v0, v5

    .line 808
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    iget v4, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v8, v4

    .line 807
    invoke-static {v6, v7, v8, v9}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->toSliceIndex(DJ)J

    move-result-wide v6

    .line 809
    .restart local v6    # "begin":J
    array-length v4, v0

    const/4 v8, 0x1

    if-eq v4, v8, :cond_2

    aget-object v4, v0, v8

    sget-object v9, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v4, v9, :cond_1

    goto :goto_0

    .line 812
    :cond_1
    aget-object v4, v0, v8

    .line 814
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v8

    iget v4, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v10, v4

    .line 813
    invoke-static {v8, v9, v10, v11}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->toSliceIndex(DJ)J

    move-result-wide v8

    .restart local v8    # "end":J
    goto :goto_1

    .line 810
    .end local v8    # "end":J
    :cond_2
    :goto_0
    iget v4, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v8, v4

    .line 818
    .restart local v8    # "end":J
    :goto_1
    sub-long v10, v8, v6

    const-wide/32 v12, 0x7fffffff

    cmp-long v4, v10, v12

    if-gtz v4, :cond_3

    .line 823
    sub-long v4, v8, v6

    const-wide/16 v10, 0x0

    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 825
    .local v4, "count":J
    iget-object v12, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 829
    invoke-virtual {v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v13

    int-to-long v13, v13

    mul-long/2addr v13, v6

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    sub-long v14, v8, v6

    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v12, v13, v10}, [Ljava/lang/Object;

    move-result-object v10

    .line 825
    const-string/jumbo v11, "slice"

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    invoke-direct {v3, v12, v13, v10, v11}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->typedArraySpeciesCreate(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v10

    return-object v10

    .line 819
    .end local v4    # "count":J
    :cond_3
    move-object/from16 v12, p0

    move-object/from16 v13, p1

    const-string v4, "msg.arraylength.bad"

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 820
    .local v4, "msg":Ljava/lang/String;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v5

    throw v5
.end method

.method private static js_sort(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 919
    const/4 v0, 0x0

    invoke-static {p3, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_1

    aget-object v1, p3, v0

    instance-of v1, v1, Lorg/mozilla/javascript/Callable;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 920
    :cond_0
    const-string v1, "msg.function.expected"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 923
    :cond_1
    :goto_0
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 925
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    invoke-direct {v0, p0, p1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->sortTemporaryArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    .line 926
    .local v1, "working":[Ljava/lang/Object;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    iget v3, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v2, v3, :cond_2

    .line 927
    aget-object v3, v1, v2

    invoke-virtual {v0, v2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 926
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 930
    .end local v2    # "i":I
    :cond_2
    return-object v0
.end method

.method private static js_subarray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 9
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 1026
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 1028
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    const/4 v1, 0x0

    invoke-static {p3, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_0

    aget-object v2, p3, v1

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v1

    .line 1029
    .local v2, "start":I
    :goto_0
    const/4 v3, 0x1

    invoke-static {p3, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->isArg([Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    aget-object v3, p3, v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v3

    goto :goto_1

    :cond_1
    iget v3, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    .line 1030
    .local v3, "end":I
    :goto_1
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v4

    const/16 v5, 0xc8

    if-ge v4, v5, :cond_3

    array-length v4, p3

    if-lez v4, :cond_2

    goto :goto_2

    .line 1046
    :cond_2
    const-string v1, "Error"

    const-string v4, "invalid arguments"

    invoke-static {v1, v4}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 1031
    :cond_3
    :goto_2
    if-gez v2, :cond_4

    iget v4, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    add-int/2addr v4, v2

    goto :goto_3

    :cond_4
    move v4, v2

    .line 1032
    .end local v2    # "start":I
    .local v4, "start":I
    :goto_3
    if-gez v3, :cond_5

    iget v2, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    add-int/2addr v2, v3

    goto :goto_4

    :cond_5
    move v2, v3

    .line 1035
    .end local v3    # "end":I
    .local v2, "end":I
    :goto_4
    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1036
    .end local v4    # "start":I
    .local v3, "start":I
    iget v4, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1037
    sub-int v4, v2, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1038
    .local v1, "len":I
    nop

    .line 1040
    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getByteOffset()I

    move-result v4

    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v5

    mul-int/2addr v5, v3

    add-int/2addr v4, v5

    iget-object v5, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 1041
    invoke-virtual {v5}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;->getLength()I

    move-result v5

    .line 1039
    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 1043
    .local v4, "byteOff":I
    nop

    .line 1044
    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v6, v7, v8}, [Ljava/lang/Object;

    move-result-object v6

    .line 1043
    invoke-virtual {p0, p1, v5, v6}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    return-object v5
.end method

.method private static js_toReversed(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 1084
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 1086
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    new-instance v1, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget v2, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    .line 1087
    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v3

    mul-int/2addr v2, v3

    int-to-double v2, v2

    invoke-direct {v1, v2, v3}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>(D)V

    .line 1088
    .local v1, "newBuffer":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    nop

    .line 1091
    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v2

    .line 1092
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v1, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    .line 1089
    invoke-virtual {p0, p1, v2, v3}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 1094
    .local v2, "result":Lorg/mozilla/javascript/Scriptable;
    const/4 v3, 0x0

    .local v3, "k":I
    :goto_0
    iget v4, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v3, v4, :cond_0

    .line 1095
    iget v4, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    sub-int/2addr v4, v3

    add-int/lit8 v4, v4, -0x1

    .line 1096
    .local v4, "from":I
    invoke-virtual {v0, v4}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v5

    .line 1097
    .local v5, "fromValue":Ljava/lang/Object;
    invoke-interface {v2, v3, v2, v5}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1094
    .end local v4    # "from":I
    .end local v5    # "fromValue":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1100
    .end local v3    # "k":I
    :cond_0
    return-object v2
.end method

.method private static js_toSorted(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 7
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 1105
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 1107
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    invoke-direct {v0, p0, p1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->sortTemporaryArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    .line 1110
    .local v1, "working":[Ljava/lang/Object;
    new-instance v2, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget v3, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    .line 1111
    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v4

    mul-int/2addr v3, v4

    int-to-double v3, v3

    invoke-direct {v2, v3, v4}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>(D)V

    .line 1112
    .local v2, "newBuffer":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    nop

    .line 1115
    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v3

    .line 1116
    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v2, v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v4

    .line 1113
    invoke-virtual {p0, p1, v3, v4}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 1117
    .local v3, "result":Lorg/mozilla/javascript/Scriptable;
    const/4 v4, 0x0

    .local v4, "k":I
    :goto_0
    iget v5, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v4, v5, :cond_0

    .line 1118
    aget-object v5, v1, v4

    invoke-interface {v3, v4, v3, v5}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1117
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1121
    .end local v4    # "k":I
    :cond_0
    return-object v3
.end method

.method private static js_toString(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Z)Ljava/lang/String;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p5, "useLocale"    # Z

    .line 689
    invoke-interface {p4, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 690
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 691
    .local v1, "builder":Ljava/lang/StringBuilder;
    iget v2, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-lez v2, :cond_0

    .line 692
    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2, p5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getElemForToString(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;IZ)Ljava/lang/Object;

    move-result-object v2

    .line 693
    .local v2, "elem":Ljava/lang/Object;
    invoke-static {v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 695
    .end local v2    # "elem":Ljava/lang/Object;
    :cond_0
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_0
    iget v3, v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v2, v3, :cond_1

    .line 696
    const/16 v3, 0x2c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 697
    invoke-direct {v0, p0, p1, v2, p5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getElemForToString(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;IZ)Ljava/lang/Object;

    move-result-object v3

    .line 698
    .local v3, "elem":Ljava/lang/Object;
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 695
    .end local v3    # "elem":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 700
    .end local v2    # "i":I
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static js_with(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;
    .locals 15
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;

    .line 1126
    move-object/from16 v0, p3

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    invoke-interface {v2, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v3

    .line 1128
    .local v3, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    array-length v4, v0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    if-lez v4, :cond_0

    aget-object v4, v0, v5

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v8

    double-to-int v4, v8

    int-to-long v8, v4

    goto :goto_0

    :cond_0
    move-wide v8, v6

    .line 1129
    .local v8, "relativeIndex":J
    :goto_0
    cmp-long v4, v8, v6

    if-ltz v4, :cond_1

    move-wide v10, v8

    goto :goto_1

    :cond_1
    iget v4, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v10, v4

    add-long/2addr v10, v8

    .line 1131
    .local v10, "actualIndex":J
    :goto_1
    array-length v4, v0

    const/4 v12, 0x1

    if-le v4, v12, :cond_2

    aget-object v4, v0, v12

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v13

    goto :goto_2

    :cond_2
    const-wide/16 v13, 0x0

    :goto_2
    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    .line 1133
    .local v4, "argsValue":Ljava/lang/Object;
    cmp-long v6, v10, v6

    if-ltz v6, :cond_5

    iget v6, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    int-to-long v6, v6

    cmp-long v6, v10, v6

    if-gez v6, :cond_5

    .line 1143
    new-instance v6, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget v7, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    .line 1144
    invoke-virtual {v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v12

    mul-int/2addr v7, v12

    int-to-double v12, v7

    invoke-direct {v6, v12, v13}, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;-><init>(D)V

    .line 1145
    .local v6, "newBuffer":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    nop

    .line 1148
    invoke-virtual {v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v7

    .line 1149
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v12, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getBytesPerElement()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v6, v5, v12, v13}, [Ljava/lang/Object;

    move-result-object v5

    .line 1146
    move-object/from16 v14, p1

    invoke-virtual {p0, v14, v7, v5}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v5

    .line 1151
    .local v5, "result":Lorg/mozilla/javascript/Scriptable;
    const/4 v7, 0x0

    .local v7, "k":I
    :goto_3
    iget v12, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v7, v12, :cond_4

    .line 1152
    int-to-long v0, v7

    cmp-long v0, v0, v10

    if-nez v0, :cond_3

    move-object v0, v4

    goto :goto_4

    :cond_3
    invoke-virtual {v3, v7}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v0

    .line 1153
    .local v0, "fromValue":Ljava/lang/Object;
    :goto_4
    invoke-interface {v5, v7, v5, v0}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1151
    .end local v0    # "fromValue":Ljava/lang/Object;
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, p2

    move-object/from16 v0, p3

    goto :goto_3

    .line 1156
    .end local v7    # "k":I
    :cond_4
    return-object v5

    .line 1133
    .end local v5    # "result":Lorg/mozilla/javascript/Scriptable;
    .end local v6    # "newBuffer":Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    :cond_5
    move-object/from16 v14, p1

    .line 1134
    nop

    .line 1137
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget v1, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    mul-int/lit8 v1, v1, -0x1

    .line 1138
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v5, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    sub-int/2addr v5, v12

    .line 1139
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v0, v1, v5}, [Ljava/lang/Object;

    move-result-object v0

    .line 1135
    const-string v1, "msg.typed.array.index.out.of.bounds"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1140
    .local v0, "msg":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method static synthetic lambda$init$0(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 158
    invoke-static {p1, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_buffer(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$1(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 163
    invoke-static {p1, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_byteLength(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$10(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 240
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 241
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$11(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 251
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 252
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$12(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 262
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 263
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$13(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 273
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 274
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FIND_LAST_INDEX:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$14(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 284
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 285
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FOR_EACH:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$15(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 295
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_includes(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$16(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 303
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_indexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$17(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 311
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_join(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$18(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 319
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 320
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    new-instance v1, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object v2, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->KEYS:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {v1, p2, v0, v2}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object v1
.end method

.method static synthetic lambda$init$19(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 329
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_lastIndexOf(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$2(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 168
    invoke-static {p1, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_byteOffset(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$20(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 337
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 338
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->MAP:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    .line 339
    invoke-static {p1, v1, p2, p3, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 341
    .local v1, "array":Ljava/lang/Object;
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "map"

    invoke-direct {v0, p1, p2, v2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->typedArraySpeciesCreate(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    return-object v2
.end method

.method static synthetic lambda$init$21(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 350
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 351
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;->REDUCE:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;

    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->reduceMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$22(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 361
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 362
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;->REDUCE_RIGHT:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;

    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->reduceMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$ReduceOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$23(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 372
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_reverse(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$24(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 380
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$25(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 388
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_slice(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$26(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 396
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 397
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->SOME:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$27(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 407
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_sort(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$28(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 415
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_subarray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$29(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 423
    const/4 v5, 0x1

    move-object v4, p0

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    .end local p0    # "realThis":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .end local p1    # "lcx":Lorg/mozilla/javascript/Context;
    .end local p2    # "lscope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p4    # "args":[Ljava/lang/Object;
    .local v0, "lcx":Lorg/mozilla/javascript/Context;
    .local v1, "lscope":Lorg/mozilla/javascript/Scriptable;
    .local v2, "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v3, "args":[Ljava/lang/Object;
    .local v4, "realThis":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_toString(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$init$3(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;

    .line 173
    invoke-static {p1, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_length(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$30(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 431
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_toReversed(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$31(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 439
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_toSorted(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$32(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 447
    const/4 v5, 0x0

    move-object v4, p0

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    .end local p0    # "realThis":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .end local p1    # "lcx":Lorg/mozilla/javascript/Context;
    .end local p2    # "lscope":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p4    # "args":[Ljava/lang/Object;
    .local v0, "lcx":Lorg/mozilla/javascript/Context;
    .local v1, "lscope":Lorg/mozilla/javascript/Scriptable;
    .local v2, "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v3, "args":[Ljava/lang/Object;
    .local v4, "realThis":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_toString(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$init$33(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 455
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 456
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    new-instance v1, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object v2, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->VALUES:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {v1, p2, v0, v2}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object v1
.end method

.method static synthetic lambda$init$34(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 465
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_with(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$35(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 473
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 474
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    new-instance v1, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object v2, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->VALUES:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {v1, p2, v0, v2}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object v1
.end method

.method static synthetic lambda$init$4(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 181
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_at(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$5(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 189
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_copyWithin(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$6(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 197
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 198
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    new-instance v1, Lorg/mozilla/javascript/NativeArrayIterator;

    sget-object v2, Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;->ENTRIES:Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;

    invoke-direct {v1, p2, v0, v2}, Lorg/mozilla/javascript/NativeArrayIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/NativeArrayIterator$ARRAY_ITERATOR_TYPE;)V

    return-object v1
.end method

.method static synthetic lambda$init$7(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 207
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 208
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->EVERY:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static synthetic lambda$init$8(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 218
    invoke-static {p1, p2, p3, p4, p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_fill(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$init$9(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "realThis"    # Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;
    .param p1, "lcx"    # Lorg/mozilla/javascript/Context;
    .param p2, "lscope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 226
    invoke-interface {p0, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$RealThis;->realThis(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    move-result-object v0

    .line 227
    .local v0, "self":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    sget-object v1, Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;->FILTER:Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;

    .line 228
    invoke-static {p1, v1, p2, v0, p4}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->iterativeMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ArrayLikeAbstractOperations$IterativeOperation;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 230
    .local v1, "array":Ljava/lang/Object;
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "filter"

    invoke-direct {v0, p1, p2, v2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->typedArraySpeciesCreate(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    return-object v2
.end method

.method static synthetic lambda$sortTemporaryArray$36(Ljava/lang/Object;)D
    .locals 2
    .param p0, "e"    # Ljava/lang/Object;

    .line 938
    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method private static makeArrayBuffer(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;II)Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "length"    # I
    .param p3, "bytesPerElement"    # I

    .line 496
    int-to-double v0, p2

    int-to-double v2, p3

    mul-double/2addr v0, v2

    .line 500
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 497
    const-string v1, "ArrayBuffer"

    invoke-virtual {p0, p1, v1, v0}, Lorg/mozilla/javascript/Context;->newObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    .line 496
    return-object v0
.end method

.method private setRange(Lorg/mozilla/javascript/NativeArray;I)V
    .locals 3
    .param p1, "a"    # Lorg/mozilla/javascript/NativeArray;
    .param p2, "off"    # I

    .line 647
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    if-ltz p2, :cond_2

    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-gt p2, v0, :cond_2

    .line 651
    invoke-virtual {p1}, Lorg/mozilla/javascript/NativeArray;->size()I

    move-result v0

    add-int/2addr v0, p2

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-gt v0, v1, :cond_1

    .line 656
    move v0, p2

    .line 657
    .local v0, "pos":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/NativeArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 658
    .local v2, "val":Ljava/lang/Object;
    invoke-virtual {p0, v0, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 659
    nop

    .end local v2    # "val":Ljava/lang/Object;
    add-int/lit8 v0, v0, 0x1

    .line 660
    goto :goto_0

    .line 661
    :cond_0
    return-void

    .line 652
    .end local v0    # "pos":I
    :cond_1
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "msg.typed.array.bad.source.array"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 653
    .local v0, "msg":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 648
    .end local v0    # "msg":Ljava/lang/String;
    :cond_2
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.typed.array.bad.offset"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 649
    .restart local v0    # "msg":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private setRange(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V
    .locals 4
    .param p2, "off"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<",
            "*>;I)V"
        }
    .end annotation

    .line 620
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<*>;"
    if-ltz p2, :cond_5

    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-gt p2, v0, :cond_5

    .line 625
    iget v0, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    sub-int/2addr v1, p2

    if-gt v0, v1, :cond_4

    .line 630
    iget-object v0, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    iget-object v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->arrayBuffer:Lorg/mozilla/javascript/typedarrays/NativeArrayBuffer;

    if-ne v0, v1, :cond_2

    .line 632
    iget v0, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 633
    .local v0, "tmp":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_0

    .line 634
    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1

    .line 633
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 636
    .end local v1    # "i":I
    :cond_0
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_1
    iget v2, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_1

    .line 637
    add-int v2, v1, p2

    aget-object v3, v0, v1

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 636
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 639
    .end local v0    # "tmp":[Ljava/lang/Object;
    .end local v1    # "i":I
    :cond_1
    goto :goto_3

    .line 640
    :cond_2
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    iget v1, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v0, v1, :cond_3

    .line 641
    add-int v1, v0, p2

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 640
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 644
    .end local v0    # "i":I
    :cond_3
    :goto_3
    return-void

    .line 626
    :cond_4
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "msg.typed.array.bad.source.array"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 627
    .local v0, "msg":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 621
    .end local v0    # "msg":Ljava/lang/String;
    :cond_5
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.typed.array.bad.offset"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->getMessageById(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 622
    .restart local v0    # "msg":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private sortTemporaryArray(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 935
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    array-length v0, p3

    if-lez v0, :cond_0

    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v1, p3, v1

    if-eq v0, v1, :cond_0

    .line 936
    invoke-static {p1, p2, p3}, Lorg/mozilla/javascript/ArrayLikeAbstractOperations;->getSortComparator(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/util/Comparator;

    move-result-object v0

    .local v0, "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/Object;>;"
    goto :goto_0

    .line 938
    .end local v0    # "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/Object;>;"
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparingDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/Comparator;

    move-result-object v0

    .line 942
    .restart local v0    # "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<Ljava/lang/Object;>;"
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->toArray()[Ljava/lang/Object;

    move-result-object v1

    .line 943
    .local v1, "working":[Ljava/lang/Object;
    invoke-static {v1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 944
    return-object v1
.end method

.method private static toIndex(D)I
    .locals 3
    .param p0, "num"    # D

    .line 144
    double-to-int v0, p0

    .line 145
    .local v0, "ix":I
    int-to-double v1, v0

    cmpl-double v1, v1, p0

    if-nez v1, :cond_0

    if-ltz v0, :cond_0

    .line 146
    return v0

    .line 148
    :cond_0
    const/4 v1, -0x1

    return v1
.end method

.method private typedArraySpeciesCreate(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "methodName"    # Ljava/lang/String;

    .line 1069
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1070
    .local v0, "topLevelScope":Lorg/mozilla/javascript/Scriptable;
    nop

    .line 1071
    invoke-virtual {p0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->getExistingCtor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Function;

    move-result-object v1

    .line 1072
    .local v1, "defaultConstructor":Lorg/mozilla/javascript/Function;
    nop

    .line 1073
    invoke-static {p1, p0, v1}, Lorg/mozilla/javascript/AbstractEcmaObjectOperations;->speciesConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Constructable;)Lorg/mozilla/javascript/Constructable;

    move-result-object v2

    .line 1075
    .local v2, "constructable":Lorg/mozilla/javascript/Constructable;
    invoke-interface {v2, p1, p2, p3}, Lorg/mozilla/javascript/Constructable;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 1076
    .local v3, "newArray":Lorg/mozilla/javascript/Scriptable;
    instance-of v4, v3, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    if-eqz v4, :cond_0

    .line 1079
    return-object v3

    .line 1077
    :cond_0
    const-string v4, "msg.typed.array.ctor.incompatible"

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .locals 1
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 1326
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p2, "aByte":Ljava/lang/Object;, "TT;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public add(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 1320
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "aByte":Ljava/lang/Object;, "TT;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public addAll(ILjava/util/Collection;)Z
    .locals 1
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TT;>;)Z"
        }
    .end annotation

    .line 1338
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p2, "bytes":Ljava/util/Collection;, "Ljava/util/Collection<+TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;)Z"
        }
    .end annotation

    .line 1332
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "bytes":Ljava/util/Collection;, "Ljava/util/Collection<+TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method protected checkIndex(I)Z
    .locals 1
    .param p1, "index"    # I

    .line 481
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    if-ltz p1, :cond_1

    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-lt p1, v0, :cond_0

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

.method public clear()V
    .locals 1

    .line 1344
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 1257
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 1181
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "objects":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1182
    .local v1, "o":Ljava/lang/Object;
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1183
    const/4 v0, 0x0

    return v0

    .line 1185
    .end local v1    # "o":Ljava/lang/Object;
    :cond_0
    goto :goto_0

    .line 1186
    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public delete(I)V
    .locals 0
    .param p1, "index"    # I

    .line 119
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    return-void
.end method

.method public delete(Ljava/lang/String;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;

    .line 123
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->canonicalNumericIndexString(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 124
    .local v0, "num":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/Double;>;"
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-nez v1, :cond_0

    .line 126
    invoke-super {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->delete(Ljava/lang/String;)V

    .line 128
    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "o"    # Ljava/lang/Object;

    .line 1263
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1264
    return v0

    .line 1266
    :cond_0
    instance-of v1, p1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    if-nez v1, :cond_1

    .line 1267
    return v0

    .line 1269
    :cond_1
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;

    .line 1270
    .local v1, "v":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    iget v3, v1, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-eq v2, v3, :cond_2

    .line 1271
    return v0

    .line 1273
    :cond_2
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v3, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v2, v3, :cond_4

    .line 1274
    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 1275
    return v0

    .line 1273
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1278
    .end local v2    # "i":I
    :cond_4
    const/4 v0, 0x1

    return v0
.end method

.method public get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 67
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 72
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->canonicalNumericIndexString(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 73
    .local v0, "num":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/Double;>;"
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 75
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->toIndex(D)I

    move-result v1

    .line 76
    .local v1, "ix":I
    if-ltz v1, :cond_0

    .line 77
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 80
    .end local v1    # "ix":I
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public getArrayElement(I)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I

    .line 1163
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getArrayLength()I
    .locals 1

    .line 1173
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    return v0
.end method

.method public abstract getBytesPerElement()I
.end method

.method public getIds()[Ljava/lang/Object;
    .locals 3

    .line 132
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 133
    .local v0, "ret":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_0

    .line 134
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    .line 133
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 136
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public has(ILorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 85
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->checkIndex(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 90
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->canonicalNumericIndexString(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 91
    .local v0, "num":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/Double;>;"
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 92
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->toIndex(D)I

    move-result v1

    .line 93
    .local v1, "ix":I
    if-ltz v1, :cond_0

    .line 94
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->checkIndex(I)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    return v2

    .line 97
    .end local v1    # "ix":I
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    return v1
.end method

.method public hashCode()I
    .locals 3

    .line 1283
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v0, 0x0

    .line 1284
    .local v0, "hc":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_0

    .line 1285
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    .line 1284
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1287
    .end local v1    # "i":I
    :cond_0
    return v0
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .line 1192
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v0, v1, :cond_1

    .line 1193
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1194
    return v0

    .line 1192
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1197
    .end local v0    # "i":I
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 1251
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 1293
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V

    return-object v0
.end method

.method protected abstract js_get(I)Ljava/lang/Object;
.end method

.method protected abstract js_set(ILjava/lang/Object;)Ljava/lang/Object;
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 2
    .param p1, "o"    # Ljava/lang/Object;

    .line 1203
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_0
    if-ltz v0, :cond_1

    .line 1204
    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1205
    return v0

    .line 1203
    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1208
    .end local v0    # "i":I
    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "TT;>;"
        }
    .end annotation

    .line 1299
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 1
    .param p1, "start"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "TT;>;"
        }
    .end annotation

    .line 1305
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->checkIndex(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1308
    new-instance v0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayIterator;-><init>(Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;I)V

    return-object v0

    .line 1306
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method public put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "val"    # Ljava/lang/Object;

    .line 102
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 103
    return-void
.end method

.method public put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "val"    # Ljava/lang/Object;

    .line 107
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->canonicalNumericIndexString(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    .line 108
    .local v0, "num":Ljava/util/Optional;, "Ljava/util/Optional<Ljava/lang/Double;>;"
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 109
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    invoke-static {v1, v2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->toIndex(D)I

    move-result v1

    .line 110
    .local v1, "ix":I
    if-ltz v1, :cond_0

    .line 111
    invoke-virtual {p0, v1, p3}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 113
    .end local v1    # "ix":I
    :cond_0
    goto :goto_0

    .line 114
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/typedarrays/NativeArrayBufferView;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 116
    :goto_0
    return-void
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 1350
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .line 1356
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 1362
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "objects":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 1368
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "objects":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public setArrayElement(ILjava/lang/Object;)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 1168
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 1169
    return-void
.end method

.method public size()I
    .locals 1

    .line 1245
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    return v0
.end method

.method public subList(II)Ljava/util/List;
    .locals 1
    .param p1, "i"    # I
    .param p2, "i2"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 1314
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 3

    .line 1214
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    iget v0, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 1215
    .local v0, "a":[Ljava/lang/Object;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_0

    .line 1216
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1

    .line 1215
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1218
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">([TU;)[TU;"
        }
    .end annotation

    .line 1226
    .local p0, "this":Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;, "Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView<TT;>;"
    .local p1, "ts":[Ljava/lang/Object;, "[TU;"
    array-length v0, p1

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-lt v0, v1, :cond_0

    .line 1227
    move-object v0, p1

    .local v0, "a":[Ljava/lang/Object;, "[TU;"
    goto :goto_0

    .line 1229
    .end local v0    # "a":[Ljava/lang/Object;, "[TU;"
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v0

    iget v1, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 1232
    .restart local v0    # "a":[Ljava/lang/Object;, "[TU;"
    :goto_0
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    iget v2, p0, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->length:I

    if-ge v1, v2, :cond_1

    .line 1234
    :try_start_0
    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/typedarrays/NativeTypedArrayView;->js_get(I)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1237
    nop

    .line 1232
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1235
    :catch_0
    move-exception v2

    .line 1236
    .local v2, "cce":Ljava/lang/ClassCastException;
    new-instance v3, Ljava/lang/ArrayStoreException;

    invoke-direct {v3}, Ljava/lang/ArrayStoreException;-><init>()V

    throw v3

    .line 1239
    .end local v1    # "i":I
    .end local v2    # "cce":Ljava/lang/ClassCastException;
    :cond_1
    return-object v0
.end method
