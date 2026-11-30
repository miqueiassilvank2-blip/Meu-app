.class public Lorg/mozilla/javascript/LambdaConstructor;
.super Lorg/mozilla/javascript/LambdaFunction;
.source "LambdaConstructor.java"


# static fields
.field public static final CONSTRUCTOR_DEFAULT:I = 0x3

.field public static final CONSTRUCTOR_FUNCTION:I = 0x1

.field public static final CONSTRUCTOR_NEW:I = 0x2

.field private static final serialVersionUID:J = 0x255914f6e1d7d7a8L


# instance fields
.field private final flags:I

.field protected final transient targetConstructor:Lorg/mozilla/javascript/Constructable;


# direct methods
.method public constructor <init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;IILorg/mozilla/javascript/Constructable;)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "flags"    # I
    .param p5, "target"    # Lorg/mozilla/javascript/Constructable;

    .line 76
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 77
    iput-object p5, p0, Lorg/mozilla/javascript/LambdaConstructor;->targetConstructor:Lorg/mozilla/javascript/Constructable;

    .line 78
    iput p4, p0, Lorg/mozilla/javascript/LambdaConstructor;->flags:I

    .line 79
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Constructable;)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "target"    # Lorg/mozilla/javascript/Callable;
    .param p5, "targetConstructor"    # Lorg/mozilla/javascript/Constructable;

    .line 102
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 103
    iput-object p5, p0, Lorg/mozilla/javascript/LambdaConstructor;->targetConstructor:Lorg/mozilla/javascript/Constructable;

    .line 104
    const/4 v0, 0x3

    iput v0, p0, Lorg/mozilla/javascript/LambdaConstructor;->flags:I

    .line 105
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Constructable;)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "target"    # Lorg/mozilla/javascript/Constructable;

    .line 55
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 56
    iput-object p4, p0, Lorg/mozilla/javascript/LambdaConstructor;->targetConstructor:Lorg/mozilla/javascript/Constructable;

    .line 57
    const/4 v0, 0x3

    iput v0, p0, Lorg/mozilla/javascript/LambdaConstructor;->flags:I

    .line 58
    return-void
.end method

.method public static convertThisObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 279
    .local p1, "targetClass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-virtual {p1, p0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 282
    return-object p0

    .line 280
    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "msg.this.not.instance"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private fireConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 131
    iget-object v0, p0, Lorg/mozilla/javascript/LambdaConstructor;->targetConstructor:Lorg/mozilla/javascript/Constructable;

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/javascript/Constructable;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 132
    .local v0, "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-virtual {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getClassPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/mozilla/javascript/Scriptable;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 133
    invoke-interface {v0, p2}, Lorg/mozilla/javascript/Scriptable;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 134
    return-object v0
.end method

