.class Lorg/mozilla/javascript/optimizer/ConstAwareLinker;
.super Ljava/lang/Object;
.source "ConstAwareLinker.java"

# interfaces
.implements Ljdk/dynalink/linker/TypeBasedGuardingDynamicLinker;


# static fields
.field static final synthetic $assertionsDisabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 24
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getConstValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p1, "t"    # Ljava/lang/Object;
    .param p2, "name"    # Ljava/lang/String;

    .line 73
    instance-of v0, p1, Lorg/mozilla/javascript/NativeWith;

    if-eqz v0, :cond_0

    .line 75
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/NativeWith;

    invoke-virtual {v0}, Lorg/mozilla/javascript/NativeWith;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lorg/mozilla/javascript/optimizer/ConstAwareLinker;->getConstValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 77
    :cond_0
    instance-of v0, p1, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v0, :cond_2

    .line 79
    :try_start_0
    move-object v0, p1

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 82
    .local v0, "target":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p2, v0}, Lorg/mozilla/javascript/ScriptableObject;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 83
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(Ljava/lang/String;)I

    move-result v1

    .line 84
    .local v1, "attributes":I
    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_1

    and-int/lit8 v2, v1, 0x4

    if-eqz v2, :cond_1

    and-int/lit8 v2, v1, 0x8

    if-nez v2, :cond_1

    .line 89
    invoke-virtual {v0, p2, v0}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 95
    .end local v0    # "target":Lorg/mozilla/javascript/ScriptableObject;
    .end local v1    # "attributes":I
    :cond_1
    goto :goto_0

    .line 92
    :catch_0
    move-exception v0

    .line 96
    :goto_0
    const/4 v0, 0x0

    return-object v0

    .line 77
    :cond_2
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method


# virtual methods
.method public canLinkType(Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 28
    .local p1, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v0, Lorg/mozilla/javascript/ScriptableObject;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_1

    const-class v0, Lorg/mozilla/javascript/NativeWith;

    .line 29
    invoke-virtual {v0, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 28
    :goto_1
    return v0
.end method

.method public getGuardedInvocation(Ljdk/dynalink/linker/LinkRequest;Ljdk/dynalink/linker/LinkerServices;)Ljdk/dynalink/linker/GuardedInvocation;
    .locals 9
    .param p1, "req"    # Ljdk/dynalink/linker/LinkRequest;
    .param p2, "svc"    # Ljdk/dynalink/linker/LinkerServices;

    .line 34
    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->isCallSiteUnstable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 35
    return-object v1

    .line 38
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/optimizer/ParsedOperation;

    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getCallSiteDescriptor()Ljdk/dynalink/CallSiteDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljdk/dynalink/CallSiteDescriptor;->getOperation()Ljdk/dynalink/Operation;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/mozilla/javascript/optimizer/ParsedOperation;-><init>(Ljdk/dynalink/Operation;)V

    .line 39
    .local v0, "op":Lorg/mozilla/javascript/optimizer/ParsedOperation;
    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getReceiver()Ljava/lang/Object;

    move-result-object v2

    .line 41
    .local v2, "target":Ljava/lang/Object;
    sget-object v3, Lorg/mozilla/javascript/optimizer/RhinoNamespace;->NAME:Lorg/mozilla/javascript/optimizer/RhinoNamespace;

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isNamespace(Ljdk/dynalink/Namespace;)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Ljdk/dynalink/StandardOperation;->GET:Ljdk/dynalink/StandardOperation;

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v3

    if-nez v3, :cond_2

    :cond_1
    sget-object v3, Ljdk/dynalink/StandardNamespace;->PROPERTY:Ljdk/dynalink/StandardNamespace;

    .line 42
    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isNamespace(Ljdk/dynalink/Namespace;)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Ljdk/dynalink/StandardOperation;->GET:Ljdk/dynalink/StandardOperation;

    sget-object v4, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETNOWARN:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    .line 43
    invoke-virtual {v0, v3, v4}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;Ljdk/dynalink/Operation;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 44
    :cond_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lorg/mozilla/javascript/optimizer/ConstAwareLinker;->getConstValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 45
    .local v3, "constValue":Ljava/lang/Object;
    if-eqz v3, :cond_4

    .line 46
    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getCallSiteDescriptor()Ljdk/dynalink/CallSiteDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Ljdk/dynalink/CallSiteDescriptor;->getMethodType()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 49
    .local v1, "mType":Ljava/lang/invoke/MethodType;
    invoke-static {v2}, Ljdk/dynalink/linker/support/Guards;->getIdentityGuard(Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v4

    invoke-static {v4, v1}, Ljdk/dynalink/linker/support/Guards;->asType(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v4

    .line 52
    .local v4, "guard":Ljava/lang/invoke/MethodHandle;
    const-class v5, Ljava/lang/Object;

    .line 54
    invoke-static {v5, v3}, Ljava/lang/invoke/MethodHandles;->constant(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v5

    .line 56
    invoke-virtual {v1}, Ljava/lang/invoke/MethodType;->parameterList()Ljava/util/List;

    move-result-object v6

    .line 53
    const/4 v7, 0x0

    invoke-static {v5, v7, v6}, Ljava/lang/invoke/MethodHandles;->dropArguments(Ljava/lang/invoke/MethodHandle;ILjava/util/List;)Ljava/lang/invoke/MethodHandle;

    move-result-object v5

    .line 57
    .local v5, "mh":Ljava/lang/invoke/MethodHandle;
    sget-boolean v6, Lorg/mozilla/javascript/optimizer/DefaultLinker;->DEBUG:Z

    if-eqz v6, :cond_3

    .line 58
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ": constant"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 60
    :cond_3
    new-instance v6, Ljdk/dynalink/linker/GuardedInvocation;

    invoke-direct {v6, v5, v4}, Ljdk/dynalink/linker/GuardedInvocation;-><init>(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodHandle;)V

    return-object v6

    .line 64
    .end local v1    # "mType":Ljava/lang/invoke/MethodType;
    .end local v3    # "constValue":Ljava/lang/Object;
    .end local v4    # "guard":Ljava/lang/invoke/MethodHandle;
    .end local v5    # "mh":Ljava/lang/invoke/MethodHandle;
    :cond_4
    return-object v1
.end method
