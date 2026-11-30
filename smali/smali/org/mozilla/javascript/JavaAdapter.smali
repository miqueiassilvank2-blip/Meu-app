.class public final Lorg/mozilla/javascript/JavaAdapter;
.super Ljava/lang/Object;
.source "JavaAdapter.java"

# interfaces
.implements Lorg/mozilla/javascript/IdFunctionCall;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;
    }
.end annotation


# static fields
.field private static final FTAG:Ljava/lang/Object;

.field private static final Id_JavaAdapter:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1132
    const-string v0, "JavaAdapter"

    sput-object v0, Lorg/mozilla/javascript/JavaAdapter;->FTAG:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static appendMethodSignature([Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/StringBuilder;)I
    .locals 5
    .param p2, "sb"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/StringBuilder;",
            ")I"
        }
    .end annotation

    .line 1080
    .local p0, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local p1, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/16 v0, 0x28

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1081
    array-length v0, p0

    add-int/lit8 v0, v0, 0x1

    .line 1082
    .local v0, "firstLocal":I
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 1083
    .local v3, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p2, v3}, Lorg/mozilla/javascript/JavaAdapter;->appendTypeString(Ljava/lang/StringBuilder;Ljava/lang/Class;)Ljava/lang/StringBuilder;

    .line 1084
    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v3, v4, :cond_0

    sget-object v4, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v3, v4, :cond_1

    .line 1086
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 1082
    .end local v3    # "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1089
    :cond_2
    const/16 v1, 0x29

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1090
    invoke-static {p2, p1}, Lorg/mozilla/javascript/JavaAdapter;->appendTypeString(Ljava/lang/StringBuilder;Ljava/lang/Class;)Ljava/lang/StringBuilder;

    .line 1091
    return v0
.end method

