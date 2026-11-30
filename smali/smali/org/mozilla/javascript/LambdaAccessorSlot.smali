.class public Lorg/mozilla/javascript/LambdaAccessorSlot;
.super Lorg/mozilla/javascript/Slot;
.source "LambdaAccessorSlot.java"


# instance fields
.field private transient getter:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private getterFunction:Lorg/mozilla/javascript/LambdaFunction;

.field private transient setter:Ljava/util/function/BiConsumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiConsumer<",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private setterFunction:Lorg/mozilla/javascript/LambdaFunction;


# direct methods
.method constructor <init>(Ljava/lang/Object;I)V
    .locals 1
    .param p1, "name"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 24
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/javascript/Slot;-><init>(Ljava/lang/Object;II)V

    .line 25
    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/Slot;)V
    .locals 0
    .param p1, "oldSlot"    # Lorg/mozilla/javascript/Slot;

    .line 28
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/Slot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 29
    return-void
.end method

.method static synthetic lambda$setGetter$0(Ljava/util/function/Function;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "getter"    # Ljava/util/function/Function;
    .param p1, "cx1"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope1"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 134
    invoke-interface {p0, p3}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$setSetter$1(Ljava/util/function/BiConsumer;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "setter"    # Ljava/util/function/BiConsumer;
    .param p1, "cx1"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope1"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 147
    const/4 v0, 0x0

    aget-object v0, p4, v0

    invoke-interface {p0, p3, v0}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 148
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public buildPropertyDescriptor(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 7
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 66
    new-instance v0, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 68
    .local v0, "desc":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {p0}, Lorg/mozilla/javascript/LambdaAccessorSlot;->getAttributes()I

    move-result v1

    .line 69
    .local v1, "attr":I
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v2

    const/16 v3, 0xc8

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lt v2, v3, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v5

    .line 70
    .local v2, "es6":Z
    :goto_0
    if-eqz v2, :cond_2

    .line 71
    iget-object v3, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getterFunction:Lorg/mozilla/javascript/LambdaFunction;

    if-nez v3, :cond_4

    iget-object v3, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setterFunction:Lorg/mozilla/javascript/LambdaFunction;

    if-nez v3, :cond_4

    .line 72
    and-int/lit8 v3, v1, 0x1

    if-nez v3, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    move v3, v5

    .line 74
    :goto_1
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 72
    const-string/jumbo v6, "writable"

    invoke-virtual {v0, v6, v3, v5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    goto :goto_3

    .line 78
    :cond_2
    iget-object v3, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getterFunction:Lorg/mozilla/javascript/LambdaFunction;

    if-nez v3, :cond_3

    iget-object v3, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setterFunction:Lorg/mozilla/javascript/LambdaFunction;

    if-nez v3, :cond_3

    move v3, v4

    goto :goto_2

    :cond_3
    move v3, v5

    :goto_2
    invoke-virtual {v0, v1, v3}, Lorg/mozilla/javascript/ScriptableObject;->setCommonDescriptorProperties(IZ)V

    .line 82
    :cond_4
    :goto_3
    iget-object v3, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getterFunction:Lorg/mozilla/javascript/LambdaFunction;

    if-eqz v3, :cond_5

    .line 83
    const-string v3, "get"

    iget-object v6, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getterFunction:Lorg/mozilla/javascript/LambdaFunction;

    invoke-virtual {v0, v3, v6, v5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 86
    :cond_5
    iget-object v3, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setterFunction:Lorg/mozilla/javascript/LambdaFunction;

    const-string/jumbo v6, "set"

    if-eqz v3, :cond_6

    .line 87
    iget-object v3, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setterFunction:Lorg/mozilla/javascript/LambdaFunction;

    invoke-virtual {v0, v6, v3, v5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    goto :goto_4

    .line 88
    :cond_6
    if-eqz v2, :cond_7

    .line 89
    sget-object v3, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    invoke-virtual {v0, v6, v3, v5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 92
    :cond_7
    :goto_4
    if-eqz v2, :cond_a

    .line 93
    and-int/lit8 v3, v1, 0x2

    if-nez v3, :cond_8

    move v3, v4

    goto :goto_5

    :cond_8
    move v3, v5

    .line 94
    :goto_5
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 93
    const-string v6, "enumerable"

    invoke-virtual {v0, v6, v3, v5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 95
    and-int/lit8 v3, v1, 0x4

    if-nez v3, :cond_9

    goto :goto_6

    :cond_9
    move v4, v5

    .line 97
    :goto_6
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 95
    const-string v4, "configurable"

    invoke-virtual {v0, v4, v3, v5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 100
    :cond_a
    return-object v0
.end method

.method copySlot()Lorg/mozilla/javascript/LambdaAccessorSlot;
    .locals 2

    .line 33
    new-instance v0, Lorg/mozilla/javascript/LambdaAccessorSlot;

    invoke-direct {v0, p0}, Lorg/mozilla/javascript/LambdaAccessorSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 34
    .local v0, "newSlot":Lorg/mozilla/javascript/LambdaAccessorSlot;
    iget-object v1, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->value:Ljava/lang/Object;

    iput-object v1, v0, Lorg/mozilla/javascript/LambdaAccessorSlot;->value:Ljava/lang/Object;

    .line 35
    iget-object v1, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getter:Ljava/util/function/Function;

    iput-object v1, v0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getter:Ljava/util/function/Function;

    .line 36
    iget-object v1, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setter:Ljava/util/function/BiConsumer;

    iput-object v1, v0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setter:Ljava/util/function/BiConsumer;

    .line 37
    iget-object v1, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getterFunction:Lorg/mozilla/javascript/LambdaFunction;

    iput-object v1, v0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getterFunction:Lorg/mozilla/javascript/LambdaFunction;

    .line 38
    iget-object v1, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setterFunction:Lorg/mozilla/javascript/LambdaFunction;

    iput-object v1, v0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setterFunction:Lorg/mozilla/javascript/LambdaFunction;

    .line 39
    const/4 v1, 0x0

    iput-object v1, v0, Lorg/mozilla/javascript/LambdaAccessorSlot;->next:Lorg/mozilla/javascript/Slot;

    .line 40
    iput-object v1, v0, Lorg/mozilla/javascript/LambdaAccessorSlot;->orderedNext:Lorg/mozilla/javascript/Slot;

    .line 41
    return-object v0
.end method

.method bridge synthetic copySlot()Lorg/mozilla/javascript/Slot;
    .locals 1

    .line 17
    invoke-virtual {p0}, Lorg/mozilla/javascript/LambdaAccessorSlot;->copySlot()Lorg/mozilla/javascript/LambdaAccessorSlot;

    move-result-object v0

    return-object v0
.end method

.method getPropertyDescriptor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 56
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/LambdaAccessorSlot;->buildPropertyDescriptor(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    return-object v0
.end method

.method public getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p1, "owner"    # Lorg/mozilla/javascript/Scriptable;

    .line 120
    iget-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getter:Ljava/util/function/Function;

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getter:Ljava/util/function/Function;

    invoke-interface {v0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 123
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/Slot;->getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method isSetterSlot()Z
    .locals 1

    .line 51
    const/4 v0, 0x1

    return v0
.end method

.method isValueSlot()Z
    .locals 1

    .line 46
    const/4 v0, 0x0

    return v0
.end method

.method public replaceWith(Lorg/mozilla/javascript/LambdaAccessorSlot;)V
    .locals 1
    .param p1, "slot"    # Lorg/mozilla/javascript/LambdaAccessorSlot;

    .line 154
    iget-object v0, p1, Lorg/mozilla/javascript/LambdaAccessorSlot;->getterFunction:Lorg/mozilla/javascript/LambdaFunction;

    iput-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getterFunction:Lorg/mozilla/javascript/LambdaFunction;

    .line 155
    iget-object v0, p1, Lorg/mozilla/javascript/LambdaAccessorSlot;->getter:Ljava/util/function/Function;

    iput-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getter:Ljava/util/function/Function;

    .line 156
    iget-object v0, p1, Lorg/mozilla/javascript/LambdaAccessorSlot;->setterFunction:Lorg/mozilla/javascript/LambdaFunction;

    iput-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setterFunction:Lorg/mozilla/javascript/LambdaFunction;

    .line 157
    iget-object v0, p1, Lorg/mozilla/javascript/LambdaAccessorSlot;->setter:Ljava/util/function/BiConsumer;

    iput-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setter:Ljava/util/function/BiConsumer;

    .line 158
    invoke-virtual {p1}, Lorg/mozilla/javascript/LambdaAccessorSlot;->getAttributes()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/LambdaAccessorSlot;->setAttributes(I)V

    .line 159
    return-void
.end method

.method public setGetter(Lorg/mozilla/javascript/Scriptable;Ljava/util/function/Function;)V
    .locals 4
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/util/function/Function<",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 127
    .local p2, "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    iput-object p2, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getter:Ljava/util/function/Function;

    .line 128
    if-eqz p2, :cond_0

    .line 129
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    iget-object v1, p0, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/mozilla/javascript/LambdaAccessorSlot$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2}, Lorg/mozilla/javascript/LambdaAccessorSlot$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Function;)V

    const/4 v3, 0x0

    invoke-direct {v0, p1, v1, v3, v2}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    iput-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getterFunction:Lorg/mozilla/javascript/LambdaFunction;

    .line 136
    :cond_0
    return-void
.end method

.method public setSetter(Lorg/mozilla/javascript/Scriptable;Ljava/util/function/BiConsumer;)V
    .locals 4
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/util/function/BiConsumer<",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 139
    .local p2, "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    iput-object p2, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setter:Ljava/util/function/BiConsumer;

    .line 140
    if-eqz p2, :cond_0

    .line 141
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    iget-object v1, p0, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "set "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/mozilla/javascript/LambdaAccessorSlot$$ExternalSyntheticLambda1;

    invoke-direct {v2, p2}, Lorg/mozilla/javascript/LambdaAccessorSlot$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/BiConsumer;)V

    const/4 v3, 0x1

    invoke-direct {v0, p1, v1, v3, v2}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    iput-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setterFunction:Lorg/mozilla/javascript/LambdaFunction;

    .line 151
    :cond_0
    return-void
.end method

.method public setValue(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Z)Z
    .locals 2
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "isThrow"    # Z

    .line 105
    iget-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setter:Ljava/util/function/BiConsumer;

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 106
    iget-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->getter:Ljava/util/function/Function;

    if-eqz v0, :cond_0

    .line 107
    invoke-virtual {p0, p3, p1}, Lorg/mozilla/javascript/LambdaAccessorSlot;->throwNoSetterException(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 108
    return v1

    .line 115
    :cond_0
    invoke-super {p0, p1, p3, p3, p4}, Lorg/mozilla/javascript/Slot;->setValue(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Z)Z

    move-result v0

    return v0

    .line 111
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/LambdaAccessorSlot;->setter:Ljava/util/function/BiConsumer;

    invoke-interface {v0, p3, p1}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 112
    return v1
.end method
