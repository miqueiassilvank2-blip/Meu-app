.class Lorg/mozilla/javascript/optimizer/DefaultLinker;
.super Ljava/lang/Object;
.source "DefaultLinker.java"

# interfaces
.implements Ljdk/dynalink/linker/GuardingDynamicLinker;


# static fields
.field static final DEBUG:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 28
    const-string v0, "RHINO_DEBUG_LINKER"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 29
    .local v1, "debugVal":Ljava/lang/String;
    if-nez v1, :cond_0

    .line 30
    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 32
    :cond_0
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lorg/mozilla/javascript/optimizer/DefaultLinker;->DEBUG:Z

    .line 33
    .end local v1    # "debugVal":Ljava/lang/String;
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;
    .locals 3
    .param p0, "lookup"    # Ljava/lang/invoke/MethodHandles$Lookup;
    .param p1, "mt"    # Ljava/lang/invoke/MethodType;
    .param p3, "method"    # Ljava/lang/String;
    .param p4, "index"    # I
    .param p5, "nameParam"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/invoke/MethodHandles$Lookup;",
            "Ljava/lang/invoke/MethodType;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/invoke/MethodHandle;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 262
    .local p2, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v0, Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, p4, v0}, Ljava/lang/invoke/MethodType;->insertParameterTypes(I[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 263
    .local v0, "actualType":Ljava/lang/invoke/MethodType;
    invoke-virtual {p0, p2, p3, v0}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    .line 264
    .local v1, "mh":Ljava/lang/invoke/MethodHandle;
    filled-new-array {p5}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, p4, v2}, Ljava/lang/invoke/MethodHandles;->insertArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v2

    return-object v2
.end method

.method private getInvocation(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Lorg/mozilla/javascript/optimizer/ParsedOperation;)Ljdk/dynalink/linker/GuardedInvocation;
    .locals 2
    .param p1, "lookup"    # Ljava/lang/invoke/MethodHandles$Lookup;
    .param p2, "mType"    # Ljava/lang/invoke/MethodType;
    .param p3, "op"    # Lorg/mozilla/javascript/optimizer/ParsedOperation;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 60
    sget-object v0, Ljdk/dynalink/StandardNamespace;->PROPERTY:Ljdk/dynalink/StandardNamespace;

    invoke-virtual {p3, v0}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isNamespace(Ljdk/dynalink/Namespace;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->getPropertyInvocation(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Lorg/mozilla/javascript/optimizer/ParsedOperation;)Ljdk/dynalink/linker/GuardedInvocation;

    move-result-object v0

    return-object v0

    .line 62
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/optimizer/RhinoNamespace;->NAME:Lorg/mozilla/javascript/optimizer/RhinoNamespace;

    invoke-virtual {p3, v0}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isNamespace(Ljdk/dynalink/Namespace;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 63
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->getNameInvocation(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Lorg/mozilla/javascript/optimizer/ParsedOperation;)Ljdk/dynalink/linker/GuardedInvocation;

    move-result-object v0

    return-object v0

    .line 64
    :cond_1
    sget-object v0, Lorg/mozilla/javascript/optimizer/RhinoNamespace;->MATH:Lorg/mozilla/javascript/optimizer/RhinoNamespace;

    invoke-virtual {p3, v0}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isNamespace(Ljdk/dynalink/Namespace;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 65
    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->getMathInvocation(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Lorg/mozilla/javascript/optimizer/ParsedOperation;)Ljdk/dynalink/linker/GuardedInvocation;

    move-result-object v0

    return-object v0

    .line 67
    :cond_2
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getMathInvocation(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Lorg/mozilla/javascript/optimizer/ParsedOperation;)Ljdk/dynalink/linker/GuardedInvocation;
    .locals 3
    .param p1, "lookup"    # Ljava/lang/invoke/MethodHandles$Lookup;
    .param p2, "mType"    # Ljava/lang/invoke/MethodType;
    .param p3, "op"    # Lorg/mozilla/javascript/optimizer/ParsedOperation;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 196
    const/4 v0, 0x0

    .line 198
    .local v0, "mh":Ljava/lang/invoke/MethodHandle;
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->ADD:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 199
    const-class v1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string v2, "add"

    invoke-virtual {p1, v1, v2, p2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 200
    :cond_0
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->TONUMBER:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 201
    const-class v1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo v2, "toNumber"

    invoke-virtual {p1, v1, v2, p2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 202
    :cond_1
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->TONUMERIC:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 203
    const-class v1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo v2, "toNumeric"

    invoke-virtual {p1, v1, v2, p2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 204
    :cond_2
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->TOBOOLEAN:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 205
    const-class v1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo v2, "toBoolean"

    invoke-virtual {p1, v1, v2, p2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 206
    :cond_3
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->TOINT32:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 207
    const-class v1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo v2, "toInt32"

    invoke-virtual {p1, v1, v2, p2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 208
    :cond_4
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->TOUINT32:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 209
    const-class v1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo v2, "toUint32"

    invoke-virtual {p1, v1, v2, p2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 210
    :cond_5
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->EQ:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 211
    const-class v1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string v2, "eq"

    invoke-virtual {p1, v1, v2, p2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 212
    :cond_6
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->SHALLOWEQ:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 213
    const-class v1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo v2, "shallowEq"

    invoke-virtual {p1, v1, v2, p2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 214
    :cond_7
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->COMPARE_GT:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 215
    const/16 v1, 0x10

    invoke-direct {p0, p1, v1}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->makeCompare(Ljava/lang/invoke/MethodHandles$Lookup;I)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 216
    :cond_8
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->COMPARE_LT:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 217
    const/16 v1, 0xe

    invoke-direct {p0, p1, v1}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->makeCompare(Ljava/lang/invoke/MethodHandles$Lookup;I)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 218
    :cond_9
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->COMPARE_GE:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 219
    const/16 v1, 0x11

    invoke-direct {p0, p1, v1}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->makeCompare(Ljava/lang/invoke/MethodHandles$Lookup;I)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 220
    :cond_a
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->COMPARE_LE:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 221
    const/16 v1, 0xf

    invoke-direct {p0, p1, v1}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->makeCompare(Ljava/lang/invoke/MethodHandles$Lookup;I)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 224
    :cond_b
    :goto_0
    if-eqz v0, :cond_c

    .line 225
    new-instance v1, Ljdk/dynalink/linker/GuardedInvocation;

    invoke-direct {v1, v0}, Ljdk/dynalink/linker/GuardedInvocation;-><init>(Ljava/lang/invoke/MethodHandle;)V

    return-object v1

    .line 227
    :cond_c
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private getNameInvocation(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Lorg/mozilla/javascript/optimizer/ParsedOperation;)Ljdk/dynalink/linker/GuardedInvocation;
    .locals 9
    .param p1, "lookup"    # Ljava/lang/invoke/MethodHandles$Lookup;
    .param p2, "mType"    # Ljava/lang/invoke/MethodType;
    .param p3, "op"    # Lorg/mozilla/javascript/optimizer/ParsedOperation;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 148
    const/4 v0, 0x0

    .line 149
    .local v0, "mh":Ljava/lang/invoke/MethodHandle;
    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->getName()Ljava/lang/String;

    move-result-object v6

    .line 153
    .local v6, "name":Ljava/lang/String;
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->BIND:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    .line 154
    const-class v1, Lorg/mozilla/javascript/Scriptable;

    const-class v5, Lorg/mozilla/javascript/Context;

    const-class v7, Lorg/mozilla/javascript/Scriptable;

    const-class v8, Ljava/lang/String;

    filled-new-array {v7, v8}, [Ljava/lang/Class;

    move-result-object v7

    .line 155
    invoke-static {v1, v5, v7}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 157
    .local v1, "tt":Ljava/lang/invoke/MethodType;
    const-class v5, Lorg/mozilla/javascript/ScriptRuntime;

    const-string v7, "bind"

    invoke-virtual {p1, v5, v7, v1}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 158
    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v2, v5}, Ljava/lang/invoke/MethodHandles;->insertArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 159
    filled-new-array {v3, v4}, [I

    move-result-object v2

    invoke-static {v0, p2, v2}, Ljava/lang/invoke/MethodHandles;->permuteArguments(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;[I)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    goto/16 :goto_0

    .line 160
    .end local v1    # "tt":Ljava/lang/invoke/MethodType;
    :cond_0
    sget-object v1, Ljdk/dynalink/StandardOperation;->GET:Ljdk/dynalink/StandardOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 161
    const-class v1, Ljava/lang/Object;

    const-class v5, Lorg/mozilla/javascript/Context;

    const-class v7, Lorg/mozilla/javascript/Scriptable;

    const-class v8, Ljava/lang/String;

    filled-new-array {v7, v8}, [Ljava/lang/Class;

    move-result-object v7

    invoke-static {v1, v5, v7}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 162
    .restart local v1    # "tt":Ljava/lang/invoke/MethodType;
    const-class v5, Lorg/mozilla/javascript/ScriptRuntime;

    const-string v7, "name"

    invoke-virtual {p1, v5, v7, v1}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 163
    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v2, v5}, Ljava/lang/invoke/MethodHandles;->insertArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 164
    filled-new-array {v3, v4}, [I

    move-result-object v2

    invoke-static {v0, p2, v2}, Ljava/lang/invoke/MethodHandles;->permuteArguments(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;[I)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    goto/16 :goto_0

    .line 165
    .end local v1    # "tt":Ljava/lang/invoke/MethodType;
    :cond_1
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETWITHTHIS:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 166
    const-class v1, Lorg/mozilla/javascript/Callable;

    const-class v2, Ljava/lang/String;

    const-class v5, Lorg/mozilla/javascript/Context;

    const-class v7, Lorg/mozilla/javascript/Scriptable;

    filled-new-array {v5, v7}, [Ljava/lang/Class;

    move-result-object v5

    .line 167
    invoke-static {v1, v2, v5}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 169
    .restart local v1    # "tt":Ljava/lang/invoke/MethodType;
    const-class v2, Lorg/mozilla/javascript/ScriptRuntime;

    const-string v5, "getNameFunctionAndThis"

    invoke-virtual {p1, v2, v5, v1}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 170
    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v4, v2}, Ljava/lang/invoke/MethodHandles;->insertArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 171
    filled-new-array {v3, v4}, [I

    move-result-object v2

    invoke-static {v0, p2, v2}, Ljava/lang/invoke/MethodHandles;->permuteArguments(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;[I)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    goto/16 :goto_0

    .line 172
    .end local v1    # "tt":Ljava/lang/invoke/MethodType;
    :cond_2
    sget-object v1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETWITHTHISOPTIONAL:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 173
    const-class v1, Lorg/mozilla/javascript/Callable;

    const-class v2, Ljava/lang/String;

    const-class v5, Lorg/mozilla/javascript/Context;

    const-class v7, Lorg/mozilla/javascript/Scriptable;

    filled-new-array {v5, v7}, [Ljava/lang/Class;

    move-result-object v5

    .line 174
    invoke-static {v1, v2, v5}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 176
    .restart local v1    # "tt":Ljava/lang/invoke/MethodType;
    const-class v2, Lorg/mozilla/javascript/ScriptRuntime;

    const-string v5, "getNameFunctionAndThisOptional"

    invoke-virtual {p1, v2, v5, v1}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 177
    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v4, v2}, Ljava/lang/invoke/MethodHandles;->insertArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 178
    filled-new-array {v3, v4}, [I

    move-result-object v2

    invoke-static {v0, p2, v2}, Ljava/lang/invoke/MethodHandles;->permuteArguments(Ljava/lang/invoke/MethodHandle;Ljava/lang/invoke/MethodType;[I)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    goto :goto_0

    .line 179
    .end local v1    # "tt":Ljava/lang/invoke/MethodType;
    :cond_3
    sget-object v1, Ljdk/dynalink/StandardOperation;->SET:Ljdk/dynalink/StandardOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 180
    const-class v3, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo v4, "setName"

    const/4 v5, 0x4

    move-object v1, p1

    move-object v2, p2

    .end local p1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .end local p2    # "mType":Ljava/lang/invoke/MethodType;
    .local v1, "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .local v2, "mType":Ljava/lang/invoke/MethodType;
    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 181
    .end local v1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .end local v2    # "mType":Ljava/lang/invoke/MethodType;
    .restart local p1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .restart local p2    # "mType":Ljava/lang/invoke/MethodType;
    :cond_4
    move-object v1, p1

    move-object v2, p2

    .end local p1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .end local p2    # "mType":Ljava/lang/invoke/MethodType;
    .restart local v1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .restart local v2    # "mType":Ljava/lang/invoke/MethodType;
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->SETSTRICT:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 182
    const-class v3, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo v4, "strictSetName"

    const/4 v5, 0x4

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 183
    :cond_5
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->SETCONST:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 184
    const-class v3, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo v4, "setConst"

    const/4 v5, 0x3

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 187
    :cond_6
    :goto_0
    if-eqz v0, :cond_7

    .line 188
    new-instance p1, Ljdk/dynalink/linker/GuardedInvocation;

    invoke-direct {p1, v0}, Ljdk/dynalink/linker/GuardedInvocation;-><init>(Ljava/lang/invoke/MethodHandle;)V

    return-object p1

    .line 190
    :cond_7
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getPropertyInvocation(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Lorg/mozilla/javascript/optimizer/ParsedOperation;)Ljdk/dynalink/linker/GuardedInvocation;
    .locals 8
    .param p1, "lookup"    # Ljava/lang/invoke/MethodHandles$Lookup;
    .param p2, "mType"    # Ljava/lang/invoke/MethodType;
    .param p3, "op"    # Lorg/mozilla/javascript/optimizer/ParsedOperation;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 73
    const/4 v0, 0x0

    .line 79
    .local v0, "mh":Ljava/lang/invoke/MethodHandle;
    sget-object v1, Ljdk/dynalink/StandardOperation;->GET:Ljdk/dynalink/StandardOperation;

    invoke-virtual {p3, v1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 80
    const-class v4, Lorg/mozilla/javascript/ScriptRuntime;

    .line 82
    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->getName()Ljava/lang/String;

    move-result-object v7

    .line 81
    const-string v5, "getObjectProp"

    const/4 v6, 0x1

    move-object v2, p1

    move-object v3, p2

    .end local p1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .end local p2    # "mType":Ljava/lang/invoke/MethodType;
    .local v2, "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .local v3, "mType":Ljava/lang/invoke/MethodType;
    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    move-object v1, v2

    move-object v2, v3

    .end local v3    # "mType":Ljava/lang/invoke/MethodType;
    .local v1, "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .local v2, "mType":Ljava/lang/invoke/MethodType;
    goto/16 :goto_0

    .line 83
    .end local v1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .end local v2    # "mType":Ljava/lang/invoke/MethodType;
    .restart local p1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .restart local p2    # "mType":Ljava/lang/invoke/MethodType;
    :cond_0
    move-object v1, p1

    move-object v2, p2

    .end local p1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .end local p2    # "mType":Ljava/lang/invoke/MethodType;
    .restart local v1    # "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    .restart local v2    # "mType":Ljava/lang/invoke/MethodType;
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETNOWARN:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 84
    const-class v3, Lorg/mozilla/javascript/ScriptRuntime;

    .line 91
    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->getName()Ljava/lang/String;

    move-result-object v6

    .line 85
    const-string v4, "getObjectPropNoWarn"

    const/4 v5, 0x1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 92
    :cond_1
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETSUPER:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 93
    const-class v3, Lorg/mozilla/javascript/ScriptRuntime;

    .line 95
    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->getName()Ljava/lang/String;

    move-result-object v6

    .line 94
    const-string v4, "getSuperProp"

    const/4 v5, 0x1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 96
    :cond_2
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETWITHTHIS:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 97
    const-class v3, Lorg/mozilla/javascript/ScriptRuntime;

    .line 104
    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->getName()Ljava/lang/String;

    move-result-object v6

    .line 98
    const-string v4, "getPropFunctionAndThis"

    const/4 v5, 0x1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 105
    :cond_3
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETWITHTHISOPTIONAL:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 106
    const-class v3, Lorg/mozilla/javascript/ScriptRuntime;

    .line 113
    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->getName()Ljava/lang/String;

    move-result-object v6

    .line 107
    const-string v4, "getPropFunctionAndThisOptional"

    const/4 v5, 0x1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 114
    :cond_4
    sget-object p1, Ljdk/dynalink/StandardOperation;->SET:Ljdk/dynalink/StandardOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 115
    const-class v3, Lorg/mozilla/javascript/ScriptRuntime;

    .line 117
    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->getName()Ljava/lang/String;

    move-result-object v6

    .line 116
    const-string/jumbo v4, "setObjectProp"

    const/4 v5, 0x1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto/16 :goto_0

    .line 118
    :cond_5
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->SETSUPER:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 119
    const-class v3, Lorg/mozilla/javascript/ScriptRuntime;

    .line 121
    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->getName()Ljava/lang/String;

    move-result-object v6

    .line 120
    const-string/jumbo v4, "setSuperProp"

    const/4 v5, 0x1

    invoke-static/range {v1 .. v6}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->bindStringParameter(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Ljava/lang/Class;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 122
    :cond_6
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETELEMENT:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 123
    const-class p1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string p2, "getObjectElem"

    invoke-virtual {v1, p1, p2, v2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 124
    :cond_7
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETELEMENTSUPER:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 125
    const-class p1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string p2, "getSuperElem"

    invoke-virtual {v1, p1, p2, v2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 126
    :cond_8
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->GETINDEX:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 127
    const-class p1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string p2, "getObjectIndex"

    invoke-virtual {v1, p1, p2, v2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 128
    :cond_9
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->SETELEMENT:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 129
    const-class p1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo p2, "setObjectElem"

    invoke-virtual {v1, p1, p2, v2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 130
    :cond_a
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->SETELEMENTSUPER:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 131
    const-class p1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo p2, "setSuperElem"

    invoke-virtual {v1, p1, p2, v2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    goto :goto_0

    .line 132
    :cond_b
    sget-object p1, Lorg/mozilla/javascript/optimizer/RhinoOperation;->SETINDEX:Lorg/mozilla/javascript/optimizer/RhinoOperation;

    invoke-virtual {p3, p1}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->isOperation(Ljdk/dynalink/Operation;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 133
    const-class p1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string/jumbo p2, "setObjectIndex"

    invoke-virtual {v1, p1, p2, v2}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v0

    .line 136
    :cond_c
    :goto_0
    if-eqz v0, :cond_d

    .line 137
    new-instance p1, Ljdk/dynalink/linker/GuardedInvocation;

    invoke-direct {p1, v0}, Ljdk/dynalink/linker/GuardedInvocation;-><init>(Ljava/lang/invoke/MethodHandle;)V

    return-object p1

    .line 141
    :cond_d
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-virtual {p3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private makeCompare(Ljava/lang/invoke/MethodHandles$Lookup;I)Ljava/lang/invoke/MethodHandle;
    .locals 4
    .param p1, "lookup"    # Ljava/lang/invoke/MethodHandles$Lookup;
    .param p2, "op"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 237
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    .line 238
    invoke-static {v0, v1, v2}, Ljava/lang/invoke/MethodType;->methodType(Ljava/lang/Class;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/invoke/MethodType;

    move-result-object v0

    .line 239
    .local v0, "tt":Ljava/lang/invoke/MethodType;
    const-class v1, Lorg/mozilla/javascript/ScriptRuntime;

    const-string v2, "compare"

    invoke-virtual {p1, v1, v2, v0}, Ljava/lang/invoke/MethodHandles$Lookup;->findStatic(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    .line 240
    .local v1, "mh":Ljava/lang/invoke/MethodHandle;
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v1, v3, v2}, Ljava/lang/invoke/MethodHandles;->insertArguments(Ljava/lang/invoke/MethodHandle;I[Ljava/lang/Object;)Ljava/lang/invoke/MethodHandle;

    move-result-object v1

    .line 241
    return-object v1
.end method


# virtual methods
.method public getGuardedInvocation(Ljdk/dynalink/linker/LinkRequest;Ljdk/dynalink/linker/LinkerServices;)Ljdk/dynalink/linker/GuardedInvocation;
    .locals 9
    .param p1, "req"    # Ljdk/dynalink/linker/LinkRequest;
    .param p2, "svc"    # Ljdk/dynalink/linker/LinkerServices;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 38
    invoke-static {}, Ljava/lang/invoke/MethodHandles;->lookup()Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v0

    .line 39
    .local v0, "lookup":Ljava/lang/invoke/MethodHandles$Lookup;
    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getCallSiteDescriptor()Ljdk/dynalink/CallSiteDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Ljdk/dynalink/CallSiteDescriptor;->getMethodType()Ljava/lang/invoke/MethodType;

    move-result-object v1

    .line 40
    .local v1, "mType":Ljava/lang/invoke/MethodType;
    new-instance v2, Lorg/mozilla/javascript/optimizer/ParsedOperation;

    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getCallSiteDescriptor()Ljdk/dynalink/CallSiteDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljdk/dynalink/CallSiteDescriptor;->getOperation()Ljdk/dynalink/Operation;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/mozilla/javascript/optimizer/ParsedOperation;-><init>(Ljdk/dynalink/Operation;)V

    .line 42
    .local v2, "op":Lorg/mozilla/javascript/optimizer/ParsedOperation;
    invoke-direct {p0, v0, v1, v2}, Lorg/mozilla/javascript/optimizer/DefaultLinker;->getInvocation(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/invoke/MethodType;Lorg/mozilla/javascript/optimizer/ParsedOperation;)Ljdk/dynalink/linker/GuardedInvocation;

    move-result-object v3

    .line 43
    .local v3, "invocation":Ljdk/dynalink/linker/GuardedInvocation;
    sget-boolean v4, Lorg/mozilla/javascript/optimizer/DefaultLinker;->DEBUG:Z

    if-eqz v4, :cond_2

    .line 45
    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getReceiver()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_0

    .line 46
    const-string v4, "null"

    goto :goto_0

    .line 47
    :cond_0
    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getReceiver()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    :goto_0
    nop

    .line 48
    .local v4, "t1":Ljava/lang/String;
    const-string v5, ""

    .line 49
    .local v5, "t2":Ljava/lang/String;
    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getArguments()[Ljava/lang/Object;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_1

    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getArguments()[Ljava/lang/Object;

    move-result-object v6

    aget-object v6, v6, v7

    if-eqz v6, :cond_1

    .line 50
    invoke-interface {p1}, Ljdk/dynalink/linker/LinkRequest;->getArguments()[Ljava/lang/Object;

    move-result-object v6

    aget-object v6, v6, v7

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    .line 52
    :cond_1
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "): default link"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 54
    .end local v4    # "t1":Ljava/lang/String;
    .end local v5    # "t2":Ljava/lang/String;
    :cond_2
    return-object v3
.end method