.method private static appendOverridableMethods(Ljava/lang/Class;Ljava/util/List;Ljava/util/Set;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/util/List<",
            "Ljava/lang/reflect/Method;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 467
    .local p0, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/reflect/Method;>;"
    .local p2, "skip":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {p0}, Ljava/lang/Class;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 469
    .local v0, "methods":[Ljava/lang/reflect/Method;
    :goto_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_6

    aget-object v3, v0, v2

    .line 470
    .local v3, "method":Ljava/lang/reflect/Method;
    nop

    .line 471
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    invoke-static {v3, v5}, Lorg/mozilla/javascript/JavaAdapter;->getMethodSignature(Ljava/lang/reflect/Method;[Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 472
    .local v4, "methodKey":Ljava/lang/String;
    invoke-interface {p2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 473
    :cond_1
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v5

    .line 474
    .local v5, "mods":I
    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_2

    .line 475
    :cond_2
    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 478
    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 479
    goto :goto_2

    .line 481
    :cond_3
    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isProtected(I)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 482
    :cond_4
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 483
    invoke-interface {p2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 469
    .end local v3    # "method":Ljava/lang/reflect/Method;
    .end local v4    # "methodKey":Ljava/lang/String;
    .end local v5    # "mods":I
    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 486
    :cond_6
    return-void
.end method

.method private static appendTypeString(Ljava/lang/StringBuilder;Ljava/lang/Class;)Ljava/lang/StringBuilder;
    .locals 3
    .param p0, "sb"    # Ljava/lang/StringBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/StringBuilder;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/StringBuilder;"
        }
    .end annotation

    .line 1095
    .local p1, "type":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    nop

    :goto_0
    invoke-virtual {p1}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1096
    const/16 v0, 0x5b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1097
    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    goto :goto_0

    .line 1099
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1101
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_1

    .line 1102
    const/16 v0, 0x5a

    .local v0, "typeLetter":C
    goto :goto_1

    .line 1103
    .end local v0    # "typeLetter":C
    :cond_1
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_2

    .line 1104
    const/16 v0, 0x4a

    .restart local v0    # "typeLetter":C
    goto :goto_1

    .line 1106
    .end local v0    # "typeLetter":C
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1107
    .local v0, "typeName":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    move v0, v1

    .line 1109
    .local v0, "typeLetter":C
    :goto_1
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1110
    .end local v0    # "typeLetter":C
    goto :goto_2

    .line 1111
    :cond_3
    const/16 v0, 0x4c

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1112
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    const/16 v2, 0x2f

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1113
    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1115
    :goto_2
    return-object p0
.end method

.method public static callMethod(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 7
    .param p0, "factory"    # Lorg/mozilla/javascript/ContextFactory;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/Function;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "argsToWrap"    # J

    .line 536
    if-nez p2, :cond_0

    .line 538
    const/4 v0, 0x0

    return-object v0

    .line 540
    :cond_0
    if-nez p0, :cond_1

    .line 541
    invoke-static {}, Lorg/mozilla/javascript/ContextFactory;->getGlobal()Lorg/mozilla/javascript/ContextFactory;

    move-result-object p0

    .line 544
    :cond_1
    invoke-interface {p2}, Lorg/mozilla/javascript/Function;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 545
    .local v1, "scope":Lorg/mozilla/javascript/Scriptable;
    const-wide/16 v2, 0x0

    cmp-long v0, p4, v2

    if-nez v0, :cond_2

    .line 546
    invoke-static {p0, p2, v1, p1, p3}, Lorg/mozilla/javascript/Context;->call(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 549
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 550
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_3

    .line 551
    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    .end local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "f":Lorg/mozilla/javascript/Function;
    .end local p3    # "args":[Ljava/lang/Object;
    .end local p4    # "argsToWrap":J
    .local v2, "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v3, "f":Lorg/mozilla/javascript/Function;
    .local v4, "args":[Ljava/lang/Object;
    .local v5, "argsToWrap":J
    invoke-static/range {v0 .. v6}, Lorg/mozilla/javascript/JavaAdapter;->doCall(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    move-object p2, v0

    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .local p2, "cx":Lorg/mozilla/javascript/Context;
    return-object p1

    .line 553
    .end local v2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "f":Lorg/mozilla/javascript/Function;
    .end local v4    # "args":[Ljava/lang/Object;
    .end local v5    # "argsToWrap":J
    .restart local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local p2, "f":Lorg/mozilla/javascript/Function;
    .restart local p3    # "args":[Ljava/lang/Object;
    .restart local p4    # "argsToWrap":J
    :cond_3
    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    move-object p2, v0

    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "args":[Ljava/lang/Object;
    .end local p4    # "argsToWrap":J
    .restart local v2    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local v3    # "f":Lorg/mozilla/javascript/Function;
    .restart local v4    # "args":[Ljava/lang/Object;
    .restart local v5    # "argsToWrap":J
    .local p2, "cx":Lorg/mozilla/javascript/Context;
    new-instance v0, Lorg/mozilla/javascript/JavaAdapter$$ExternalSyntheticLambda0;

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/javascript/JavaAdapter$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)V

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ContextFactory;->call(Lorg/mozilla/javascript/ContextAction;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public static convertResult(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .param p0, "result"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 94
    .local p1, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne p0, v0, :cond_0

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    if-eq p1, v0, :cond_0

    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->StringClass:Ljava/lang/Class;

    if-eq p1, v0, :cond_0

    .line 97
    const/4 v0, 0x0

    return-object v0

    .line 99
    :cond_0
    invoke-static {p0, p1}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static createAdapterCode(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;Ljava/lang/String;)[B
    .locals 25
    .param p1, "adapterName"    # Ljava/lang/String;
    .param p4, "scriptClassName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")[B"
        }
    .end annotation

    .line 329
    .local p0, "functionNames":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .local p2, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p3, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    new-instance v2, Lorg/mozilla/classfile/ClassFileWriter;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v4, "<adapter>"

    invoke-direct {v2, v3, v0, v4}, Lorg/mozilla/classfile/ClassFileWriter;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    .local v2, "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    const-string v0, "factory"

    const-string v4, "Lorg/mozilla/javascript/ContextFactory;"

    const/16 v5, 0x11

    invoke-virtual {v2, v0, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 334
    const-string v0, "delegee"

    const-string v4, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {v2, v0, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 338
    const-string/jumbo v0, "self"

    invoke-virtual {v2, v0, v4, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addField(Ljava/lang/String;Ljava/lang/String;S)V

    .line 342
    const/4 v8, 0x0

    .line 418
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 342
    if-nez v9, :cond_0

    move v0, v8

    goto :goto_0

    :cond_0
    array-length v0, v9

    :goto_0
    move v12, v0

    .line 343
    .local v12, "interfacesCount":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    if-ge v0, v12, :cond_2

    .line 344
    aget-object v4, v9, v0

    if-eqz v4, :cond_1

    aget-object v4, v9, v0

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInterface(Ljava/lang/String;)V

    .line 343
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 347
    .end local v0    # "i":I
    :cond_2
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x2e

    const/16 v5, 0x2f

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v13

    .line 348
    .local v13, "superName":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v14

    .line 349
    .local v14, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    array-length v0, v14

    move v4, v8

    :goto_2
    if-ge v4, v0, :cond_5

    aget-object v5, v14, v4

    .line 350
    .local v5, "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    invoke-virtual {v5}, Ljava/lang/reflect/Constructor;->getModifiers()I

    move-result v6

    .line 351
    .local v6, "mod":I
    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v7

    if-nez v7, :cond_3

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isProtected(I)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 352
    :cond_3
    invoke-static {v2, v3, v13, v5}, Lorg/mozilla/javascript/JavaAdapter;->generateCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/reflect/Constructor;)V

    .line 349
    .end local v5    # "ctor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v6    # "mod":I
    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 355
    :cond_5
    invoke-static {v2, v3, v13}, Lorg/mozilla/javascript/JavaAdapter;->generateSerialCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    if-eqz v10, :cond_6

    .line 357
    invoke-static {v2, v3, v13, v10}, Lorg/mozilla/javascript/JavaAdapter;->generateEmptyCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 360
    :cond_6
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v15, v0

    .line 361
    .local v15, "generatedOverrides":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v4, v0

    .line 364
    .local v4, "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    move v5, v0

    .local v5, "i":I
    :goto_3
    if-ge v5, v12, :cond_c

    .line 365
    aget-object v0, v9, v5

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v6

    .line 366
    .local v6, "methods":[Ljava/lang/reflect/Method;
    array-length v7, v6

    :goto_4
    if-ge v8, v7, :cond_b

    move/from16 v17, v7

    aget-object v7, v6, v8

    .line 367
    .local v7, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v18

    .line 368
    .local v18, "mods":I
    invoke-static/range {v18 .. v18}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static/range {v18 .. v18}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->isDefault()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 369
    move-object v9, v4

    move/from16 v20, v5

    move-object/from16 v22, v6

    goto/16 :goto_6

    .line 371
    :cond_7
    move-object/from16 v19, v4

    .end local v4    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .local v19, "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    .line 372
    .local v4, "methodName":Ljava/lang/String;
    move/from16 v20, v5

    .end local v5    # "i":I
    .local v20, "i":I
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 373
    .local v5, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 375
    move-object/from16 v9, p2

    :try_start_0
    invoke-virtual {v9, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 379
    move-object/from16 v22, v6

    move-object/from16 v9, v19

    goto :goto_6

    .line 380
    :catch_0
    move-exception v0

    goto :goto_5

    .line 373
    :cond_8
    move-object/from16 v9, p2

    .line 386
    :goto_5
    invoke-static {v7, v5}, Lorg/mozilla/javascript/JavaAdapter;->getMethodSignature(Ljava/lang/reflect/Method;[Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    .line 387
    .local v0, "methodSignature":Ljava/lang/String;
    move-object/from16 v21, v2

    .end local v2    # "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    .local v21, "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 388
    .local v2, "methodKey":Ljava/lang/String;
    invoke-virtual {v15, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v22

    if-nez v22, :cond_9

    .line 389
    nop

    .line 390
    move-object/from16 v22, v6

    .end local v6    # "methods":[Ljava/lang/reflect/Method;
    .local v22, "methods":[Ljava/lang/reflect/Method;
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    .line 389
    move-object/from16 v23, v7

    .end local v7    # "method":Ljava/lang/reflect/Method;
    .local v23, "method":Ljava/lang/reflect/Method;
    const/4 v7, 0x1

    move-object/from16 v9, v19

    move-object/from16 v19, v0

    move-object v0, v2

    move-object/from16 v2, v21

    .end local v21    # "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    .local v0, "methodKey":Ljava/lang/String;
    .local v2, "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    .local v9, "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .local v19, "methodSignature":Ljava/lang/String;
    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/JavaAdapter;->generateMethod(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;Z)V

    .line 391
    invoke-virtual {v15, v0, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    invoke-virtual {v9, v4, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 388
    .end local v9    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v22    # "methods":[Ljava/lang/reflect/Method;
    .end local v23    # "method":Ljava/lang/reflect/Method;
    .local v0, "methodSignature":Ljava/lang/String;
    .local v2, "methodKey":Ljava/lang/String;
    .restart local v6    # "methods":[Ljava/lang/reflect/Method;
    .restart local v7    # "method":Ljava/lang/reflect/Method;
    .local v19, "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v21    # "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    :cond_9
    move-object/from16 v22, v6

    move-object/from16 v23, v7

    move-object/from16 v9, v19

    move-object/from16 v19, v0

    move-object v0, v2

    move-object/from16 v2, v21

    .end local v6    # "methods":[Ljava/lang/reflect/Method;
    .end local v7    # "method":Ljava/lang/reflect/Method;
    .end local v21    # "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    .local v0, "methodKey":Ljava/lang/String;
    .local v2, "cfw":Lorg/mozilla/classfile/ClassFileWriter;
    .restart local v9    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .local v19, "methodSignature":Ljava/lang/String;
    .restart local v22    # "methods":[Ljava/lang/reflect/Method;
    .restart local v23    # "method":Ljava/lang/reflect/Method;
    goto :goto_6

    .line 368
    .end local v0    # "methodKey":Ljava/lang/String;
    .end local v9    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v19    # "methodSignature":Ljava/lang/String;
    .end local v20    # "i":I
    .end local v22    # "methods":[Ljava/lang/reflect/Method;
    .end local v23    # "method":Ljava/lang/reflect/Method;
    .local v4, "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .local v5, "i":I
    .restart local v6    # "methods":[Ljava/lang/reflect/Method;
    .restart local v7    # "method":Ljava/lang/reflect/Method;
    :cond_a
    move-object v9, v4

    move/from16 v20, v5

    move-object/from16 v22, v6

    move-object/from16 v23, v7

    .line 366
    .end local v4    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v5    # "i":I
    .end local v6    # "methods":[Ljava/lang/reflect/Method;
    .end local v7    # "method":Ljava/lang/reflect/Method;
    .end local v18    # "mods":I
    .restart local v9    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v20    # "i":I
    .restart local v22    # "methods":[Ljava/lang/reflect/Method;
    :goto_6
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v3, p1

    move-object v4, v9

    move/from16 v7, v17

    move/from16 v5, v20

    move-object/from16 v6, v22

    move-object/from16 v9, p3

    goto/16 :goto_4

    .end local v9    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v20    # "i":I
    .end local v22    # "methods":[Ljava/lang/reflect/Method;
    .restart local v4    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v5    # "i":I
    .restart local v6    # "methods":[Ljava/lang/reflect/Method;
    :cond_b
    move-object v9, v4

    move/from16 v20, v5

    move-object/from16 v22, v6

    .line 364
    .end local v4    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v5    # "i":I
    .end local v6    # "methods":[Ljava/lang/reflect/Method;
    .restart local v9    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v20    # "i":I
    add-int/lit8 v5, v20, 0x1

    move-object/from16 v3, p1

    const/4 v8, 0x0

    move-object/from16 v9, p3

    .end local v20    # "i":I
    .restart local v5    # "i":I
    goto/16 :goto_3

    .end local v9    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .restart local v4    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    :cond_c
    move-object v9, v4

    move/from16 v20, v5

    .line 401
    .end local v4    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v5    # "i":I
    .restart local v9    # "generatedMethods":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-static/range {p2 .. p2}, Lorg/mozilla/javascript/JavaAdapter;->getOverridableMethods(Ljava/lang/Class;)[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 402
    .local v0, "methods":[Ljava/lang/reflect/Method;
    array-length v8, v0

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v8, :cond_11

    aget-object v4, v0, v3

    .line 403
    .local v4, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v16

    .line 407
    .local v16, "mods":I
    invoke-static/range {v16 .. v16}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v17

    .line 408
    .local v17, "isAbstractMethod":Z
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    .line 409
    .local v5, "methodName":Ljava/lang/String;
    if-nez v17, :cond_e

    invoke-interface {v1, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    goto :goto_8

    :cond_d
    move-object/from16 v18, v13

    move v13, v8

    move-object/from16 v8, v18

    move-object/from16 v18, v0

    move/from16 v19, v3

    goto/16 :goto_9

    .line 412
    :cond_e
    :goto_8
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v7

    .line 413
    .local v7, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-static {v4, v7}, Lorg/mozilla/javascript/JavaAdapter;->getMethodSignature(Ljava/lang/reflect/Method;[Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v6

    .line 414
    .local v6, "methodSignature":Ljava/lang/String;
    move-object/from16 v18, v0

    .end local v0    # "methods":[Ljava/lang/reflect/Method;
    .local v18, "methods":[Ljava/lang/reflect/Method;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 415
    .local v0, "methodKey":Ljava/lang/String;
    invoke-virtual {v15, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_10

    .line 416
    nop

    .line 417
    move-object/from16 v19, v6

    .end local v6    # "methodSignature":Ljava/lang/String;
    .restart local v19    # "methodSignature":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v6

    .line 416
    move-object/from16 v20, v4

    move-object v4, v5

    move-object v5, v7

    .end local v7    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v4, "methodName":Ljava/lang/String;
    .local v5, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v20, "method":Ljava/lang/reflect/Method;
    const/4 v7, 0x1

    move-object/from16 v21, v19

    move/from16 v19, v3

    move-object/from16 v3, p1

    .end local v19    # "methodSignature":Ljava/lang/String;
    .local v21, "methodSignature":Ljava/lang/String;
    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/JavaAdapter;->generateMethod(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;Z)V

    .line 418
    invoke-virtual {v15, v0, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    invoke-virtual {v9, v4, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    if-nez v17, :cond_f

    .line 424
    nop

    .line 431
    move v3, v8

    invoke-virtual/range {v20 .. v20}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v8

    .line 424
    move-object v7, v5

    move-object/from16 v6, v21

    move-object v5, v4

    move-object v4, v13

    move v13, v3

    move-object/from16 v3, p1

    .end local v13    # "superName":Ljava/lang/String;
    .end local v21    # "methodSignature":Ljava/lang/String;
    .local v4, "superName":Ljava/lang/String;
    .local v5, "methodName":Ljava/lang/String;
    .restart local v6    # "methodSignature":Ljava/lang/String;
    .restart local v7    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-static/range {v2 .. v8}, Lorg/mozilla/javascript/JavaAdapter;->generateSuper(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;)V

    move-object v8, v4

    move-object v4, v5

    move-object v5, v7

    .end local v6    # "methodSignature":Ljava/lang/String;
    .end local v7    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v4, "methodName":Ljava/lang/String;
    .local v5, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v8, "superName":Ljava/lang/String;
    .restart local v21    # "methodSignature":Ljava/lang/String;
    goto :goto_9

    .line 423
    .end local v8    # "superName":Ljava/lang/String;
    .restart local v13    # "superName":Ljava/lang/String;
    :cond_f
    move-object/from16 v24, v13

    move v13, v8

    move-object/from16 v8, v24

    .end local v13    # "superName":Ljava/lang/String;
    .restart local v8    # "superName":Ljava/lang/String;
    goto :goto_9

    .line 415
    .end local v8    # "superName":Ljava/lang/String;
    .end local v20    # "method":Ljava/lang/reflect/Method;
    .end local v21    # "methodSignature":Ljava/lang/String;
    .local v4, "method":Ljava/lang/reflect/Method;
    .local v5, "methodName":Ljava/lang/String;
    .restart local v6    # "methodSignature":Ljava/lang/String;
    .restart local v7    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v13    # "superName":Ljava/lang/String;
    :cond_10
    move-object/from16 v19, v13

    move v13, v8

    move-object/from16 v8, v19

    move/from16 v19, v3

    move-object/from16 v20, v4

    move-object v4, v5

    move-object/from16 v21, v6

    move-object v5, v7

    .line 402
    .end local v0    # "methodKey":Ljava/lang/String;
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local v5    # "methodName":Ljava/lang/String;
    .end local v6    # "methodSignature":Ljava/lang/String;
    .end local v7    # "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v13    # "superName":Ljava/lang/String;
    .end local v16    # "mods":I
    .end local v17    # "isAbstractMethod":Z
    .restart local v8    # "superName":Ljava/lang/String;
    :goto_9
    add-int/lit8 v3, v19, 0x1

    move v0, v13

    move-object v13, v8

    move v8, v0

    move-object/from16 v0, v18

    goto/16 :goto_7

    .line 439
    .end local v8    # "superName":Ljava/lang/String;
    .end local v18    # "methods":[Ljava/lang/reflect/Method;
    .local v0, "methods":[Ljava/lang/reflect/Method;
    .restart local v13    # "superName":Ljava/lang/String;
    :cond_11
    move-object/from16 v18, v0

    move-object v8, v13

    .end local v0    # "methods":[Ljava/lang/reflect/Method;
    .end local v13    # "superName":Ljava/lang/String;
    .restart local v8    # "superName":Ljava/lang/String;
    .restart local v18    # "methods":[Ljava/lang/reflect/Method;
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Ljava/util/Map$Entry;

    .line 440
    .local v11, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 441
    .local v4, "functionName":Ljava/lang/String;
    invoke-virtual {v9, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    goto :goto_a

    .line 442
    :cond_12
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v13

    .line 443
    .local v13, "length":I
    new-array v5, v13, [Ljava/lang/Class;

    .line 444
    .local v5, "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v3, 0x0

    .local v3, "k":I
    :goto_b
    if-ge v3, v13, :cond_13

    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    aput-object v6, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 445
    .end local v3    # "k":I
    :cond_13
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    const/4 v7, 0x0

    move-object/from16 v3, p1

    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/JavaAdapter;->generateMethod(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;Z)V

    .line 446
    .end local v4    # "functionName":Ljava/lang/String;
    .end local v5    # "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v11    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v13    # "length":I
    goto :goto_a

    .line 447
    :cond_14
    invoke-virtual {v2}, Lorg/mozilla/classfile/ClassFileWriter;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method public static createAdapterWrapper(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "adapter"    # Ljava/lang/Object;

    .line 103
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 104
    .local v0, "scope":Lorg/mozilla/javascript/Scriptable;
    new-instance v1, Lorg/mozilla/javascript/NativeJavaObject;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v1, v0, p1, v2, v3}, Lorg/mozilla/javascript/NativeJavaObject;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;Z)V

    .line 105
    .local v1, "res":Lorg/mozilla/javascript/NativeJavaObject;
    invoke-virtual {v1, p0}, Lorg/mozilla/javascript/NativeJavaObject;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 106
    return-object v1
.end method

.method private static doCall(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "f"    # Lorg/mozilla/javascript/Function;
    .param p4, "args"    # [Ljava/lang/Object;
    .param p5, "argsToWrap"    # J

    .line 564
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p4

    if-eq v0, v1, :cond_1

    .line 565
    const/4 v1, 0x1

    shl-int/2addr v1, v0

    int-to-long v1, v1

    and-long/2addr v1, p5

    const-wide/16 v3, 0x0

    cmp-long v1, v3, v1

    if-eqz v1, :cond_0

    .line 566
    aget-object v1, p4, v0

    .line 567
    .local v1, "arg":Ljava/lang/Object;
    instance-of v2, v1, Lorg/mozilla/javascript/Scriptable;

    if-nez v2, :cond_0

    .line 568
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getWrapFactory()Lorg/mozilla/javascript/WrapFactory;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, p0, p1, v1, v3}, Lorg/mozilla/javascript/WrapFactory;->wrap(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p4, v0

    .line 564
    .end local v1    # "arg":Ljava/lang/Object;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 572
    .end local v0    # "i":I
    :cond_1
    invoke-interface {p3, p0, p1, p2, p4}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static generateCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/reflect/Constructor;)V
    .locals 16
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "adapterName"    # Ljava/lang/String;
    .param p2, "superName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Constructor<",
            "*>;)V"
        }
    .end annotation

    .line 587
    .local p3, "superCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x3

    .line 588
    .local v3, "locals":I
    invoke-virtual/range {p3 .. p3}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    .line 592
    .local v4, "parameters":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v5, v4

    const/16 v6, 0xb7

    const-string v7, "<init>"

    const/4 v8, 0x1

    const/16 v9, 0x2a

    if-nez v5, :cond_0

    .line 593
    const-string v5, "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/ContextFactory;)V"

    invoke-virtual {v0, v7, v5, v8}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 600
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 601
    const-string v5, "()V"

    invoke-virtual {v0, v6, v2, v7, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 603
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v10, "(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/ContextFactory;"

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 607
    .local v5, "sig":Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    .line 608
    .local v10, "marker":I
    array-length v11, v4

    const/4 v12, 0x0

    move v13, v12

    :goto_0
    if-ge v13, v11, :cond_1

    aget-object v14, v4, v13

    .line 609
    .local v14, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {v5, v14}, Lorg/mozilla/javascript/JavaAdapter;->appendTypeString(Ljava/lang/StringBuilder;Ljava/lang/Class;)Ljava/lang/StringBuilder;

    .line 608
    .end local v14    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 611
    :cond_1
    const-string v11, ")V"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 612
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v7, v11, v8}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 615
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 616
    const/4 v11, 0x3

    .line 617
    .local v11, "paramOffset":I
    array-length v13, v4

    :goto_1
    if-ge v12, v13, :cond_2

    aget-object v14, v4, v12

    .line 618
    .local v14, "parameter":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {v0, v11, v14}, Lorg/mozilla/javascript/JavaAdapter;->generatePushParam(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I

    move-result v15

    add-int/2addr v11, v15

    .line 617
    .end local v14    # "parameter":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 620
    :cond_2
    move v3, v11

    .line 621
    invoke-virtual {v5, v8, v10}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 622
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v6, v2, v7, v8}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 626
    .end local v5    # "sig":Ljava/lang/StringBuilder;
    .end local v10    # "marker":I
    .end local v11    # "paramOffset":I
    :goto_2
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 627
    const/16 v5, 0x2b

    invoke-virtual {v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 628
    const-string v6, "delegee"

    const/16 v7, 0xb5

    const-string v8, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {v0, v7, v1, v6, v8}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 631
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 632
    const/16 v6, 0x2c

    invoke-virtual {v0, v6}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 633
    const-string v6, "factory"

    const-string v10, "Lorg/mozilla/javascript/ContextFactory;"

    invoke-virtual {v0, v7, v1, v6, v10}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 639
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 641
    invoke-virtual {v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 642
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 643
    const-string v5, "createAdapterWrapper"

    const-string v6, "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;"

    const/16 v9, 0xb8

    const-string v10, "org/mozilla/javascript/JavaAdapter"

    invoke-virtual {v0, v9, v10, v5, v6}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 650
    const-string/jumbo v5, "self"

    invoke-virtual {v0, v7, v1, v5, v8}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 652
    const/16 v5, 0xb1

    invoke-virtual {v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 653
    invoke-virtual {v0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 654
    return-void
.end method

.method private static generateEmptyCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "adapterName"    # Ljava/lang/String;
    .param p2, "superName"    # Ljava/lang/String;
    .param p3, "scriptClassName"    # Ljava/lang/String;

    .line 694
    const-string v0, "<init>"

    const-string v1, "()V"

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 697
    const/16 v3, 0x2a

    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 698
    const/16 v4, 0xb7

    invoke-virtual {p0, v4, p2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 701
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 702
    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 703
    const-string v2, "factory"

    const-string v5, "Lorg/mozilla/javascript/ContextFactory;"

    const/16 v6, 0xb5

    invoke-virtual {p0, v6, p1, v2, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 710
    const/16 v2, 0xbb

    invoke-virtual {p0, v2, p3}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 711
    const/16 v2, 0x59

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 712
    invoke-virtual {p0, v4, p3, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 715
    const-string/jumbo v0, "runScript"

    const-string v1, "(Lorg/mozilla/javascript/Script;)Lorg/mozilla/javascript/Scriptable;"

    const/16 v2, 0xb8

    const-string v4, "org/mozilla/javascript/JavaAdapter"

    invoke-virtual {p0, v2, v4, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    const/16 v0, 0x4c

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 723
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 724
    const/16 v0, 0x2b

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 725
    const-string v1, "delegee"

    const-string v5, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {p0, v6, p1, v1, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 727
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 729
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 730
    invoke-virtual {p0, v3}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 731
    const-string v0, "createAdapterWrapper"

    const-string v1, "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {p0, v2, v4, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 738
    const-string/jumbo v0, "self"

    invoke-virtual {p0, v6, p1, v0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 740
    const/16 v0, 0xb1

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 741
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 742
    return-void
.end method

.method private static generateMethod(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;Z)V
    .locals 16
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "genName"    # Ljava/lang/String;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p5, "convertResult"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;Z)V"
        }
    .end annotation

    .line 909
    .local p3, "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local p4, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 910
    .local v5, "sb":Ljava/lang/StringBuilder;
    invoke-static {v3, v4, v5}, Lorg/mozilla/javascript/JavaAdapter;->appendMethodSignature([Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/StringBuilder;)I

    move-result v6

    .line 911
    .local v6, "paramsEnd":I
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 912
    .local v7, "methodSignature":Ljava/lang/String;
    const/4 v8, 0x1

    invoke-virtual {v0, v2, v7, v8}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 917
    const/16 v9, 0x2a

    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 918
    const-string v10, "factory"

    const-string v11, "Lorg/mozilla/javascript/ContextFactory;"

    const/16 v12, 0xb4

    invoke-virtual {v0, v12, v1, v10, v11}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 921
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 922
    const-string/jumbo v10, "self"

    const-string v11, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {v0, v12, v1, v10, v11}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 925
    invoke-virtual {v0, v9}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 926
    const-string v9, "delegee"

    invoke-virtual {v0, v12, v1, v9, v11}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 927
    invoke-virtual {v0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(Ljava/lang/String;)V

    .line 928
    const-string v9, "getFunction"

    const-string v10, "(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Function;"

    const/16 v11, 0xb8

    const-string v12, "org/mozilla/javascript/JavaAdapter"

    invoke-virtual {v0, v11, v12, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 937
    array-length v9, v3

    invoke-static {v0, v3, v9}, Lorg/mozilla/javascript/JavaAdapter;->generatePushWrappedArgs(Lorg/mozilla/classfile/ClassFileWriter;[Ljava/lang/Class;I)V

    .line 940
    array-length v9, v3

    const/16 v10, 0x40

    if-gt v9, v10, :cond_2

    .line 946
    const-wide/16 v9, 0x0

    .line 947
    .local v9, "conversionMask":J
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    array-length v14, v3

    if-eq v13, v14, :cond_1

    .line 948
    aget-object v14, v3, v13

    invoke-virtual {v14}, Ljava/lang/Class;->isPrimitive()Z

    move-result v14

    if-nez v14, :cond_0

    .line 949
    shl-int v14, v8, v13

    int-to-long v14, v14

    or-long/2addr v9, v14

    .line 947
    :cond_0
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 952
    .end local v13    # "i":I
    :cond_1
    invoke-virtual {v0, v9, v10}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(J)V

    .line 956
    const-string v8, "callMethod"

    const-string v13, "(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;"

    invoke-virtual {v0, v11, v12, v8, v13}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 967
    move/from16 v8, p5

    invoke-static {v0, v4, v8}, Lorg/mozilla/javascript/JavaAdapter;->generateReturnResult(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/Class;Z)V

    .line 969
    int-to-short v11, v6

    invoke-virtual {v0, v11}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 970
    return-void

    .line 943
    .end local v9    # "conversionMask":J
    :cond_2
    move/from16 v8, p5

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Object;

    const-string v10, "JavaAdapter can not subclass methods with more then 64 arguments."

    invoke-static {v10, v9}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v9

    throw v9
.end method

.method private static generatePopResult(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/Class;)V
    .locals 2
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 1011
    .local p1, "retType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1012
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1013
    .local v0, "typeName":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    .line 1022
    :sswitch_0
    const/16 v1, 0xad

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1023
    goto :goto_0

    .line 1025
    :sswitch_1
    const/16 v1, 0xae

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1026
    goto :goto_0

    .line 1028
    :sswitch_2
    const/16 v1, 0xaf

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto :goto_0

    .line 1019
    :sswitch_3
    const/16 v1, 0xac

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1020
    nop

    .line 1031
    .end local v0    # "typeName":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 1032
    :cond_0
    const/16 v0, 0xb0

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1034
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_3
        0x63 -> :sswitch_3
        0x64 -> :sswitch_2
        0x66 -> :sswitch_1
        0x69 -> :sswitch_3
        0x6c -> :sswitch_0
        0x73 -> :sswitch_3
        0x7a -> :sswitch_3
    .end sparse-switch
.end method

.method private static generatePushParam(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I
    .locals 4
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "paramOffset"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "I",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    .line 977
    .local p2, "paramType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p2}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 978
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addALoad(I)V

    .line 979
    return v1

    .line 981
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 982
    .local v0, "typeName":Ljava/lang/String;
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v3, 0x2

    sparse-switch v2, :sswitch_data_0

    .line 1003
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 993
    :sswitch_0
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addLLoad(I)V

    .line 994
    return v3

    .line 997
    :sswitch_1
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addFLoad(I)V

    .line 998
    return v1

    .line 1000
    :sswitch_2
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addDLoad(I)V

    .line 1001
    return v3

    .line 989
    :sswitch_3
    invoke-virtual {p0, p1}, Lorg/mozilla/classfile/ClassFileWriter;->addILoad(I)V

    .line 990
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_3
        0x63 -> :sswitch_3
        0x64 -> :sswitch_2
        0x66 -> :sswitch_1
        0x69 -> :sswitch_3
        0x6c -> :sswitch_0
        0x73 -> :sswitch_3
        0x7a -> :sswitch_3
    .end sparse-switch
.end method

.method static generatePushWrappedArgs(Lorg/mozilla/classfile/ClassFileWriter;[Ljava/lang/Class;I)V
    .locals 3
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "arrayLength"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "[",
            "Ljava/lang/Class<",
            "*>;I)V"
        }
    .end annotation

    .line 750
    .local p1, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-virtual {p0, p2}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 751
    const/16 v0, 0xbd

    const-string v1, "java/lang/Object"

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 752
    const/4 v0, 0x1

    .line 753
    .local v0, "paramOffset":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p1

    if-eq v1, v2, :cond_0

    .line 754
    const/16 v2, 0x59

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 755
    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->addPush(I)V

    .line 756
    aget-object v2, p1, v1

    invoke-static {p0, v0, v2}, Lorg/mozilla/javascript/JavaAdapter;->generateWrapArg(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I

    move-result v2

    add-int/2addr v0, v2

    .line 757
    const/16 v2, 0x53

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 753
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 759
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method static generateReturnResult(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/Class;Z)V
    .locals 5
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p2, "callConvertResult"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/Class<",
            "*>;Z)V"
        }
    .end annotation

    .line 826
    .local p1, "retType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_0

    .line 827
    const/16 v0, 0x57

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 828
    const/16 v0, 0xb1

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto/16 :goto_1

    .line 830
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v1, 0xac

    const-string v2, "org/mozilla/javascript/Context"

    const/16 v3, 0xb8

    if-ne p1, v0, :cond_1

    .line 831
    const-string/jumbo v0, "toBoolean"

    const-string v4, "(Ljava/lang/Object;)Z"

    invoke-virtual {p0, v3, v2, v0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 836
    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto/16 :goto_1

    .line 838
    :cond_1
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_2

    .line 842
    const-string/jumbo v0, "toString"

    const-string v4, "(Ljava/lang/Object;)Ljava/lang/String;"

    invoke-virtual {p0, v3, v2, v0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 847
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 848
    const-string v0, "charAt"

    const-string v2, "(I)C"

    const/16 v3, 0xb6

    const-string v4, "java/lang/String"

    invoke-virtual {p0, v3, v4, v0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 849
    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    goto/16 :goto_1

    .line 851
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 852
    const-string/jumbo v0, "toNumber"

    const-string v4, "(Ljava/lang/Object;)D"

    invoke-virtual {p0, v3, v2, v0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 857
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 858
    .local v0, "typeName":Ljava/lang/String;
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    sparse-switch v2, :sswitch_data_0

    .line 877
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected return type "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 866
    :sswitch_0
    const/16 v1, 0x8f

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 867
    const/16 v1, 0xad

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 868
    goto :goto_0

    .line 870
    :sswitch_1
    const/16 v1, 0x90

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 871
    const/16 v1, 0xae

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 872
    goto :goto_0

    .line 874
    :sswitch_2
    const/16 v1, 0xaf

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 875
    goto :goto_0

    .line 862
    :sswitch_3
    const/16 v2, 0x8e

    invoke-virtual {p0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 863
    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 864
    nop

    .line 880
    .end local v0    # "typeName":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 881
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 882
    .local v0, "retTypeStr":Ljava/lang/String;
    if-eqz p2, :cond_4

    .line 883
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->addLoadConstant(Ljava/lang/String;)V

    .line 884
    const-string v1, "forName"

    const-string v2, "(Ljava/lang/String;)Ljava/lang/Class;"

    const-string v4, "java/lang/Class"

    invoke-virtual {p0, v3, v4, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 890
    const-string v1, "convertResult"

    const-string v2, "(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;"

    const-string v4, "org/mozilla/javascript/JavaAdapter"

    invoke-virtual {p0, v3, v4, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 897
    :cond_4
    const/16 v1, 0xc0

    invoke-virtual {p0, v1, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 898
    const/16 v1, 0xb0

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 900
    .end local v0    # "retTypeStr":Ljava/lang/String;
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_3
        0x64 -> :sswitch_2
        0x66 -> :sswitch_1
        0x69 -> :sswitch_3
        0x6c -> :sswitch_0
        0x73 -> :sswitch_3
    .end sparse-switch
.end method

.method private static generateSerialCtor(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "adapterName"    # Ljava/lang/String;
    .param p2, "superName"    # Ljava/lang/String;

    .line 658
    const-string v0, "(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V"

    const/4 v1, 0x1

    const-string v2, "<init>"

    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 667
    const/16 v0, 0x2a

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 668
    const/16 v1, 0xb7

    const-string v3, "()V"

    invoke-virtual {p0, v1, p2, v2, v3}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 671
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 672
    const/16 v1, 0x2b

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 673
    const-string v1, "factory"

    const-string v2, "Lorg/mozilla/javascript/ContextFactory;"

    const/16 v3, 0xb5

    invoke-virtual {p0, v3, p1, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 680
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 681
    const/16 v1, 0x2c

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 682
    const-string v1, "delegee"

    const-string v2, "Lorg/mozilla/javascript/Scriptable;"

    invoke-virtual {p0, v3, p1, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 684
    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 685
    const/16 v0, 0x2d

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 686
    const-string/jumbo v0, "self"

    invoke-virtual {p0, v3, p1, v0, v2}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 688
    const/16 v0, 0xb1

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 689
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 690
    return-void
.end method

.method private static generateSuper(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 5
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "genName"    # Ljava/lang/String;
    .param p2, "superName"    # Ljava/lang/String;
    .param p3, "methodName"    # Ljava/lang/String;
    .param p4, "methodSignature"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 1049
    .local p5, "parms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local p6, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "super$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p4, v1}, Lorg/mozilla/classfile/ClassFileWriter;->startMethod(Ljava/lang/String;Ljava/lang/String;S)V

    .line 1052
    const/16 v0, 0x19

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 1055
    const/4 v0, 0x1

    .line 1056
    .local v0, "paramOffset":I
    array-length v2, p5

    :goto_0
    if-ge v1, v2, :cond_0

    aget-object v3, p5, v1

    .line 1057
    .local v3, "parm":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0, v0, v3}, Lorg/mozilla/javascript/JavaAdapter;->generatePushParam(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I

    move-result v4

    add-int/2addr v0, v4

    .line 1056
    .end local v3    # "parm":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1061
    :cond_0
    const/16 v1, 0xb7

    invoke-virtual {p0, v1, p2, p3, p4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1064
    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {p6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1065
    invoke-static {p0, p6}, Lorg/mozilla/javascript/JavaAdapter;->generatePopResult(Lorg/mozilla/classfile/ClassFileWriter;Ljava/lang/Class;)V

    goto :goto_1

    .line 1067
    :cond_1
    const/16 v1, 0xb1

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 1069
    :goto_1
    add-int/lit8 v1, v0, 0x1

    int-to-short v1, v1

    invoke-virtual {p0, v1}, Lorg/mozilla/classfile/ClassFileWriter;->stopMethod(I)V

    .line 1070
    return-void
.end method

.method private static generateWrapArg(Lorg/mozilla/classfile/ClassFileWriter;ILjava/lang/Class;)I
    .locals 7
    .param p0, "cfw"    # Lorg/mozilla/classfile/ClassFileWriter;
    .param p1, "paramOffset"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/classfile/ClassFileWriter;",
            "I",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    .line 767
    .local p2, "argType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x1

    .line 768
    .local v0, "size":I
    invoke-virtual {p2}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-nez v1, :cond_0

    .line 769
    const/16 v1, 0x19

    invoke-virtual {p0, v1, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    goto/16 :goto_1

    .line 771
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v2, "<init>"

    const/16 v3, 0xb7

    const/16 v4, 0x59

    const/16 v5, 0xbb

    const/16 v6, 0x15

    if-ne p2, v1, :cond_1

    .line 773
    const-string v1, "java/lang/Boolean"

    invoke-virtual {p0, v5, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 774
    invoke-virtual {p0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 775
    invoke-virtual {p0, v6, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 776
    const-string v4, "(Z)V"

    invoke-virtual {p0, v3, v1, v2, v4}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 778
    :cond_1
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p2, v1, :cond_2

    .line 780
    invoke-virtual {p0, v6, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 781
    const-string/jumbo v1, "valueOf"

    const-string v2, "(C)Ljava/lang/String;"

    const/16 v3, 0xb8

    const-string v4, "java/lang/String"

    invoke-virtual {p0, v3, v4, v1, v2}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 786
    :cond_2
    const-string v1, "java/lang/Double"

    invoke-virtual {p0, v5, v1}, Lorg/mozilla/classfile/ClassFileWriter;->add(ILjava/lang/String;)V

    .line 787
    invoke-virtual {p0, v4}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 788
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    .line 789
    .local v4, "typeName":Ljava/lang/String;
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    sparse-switch v5, :sswitch_data_0

    goto :goto_0

    .line 799
    :sswitch_0
    const/16 v5, 0x16

    invoke-virtual {p0, v5, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 800
    const/16 v5, 0x8a

    invoke-virtual {p0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 801
    const/4 v0, 0x2

    .line 802
    goto :goto_0

    .line 805
    :sswitch_1
    const/16 v5, 0x17

    invoke-virtual {p0, v5, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 806
    const/16 v5, 0x8d

    invoke-virtual {p0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 807
    goto :goto_0

    .line 809
    :sswitch_2
    const/16 v5, 0x18

    invoke-virtual {p0, v5, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 810
    const/4 v0, 0x2

    goto :goto_0

    .line 794
    :sswitch_3
    invoke-virtual {p0, v6, p1}, Lorg/mozilla/classfile/ClassFileWriter;->add(II)V

    .line 795
    const/16 v5, 0x87

    invoke-virtual {p0, v5}, Lorg/mozilla/classfile/ClassFileWriter;->add(I)V

    .line 796
    nop

    .line 813
    :goto_0
    const-string v5, "(D)V"

    invoke-virtual {p0, v3, v1, v2, v5}, Lorg/mozilla/classfile/ClassFileWriter;->addInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 815
    .end local v4    # "typeName":Ljava/lang/String;
    :goto_1
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_3
        0x64 -> :sswitch_2
        0x66 -> :sswitch_1
        0x69 -> :sswitch_3
        0x6c -> :sswitch_0
        0x73 -> :sswitch_3
    .end sparse-switch
.end method

.method private static getAdapterClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;[Ljava/lang/Class;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Class;
    .locals 8
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/mozilla/javascript/Scriptable;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 303
    .local p1, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local p2, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-static {p0}, Lorg/mozilla/javascript/ClassCache;->get(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ClassCache;

    move-result-object v0

    .line 304
    .local v0, "cache":Lorg/mozilla/javascript/ClassCache;
    invoke-virtual {v0}, Lorg/mozilla/javascript/ClassCache;->getInterfaceAdapterCacheMap()Ljava/util/Map;

    move-result-object v1

    .line 306
    .local v1, "generated":Ljava/util/Map;, "Ljava/util/Map<Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;Ljava/lang/Class<*>;>;"
    invoke-static {p3}, Lorg/mozilla/javascript/JavaAdapter;->getObjectFunctionNames(Lorg/mozilla/javascript/Scriptable;)Ljava/util/Map;

    move-result-object v2

    .line 308
    .local v2, "names":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    new-instance v3, Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;

    invoke-direct {v3, p1, p2, v2}, Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;-><init>(Ljava/lang/Class;[Ljava/lang/Class;Ljava/util/Map;)V

    .line 309
    .local v3, "sig":Lorg/mozilla/javascript/JavaAdapter$JavaAdapterSignature;
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Class;

    .line 310
    .local v4, "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-nez v4, :cond_0

    .line 311
    invoke-virtual {v0}, Lorg/mozilla/javascript/ClassCache;->newClassSerialNumber()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "adapter"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 312
    .local v5, "adapterName":Ljava/lang/String;
    const/4 v6, 0x0

    invoke-static {v2, v5, p1, p2, v6}, Lorg/mozilla/javascript/JavaAdapter;->createAdapterCode(Ljava/util/Map;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;Ljava/lang/String;)[B

    move-result-object v6

    .line 314
    .local v6, "code":[B
    invoke-static {v5, v6}, Lorg/mozilla/javascript/JavaAdapter;->loadAdapterClass(Ljava/lang/String;[B)Ljava/lang/Class;

    move-result-object v4

    .line 315
    invoke-virtual {v0}, Lorg/mozilla/javascript/ClassCache;->isCachingEnabled()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 316
    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    .end local v5    # "adapterName":Ljava/lang/String;
    .end local v6    # "code":[B
    :cond_0
    return-object v4
.end method

.method public static getAdapterSelf(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "adapter"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 111
    .local p0, "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string/jumbo v0, "self"

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 112
    .local v0, "self":Ljava/lang/reflect/Field;
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method static getArgsToConvert([Ljava/lang/Class;)[I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)[I"
        }
    .end annotation

    .line 1119
    .local p0, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    .line 1120
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-eq v1, v2, :cond_1

    .line 1121
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/Class;->isPrimitive()Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 1120
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1123
    .end local v1    # "i":I
    :cond_1
    if-nez v0, :cond_2

    const/4 v1, 0x0

    return-object v1

    .line 1124
    :cond_2
    new-array v1, v0, [I

    .line 1125
    .local v1, "array":[I
    const/4 v0, 0x0

    .line 1126
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    array-length v3, p0

    if-eq v2, v3, :cond_4

    .line 1127
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/Class;->isPrimitive()Z

    move-result v3

    if-nez v3, :cond_3

    add-int/lit8 v3, v0, 0x1

    .end local v0    # "count":I
    .local v3, "count":I
    aput v2, v1, v0

    move v0, v3

    .line 1126
    .end local v3    # "count":I
    .restart local v0    # "count":I
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1129
    .end local v2    # "i":I
    :cond_4
    return-object v1
.end method

.method public static getFunction(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Function;
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "functionName"    # Ljava/lang/String;

    .line 512
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 513
    .local v0, "x":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    .line 519
    const/4 v1, 0x0

    return-object v1

    .line 521
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/Function;

    if-eqz v1, :cond_1

    .line 523
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Function;

    return-object v1

    .line 521
    :cond_1
    invoke-static {v0, p1}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method private static getMethodSignature(Ljava/lang/reflect/Method;[Ljava/lang/Class;)Ljava/lang/String;
    .locals 2
    .param p0, "method"    # Ljava/lang/reflect/Method;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/reflect/Method;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1074
    .local p1, "argTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1075
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v1

    invoke-static {p1, v1, v0}, Lorg/mozilla/javascript/JavaAdapter;->appendMethodSignature([Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/StringBuilder;)I

    .line 1076
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static getObjectFunctionNames(Lorg/mozilla/javascript/Scriptable;)Ljava/util/Map;
    .locals 8
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 283
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getPropertyIds(Lorg/mozilla/javascript/Scriptable;)[Ljava/lang/Object;

    move-result-object v0

    .line 284
    .local v0, "ids":[Ljava/lang/Object;
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 285
    .local v1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-eq v2, v3, :cond_3

    .line 286
    aget-object v3, v0, v2

    instance-of v3, v3, Ljava/lang/String;

    if-nez v3, :cond_0

    goto :goto_1

    .line 287
    :cond_0
    aget-object v3, v0, v2

    check-cast v3, Ljava/lang/String;

    .line 288
    .local v3, "id":Ljava/lang/String;
    invoke-static {p0, v3}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 289
    .local v4, "value":Ljava/lang/Object;
    instance-of v5, v4, Lorg/mozilla/javascript/Function;

    if-eqz v5, :cond_2

    .line 290
    move-object v5, v4

    check-cast v5, Lorg/mozilla/javascript/Function;

    .line 291
    .local v5, "f":Lorg/mozilla/javascript/Function;
    const-string v6, "length"

    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v6

    .line 292
    .local v6, "length":I
    if-gez v6, :cond_1

    .line 293
    const/4 v6, 0x0

    .line 295
    :cond_1
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v3, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    .end local v3    # "id":Ljava/lang/String;
    .end local v4    # "value":Ljava/lang/Object;
    .end local v5    # "f":Lorg/mozilla/javascript/Function;
    .end local v6    # "length":I
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 298
    .end local v2    # "i":I
    :cond_3
    return-object v1
.end method

.method static getOverridableMethods(Ljava/lang/Class;)[Ljava/lang/reflect/Method;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)[",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 451
    .local p0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 452
    .local v0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/reflect/Method;>;"
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 457
    .local v1, "skip":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    move-object v2, p0

    .local v2, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_0
    if-eqz v2, :cond_0

    .line 458
    invoke-static {v2, v0, v1}, Lorg/mozilla/javascript/JavaAdapter;->appendOverridableMethods(Ljava/lang/Class;Ljava/util/List;Ljava/util/Set;)V

    .line 457
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_0

    .line 460
    .end local v2    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_0
    move-object v2, p0

    .restart local v2    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_1
    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 461
    invoke-virtual {v2}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v4

    array-length v5, v4

    :goto_2
    if-ge v3, v5, :cond_1

    aget-object v6, v4, v3

    .local v6, "intf":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {v6, v0, v1}, Lorg/mozilla/javascript/JavaAdapter;->appendOverridableMethods(Ljava/lang/Class;Ljava/util/List;Ljava/util/Set;)V

    .end local v6    # "intf":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 460
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    goto :goto_1

    .line 463
    .end local v2    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_2
    new-array v2, v3, [Ljava/lang/reflect/Method;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/reflect/Method;

    return-object v2
.end method

.method public static init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z

    .line 72
    new-instance v0, Lorg/mozilla/javascript/JavaAdapter;

    invoke-direct {v0}, Lorg/mozilla/javascript/JavaAdapter;-><init>()V

    move-object v2, v0

    .line 73
    .local v2, "obj":Lorg/mozilla/javascript/JavaAdapter;
    new-instance v1, Lorg/mozilla/javascript/IdFunctionObject;

    sget-object v3, Lorg/mozilla/javascript/JavaAdapter;->FTAG:Ljava/lang/Object;

    const-string v5, "JavaAdapter"

    const/4 v6, 0x1

    const/4 v4, 0x1

    move-object v7, p1

    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .local v7, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-direct/range {v1 .. v7}, Lorg/mozilla/javascript/IdFunctionObject;-><init>(Lorg/mozilla/javascript/IdFunctionCall;Ljava/lang/Object;ILjava/lang/String;ILorg/mozilla/javascript/Scriptable;)V

    .line 75
    .local v1, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Lorg/mozilla/javascript/IdFunctionObject;->markAsConstructor(Lorg/mozilla/javascript/Scriptable;)V

    .line 76
    if-eqz p2, :cond_0

    .line 77
    invoke-virtual {v1}, Lorg/mozilla/javascript/IdFunctionObject;->sealObject()V

    .line 79
    :cond_0
    invoke-virtual {v1}, Lorg/mozilla/javascript/IdFunctionObject;->exportAsScopeProperty()V

    .line 80
    return-void
.end method

.method static js_createAdapter(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 116
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    array-length v3, v2

    .line 117
    .local v3, "N":I
    const/4 v0, 0x0

    if-eqz v3, :cond_b

    .line 128
    const/4 v4, 0x0

    .local v4, "classCount":I
    :goto_0
    add-int/lit8 v5, v3, -0x1

    if-ge v4, v5, :cond_2

    .line 129
    aget-object v5, v2, v4

    .line 134
    .local v5, "arg":Ljava/lang/Object;
    instance-of v6, v5, Lorg/mozilla/javascript/NativeObject;

    if-eqz v6, :cond_0

    .line 135
    goto :goto_1

    .line 137
    :cond_0
    instance-of v6, v5, Lorg/mozilla/javascript/NativeJavaClass;

    if-eqz v6, :cond_1

    .line 128
    .end local v5    # "arg":Ljava/lang/Object;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 138
    .restart local v5    # "arg":Ljava/lang/Object;
    :cond_1
    nop

    .line 140
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 138
    const-string v6, "msg.not.java.class.arg"

    invoke-static {v6, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 144
    .end local v5    # "arg":Ljava/lang/Object;
    :cond_2
    :goto_1
    const/4 v5, 0x0

    .line 145
    .local v5, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-array v6, v4, [Ljava/lang/Class;

    .line 146
    .local v6, "intfs":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v7, 0x0

    .line 147
    .local v7, "interfaceCount":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2
    if-ge v8, v4, :cond_5

    .line 148
    aget-object v9, v2, v8

    check-cast v9, Lorg/mozilla/javascript/NativeJavaClass;

    invoke-virtual {v9}, Lorg/mozilla/javascript/NativeJavaClass;->getClassObject()Ljava/lang/Class;

    move-result-object v9

    .line 149
    .local v9, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v9}, Ljava/lang/Class;->isInterface()Z

    move-result v10

    if-nez v10, :cond_4

    .line 150
    if-nez v5, :cond_3

    .line 154
    move-object v5, v9

    goto :goto_3

    .line 151
    :cond_3
    nop

    .line 152
    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v10

    filled-new-array {v0, v10}, [Ljava/lang/Object;

    move-result-object v0

    .line 151
    const-string v10, "msg.only.one.super"

    invoke-static {v10, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 156
    :cond_4
    add-int/lit8 v10, v7, 0x1

    .end local v7    # "interfaceCount":I
    .local v10, "interfaceCount":I
    aput-object v9, v6, v7

    move v7, v10

    .line 147
    .end local v9    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v10    # "interfaceCount":I
    .restart local v7    # "interfaceCount":I
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 160
    .end local v8    # "i":I
    :cond_5
    if-nez v5, :cond_6

    .line 161
    sget-object v5, Lorg/mozilla/javascript/ScriptRuntime;->ObjectClass:Ljava/lang/Class;

    .line 164
    :cond_6
    new-array v8, v7, [Ljava/lang/Class;

    .line 165
    .local v8, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-static {v6, v0, v8, v0, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 167
    aget-object v9, v2, v4

    invoke-static {v9}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v9

    .line 169
    .local v9, "obj":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v1, v5, v8, v9}, Lorg/mozilla/javascript/JavaAdapter;->getAdapterClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;[Ljava/lang/Class;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Class;

    move-result-object v10

    .line 172
    .local v10, "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sub-int v11, v3, v4

    const/4 v12, 0x1

    sub-int/2addr v11, v12

    .line 174
    .local v11, "argsCount":I
    if-lez v11, :cond_8

    .line 178
    add-int/lit8 v13, v11, 0x2

    :try_start_0
    new-array v13, v13, [Ljava/lang/Object;

    .line 179
    .local v13, "ctorArgs":[Ljava/lang/Object;
    aput-object v9, v13, v0

    .line 180
    invoke-virtual/range {p0 .. p0}, Lorg/mozilla/javascript/Context;->getFactory()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v0

    aput-object v0, v13, v12

    .line 181
    add-int/lit8 v0, v4, 0x1

    const/4 v14, 0x2

    invoke-static {v2, v0, v13, v14, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 183
    new-instance v0, Lorg/mozilla/javascript/NativeJavaClass;

    invoke-direct {v0, v1, v10, v12}, Lorg/mozilla/javascript/NativeJavaClass;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)V

    .line 184
    .local v0, "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    iget-object v12, v0, Lorg/mozilla/javascript/NativeJavaClass;->members:Lorg/mozilla/javascript/JavaMembers;

    iget-object v12, v12, Lorg/mozilla/javascript/JavaMembers;->ctors:Lorg/mozilla/javascript/NativeJavaMethod;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 185
    .local v12, "ctors":Lorg/mozilla/javascript/NativeJavaMethod;
    move-object/from16 v14, p0

    :try_start_1
    invoke-virtual {v12, v14, v13}, Lorg/mozilla/javascript/NativeJavaMethod;->findCachedFunction(Lorg/mozilla/javascript/Context;[Ljava/lang/Object;)I

    move-result v15
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 186
    .local v15, "index":I
    if-ltz v15, :cond_7

    .line 193
    move-object/from16 v16, v0

    .end local v0    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .local v16, "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    :try_start_2
    iget-object v0, v12, Lorg/mozilla/javascript/NativeJavaMethod;->methods:[Lorg/mozilla/javascript/MemberBox;

    aget-object v0, v0, v15

    invoke-static {v13, v0}, Lorg/mozilla/javascript/NativeJavaClass;->constructInternal([Ljava/lang/Object;Lorg/mozilla/javascript/MemberBox;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 194
    .end local v12    # "ctors":Lorg/mozilla/javascript/NativeJavaMethod;
    .end local v13    # "ctorArgs":[Ljava/lang/Object;
    .end local v15    # "index":I
    .end local v16    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .local v0, "adapter":Ljava/lang/Object;
    move/from16 v17, v3

    goto :goto_5

    .line 214
    .end local v0    # "adapter":Ljava/lang/Object;
    :catch_0
    move-exception v0

    move/from16 v17, v3

    goto :goto_6

    .line 187
    .local v0, "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .restart local v12    # "ctors":Lorg/mozilla/javascript/NativeJavaMethod;
    .restart local v13    # "ctorArgs":[Ljava/lang/Object;
    .restart local v15    # "index":I
    :cond_7
    move-object/from16 v16, v0

    .end local v0    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .restart local v16    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    :try_start_3
    invoke-static {v2}, Lorg/mozilla/javascript/NativeJavaMethod;->scriptSignature([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 188
    .local v0, "sig":Ljava/lang/String;
    const-string v2, "msg.no.java.ctor"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 189
    move/from16 v17, v3

    .end local v3    # "N":I
    .local v17, "N":I
    :try_start_4
    invoke-virtual {v10}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v3

    .line 188
    invoke-static {v2, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    .end local v4    # "classCount":I
    .end local v5    # "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v6    # "intfs":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v7    # "interfaceCount":I
    .end local v8    # "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v9    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v10    # "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v11    # "argsCount":I
    .end local v17    # "N":I
    .end local p0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p2    # "args":[Ljava/lang/Object;
    throw v2

    .line 214
    .end local v0    # "sig":Ljava/lang/String;
    .end local v12    # "ctors":Lorg/mozilla/javascript/NativeJavaMethod;
    .end local v13    # "ctorArgs":[Ljava/lang/Object;
    .end local v15    # "index":I
    .end local v16    # "classWrapper":Lorg/mozilla/javascript/NativeJavaClass;
    .restart local v3    # "N":I
    .restart local v4    # "classCount":I
    .restart local v5    # "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v6    # "intfs":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v7    # "interfaceCount":I
    .restart local v8    # "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .restart local v9    # "obj":Lorg/mozilla/javascript/Scriptable;
    .restart local v10    # "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local v11    # "argsCount":I
    .restart local p0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p2    # "args":[Ljava/lang/Object;
    :catch_1
    move-exception v0

    goto :goto_4

    :catch_2
    move-exception v0

    move-object/from16 v14, p0

    :goto_4
    move/from16 v17, v3

    .end local v3    # "N":I
    .restart local v17    # "N":I
    goto :goto_6

    .line 195
    .end local v17    # "N":I
    .restart local v3    # "N":I
    :cond_8
    move-object/from16 v14, p0

    move/from16 v17, v3

    .end local v3    # "N":I
    .restart local v17    # "N":I
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->ContextFactoryClass:Ljava/lang/Class;

    filled-new-array {v0, v2}, [Ljava/lang/Class;

    move-result-object v0

    .line 198
    .local v0, "ctorParms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    invoke-virtual {v14}, Lorg/mozilla/javascript/Context;->getFactory()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v2

    filled-new-array {v9, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 199
    .local v2, "ctorArgs":[Ljava/lang/Object;
    invoke-virtual {v10, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    .line 202
    .end local v2    # "ctorArgs":[Ljava/lang/Object;
    .local v0, "adapter":Ljava/lang/Object;
    :goto_5
    invoke-static {v10, v0}, Lorg/mozilla/javascript/JavaAdapter;->getAdapterSelf(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 204
    .local v2, "self":Ljava/lang/Object;
    instance-of v3, v2, Lorg/mozilla/javascript/Wrapper;

    if-eqz v3, :cond_a

    .line 205
    move-object v3, v2

    check-cast v3, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v3}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v3

    .line 206
    .local v3, "unwrapped":Ljava/lang/Object;
    instance-of v12, v3, Lorg/mozilla/javascript/Scriptable;

    if-eqz v12, :cond_a

    .line 207
    instance-of v12, v3, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v12, :cond_9

    .line 208
    move-object v12, v3

    check-cast v12, Lorg/mozilla/javascript/ScriptableObject;

    invoke-static {v12, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setObjectProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 210
    :cond_9
    return-object v3

    .line 213
    .end local v3    # "unwrapped":Ljava/lang/Object;
    :cond_a
    return-object v2

    .line 214
    .end local v0    # "adapter":Ljava/lang/Object;
    .end local v2    # "self":Ljava/lang/Object;
    :catch_3
    move-exception v0

    .line 215
    .local v0, "ex":Ljava/lang/Exception;
    :goto_6
    invoke-static {v0}, Lorg/mozilla/javascript/Context;->throwAsScriptRuntimeEx(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 118
    .end local v0    # "ex":Ljava/lang/Exception;
    .end local v4    # "classCount":I
    .end local v5    # "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v6    # "intfs":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v7    # "interfaceCount":I
    .end local v8    # "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v9    # "obj":Lorg/mozilla/javascript/Scriptable;
    .end local v10    # "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v11    # "argsCount":I
    .end local v17    # "N":I
    .local v3, "N":I
    :cond_b
    const-string v2, "msg.adapter.zero.args"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method static synthetic lambda$callMethod$0(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;JLorg/mozilla/javascript/Context;)Ljava/lang/Object;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/Function;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "argsToWrap"    # J
    .param p6, "cx2"    # Lorg/mozilla/javascript/Context;

    .line 553
    move-object v1, p1

    move-object p1, p0

    move-object p0, p6

    move-wide p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, v1

    .end local p6    # "cx2":Lorg/mozilla/javascript/Context;
    .local p0, "cx2":Lorg/mozilla/javascript/Context;
    .local p1, "scope":Lorg/mozilla/javascript/Scriptable;
    .local p2, "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local p3, "f":Lorg/mozilla/javascript/Function;
    .local p4, "args":[Ljava/lang/Object;
    .local p5, "argsToWrap":J
    invoke-static/range {p0 .. p6}, Lorg/mozilla/javascript/JavaAdapter;->doCall(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Function;[Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$runScript$1(Lorg/mozilla/javascript/Script;Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 1
    .param p0, "script"    # Lorg/mozilla/javascript/Script;
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 579
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptRuntime;->getGlobal(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    .line 580
    .local v0, "global":Lorg/mozilla/javascript/ScriptableObject;
    invoke-interface {p0, p1, v0}, Lorg/mozilla/javascript/Script;->exec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    .line 581
    return-object v0
.end method

.method static loadAdapterClass(Ljava/lang/String;[B)Ljava/lang/Class;
    .locals 4
    .param p0, "className"    # Ljava/lang/String;
    .param p1, "classBytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B)",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 490
    invoke-static {}, Lorg/mozilla/javascript/SecurityController;->getStaticSecurityDomainClass()Ljava/lang/Class;

    move-result-object v0

    .line 491
    .local v0, "domainClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v1, Ljava/security/CodeSource;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    const-class v1, Ljava/security/ProtectionDomain;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 503
    :cond_0
    const/4 v1, 0x0

    .local v1, "staticDomain":Ljava/lang/Object;
    goto :goto_3

    .line 493
    .end local v1    # "staticDomain":Ljava/lang/Object;
    :cond_1
    :goto_0
    invoke-static {}, Lorg/mozilla/javascript/SecurityUtilities;->getScriptProtectionDomain()Ljava/security/ProtectionDomain;

    move-result-object v1

    .line 494
    .local v1, "protectionDomain":Ljava/security/ProtectionDomain;
    if-nez v1, :cond_2

    .line 495
    const-class v3, Lorg/mozilla/javascript/JavaAdapter;

    invoke-virtual {v3}, Ljava/lang/Class;->getProtectionDomain()Ljava/security/ProtectionDomain;

    move-result-object v1

    .line 497
    :cond_2
    const-class v3, Ljava/security/CodeSource;

    if-ne v0, v3, :cond_4

    .line 498
    if-nez v1, :cond_3

    move-object v3, v2

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Ljava/security/ProtectionDomain;->getCodeSource()Ljava/security/CodeSource;

    move-result-object v3

    :goto_1
    move-object v1, v3

    .local v3, "staticDomain":Ljava/lang/Object;
    goto :goto_2

    .line 500
    .end local v3    # "staticDomain":Ljava/lang/Object;
    :cond_4
    move-object v3, v1

    .line 502
    .local v1, "staticDomain":Ljava/lang/Object;
    :goto_2
    nop

    .line 505
    :goto_3
    invoke-static {v2, v1}, Lorg/mozilla/javascript/SecurityController;->createLoader(Ljava/lang/ClassLoader;Ljava/lang/Object;)Lorg/mozilla/javascript/GeneratedClassLoader;

    move-result-object v2

    .line 506
    .local v2, "loader":Lorg/mozilla/javascript/GeneratedClassLoader;
    invoke-interface {v2, p0, p1}, Lorg/mozilla/javascript/GeneratedClassLoader;->defineClass(Ljava/lang/String;[B)Ljava/lang/Class;

    move-result-object v3

    .line 507
    .local v3, "result":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-interface {v2, v3}, Lorg/mozilla/javascript/GeneratedClassLoader;->linkClass(Ljava/lang/Class;)V

    .line 508
    return-object v3
.end method

.method public static readAdapterObject(Lorg/mozilla/javascript/Scriptable;Ljava/io/ObjectInputStream;)Ljava/lang/Object;
    .locals 11
    .param p0, "self"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "in"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 246
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 247
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_0

    .line 248
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getFactory()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v1

    .local v1, "factory":Lorg/mozilla/javascript/ContextFactory;
    goto :goto_0

    .line 250
    .end local v1    # "factory":Lorg/mozilla/javascript/ContextFactory;
    :cond_0
    const/4 v1, 0x0

    .line 253
    .restart local v1    # "factory":Lorg/mozilla/javascript/ContextFactory;
    :goto_0
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 255
    .local v2, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 256
    .local v3, "interfaceNames":[Ljava/lang/String;
    array-length v4, v3

    new-array v4, v4, [Ljava/lang/Class;

    .line 258
    .local v4, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    array-length v6, v3

    if-ge v5, v6, :cond_1

    .line 259
    aget-object v6, v3, v5

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v4, v5

    .line 258
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 261
    .end local v5    # "i":I
    :cond_1
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/Scriptable;

    .line 263
    .local v5, "delegee":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v2, v4, v5}, Lorg/mozilla/javascript/JavaAdapter;->getAdapterClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;[Ljava/lang/Class;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Class;

    move-result-object v6

    .line 265
    .local v6, "adapterClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ContextFactoryClass:Ljava/lang/Class;

    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    sget-object v9, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    filled-new-array {v7, v8, v9}, [Ljava/lang/Class;

    move-result-object v7

    .line 270
    .local v7, "ctorParms":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    filled-new-array {v1, v5, p0}, [Ljava/lang/Object;

    move-result-object v8

    .line 272
    .local v8, "ctorArgs":[Ljava/lang/Object;
    :try_start_0
    invoke-virtual {v6, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v9

    .line 276
    :catch_0
    move-exception v9

    goto :goto_3

    .line 275
    :catch_1
    move-exception v9

    goto :goto_2

    .line 274
    :catch_2
    move-exception v9

    goto :goto_2

    .line 273
    :catch_3
    move-exception v9

    .line 277
    :goto_2
    nop

    .line 279
    :goto_3
    new-instance v9, Ljava/lang/ClassNotFoundException;

    const-string v10, "adapter"

    invoke-direct {v9, v10}, Ljava/lang/ClassNotFoundException;-><init>(Ljava/lang/String;)V

    throw v9
.end method

.method public static runScript(Lorg/mozilla/javascript/Script;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "script"    # Lorg/mozilla/javascript/Script;

    .line 576
    invoke-static {}, Lorg/mozilla/javascript/ContextFactory;->getGlobal()Lorg/mozilla/javascript/ContextFactory;

    move-result-object v0

    new-instance v1, Lorg/mozilla/javascript/JavaAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/mozilla/javascript/JavaAdapter$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/javascript/Script;)V

    .line 577
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/ContextFactory;->call(Lorg/mozilla/javascript/ContextAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    .line 576
    return-object v0
.end method

.method public static writeAdapterObject(Ljava/lang/Object;Ljava/io/ObjectOutputStream;)V
    .locals 5
    .param p0, "javaObject"    # Ljava/lang/Object;
    .param p1, "out"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 223
    .local v0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 225
    invoke-virtual {v0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v1

    .line 226
    .local v1, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v2, v1

    new-array v2, v2, [Ljava/lang/String;

    .line 228
    .local v2, "interfaceNames":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_0

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 230
    .end local v3    # "i":I
    :cond_0
    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 233
    :try_start_0
    const-string v3, "delegee"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 234
    .local v3, "delegee":Ljava/lang/Object;
    invoke-virtual {p1, v3}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    .line 235
    return-void

    .line 237
    .end local v3    # "delegee":Ljava/lang/Object;
    :catch_0
    move-exception v3

    goto :goto_1

    .line 236
    :catch_1
    move-exception v3

    .line 238
    nop

    .line 239
    :goto_1
    new-instance v3, Ljava/io/IOException;

    invoke-direct {v3}, Ljava/io/IOException;-><init>()V

    throw v3
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 85
    sget-object v0, Lorg/mozilla/javascript/JavaAdapter;->FTAG:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 86
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 87
    invoke-static {p2, p3, p5}, Lorg/mozilla/javascript/JavaAdapter;->js_createAdapter(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 90
    :cond_0
    invoke-virtual {p1}, Lorg/mozilla/javascript/IdFunctionObject;->unknown()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method