.method private getPrototypeScriptable()Lorg/mozilla/javascript/ScriptableObject;
    .locals 2

    .line 286
    invoke-virtual {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getPrototypeProperty()Ljava/lang/Object;

    move-result-object v0

    .line 287
    .local v0, "prop":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v1, :cond_0

    .line 290
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ScriptableObject;

    return-object v1

    .line 288
    :cond_0
    const-string v1, "Not properly a lambda constructor"

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method


# virtual methods
.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 113
    iget v0, p0, Lorg/mozilla/javascript/LambdaConstructor;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 116
    iget-object v0, p0, Lorg/mozilla/javascript/LambdaConstructor;->target:Lorg/mozilla/javascript/Callable;

    if-nez v0, :cond_0

    .line 117
    invoke-direct {p0, p1, p2, p4}, Lorg/mozilla/javascript/LambdaConstructor;->fireConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 119
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/LambdaConstructor;->target:Lorg/mozilla/javascript/Callable;

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 114
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getFunctionName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.constructor.no.function"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method public construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 124
    iget v0, p0, Lorg/mozilla/javascript/LambdaConstructor;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    .line 127
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/LambdaConstructor;->fireConstructor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0

    .line 125
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getFunctionName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.no.new"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method public defineConstructorMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;I)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "target"    # Lorg/mozilla/javascript/Callable;
    .param p5, "attributes"    # I

    .line 230
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 231
    .local v0, "f":Lorg/mozilla/javascript/LambdaFunction;
    invoke-virtual {p0, p2, v0, p5}, Lorg/mozilla/javascript/LambdaConstructor;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 232
    return-void
.end method

.method public defineConstructorMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "target"    # Lorg/mozilla/javascript/Callable;
    .param p5, "attributes"    # I
    .param p6, "propertyAttributes"    # I

    .line 267
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 268
    .local v0, "f":Lorg/mozilla/javascript/LambdaFunction;
    invoke-virtual {v0, p6}, Lorg/mozilla/javascript/LambdaFunction;->setStandardPropertyAttributes(I)V

    .line 269
    invoke-virtual {p0, p2, v0, p5}, Lorg/mozilla/javascript/LambdaConstructor;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 270
    return-void
.end method

.method public defineConstructorMethod(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;Ljava/lang/String;ILorg/mozilla/javascript/Callable;I)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "length"    # I
    .param p5, "target"    # Lorg/mozilla/javascript/Callable;
    .param p6, "attributes"    # I

    .line 251
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    invoke-direct {v0, p1, p3, p4, p5}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 252
    .local v0, "f":Lorg/mozilla/javascript/LambdaFunction;
    invoke-virtual {p0, p2, v0, p6}, Lorg/mozilla/javascript/LambdaConstructor;->defineProperty(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V

    .line 253
    return-void
.end method

.method public definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V
    .locals 3
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "target"    # Lorg/mozilla/javascript/Callable;

    .line 142
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 143
    .local v0, "f":Lorg/mozilla/javascript/LambdaFunction;
    invoke-direct {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getPrototypeScriptable()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v1

    .line 144
    .local v1, "proto":Lorg/mozilla/javascript/ScriptableObject;
    const/4 v2, 0x0

    invoke-virtual {v1, p2, v0, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 145
    return-void
.end method

.method public definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V
    .locals 2
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "target"    # Lorg/mozilla/javascript/Callable;
    .param p5, "attributes"    # I
    .param p6, "propertyAttributes"    # I

    .line 158
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 159
    .local v0, "f":Lorg/mozilla/javascript/LambdaFunction;
    invoke-virtual {v0, p6}, Lorg/mozilla/javascript/LambdaFunction;->setStandardPropertyAttributes(I)V

    .line 160
    invoke-direct {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getPrototypeScriptable()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v1

    .line 161
    .local v1, "proto":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v1, p2, v0, p5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 162
    return-void
.end method

.method public definePrototypeMethod(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/SymbolKey;ILorg/mozilla/javascript/Callable;II)V
    .locals 4
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Lorg/mozilla/javascript/SymbolKey;
    .param p3, "length"    # I
    .param p4, "target"    # Lorg/mozilla/javascript/Callable;
    .param p5, "attributes"    # I
    .param p6, "propertyAttributes"    # I

    .line 175
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    invoke-virtual {p2}, Lorg/mozilla/javascript/SymbolKey;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1, p3, p4}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 176
    .local v0, "f":Lorg/mozilla/javascript/LambdaFunction;
    invoke-virtual {v0, p6}, Lorg/mozilla/javascript/LambdaFunction;->setStandardPropertyAttributes(I)V

    .line 177
    invoke-direct {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getPrototypeScriptable()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v1

    .line 178
    .local v1, "proto":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v1, p2, v0, p5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V

    .line 179
    return-void
.end method

.method public definePrototypeProperty(Ljava/lang/String;Ljava/lang/Object;I)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "attributes"    # I

    .line 183
    invoke-direct {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getPrototypeScriptable()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    .line 184
    .local v0, "proto":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 185
    return-void
.end method

.method public definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;I)V
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p4, "attributes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    .line 199
    .local p3, "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    invoke-direct {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getPrototypeScriptable()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    .line 200
    .local v0, "proto":Lorg/mozilla/javascript/ScriptableObject;
    const/4 v4, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .end local p4    # "attributes":I
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    .local v2, "name":Ljava/lang/String;
    .local v3, "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local v5, "attributes":I
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/BiConsumer;I)V

    .line 201
    return-void
.end method

.method public definePrototypeProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/BiConsumer;I)V
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p5, "attributes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Context;",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/function/BiConsumer<",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    .line 214
    .local p3, "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local p4, "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    invoke-direct {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getPrototypeScriptable()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    .line 215
    .local v0, "proto":Lorg/mozilla/javascript/ScriptableObject;
    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .end local p4    # "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .end local p5    # "attributes":I
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    .local v2, "name":Ljava/lang/String;
    .local v3, "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local v4, "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local v5, "attributes":I
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/BiConsumer;I)V

    .line 216
    return-void
.end method

.method public definePrototypeProperty(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "attributes"    # I

    .line 188
    invoke-direct {p0}, Lorg/mozilla/javascript/LambdaConstructor;->getPrototypeScriptable()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    .line 189
    .local v0, "proto":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V

    .line 190
    return-void
.end method

.method protected getTargetConstructor()Lorg/mozilla/javascript/Constructable;
    .locals 1

    .line 108
    iget-object v0, p0, Lorg/mozilla/javascript/LambdaConstructor;->targetConstructor:Lorg/mozilla/javascript/Constructable;

    return-object v0
.end method
