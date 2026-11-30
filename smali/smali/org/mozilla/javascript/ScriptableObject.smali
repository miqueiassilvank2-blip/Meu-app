.class public abstract Lorg/mozilla/javascript/ScriptableObject;
.super Ljava/lang/Object;
.source "ScriptableObject.java"

# interfaces
.implements Lorg/mozilla/javascript/Scriptable;
.implements Lorg/mozilla/javascript/SymbolScriptable;
.implements Ljava/io/Serializable;
.implements Lorg/mozilla/javascript/debug/DebuggableObject;
.implements Lorg/mozilla/javascript/ConstProperties;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/ScriptableObject$KeyComparator;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final CONST:I = 0xd

.field public static final DONTENUM:I = 0x2

.field public static final EMPTY:I = 0x0

.field private static final GET_ARRAY_LENGTH:Ljava/lang/reflect/Method;

.field private static final KEY_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final PERMANENT:I = 0x4

.field public static final READONLY:I = 0x1

.field public static final UNINITIALIZED_CONST:I = 0x8

.field private static final serialVersionUID:J = 0x2745afa870ac78baL


# instance fields
.field private volatile associatedValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private transient externalData:Lorg/mozilla/javascript/ExternalArrayData;

.field private isExtensible:Z

.field private isSealed:Z

.field private parentScopeObject:Lorg/mozilla/javascript/Scriptable;

.field private prototypeObject:Lorg/mozilla/javascript/Scriptable;

.field private transient slotMap:Lorg/mozilla/javascript/SlotMapContainer;


# direct methods
.method public static synthetic $r8$lambda$31enpCNkurTJWc0H1caZ5papj60(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/LazyLoadSlot;
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->ensureLazySlot(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/LazyLoadSlot;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$bVwXm06I-oUl8oz4NzZsyJeH7H0(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/LambdaSlot;
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->ensureLambdaSlot(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/LambdaSlot;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vCvVqUVZzJPif_KVp5s7jMPVKXM(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/AccessorSlot;
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->ensureAccessorSlot(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/AccessorSlot;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vTFWkWll-7dmwS2WNvxwnOZt2_o(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/Slot;
    .locals 0

    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->checkSlotRemoval(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/Slot;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 54
    nop

    .line 130
    :try_start_0
    const-class v0, Lorg/mozilla/javascript/ScriptableObject;

    const-string v1, "getExternalArrayLength"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/ScriptableObject;->GET_ARRAY_LENGTH:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 133
    nop

    .line 2971
    new-instance v0, Lorg/mozilla/javascript/ScriptableObject$KeyComparator;

    invoke-direct {v0}, Lorg/mozilla/javascript/ScriptableObject$KeyComparator;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/ScriptableObject;->KEY_COMPARATOR:Ljava/util/Comparator;

    return-void

    .line 131
    :catch_0
    move-exception v0

    .line 132
    .local v0, "nsm":Ljava/lang/NoSuchMethodException;
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor <init>()V
    .locals 1

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    .line 124
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    .line 169
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->createSlotMap(I)Lorg/mozilla/javascript/SlotMapContainer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    .line 170
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "prototype"    # Lorg/mozilla/javascript/Scriptable;

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    .line 124
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    .line 173
    if-eqz p1, :cond_0

    .line 175
    iput-object p1, p0, Lorg/mozilla/javascript/ScriptableObject;->parentScopeObject:Lorg/mozilla/javascript/Scriptable;

    .line 176
    iput-object p2, p0, Lorg/mozilla/javascript/ScriptableObject;->prototypeObject:Lorg/mozilla/javascript/Scriptable;

    .line 177
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->createSlotMap(I)Lorg/mozilla/javascript/SlotMapContainer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    .line 178
    return-void

    .line 173
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method static buildClassCtor(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Lorg/mozilla/javascript/BaseFunction;
    .locals 39
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z
    .param p3, "mapInheritance"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "TT;>;ZZ)",
            "Lorg/mozilla/javascript/BaseFunction;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 1049
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    invoke-static/range {p1 .. p1}, Lorg/mozilla/javascript/FunctionObject;->getMethodList(Ljava/lang/Class;)[Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1050
    .local v3, "methods":[Ljava/lang/reflect/Method;
    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ge v6, v4, :cond_4

    aget-object v11, v3, v6

    .line 1051
    .local v11, "method":Ljava/lang/reflect/Method;
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "init"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_0

    goto :goto_2

    .line 1052
    :cond_0
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v12

    .line 1053
    .local v12, "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v13, v12

    if-ne v13, v7, :cond_2

    aget-object v7, v12, v5

    sget-object v13, Lorg/mozilla/javascript/ScriptRuntime;->ContextClass:Ljava/lang/Class;

    if-ne v7, v13, :cond_2

    aget-object v7, v12, v10

    sget-object v13, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-ne v7, v13, :cond_2

    aget-object v7, v12, v8

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_2

    .line 1057
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1058
    nop

    .line 1059
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v4

    if-eqz v1, :cond_1

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_1
    filled-new-array {v4, v0, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 1061
    .local v4, "args":[Ljava/lang/Object;
    invoke-virtual {v11, v9, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1062
    return-object v9

    .line 1064
    .end local v4    # "args":[Ljava/lang/Object;
    :cond_2
    array-length v7, v12

    if-ne v7, v10, :cond_3

    aget-object v7, v12, v5

    sget-object v8, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-ne v7, v8, :cond_3

    .line 1066
    invoke-virtual {v11}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1067
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    .line 1068
    .restart local v4    # "args":[Ljava/lang/Object;
    invoke-virtual {v11, v9, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1069
    return-object v9

    .line 1050
    .end local v4    # "args":[Ljava/lang/Object;
    .end local v11    # "method":Ljava/lang/reflect/Method;
    .end local v12    # "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_3
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1076
    :cond_4
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 1077
    .local v4, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    const/4 v6, 0x0

    .line 1078
    .local v6, "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    array-length v11, v4

    move v12, v5

    :goto_3
    if-ge v12, v11, :cond_6

    aget-object v13, v4, v12

    .line 1079
    .local v13, "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    invoke-virtual {v13}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v14

    array-length v14, v14

    if-nez v14, :cond_5

    .line 1080
    move-object v6, v13

    .line 1081
    goto :goto_4

    .line 1078
    .end local v13    # "constructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    :cond_5
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 1084
    :cond_6
    :goto_4
    if-eqz v6, :cond_32

    .line 1088
    sget-object v11, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-virtual {v6, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/mozilla/javascript/Scriptable;

    .line 1089
    .local v11, "proto":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v11}, Lorg/mozilla/javascript/Scriptable;->getClassName()Ljava/lang/String;

    move-result-object v12

    .line 1092
    .local v12, "className":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v13

    invoke-static {v13, v12}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .line 1093
    .local v13, "existing":Ljava/lang/Object;
    instance-of v14, v13, Lorg/mozilla/javascript/BaseFunction;

    if-eqz v14, :cond_8

    .line 1094
    move-object v14, v13

    check-cast v14, Lorg/mozilla/javascript/BaseFunction;

    invoke-virtual {v14}, Lorg/mozilla/javascript/BaseFunction;->getPrototypeProperty()Ljava/lang/Object;

    move-result-object v14

    .line 1095
    .local v14, "existingProto":Ljava/lang/Object;
    if-eqz v14, :cond_7

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    move/from16 v16, v5

    move-object/from16 v5, p1

    invoke-virtual {v5, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    .line 1096
    move-object v7, v13

    check-cast v7, Lorg/mozilla/javascript/BaseFunction;

    return-object v7

    .line 1095
    :cond_7
    move/from16 v16, v5

    move-object/from16 v5, p1

    goto :goto_5

    .line 1093
    .end local v14    # "existingProto":Ljava/lang/Object;
    :cond_8
    move/from16 v16, v5

    move-object/from16 v5, p1

    .line 1102
    :cond_9
    :goto_5
    const/4 v14, 0x0

    .line 1103
    .local v14, "superProto":Lorg/mozilla/javascript/Scriptable;
    if-eqz v2, :cond_a

    .line 1104
    invoke-virtual {v5}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v15

    .line 1105
    .local v15, "superClass":Ljava/lang/Class;, "Ljava/lang/Class<-TT;>;"
    sget-object v9, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    invoke-virtual {v9, v15}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v9

    if-eqz v9, :cond_a

    .line 1106
    invoke-virtual {v15}, Ljava/lang/Class;->getModifiers()I

    move-result v9

    invoke-static {v9}, Ljava/lang/reflect/Modifier;->isAbstract(I)Z

    move-result v9

    if-nez v9, :cond_a

    .line 1107
    invoke-static {v15}, Lorg/mozilla/javascript/ScriptableObject;->extendsScriptable(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v9

    .line 1108
    .local v9, "superScriptable":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/javascript/Scriptable;>;"
    nop

    .line 1109
    invoke-static {v0, v9, v1, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Ljava/lang/String;

    move-result-object v7

    .line 1111
    .local v7, "name":Ljava/lang/String;
    if-eqz v7, :cond_a

    .line 1112
    invoke-static {v0, v7}, Lorg/mozilla/javascript/ScriptableObject;->getClassPrototype(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v14

    .line 1116
    .end local v7    # "name":Ljava/lang/String;
    .end local v9    # "superScriptable":Ljava/lang/Class;, "Ljava/lang/Class<+Lorg/mozilla/javascript/Scriptable;>;"
    .end local v15    # "superClass":Ljava/lang/Class;, "Ljava/lang/Class<-TT;>;"
    :cond_a
    if-nez v14, :cond_b

    .line 1117
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v14

    .line 1119
    :cond_b
    invoke-interface {v11, v14}, Lorg/mozilla/javascript/Scriptable;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 1124
    const-string v7, "jsFunction_"

    .line 1125
    .local v7, "functionPrefix":Ljava/lang/String;
    const-string v9, "jsStaticFunction_"

    .line 1126
    .local v9, "staticFunctionPrefix":Ljava/lang/String;
    const-string v15, "jsGet_"

    .line 1127
    .local v15, "getterPrefix":Ljava/lang/String;
    const-string v17, "jsSet_"

    .line 1128
    .local v17, "setterPrefix":Ljava/lang/String;
    const-string v18, "jsConstructor"

    .line 1130
    .local v18, "ctorName":Ljava/lang/String;
    const-class v8, Lorg/mozilla/javascript/annotations/JSConstructor;

    invoke-static {v3, v8}, Lorg/mozilla/javascript/ScriptableObject;->findAnnotatedMember([Ljava/lang/reflect/AccessibleObject;Ljava/lang/Class;)Ljava/lang/reflect/Member;

    move-result-object v8

    .line 1131
    .local v8, "ctorMember":Ljava/lang/reflect/Member;
    if-nez v8, :cond_c

    .line 1132
    const-class v10, Lorg/mozilla/javascript/annotations/JSConstructor;

    invoke-static {v4, v10}, Lorg/mozilla/javascript/ScriptableObject;->findAnnotatedMember([Ljava/lang/reflect/AccessibleObject;Ljava/lang/Class;)Ljava/lang/reflect/Member;

    move-result-object v8

    .line 1134
    :cond_c
    const-string v10, "jsConstructor"

    if-nez v8, :cond_d

    .line 1135
    invoke-static {v3, v10}, Lorg/mozilla/javascript/FunctionObject;->findSingleMethod([Ljava/lang/reflect/Method;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 1137
    :cond_d
    if-nez v8, :cond_12

    .line 1138
    array-length v1, v4

    const/4 v2, 0x1

    if-ne v1, v2, :cond_e

    .line 1139
    aget-object v1, v4, v16

    move-object v8, v1

    .end local v8    # "ctorMember":Ljava/lang/reflect/Member;
    .local v1, "ctorMember":Ljava/lang/reflect/Member;
    goto :goto_6

    .line 1140
    .end local v1    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v8    # "ctorMember":Ljava/lang/reflect/Member;
    :cond_e
    array-length v1, v4

    const/4 v2, 0x2

    if-ne v1, v2, :cond_10

    .line 1141
    aget-object v1, v4, v16

    invoke-virtual {v1}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    array-length v1, v1

    if-nez v1, :cond_f

    const/16 v20, 0x1

    aget-object v1, v4, v20

    move-object v8, v1

    .end local v8    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v1    # "ctorMember":Ljava/lang/reflect/Member;
    goto :goto_6

    .line 1142
    .end local v1    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v8    # "ctorMember":Ljava/lang/reflect/Member;
    :cond_f
    const/16 v20, 0x1

    aget-object v1, v4, v20

    invoke-virtual {v1}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    array-length v1, v1

    if-nez v1, :cond_10

    aget-object v1, v4, v16

    move-object v8, v1

    .line 1144
    :cond_10
    :goto_6
    if-eqz v8, :cond_11

    goto :goto_7

    .line 1145
    :cond_11
    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.ctor.multiple.parms"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 1149
    :cond_12
    :goto_7
    new-instance v1, Lorg/mozilla/javascript/FunctionObject;

    invoke-direct {v1, v12, v8, v0}, Lorg/mozilla/javascript/FunctionObject;-><init>(Ljava/lang/String;Ljava/lang/reflect/Member;Lorg/mozilla/javascript/Scriptable;)V

    .line 1150
    .local v1, "ctor":Lorg/mozilla/javascript/FunctionObject;
    invoke-virtual {v1}, Lorg/mozilla/javascript/FunctionObject;->isVarArgsMethod()Z

    move-result v2

    if-nez v2, :cond_31

    .line 1153
    const/4 v2, 0x7

    invoke-virtual {v1, v0, v11, v2}, Lorg/mozilla/javascript/FunctionObject;->initAsConstructor(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;I)V

    .line 1158
    const/4 v2, 0x0

    .line 1159
    .local v2, "finishInit":Ljava/lang/reflect/Method;
    new-instance v21, Ljava/util/HashSet;

    invoke-direct/range {v21 .. v21}, Ljava/util/HashSet;-><init>()V

    .local v21, "staticNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    new-instance v22, Ljava/util/HashSet;

    invoke-direct/range {v22 .. v22}, Ljava/util/HashSet;-><init>()V

    .line 1160
    .local v22, "instanceNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    move-object/from16 v23, v2

    .end local v2    # "finishInit":Ljava/lang/reflect/Method;
    .local v23, "finishInit":Ljava/lang/reflect/Method;
    array-length v2, v3

    move-object/from16 v24, v4

    move/from16 v5, v16

    move-object/from16 v4, v23

    .end local v23    # "finishInit":Ljava/lang/reflect/Method;
    .local v4, "finishInit":Ljava/lang/reflect/Method;
    .local v24, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    :goto_8
    if-ge v5, v2, :cond_2e

    move/from16 v23, v2

    aget-object v2, v3, v5

    .line 1161
    .local v2, "method":Ljava/lang/reflect/Method;
    if-ne v2, v8, :cond_13

    .line 1162
    move/from16 v31, v5

    move-object/from16 v32, v6

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v36, v10

    const/4 v2, 0x2

    const/16 v20, 0x1

    goto/16 :goto_13

    .line 1164
    :cond_13
    move/from16 v31, v5

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    .line 1165
    .local v5, "name":Ljava/lang/String;
    move-object/from16 v32, v6

    .end local v6    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .local v32, "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    const-string v6, "finishInit"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    .line 1166
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 1167
    .local v6, "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    move-object/from16 v33, v7

    .end local v7    # "functionPrefix":Ljava/lang/String;
    .local v33, "functionPrefix":Ljava/lang/String;
    array-length v7, v6

    move-object/from16 v25, v6

    const/4 v6, 0x3

    .end local v6    # "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .local v25, "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    if-ne v7, v6, :cond_14

    aget-object v7, v25, v16

    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-ne v7, v6, :cond_14

    const/16 v20, 0x1

    aget-object v6, v25, v20

    const-class v7, Lorg/mozilla/javascript/FunctionObject;

    if-ne v6, v7, :cond_16

    const/16 v19, 0x2

    aget-object v6, v25, v19

    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-ne v6, v7, :cond_16

    .line 1171
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v6

    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v6

    if-eqz v6, :cond_16

    .line 1172
    move-object v4, v2

    .line 1173
    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v36, v10

    const/4 v2, 0x2

    goto/16 :goto_13

    .line 1167
    :cond_14
    const/16 v20, 0x1

    goto :goto_9

    .line 1165
    .end local v25    # "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    .end local v33    # "functionPrefix":Ljava/lang/String;
    .restart local v7    # "functionPrefix":Ljava/lang/String;
    :cond_15
    move-object/from16 v33, v7

    const/16 v20, 0x1

    .line 1177
    .end local v7    # "functionPrefix":Ljava/lang/String;
    .restart local v33    # "functionPrefix":Ljava/lang/String;
    :cond_16
    :goto_9
    const/16 v6, 0x24

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_17

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v36, v10

    const/4 v2, 0x2

    goto/16 :goto_13

    .line 1178
    :cond_17
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_18

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v36, v10

    const/4 v2, 0x2

    goto/16 :goto_13

    .line 1180
    :cond_18
    const/4 v6, 0x0

    .line 1181
    .local v6, "annotation":Ljava/lang/annotation/Annotation;
    const/4 v7, 0x0

    .line 1182
    .local v7, "prefix":Ljava/lang/String;
    move-object/from16 v25, v6

    .end local v6    # "annotation":Ljava/lang/annotation/Annotation;
    .local v25, "annotation":Ljava/lang/annotation/Annotation;
    const-class v6, Lorg/mozilla/javascript/annotations/JSFunction;

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_19

    .line 1183
    const-class v6, Lorg/mozilla/javascript/annotations/JSFunction;

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v6

    .end local v25    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v6    # "annotation":Ljava/lang/annotation/Annotation;
    goto :goto_a

    .line 1184
    .end local v6    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v25    # "annotation":Ljava/lang/annotation/Annotation;
    :cond_19
    const-class v6, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_1a

    .line 1185
    const-class v6, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v6

    .end local v25    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v6    # "annotation":Ljava/lang/annotation/Annotation;
    goto :goto_a

    .line 1186
    .end local v6    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v25    # "annotation":Ljava/lang/annotation/Annotation;
    :cond_1a
    const-class v6, Lorg/mozilla/javascript/annotations/JSGetter;

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_1b

    .line 1187
    const-class v6, Lorg/mozilla/javascript/annotations/JSGetter;

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v6

    .end local v25    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v6    # "annotation":Ljava/lang/annotation/Annotation;
    goto :goto_a

    .line 1188
    .end local v6    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v25    # "annotation":Ljava/lang/annotation/Annotation;
    :cond_1b
    const-class v6, Lorg/mozilla/javascript/annotations/JSSetter;

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_1c

    .line 1189
    move-object/from16 v34, v8

    move-object/from16 v35, v9

    move-object/from16 v36, v10

    const/4 v2, 0x2

    goto/16 :goto_13

    .line 1188
    :cond_1c
    move-object/from16 v6, v25

    .line 1192
    .end local v25    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v6    # "annotation":Ljava/lang/annotation/Annotation;
    :goto_a
    move-object/from16 v25, v7

    .end local v7    # "prefix":Ljava/lang/String;
    .local v25, "prefix":Ljava/lang/String;
    const-string v7, "jsGet_"

    move-object/from16 v34, v8

    .end local v8    # "ctorMember":Ljava/lang/reflect/Member;
    .local v34, "ctorMember":Ljava/lang/reflect/Member;
    const-string v8, "jsStaticFunction_"

    if-nez v6, :cond_20

    .line 1193
    move-object/from16 v35, v9

    .end local v9    # "staticFunctionPrefix":Ljava/lang/String;
    .local v35, "staticFunctionPrefix":Ljava/lang/String;
    const-string v9, "jsFunction_"

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1d

    .line 1194
    const-string v9, "jsFunction_"

    .end local v25    # "prefix":Ljava/lang/String;
    .local v9, "prefix":Ljava/lang/String;
    goto :goto_b

    .line 1195
    .end local v9    # "prefix":Ljava/lang/String;
    .restart local v25    # "prefix":Ljava/lang/String;
    :cond_1d
    invoke-virtual {v5, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1e

    .line 1196
    const-string v9, "jsStaticFunction_"

    .end local v25    # "prefix":Ljava/lang/String;
    .restart local v9    # "prefix":Ljava/lang/String;
    goto :goto_b

    .line 1197
    .end local v9    # "prefix":Ljava/lang/String;
    .restart local v25    # "prefix":Ljava/lang/String;
    :cond_1e
    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1f

    .line 1198
    const-string v9, "jsGet_"

    .end local v25    # "prefix":Ljava/lang/String;
    .restart local v9    # "prefix":Ljava/lang/String;
    goto :goto_b

    .line 1197
    .end local v9    # "prefix":Ljava/lang/String;
    .restart local v25    # "prefix":Ljava/lang/String;
    :cond_1f
    move-object/from16 v36, v10

    const/4 v2, 0x2

    goto/16 :goto_13

    .line 1192
    .end local v35    # "staticFunctionPrefix":Ljava/lang/String;
    .local v9, "staticFunctionPrefix":Ljava/lang/String;
    :cond_20
    move-object/from16 v35, v9

    .end local v9    # "staticFunctionPrefix":Ljava/lang/String;
    .restart local v35    # "staticFunctionPrefix":Ljava/lang/String;
    move-object/from16 v9, v25

    .line 1206
    .end local v25    # "prefix":Ljava/lang/String;
    .local v9, "prefix":Ljava/lang/String;
    :goto_b
    move-object/from16 v36, v10

    instance-of v10, v6, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    if-nez v10, :cond_22

    .line 1208
    invoke-static {v9, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_21

    goto :goto_c

    :cond_21
    move/from16 v8, v16

    goto :goto_d

    :cond_22
    :goto_c
    move/from16 v8, v20

    .line 1209
    .local v8, "isStatic":Z
    :goto_d
    if-eqz v8, :cond_23

    move-object/from16 v10, v21

    goto :goto_e

    :cond_23
    move-object/from16 v10, v22

    .line 1210
    .local v10, "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    :goto_e
    move/from16 v37, v8

    .end local v8    # "isStatic":Z
    .local v37, "isStatic":Z
    invoke-static {v5, v9, v6}, Lorg/mozilla/javascript/ScriptableObject;->getPropertyName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/annotation/Annotation;)Ljava/lang/String;

    move-result-object v8

    .line 1211
    .local v8, "propName":Ljava/lang/String;
    invoke-virtual {v10, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v25

    if-nez v25, :cond_2d

    .line 1214
    invoke-virtual {v10, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1215
    move-object v5, v8

    .line 1217
    move-object/from16 v38, v10

    .end local v10    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .local v38, "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    instance-of v10, v6, Lorg/mozilla/javascript/annotations/JSGetter;

    if-nez v10, :cond_29

    invoke-static {v9, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_24

    move-object/from16 v28, v2

    const/4 v2, 0x2

    goto :goto_11

    .line 1231
    :cond_24
    if-eqz v37, :cond_26

    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v7

    invoke-static {v7}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v7

    if-eqz v7, :cond_25

    goto :goto_f

    .line 1232
    :cond_25
    const-string v7, "jsStaticFunction must be used with static method."

    invoke-static {v7}, Lorg/mozilla/javascript/Context;->reportRuntimeError(Ljava/lang/String;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v7

    throw v7

    .line 1236
    :cond_26
    :goto_f
    new-instance v7, Lorg/mozilla/javascript/FunctionObject;

    invoke-direct {v7, v5, v2, v11}, Lorg/mozilla/javascript/FunctionObject;-><init>(Ljava/lang/String;Ljava/lang/reflect/Member;Lorg/mozilla/javascript/Scriptable;)V

    .line 1237
    .local v7, "f":Lorg/mozilla/javascript/FunctionObject;
    invoke-virtual {v7}, Lorg/mozilla/javascript/FunctionObject;->isVarArgsConstructor()Z

    move-result v10

    if-nez v10, :cond_28

    .line 1240
    if-eqz v37, :cond_27

    move-object v10, v1

    goto :goto_10

    :cond_27
    move-object v10, v11

    :goto_10
    move-object/from16 v28, v2

    const/4 v2, 0x2

    .end local v2    # "method":Ljava/lang/reflect/Method;
    .local v28, "method":Ljava/lang/reflect/Method;
    invoke-static {v10, v5, v7, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1241
    if-eqz p2, :cond_2b

    .line 1242
    invoke-virtual {v7}, Lorg/mozilla/javascript/FunctionObject;->sealObject()V

    goto :goto_13

    .line 1238
    .end local v28    # "method":Ljava/lang/reflect/Method;
    .restart local v2    # "method":Ljava/lang/reflect/Method;
    :cond_28
    move-object/from16 v28, v2

    .end local v2    # "method":Ljava/lang/reflect/Method;
    .restart local v28    # "method":Ljava/lang/reflect/Method;
    invoke-interface/range {v34 .. v34}, Ljava/lang/reflect/Member;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v10, "msg.varargs.fun"

    invoke-static {v10, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2

    .line 1217
    .end local v7    # "f":Lorg/mozilla/javascript/FunctionObject;
    .end local v28    # "method":Ljava/lang/reflect/Method;
    .restart local v2    # "method":Ljava/lang/reflect/Method;
    :cond_29
    move-object/from16 v28, v2

    const/4 v2, 0x2

    .line 1218
    .end local v2    # "method":Ljava/lang/reflect/Method;
    .restart local v28    # "method":Ljava/lang/reflect/Method;
    :goto_11
    instance-of v7, v11, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v7, :cond_2c

    .line 1222
    const-string v7, "jsSet_"

    invoke-static {v3, v5, v7}, Lorg/mozilla/javascript/ScriptableObject;->findSetterMethod([Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v29

    .line 1223
    .local v29, "setter":Ljava/lang/reflect/Method;
    nop

    .line 1226
    if-eqz v29, :cond_2a

    move/from16 v7, v16

    goto :goto_12

    :cond_2a
    move/from16 v7, v20

    :goto_12
    or-int/lit8 v30, v7, 0x6

    .line 1227
    .local v30, "attr":I
    move-object/from16 v25, v11

    check-cast v25, Lorg/mozilla/javascript/ScriptableObject;

    const/16 v27, 0x0

    move-object/from16 v26, v5

    .end local v5    # "name":Ljava/lang/String;
    .local v26, "name":Ljava/lang/String;
    invoke-virtual/range {v25 .. v30}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;I)V

    .line 1228
    .end local v26    # "name":Ljava/lang/String;
    .restart local v5    # "name":Ljava/lang/String;
    nop

    .line 1160
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "annotation":Ljava/lang/annotation/Annotation;
    .end local v8    # "propName":Ljava/lang/String;
    .end local v9    # "prefix":Ljava/lang/String;
    .end local v28    # "method":Ljava/lang/reflect/Method;
    .end local v29    # "setter":Ljava/lang/reflect/Method;
    .end local v30    # "attr":I
    .end local v37    # "isStatic":Z
    .end local v38    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    :cond_2b
    :goto_13
    add-int/lit8 v5, v31, 0x1

    move/from16 v2, v23

    move-object/from16 v6, v32

    move-object/from16 v7, v33

    move-object/from16 v8, v34

    move-object/from16 v9, v35

    move-object/from16 v10, v36

    goto/16 :goto_8

    .line 1219
    .restart local v5    # "name":Ljava/lang/String;
    .restart local v6    # "annotation":Ljava/lang/annotation/Annotation;
    .restart local v8    # "propName":Ljava/lang/String;
    .restart local v9    # "prefix":Ljava/lang/String;
    .restart local v28    # "method":Ljava/lang/reflect/Method;
    .restart local v37    # "isStatic":Z
    .restart local v38    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    :cond_2c
    nop

    .line 1220
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2, v5}, [Ljava/lang/Object;

    move-result-object v2

    .line 1219
    const-string v7, "msg.extend.scriptable"

    invoke-static {v7, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2

    .line 1212
    .end local v28    # "method":Ljava/lang/reflect/Method;
    .end local v38    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .restart local v2    # "method":Ljava/lang/reflect/Method;
    .restart local v10    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    :cond_2d
    move-object/from16 v28, v2

    .end local v2    # "method":Ljava/lang/reflect/Method;
    .restart local v28    # "method":Ljava/lang/reflect/Method;
    const-string v2, "duplicate.defineClass.name"

    filled-new-array {v5, v8}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v2, v7}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2

    .line 1247
    .end local v5    # "name":Ljava/lang/String;
    .end local v10    # "names":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v28    # "method":Ljava/lang/reflect/Method;
    .end local v32    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v33    # "functionPrefix":Ljava/lang/String;
    .end local v34    # "ctorMember":Ljava/lang/reflect/Member;
    .end local v35    # "staticFunctionPrefix":Ljava/lang/String;
    .end local v37    # "isStatic":Z
    .local v6, "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .local v7, "functionPrefix":Ljava/lang/String;
    .local v8, "ctorMember":Ljava/lang/reflect/Member;
    .local v9, "staticFunctionPrefix":Ljava/lang/String;
    :cond_2e
    move-object/from16 v32, v6

    move-object/from16 v33, v7

    move-object/from16 v34, v8

    move-object/from16 v35, v9

    .end local v6    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v7    # "functionPrefix":Ljava/lang/String;
    .end local v8    # "ctorMember":Ljava/lang/reflect/Member;
    .end local v9    # "staticFunctionPrefix":Ljava/lang/String;
    .restart local v32    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .restart local v33    # "functionPrefix":Ljava/lang/String;
    .restart local v34    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v35    # "staticFunctionPrefix":Ljava/lang/String;
    if-eqz v4, :cond_2f

    .line 1248
    filled-new-array {v0, v1, v11}, [Ljava/lang/Object;

    move-result-object v2

    .line 1249
    .local v2, "finishArgs":[Ljava/lang/Object;
    const/4 v5, 0x0

    invoke-virtual {v4, v5, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1253
    .end local v2    # "finishArgs":[Ljava/lang/Object;
    :cond_2f
    if-eqz p2, :cond_30

    .line 1254
    invoke-virtual {v1}, Lorg/mozilla/javascript/FunctionObject;->sealObject()V

    .line 1255
    instance-of v2, v11, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v2, :cond_30

    .line 1256
    move-object v2, v11

    check-cast v2, Lorg/mozilla/javascript/ScriptableObject;

    invoke-virtual {v2}, Lorg/mozilla/javascript/ScriptableObject;->sealObject()V

    .line 1260
    :cond_30
    return-object v1

    .line 1151
    .end local v21    # "staticNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v22    # "instanceNames":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v24    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v32    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v33    # "functionPrefix":Ljava/lang/String;
    .end local v34    # "ctorMember":Ljava/lang/reflect/Member;
    .end local v35    # "staticFunctionPrefix":Ljava/lang/String;
    .local v4, "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v6    # "protoCtor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .restart local v7    # "functionPrefix":Ljava/lang/String;
    .restart local v8    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v9    # "staticFunctionPrefix":Ljava/lang/String;
    :cond_31
    move-object/from16 v24, v4

    move-object/from16 v34, v8

    .end local v4    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v8    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v24    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .restart local v34    # "ctorMember":Ljava/lang/reflect/Member;
    invoke-interface/range {v34 .. v34}, Ljava/lang/reflect/Member;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "msg.varargs.ctor"

    invoke-static {v4, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2

    .line 1085
    .end local v1    # "ctor":Lorg/mozilla/javascript/FunctionObject;
    .end local v7    # "functionPrefix":Ljava/lang/String;
    .end local v9    # "staticFunctionPrefix":Ljava/lang/String;
    .end local v11    # "proto":Lorg/mozilla/javascript/Scriptable;
    .end local v12    # "className":Ljava/lang/String;
    .end local v13    # "existing":Ljava/lang/Object;
    .end local v14    # "superProto":Lorg/mozilla/javascript/Scriptable;
    .end local v15    # "getterPrefix":Ljava/lang/String;
    .end local v17    # "setterPrefix":Ljava/lang/String;
    .end local v18    # "ctorName":Ljava/lang/String;
    .end local v24    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    .end local v34    # "ctorMember":Ljava/lang/reflect/Member;
    .restart local v4    # "ctors":[Ljava/lang/reflect/Constructor;, "[Ljava/lang/reflect/Constructor<*>;"
    :cond_32
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.zero.arg.ctor"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1
.end method

.method protected static buildDataDescriptor(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Lorg/mozilla/javascript/ScriptableObject;
    .locals 3
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "value"    # Ljava/lang/Object;
    .param p2, "attributes"    # I

    .line 138
    new-instance v0, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v0}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 139
    .local v0, "desc":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->Object:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v0, p0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->setBuiltinProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)V

    .line 140
    const-string/jumbo v1, "value"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 141
    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Lorg/mozilla/javascript/ScriptableObject;->setCommonDescriptorProperties(IZ)V

    .line 142
    return-object v0
.end method

.method public static callMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "methodName"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 2590
    invoke-static {p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2591
    .local v0, "funObj":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/Function;

    if-eqz v1, :cond_1

    .line 2594
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Function;

    .line 2602
    .local v1, "fun":Lorg/mozilla/javascript/Function;
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 2603
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    if-eqz p0, :cond_0

    .line 2604
    invoke-interface {v1, p0, v2, p1, p3}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 2606
    :cond_0
    const/4 v3, 0x0

    invoke-static {v3, v1, v2, p1, p3}, Lorg/mozilla/javascript/Context;->call(Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    return-object v3

    .line 2592
    .end local v1    # "fun":Lorg/mozilla/javascript/Function;
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    invoke-static {p1, p2}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static callMethod(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "methodName"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 2578
    const/4 v0, 0x0

    invoke-static {v0, p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->callMethod(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private checkNotSealed(Ljava/lang/Object;I)V
    .locals 3
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I

    .line 2181
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->isSealed()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2183
    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 2184
    .local v0, "str":Ljava/lang/String;
    :goto_0
    const-string v1, "msg.modify.sealed"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1
.end method

.method private static checkSlotRemoval(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/Slot;
    .locals 3
    .param p0, "key"    # Ljava/lang/Object;
    .param p1, "index"    # I
    .param p2, "slot"    # Lorg/mozilla/javascript/Slot;

    .line 411
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v0

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_1

    .line 412
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 413
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->isStrictMode()Z

    move-result v1

    if-nez v1, :cond_0

    .line 418
    return-object p2

    .line 414
    :cond_0
    const-string v1, "msg.delete.property.with.configurable.false"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 420
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method static checkValidAttributes(I)V
    .locals 3
    .param p0, "attributes"    # I

    .line 154
    const/16 v0, 0xf

    .line 155
    .local v0, "mask":I
    and-int/lit8 v1, p0, -0x10

    if-nez v1, :cond_0

    .line 158
    return-void

    .line 156
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private createLambdaAccessorSlot(Ljava/lang/Object;ILjava/util/function/Function;Ljava/util/function/BiConsumer;I)Lorg/mozilla/javascript/LambdaAccessorSlot;
    .locals 1
    .param p1, "name"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .param p5, "attributes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "I",
            "Ljava/util/function/Function<",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/function/BiConsumer<",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Object;",
            ">;I)",
            "Lorg/mozilla/javascript/LambdaAccessorSlot;"
        }
    .end annotation

    .line 1823
    .local p3, "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local p4, "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    new-instance v0, Lorg/mozilla/javascript/LambdaAccessorSlot;

    invoke-direct {v0, p1, p2}, Lorg/mozilla/javascript/LambdaAccessorSlot;-><init>(Ljava/lang/Object;I)V

    .line 1824
    .local v0, "slot":Lorg/mozilla/javascript/LambdaAccessorSlot;
    invoke-virtual {v0, p0, p3}, Lorg/mozilla/javascript/LambdaAccessorSlot;->setGetter(Lorg/mozilla/javascript/Scriptable;Ljava/util/function/Function;)V

    .line 1825
    invoke-virtual {v0, p0, p4}, Lorg/mozilla/javascript/LambdaAccessorSlot;->setSetter(Lorg/mozilla/javascript/Scriptable;Ljava/util/function/BiConsumer;)V

    .line 1826
    invoke-virtual {v0, p5}, Lorg/mozilla/javascript/LambdaAccessorSlot;->setAttributes(I)V

    .line 1827
    return-object v0
.end method

.method private static createSlotMap(I)Lorg/mozilla/javascript/SlotMapContainer;
    .locals 2
    .param p0, "initialSize"    # I

    .line 161
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 162
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 163
    new-instance v1, Lorg/mozilla/javascript/ThreadSafeSlotMapContainer;

    invoke-direct {v1, p0}, Lorg/mozilla/javascript/ThreadSafeSlotMapContainer;-><init>(I)V

    return-object v1

    .line 165
    :cond_0
    new-instance v1, Lorg/mozilla/javascript/SlotMapContainer;

    invoke-direct {v1, p0}, Lorg/mozilla/javascript/SlotMapContainer;-><init>(I)V

    return-object v1
.end method

.method public static defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Ljava/lang/String;
    .locals 3
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z
    .param p3, "mapInheritance"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "TT;>;ZZ)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 1039
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/javascript/ScriptableObject;->buildClassCtor(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Lorg/mozilla/javascript/BaseFunction;

    move-result-object v0

    .line 1040
    .local v0, "ctor":Lorg/mozilla/javascript/BaseFunction;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 1041
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/BaseFunction;->getClassPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-interface {v1}, Lorg/mozilla/javascript/Scriptable;->getClassName()Ljava/lang/String;

    move-result-object v1

    .line 1042
    .local v1, "name":Ljava/lang/String;
    const/4 v2, 0x2

    invoke-static {p0, v1, v0, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1043
    return-object v1
.end method

.method public static defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)V
    .locals 1
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 987
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, v0, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Ljava/lang/String;

    .line 988
    return-void
.end method

.method public static defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;Z)V
    .locals 1
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "sealed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "TT;>;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    .line 1011
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineClass(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;ZZ)Ljava/lang/String;

    .line 1012
    return-void
.end method

.method public static defineConstProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)V
    .locals 2
    .param p0, "destination"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "propertyName"    # Ljava/lang/String;

    .line 1414
    instance-of v0, p0, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v0, :cond_0

    .line 1415
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ConstProperties;

    .line 1416
    .local v0, "cp":Lorg/mozilla/javascript/ConstProperties;
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/ConstProperties;->defineConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)V

    .line 1417
    .end local v0    # "cp":Lorg/mozilla/javascript/ConstProperties;
    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    const/16 v1, 0xd

    invoke-static {p0, p1, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1418
    :goto_0
    return-void
.end method

.method public static defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;I)V
    .locals 1
    .param p0, "destination"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "attributes"    # I

    .line 1373
    instance-of v0, p0, Lorg/mozilla/javascript/ScriptableObject;

    if-nez v0, :cond_0

    .line 1374
    invoke-interface {p0, p1, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1375
    return-void

    .line 1377
    :cond_0
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 1378
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p1, p2, p3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1379
    return-void
.end method

.method public static deleteProperty(Lorg/mozilla/javascript/Scriptable;I)Z
    .locals 3
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I

    .line 2508
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2509
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 2510
    :cond_0
    invoke-interface {v0, p1}, Lorg/mozilla/javascript/Scriptable;->delete(I)V

    .line 2511
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v2

    xor-int/2addr v1, v2

    return v1
.end method

.method public static deleteProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z
    .locals 3
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;

    .line 2490
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2491
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 2492
    :cond_0
    invoke-interface {v0, p1}, Lorg/mozilla/javascript/Scriptable;->delete(Ljava/lang/String;)V

    .line 2493
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v2

    xor-int/2addr v1, v2

    return v1
.end method

.method public static deleteProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Z
    .locals 4
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2516
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2517
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 2518
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v2

    .line 2519
    .local v2, "scriptable":Lorg/mozilla/javascript/SymbolScriptable;
    invoke-interface {v2, p1}, Lorg/mozilla/javascript/SymbolScriptable;->delete(Lorg/mozilla/javascript/Symbol;)V

    .line 2520
    invoke-interface {v2, p1, p0}, Lorg/mozilla/javascript/SymbolScriptable;->has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v3

    xor-int/2addr v1, v3

    return v1
.end method

.method private static ensureAccessorSlot(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/AccessorSlot;
    .locals 1
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "index"    # I
    .param p2, "existing"    # Lorg/mozilla/javascript/Slot;

    .line 2867
    if-nez p2, :cond_0

    .line 2868
    new-instance v0, Lorg/mozilla/javascript/AccessorSlot;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/AccessorSlot;-><init>(Ljava/lang/Object;I)V

    return-object v0

    .line 2869
    :cond_0
    instance-of v0, p2, Lorg/mozilla/javascript/AccessorSlot;

    if-eqz v0, :cond_1

    .line 2870
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/AccessorSlot;

    return-object v0

    .line 2872
    :cond_1
    new-instance v0, Lorg/mozilla/javascript/AccessorSlot;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/AccessorSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    return-object v0
.end method

.method private static ensureLambdaSlot(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/LambdaSlot;
    .locals 1
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "index"    # I
    .param p2, "existing"    # Lorg/mozilla/javascript/Slot;

    .line 2887
    if-nez p2, :cond_0

    .line 2888
    new-instance v0, Lorg/mozilla/javascript/LambdaSlot;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/LambdaSlot;-><init>(Ljava/lang/Object;I)V

    return-object v0

    .line 2889
    :cond_0
    instance-of v0, p2, Lorg/mozilla/javascript/LambdaSlot;

    if-eqz v0, :cond_1

    .line 2890
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/LambdaSlot;

    return-object v0

    .line 2892
    :cond_1
    new-instance v0, Lorg/mozilla/javascript/LambdaSlot;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/LambdaSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    return-object v0
.end method

.method private static ensureLazySlot(Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/LazyLoadSlot;
    .locals 1
    .param p0, "name"    # Ljava/lang/Object;
    .param p1, "index"    # I
    .param p2, "existing"    # Lorg/mozilla/javascript/Slot;

    .line 2877
    if-nez p2, :cond_0

    .line 2878
    new-instance v0, Lorg/mozilla/javascript/LazyLoadSlot;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/javascript/LazyLoadSlot;-><init>(Ljava/lang/Object;I)V

    return-object v0

    .line 2879
    :cond_0
    instance-of v0, p2, Lorg/mozilla/javascript/LazyLoadSlot;

    if-eqz v0, :cond_1

    .line 2880
    move-object v0, p2

    check-cast v0, Lorg/mozilla/javascript/LazyLoadSlot;

    return-object v0

    .line 2882
    :cond_1
    new-instance v0, Lorg/mozilla/javascript/LazyLoadSlot;

    invoke-direct {v0, p2}, Lorg/mozilla/javascript/LazyLoadSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    return-object v0
.end method

.method protected static ensureScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "arg"    # Ljava/lang/Object;

    .line 1981
    instance-of v0, p0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v0, :cond_0

    .line 1983
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/Scriptable;

    return-object v0

    .line 1982
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arg.not.object"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method protected static ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 2
    .param p0, "arg"    # Ljava/lang/Object;

    .line 1994
    instance-of v0, p0, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v0, :cond_0

    .line 1995
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    return-object v0

    .line 1997
    :cond_0
    instance-of v0, p0, Lorg/mozilla/javascript/Delegator;

    if-eqz v0, :cond_1

    .line 1998
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/Delegator;

    invoke-virtual {v0}, Lorg/mozilla/javascript/Delegator;->getDelegee()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    return-object v0

    .line 2000
    :cond_1
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arg.not.object"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method protected static ensureScriptableObjectButNotSymbol(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 2
    .param p0, "arg"    # Ljava/lang/Object;

    .line 2004
    instance-of v0, p0, Lorg/mozilla/javascript/Symbol;

    if-nez v0, :cond_0

    .line 2007
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    return-object v0

    .line 2005
    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "msg.arg.not.object"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method protected static ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;
    .locals 2
    .param p0, "arg"    # Ljava/lang/Object;

    .line 1987
    instance-of v0, p0, Lorg/mozilla/javascript/SymbolScriptable;

    if-eqz v0, :cond_0

    .line 1990
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/SymbolScriptable;

    return-object v0

    .line 1988
    :cond_0
    nop

    .line 1989
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->typeof(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 1988
    const-string v1, "msg.object.not.symbolscriptable"

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0
.end method

.method private static extendsScriptable(Ljava/lang/Class;)Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lorg/mozilla/javascript/Scriptable;",
            ">(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation

    .line 1328
    .local p0, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 1329
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static findAnnotatedMember([Ljava/lang/reflect/AccessibleObject;Ljava/lang/Class;)Ljava/lang/reflect/Member;
    .locals 4
    .param p0, "members"    # [Ljava/lang/reflect/AccessibleObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/reflect/AccessibleObject;",
            "Ljava/lang/Class<",
            "+",
            "Ljava/lang/annotation/Annotation;",
            ">;)",
            "Ljava/lang/reflect/Member;"
        }
    .end annotation

    .line 1265
    .local p1, "annotation":Ljava/lang/Class;, "Ljava/lang/Class<+Ljava/lang/annotation/Annotation;>;"
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 1266
    .local v2, "member":Ljava/lang/reflect/AccessibleObject;
    invoke-virtual {v2, p1}, Ljava/lang/reflect/AccessibleObject;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1267
    move-object v0, v2

    check-cast v0, Ljava/lang/reflect/Member;

    return-object v0

    .line 1265
    .end local v2    # "member":Ljava/lang/reflect/AccessibleObject;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1270
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static findSetterMethod([Ljava/lang/reflect/Method;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 8
    .param p0, "methods"    # [Ljava/lang/reflect/Method;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 1274
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "set"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1275
    .local v1, "newStyleName":Ljava/lang/String;
    array-length v2, p0

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    .line 1276
    .local v4, "method":Ljava/lang/reflect/Method;
    const-class v5, Lorg/mozilla/javascript/annotations/JSSetter;

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v5

    check-cast v5, Lorg/mozilla/javascript/annotations/JSSetter;

    .line 1277
    .local v5, "annotation":Lorg/mozilla/javascript/annotations/JSSetter;
    if-eqz v5, :cond_1

    .line 1278
    invoke-interface {v5}, Lorg/mozilla/javascript/annotations/JSSetter;->value()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 1279
    invoke-interface {v5}, Lorg/mozilla/javascript/annotations/JSSetter;->value()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1280
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1281
    :cond_0
    return-object v4

    .line 1275
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local v5    # "annotation":Lorg/mozilla/javascript/annotations/JSSetter;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1285
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1286
    .local v2, "oldStyleName":Ljava/lang/String;
    array-length v3, p0

    :goto_1
    if-ge v0, v3, :cond_4

    aget-object v4, p0, v0

    .line 1287
    .restart local v4    # "method":Ljava/lang/reflect/Method;
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1288
    return-object v4

    .line 1286
    .end local v4    # "method":Ljava/lang/reflect/Method;
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1291
    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getArrayPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 2058
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->Array:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/TopLevel;->getBuiltinPrototype(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method private getAttributeSlot(Ljava/lang/String;I)Lorg/mozilla/javascript/Slot;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I

    .line 2793
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2794
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_1

    .line 2795
    if-eqz p1, :cond_0

    move-object v1, p1

    goto :goto_0

    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 2796
    .local v1, "str":Ljava/lang/String;
    :goto_0
    const-string v2, "msg.prop.not.found"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2

    .line 2798
    .end local v1    # "str":Ljava/lang/String;
    :cond_1
    return-object v0
.end method

.method private getAttributeSlot(Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Slot;
    .locals 3
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2802
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2803
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-eqz v0, :cond_0

    .line 2806
    return-object v0

    .line 2804
    :cond_0
    const-string v1, "msg.prop.not.found"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1
.end method

.method static getBase(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I

    .line 2619
    move-object v0, p0

    .line 2621
    .local v0, "obj":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/Scriptable;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 2622
    :cond_1
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2623
    if-nez v0, :cond_0

    .line 2624
    :goto_0
    return-object v0
.end method

.method static getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;

    .line 2610
    move-object v0, p0

    .line 2612
    .local v0, "obj":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-interface {v0, p1, p0}, Lorg/mozilla/javascript/Scriptable;->has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 2613
    :cond_1
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2614
    if-nez v0, :cond_0

    .line 2615
    :goto_0
    return-object v0
.end method

.method private static getBase(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2628
    move-object v0, p0

    .line 2630
    .local v0, "obj":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v1

    invoke-interface {v1, p1, p0}, Lorg/mozilla/javascript/SymbolScriptable;->has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 2631
    :cond_1
    invoke-interface {v0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2632
    if-nez v0, :cond_0

    .line 2633
    :goto_0
    return-object v0
.end method

.method public static getClassPrototype(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "className"    # Ljava/lang/String;

    .line 2074
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2075
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2077
    .local v0, "ctor":Ljava/lang/Object;
    instance-of v1, v0, Lorg/mozilla/javascript/BaseFunction;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 2078
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/BaseFunction;

    invoke-virtual {v1}, Lorg/mozilla/javascript/BaseFunction;->getPrototypeProperty()Ljava/lang/Object;

    move-result-object v1

    .local v1, "proto":Ljava/lang/Object;
    goto :goto_0

    .line 2079
    .end local v1    # "proto":Ljava/lang/Object;
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/Scriptable;

    if-eqz v1, :cond_2

    .line 2080
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Scriptable;

    .line 2081
    .local v1, "ctorObj":Lorg/mozilla/javascript/Scriptable;
    const-string/jumbo v3, "prototype"

    invoke-interface {v1, v3, v1}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    .line 2082
    .local v1, "proto":Ljava/lang/Object;
    nop

    .line 2085
    :goto_0
    instance-of v3, v1, Lorg/mozilla/javascript/Scriptable;

    if-eqz v3, :cond_1

    .line 2086
    move-object v2, v1

    check-cast v2, Lorg/mozilla/javascript/Scriptable;

    return-object v2

    .line 2088
    :cond_1
    return-object v2

    .line 2083
    .end local v1    # "proto":Ljava/lang/Object;
    :cond_2
    return-object v2
.end method

.method public static getDefaultValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 8
    .param p0, "object"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 810
    .local p1, "typeHint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    .line 811
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_a

    .line 813
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->StringClass:Ljava/lang/Class;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne p1, v2, :cond_1

    .line 814
    if-nez v1, :cond_0

    move v3, v4

    .local v3, "tryToString":Z
    :cond_0
    goto :goto_1

    .line 816
    .end local v3    # "tryToString":Z
    :cond_1
    if-ne v1, v4, :cond_2

    move v3, v4

    .line 820
    .restart local v3    # "tryToString":Z
    :cond_2
    :goto_1
    if-eqz v3, :cond_3

    .line 821
    const-string/jumbo v2, "toString"

    .local v2, "methodName":Ljava/lang/String;
    goto :goto_2

    .line 823
    .end local v2    # "methodName":Ljava/lang/String;
    :cond_3
    const-string/jumbo v2, "valueOf"

    .line 825
    .restart local v2    # "methodName":Ljava/lang/String;
    :goto_2
    invoke-static {p0, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 826
    .local v4, "v":Ljava/lang/Object;
    instance-of v5, v4, Lorg/mozilla/javascript/Function;

    if-nez v5, :cond_4

    goto :goto_4

    .line 827
    :cond_4
    move-object v5, v4

    check-cast v5, Lorg/mozilla/javascript/Function;

    .line 828
    .local v5, "fun":Lorg/mozilla/javascript/Function;
    if-nez v0, :cond_5

    .line 829
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 831
    :cond_5
    invoke-interface {v5}, Lorg/mozilla/javascript/Function;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v6

    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    invoke-interface {v5, v0, v6, p0, v7}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 832
    if-eqz v4, :cond_9

    .line 833
    instance-of v6, v4, Lorg/mozilla/javascript/Scriptable;

    if-nez v6, :cond_6

    .line 834
    return-object v4

    .line 836
    :cond_6
    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-eq p1, v6, :cond_8

    sget-object v6, Lorg/mozilla/javascript/ScriptRuntime;->FunctionClass:Ljava/lang/Class;

    if-ne p1, v6, :cond_7

    goto :goto_3

    .line 840
    :cond_7
    if-eqz v3, :cond_9

    instance-of v6, v4, Lorg/mozilla/javascript/Wrapper;

    if-eqz v6, :cond_9

    .line 843
    move-object v6, v4

    check-cast v6, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v6}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v6

    .line 844
    .local v6, "u":Ljava/lang/Object;
    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_9

    return-object v6

    .line 838
    .end local v6    # "u":Ljava/lang/Object;
    :cond_8
    :goto_3
    return-object v4

    .line 811
    .end local v2    # "methodName":Ljava/lang/String;
    .end local v3    # "tryToString":Z
    .end local v4    # "v":Ljava/lang/Object;
    .end local v5    # "fun":Lorg/mozilla/javascript/Function;
    :cond_9
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 849
    .end local v1    # "i":I
    :cond_a
    if-nez p1, :cond_b

    const-string/jumbo v1, "undefined"

    goto :goto_5

    :cond_b
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 850
    .local v1, "arg":Ljava/lang/String;
    :goto_5
    const-string v2, "msg.default.value"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2
.end method

.method public static getFunctionPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 2049
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->Function:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/TopLevel;->getBuiltinPrototype(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method public static getGeneratorFunctionPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 2053
    nop

    .line 2054
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->GeneratorFunction:Lorg/mozilla/javascript/TopLevel$Builtins;

    .line 2053
    invoke-static {v0, v1}, Lorg/mozilla/javascript/TopLevel;->getBuiltinPrototype(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method public static getObjectPrototype(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 2040
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    sget-object v1, Lorg/mozilla/javascript/TopLevel$Builtins;->Object:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/TopLevel;->getBuiltinPrototype(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    return-object v0
.end method

.method private static getPropWalkingPrototypeChain(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 2301
    nop

    :cond_0
    invoke-interface {p0, p1, p2}, Lorg/mozilla/javascript/Scriptable;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    .line 2302
    .local v0, "result":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 2303
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2304
    if-nez p0, :cond_0

    .line 2305
    :goto_0
    return-object v0
.end method

.method private static getPropWalkingPrototypeChain(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 2216
    nop

    :cond_0
    invoke-interface {p0, p1, p2}, Lorg/mozilla/javascript/Scriptable;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    .line 2217
    .local v0, "result":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 2218
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2219
    if-nez p0, :cond_0

    .line 2220
    :goto_0
    return-object v0
.end method

.method private static getPropWalkingPrototypeChain(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2237
    nop

    :cond_0
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v0

    invoke-interface {v0, p2, p1}, Lorg/mozilla/javascript/SymbolScriptable;->get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    .line 2238
    .local v0, "result":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 2239
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2240
    if-nez p0, :cond_0

    .line 2241
    :goto_0
    return-object v0
.end method

.method public static getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I

    .line 2286
    invoke-static {p0, p1, p0}, Lorg/mozilla/javascript/ScriptableObject;->getPropWalkingPrototypeChain(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;

    .line 2201
    invoke-static {p0, p1, p0}, Lorg/mozilla/javascript/ScriptableObject;->getPropWalkingPrototypeChain(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static getProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2225
    invoke-static {p0, p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getPropWalkingPrototypeChain(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static getPropertyIds(Lorg/mozilla/javascript/Scriptable;)[Ljava/lang/Object;
    .locals 5
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;

    .line 2534
    if-nez p0, :cond_0

    .line 2535
    sget-object v0, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    return-object v0

    .line 2537
    :cond_0
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v0

    .line 2538
    .local v0, "result":[Ljava/lang/Object;
    const/4 v1, 0x0

    .line 2540
    .local v1, "map":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Object;>;"
    :goto_0
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2541
    if-nez p0, :cond_2

    .line 2542
    nop

    .line 2563
    if-eqz v1, :cond_1

    .line 2564
    invoke-virtual {v1}, Ljava/util/HashSet;->toArray()[Ljava/lang/Object;

    move-result-object v0

    .line 2566
    :cond_1
    return-object v0

    .line 2544
    :cond_2
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getIds()[Ljava/lang/Object;

    move-result-object v2

    .line 2545
    .local v2, "ids":[Ljava/lang/Object;
    array-length v3, v2

    if-nez v3, :cond_3

    .line 2546
    goto :goto_0

    .line 2548
    :cond_3
    if-nez v1, :cond_6

    .line 2549
    array-length v3, v0

    if-nez v3, :cond_4

    .line 2550
    move-object v0, v2

    .line 2551
    goto :goto_0

    .line 2553
    :cond_4
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 2554
    .end local v1    # "map":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Object;>;"
    .local v3, "map":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Object;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    array-length v4, v0

    if-eq v1, v4, :cond_5

    .line 2555
    aget-object v4, v0, v1

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 2554
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 2557
    .end local v1    # "i":I
    :cond_5
    const/4 v0, 0x0

    move-object v1, v3

    .line 2559
    .end local v3    # "map":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Object;>;"
    .local v1, "map":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/Object;>;"
    :cond_6
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    array-length v4, v2

    if-eq v3, v4, :cond_7

    .line 2560
    aget-object v4, v2, v3

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 2559
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 2562
    .end local v2    # "ids":[Ljava/lang/Object;
    .end local v3    # "i":I
    :cond_7
    goto :goto_0
.end method

.method private static getPropertyName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/annotation/Annotation;)Ljava/lang/String;
    .locals 4
    .param p0, "methodName"    # Ljava/lang/String;
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "annotation"    # Ljava/lang/annotation/Annotation;

    .line 1295
    if-eqz p1, :cond_0

    .line 1296
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1298
    :cond_0
    const/4 v0, 0x0

    .line 1299
    .local v0, "propName":Ljava/lang/String;
    instance-of v1, p2, Lorg/mozilla/javascript/annotations/JSGetter;

    if-eqz v1, :cond_3

    .line 1300
    move-object v1, p2

    check-cast v1, Lorg/mozilla/javascript/annotations/JSGetter;

    invoke-interface {v1}, Lorg/mozilla/javascript/annotations/JSGetter;->value()Ljava/lang/String;

    move-result-object v0

    .line 1301
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_5

    .line 1302
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-le v1, v2, :cond_5

    const-string v1, "get"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1303
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 1304
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1305
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    .line 1306
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1307
    :cond_2
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1308
    nop

    .line 1309
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v1

    .line 1310
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1315
    :cond_3
    instance-of v1, p2, Lorg/mozilla/javascript/annotations/JSFunction;

    if-eqz v1, :cond_4

    .line 1316
    move-object v1, p2

    check-cast v1, Lorg/mozilla/javascript/annotations/JSFunction;

    invoke-interface {v1}, Lorg/mozilla/javascript/annotations/JSFunction;->value()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1317
    :cond_4
    instance-of v1, p2, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    if-eqz v1, :cond_5

    .line 1318
    move-object v1, p2

    check-cast v1, Lorg/mozilla/javascript/annotations/JSStaticFunction;

    invoke-interface {v1}, Lorg/mozilla/javascript/annotations/JSStaticFunction;->value()Ljava/lang/String;

    move-result-object v0

    .line 1320
    :cond_5
    :goto_0
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_7

    .line 1321
    :cond_6
    move-object v0, p0

    .line 1323
    :cond_7
    return-object v0
.end method

.method public static getSuperProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;
    .locals 1
    .param p0, "superObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # I

    .line 2294
    invoke-static {p0, p2, p1}, Lorg/mozilla/javascript/ScriptableObject;->getPropWalkingPrototypeChain(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static getSuperProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .param p0, "superObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;

    .line 2209
    invoke-static {p0, p2, p1}, Lorg/mozilla/javascript/ScriptableObject;->getPropWalkingPrototypeChain(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static getSuperProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;
    .locals 1
    .param p0, "superObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2230
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->getPropWalkingPrototypeChain(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;

    .line 2102
    nop

    :goto_0
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2103
    .local v0, "parent":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    .line 2104
    return-object p0

    .line 2106
    :cond_0
    move-object p0, v0

    .line 2107
    .end local v0    # "parent":Lorg/mozilla/javascript/Scriptable;
    goto :goto_0
.end method

.method public static getTopScopeValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Ljava/lang/Object;

    .line 2659
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->getTopLevelScope(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2661
    :cond_0
    instance-of v0, p0, Lorg/mozilla/javascript/ScriptableObject;

    if-eqz v0, :cond_1

    .line 2662
    move-object v0, p0

    check-cast v0, Lorg/mozilla/javascript/ScriptableObject;

    .line 2663
    .local v0, "so":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAssociatedValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2664
    .local v1, "value":Ljava/lang/Object;
    if-eqz v1, :cond_1

    .line 2665
    return-object v1

    .line 2668
    .end local v0    # "so":Lorg/mozilla/javascript/ScriptableObject;
    .end local v1    # "value":Ljava/lang/Object;
    :cond_1
    invoke-interface {p0}, Lorg/mozilla/javascript/Scriptable;->getPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object p0

    .line 2669
    if-nez p0, :cond_0

    .line 2670
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getTypedProperty(Lorg/mozilla/javascript/Scriptable;ILjava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .param p0, "s"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "I",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 2263
    .local p2, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;I)Ljava/lang/Object;

    move-result-object v0

    .line 2264
    .local v0, "val":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    .line 2265
    const/4 v0, 0x0

    .line 2267
    :cond_0
    invoke-static {v0, p2}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static getTypedProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .param p0, "s"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 2325
    .local p2, "type":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 2326
    .local v0, "val":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-ne v0, v1, :cond_0

    .line 2327
    const/4 v0, 0x0

    .line 2329
    :cond_0
    invoke-static {v0, p2}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public static hasProperty(Lorg/mozilla/javascript/Scriptable;I)Z
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I

    .line 2382
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;

    .line 2346
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static hasProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Z
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 2387
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected static isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z
    .locals 1
    .param p0, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1967
    const-string v0, "get"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "set"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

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

.method protected static isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z
    .locals 1
    .param p0, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1957
    const-string/jumbo v0, "value"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string/jumbo v0, "writable"

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->hasProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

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

.method protected static isFalse(Ljava/lang/Object;)Z
    .locals 1
    .param p0, "value"    # Ljava/lang/Object;

    .line 1892
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method protected static isGenericDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z
    .locals 1
    .param p0, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1977
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected static isTrue(Ljava/lang/Object;)Z
    .locals 1
    .param p0, "value"    # Ljava/lang/Object;

    .line 1888
    sget-object v0, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq p0, v0, :cond_0

    invoke-static {p0}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private putConstImpl(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Z
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "value"    # Ljava/lang/Object;
    .param p5, "constFlag"    # I

    .line 2756
    if-eqz p5, :cond_7

    .line 2757
    iget-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 2758
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 2759
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->isStrictMode()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 2760
    :cond_0
    const-string v2, "msg.not.extensible"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 2764
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    :cond_1
    :goto_0
    if-eq p0, p3, :cond_2

    .line 2765
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2766
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_3

    .line 2767
    return v1

    .line 2769
    .end local v0    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_2
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_4

    .line 2770
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2771
    .restart local v0    # "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_3

    .line 2772
    return v1

    .line 2789
    :cond_3
    invoke-virtual {v0, p4, p0, p3}, Lorg/mozilla/javascript/Slot;->setValue(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v1

    return v1

    .line 2775
    .end local v0    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_4
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 2777
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/16 v2, 0xd

    invoke-virtual {v0, p1, p2, v2}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2778
    .restart local v0    # "slot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v2

    .line 2779
    .local v2, "attr":I
    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_6

    .line 2781
    and-int/lit8 v3, v2, 0x8

    if-eqz v3, :cond_5

    .line 2782
    iput-object p4, v0, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 2784
    const/16 v3, 0x8

    if-eq p5, v3, :cond_5

    .line 2785
    and-int/lit8 v3, v2, -0x9

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 2787
    :cond_5
    return v1

    .line 2780
    :cond_6
    const-string v1, "msg.var.redecl"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 2756
    .end local v0    # "slot":Lorg/mozilla/javascript/Slot;
    .end local v2    # "attr":I
    :cond_7
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public static putConstProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .line 2446
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2447
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 2448
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ConstProperties;

    invoke-interface {v1, p1, p0, p2}, Lorg/mozilla/javascript/ConstProperties;->putConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2449
    :cond_1
    return-void
.end method

.method private putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z
    .locals 5
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .param p3, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "value"    # Ljava/lang/Object;
    .param p5, "isThrow"    # Z

    .line 2712
    const-string v0, "msg.not.extensible"

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p0, p3, :cond_4

    .line 2713
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v3

    .line 2714
    .local v3, "slot":Lorg/mozilla/javascript/Slot;
    iget-boolean v4, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    if-nez v4, :cond_3

    if-eqz v3, :cond_0

    instance-of v4, v3, Lorg/mozilla/javascript/AccessorSlot;

    if-nez v4, :cond_3

    .line 2717
    invoke-virtual {v3}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v4

    and-int/2addr v1, v4

    if-eqz v1, :cond_1

    :cond_0
    if-nez p5, :cond_2

    :cond_1
    goto :goto_0

    .line 2719
    :cond_2
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 2721
    :cond_3
    :goto_0
    if-nez v3, :cond_a

    .line 2722
    return v2

    .line 2724
    .end local v3    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_4
    iget-boolean v3, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    if-nez v3, :cond_8

    .line 2725
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v3

    .line 2726
    .restart local v3    # "slot":Lorg/mozilla/javascript/Slot;
    if-eqz v3, :cond_5

    instance-of v4, v3, Lorg/mozilla/javascript/AccessorSlot;

    if-nez v4, :cond_6

    .line 2728
    invoke-virtual {v3}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v4

    and-int/2addr v4, v1

    if-eqz v4, :cond_6

    :cond_5
    if-nez p5, :cond_7

    .line 2732
    :cond_6
    if-nez v3, :cond_a

    .line 2733
    return v1

    .line 2730
    :cond_7
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 2736
    .end local v3    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_8
    iget-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    if-eqz v0, :cond_9

    .line 2737
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 2739
    :cond_9
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2, v2}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v3

    .line 2741
    .restart local v3    # "slot":Lorg/mozilla/javascript/Slot;
    :cond_a
    invoke-virtual {v3, p4, p0, p3, p5}, Lorg/mozilla/javascript/Slot;->setValue(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Z)Z

    move-result v0

    return v0
.end method

.method public static putProperty(Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)V
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "index"    # I
    .param p2, "value"    # Ljava/lang/Object;

    .line 2467
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;I)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2468
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 2469
    :cond_0
    invoke-interface {v0, p1, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2470
    return-void
.end method

.method public static putProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .line 2406
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2407
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 2408
    :cond_0
    invoke-interface {v0, p1, p0, p2}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2409
    return-void
.end method

.method public static putProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;)V
    .locals 2
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "value"    # Ljava/lang/Object;

    .line 2419
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2420
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 2421
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v1

    invoke-interface {v1, p1, p0, p2}, Lorg/mozilla/javascript/SymbolScriptable;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2422
    return-void
.end method

.method public static putSuperProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;ILjava/lang/Object;)V
    .locals 0
    .param p0, "superObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "index"    # I
    .param p3, "value"    # Ljava/lang/Object;

    .line 2475
    invoke-interface {p0, p2, p1, p3}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2476
    return-void
.end method

.method public static putSuperProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .param p0, "superObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/Object;

    .line 2414
    invoke-interface {p0, p2, p1, p3}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2415
    return-void
.end method

.method public static putSuperProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;)V
    .locals 1
    .param p0, "superObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p3, "value"    # Ljava/lang/Object;

    .line 2427
    invoke-static {p0}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v0

    invoke-interface {v0, p2, p1, p3}, Lorg/mozilla/javascript/SymbolScriptable;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 2428
    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 4
    .param p1, "in"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 2915
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 2917
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    .line 2918
    .local v0, "tableSize":I
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptableObject;->createSlotMap(I)Lorg/mozilla/javascript/SlotMapContainer;

    move-result-object v1

    iput-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    .line 2919
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 2920
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Slot;

    .line 2921
    .local v2, "slot":Lorg/mozilla/javascript/Slot;
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, v2}, Lorg/mozilla/javascript/SlotMapContainer;->add(Lorg/mozilla/javascript/Slot;)V

    .line 2919
    .end local v2    # "slot":Lorg/mozilla/javascript/Slot;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2923
    .end local v1    # "i":I
    :cond_0
    return-void
.end method

.method public static redefineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Z)V
    .locals 4
    .param p0, "obj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isConst"    # Z

    .line 2358
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getBase(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 2359
    .local v0, "base":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    return-void

    .line 2360
    :cond_0
    instance-of v1, v0, Lorg/mozilla/javascript/ConstProperties;

    if-eqz v1, :cond_2

    .line 2361
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/ConstProperties;

    .line 2363
    .local v1, "cp":Lorg/mozilla/javascript/ConstProperties;
    invoke-interface {v1, p1}, Lorg/mozilla/javascript/ConstProperties;->isConst(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "msg.const.redecl"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 2365
    .end local v1    # "cp":Lorg/mozilla/javascript/ConstProperties;
    :cond_2
    :goto_0
    if-nez p2, :cond_3

    .line 2366
    return-void

    .line 2365
    :cond_3
    const-string v1, "msg.var.redecl"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private replaceExistingLambdaSlot(Lorg/mozilla/javascript/Context;Ljava/lang/String;Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/LambdaAccessorSlot;)Lorg/mozilla/javascript/LambdaAccessorSlot;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "existing"    # Lorg/mozilla/javascript/Slot;
    .param p4, "newSlot"    # Lorg/mozilla/javascript/LambdaAccessorSlot;

    .line 1804
    instance-of v0, p3, Lorg/mozilla/javascript/LambdaAccessorSlot;

    if-eqz v0, :cond_0

    .line 1805
    move-object v0, p3

    check-cast v0, Lorg/mozilla/javascript/LambdaAccessorSlot;

    .local v0, "replacedSlot":Lorg/mozilla/javascript/LambdaAccessorSlot;
    goto :goto_0

    .line 1807
    .end local v0    # "replacedSlot":Lorg/mozilla/javascript/LambdaAccessorSlot;
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/LambdaAccessorSlot;

    invoke-direct {v0, p3}, Lorg/mozilla/javascript/LambdaAccessorSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 1810
    .restart local v0    # "replacedSlot":Lorg/mozilla/javascript/LambdaAccessorSlot;
    :goto_0
    invoke-virtual {v0, p4}, Lorg/mozilla/javascript/LambdaAccessorSlot;->replaceWith(Lorg/mozilla/javascript/LambdaAccessorSlot;)V

    .line 1811
    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/LambdaAccessorSlot;->buildPropertyDescriptor(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v1

    .line 1813
    .local v1, "replacedDesc":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {p0, p2, p3, v1}, Lorg/mozilla/javascript/ScriptableObject;->checkPropertyChangeForSlot(Ljava/lang/Object;Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 1814
    return-object v0
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 5
    .param p1, "out"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2897
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 2898
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0}, Lorg/mozilla/javascript/SlotMapContainer;->readLock()J

    move-result-wide v0

    .line 2900
    .local v0, "stamp":J
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2}, Lorg/mozilla/javascript/SlotMapContainer;->dirtySize()I

    move-result v2

    .line 2901
    .local v2, "objectsCount":I
    if-nez v2, :cond_0

    .line 2902
    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    goto :goto_1

    .line 2904
    :cond_0
    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 2905
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3}, Lorg/mozilla/javascript/SlotMapContainer;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/Slot;

    .line 2906
    .local v4, "slot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {p1, v4}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2907
    .end local v4    # "slot":Lorg/mozilla/javascript/Slot;
    goto :goto_0

    .line 2910
    .end local v2    # "objectsCount":I
    :cond_1
    :goto_1
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v2, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2911
    nop

    .line 2912
    return-void

    .line 2910
    :catchall_0
    move-exception v2

    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, v0, v1}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2911
    throw v2
.end method


# virtual methods
.method addLazilyInitializedValue(Ljava/lang/String;ILorg/mozilla/javascript/LazilyLoadedCtor;I)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "init"    # Lorg/mozilla/javascript/LazilyLoadedCtor;
    .param p4, "attributes"    # I

    .line 691
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 692
    :cond_1
    :goto_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 693
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    new-instance v1, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, p1, p2, v1}, Lorg/mozilla/javascript/SlotMapContainer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/LazyLoadSlot;

    .line 694
    .local v0, "lslot":Lorg/mozilla/javascript/LazyLoadSlot;
    invoke-virtual {v0, p4}, Lorg/mozilla/javascript/LazyLoadSlot;->setAttributes(I)V

    .line 695
    iput-object p3, v0, Lorg/mozilla/javascript/LazyLoadSlot;->value:Ljava/lang/Object;

    .line 696
    return-void
.end method

.method protected applyDescriptorToAttributeBitset(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .param p1, "attributes"    # I
    .param p2, "enumerable"    # Ljava/lang/Object;
    .param p3, "writable"    # Ljava/lang/Object;
    .param p4, "configurable"    # Ljava/lang/Object;

    .line 1926
    sget-object v0, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq p2, v0, :cond_1

    .line 1928
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1929
    and-int/lit8 v0, p1, -0x3

    goto :goto_0

    .line 1930
    :cond_0
    or-int/lit8 v0, p1, 0x2

    :goto_0
    move p1, v0

    .line 1933
    :cond_1
    sget-object v0, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq p3, v0, :cond_3

    .line 1935
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1936
    and-int/lit8 v0, p1, -0x2

    goto :goto_1

    .line 1937
    :cond_2
    or-int/lit8 v0, p1, 0x1

    :goto_1
    move p1, v0

    .line 1940
    :cond_3
    sget-object v0, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq p4, v0, :cond_5

    .line 1942
    invoke-static {p4}, Lorg/mozilla/javascript/ScriptRuntime;->toBoolean(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1943
    and-int/lit8 v0, p1, -0x5

    goto :goto_2

    .line 1944
    :cond_4
    or-int/lit8 v0, p1, 0x4

    :goto_2
    move p1, v0

    .line 1947
    :cond_5
    return p1
.end method

.method public final declared-synchronized associateValue(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "value"    # Ljava/lang/Object;

    monitor-enter p0

    .line 2689
    if-eqz p2, :cond_1

    .line 2690
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->associatedValues:Ljava/util/Map;

    .line 2691
    .local v0, "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/lang/Object;>;"
    if-nez v0, :cond_0

    .line 2692
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    move-object v0, v1

    .line 2693
    iput-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->associatedValues:Ljava/util/Map;

    .line 2695
    .end local p0    # "this":Lorg/mozilla/javascript/ScriptableObject;
    :cond_0
    invoke-static {v0, p1, p2}, Lorg/mozilla/javascript/Kit;->initHash(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v1

    .line 2688
    .end local v0    # "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/lang/Object;>;"
    .end local p1    # "key":Ljava/lang/Object;
    .end local p2    # "value":Ljava/lang/Object;
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 2689
    .restart local p1    # "key":Ljava/lang/Object;
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_1
    :try_start_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 2688
    .end local p1    # "key":Ljava/lang/Object;
    .end local p2    # "value":Ljava/lang/Object;
    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public avoidObjectDetection()Z
    .locals 1

    .line 881
    const/4 v0, 0x0

    return v0
.end method

.method protected checkPropertyChangeForSlot(Ljava/lang/Object;Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/ScriptableObject;)V
    .locals 5
    .param p1, "id"    # Ljava/lang/Object;
    .param p2, "current"    # Lorg/mozilla/javascript/Slot;
    .param p3, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1845
    const/4 v0, 0x0

    if-nez p2, :cond_1

    .line 1846
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v1, "msg.not.extensible"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 1848
    :cond_1
    invoke-virtual {p2}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v1

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_c

    .line 1849
    const-string v1, "configurable"

    invoke-static {p3, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 1851
    invoke-virtual {p2}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v1

    and-int/lit8 v1, v1, 0x2

    const/4 v2, 0x1

    if-nez v1, :cond_2

    move v0, v2

    .line 1852
    :cond_2
    const-string v1, "enumerable"

    invoke-static {p3, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v1

    if-ne v0, v1, :cond_a

    .line 1855
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v0

    .line 1856
    .local v0, "isData":Z
    invoke-static {p3}, Lorg/mozilla/javascript/ScriptableObject;->isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v1

    .line 1857
    .local v1, "isAccessor":Z
    if-nez v0, :cond_3

    if-nez v1, :cond_3

    goto/16 :goto_0

    .line 1859
    :cond_3
    if-eqz v0, :cond_6

    .line 1860
    invoke-virtual {p2}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v3

    and-int/2addr v2, v3

    if-eqz v2, :cond_c

    .line 1861
    const-string/jumbo v2, "writable"

    invoke-static {p3, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1866
    const-string/jumbo v2, "value"

    invoke-static {p3, v2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p2, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    invoke-virtual {p0, v2, v3}, Lorg/mozilla/javascript/ScriptableObject;->sameValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    .line 1867
    :cond_4
    const-string v2, "msg.change.value.with.writable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1862
    :cond_5
    const-string v2, "msg.change.writable.false.to.true.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1870
    :cond_6
    if-eqz v1, :cond_9

    instance-of v2, p2, Lorg/mozilla/javascript/AccessorSlot;

    if-eqz v2, :cond_9

    .line 1871
    move-object v2, p2

    check-cast v2, Lorg/mozilla/javascript/AccessorSlot;

    .line 1872
    .local v2, "accessor":Lorg/mozilla/javascript/AccessorSlot;
    const-string/jumbo v3, "set"

    invoke-static {p3, v3}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/AccessorSlot;->isSameSetterFunction(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 1876
    const-string v3, "get"

    invoke-static {p3, v3}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/mozilla/javascript/AccessorSlot;->isSameGetterFunction(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1879
    .end local v2    # "accessor":Lorg/mozilla/javascript/AccessorSlot;
    goto :goto_0

    .line 1877
    .restart local v2    # "accessor":Lorg/mozilla/javascript/AccessorSlot;
    :cond_7
    const-string v3, "msg.change.getter.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 1873
    :cond_8
    const-string v3, "msg.change.setter.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v3

    throw v3

    .line 1880
    .end local v2    # "accessor":Lorg/mozilla/javascript/AccessorSlot;
    :cond_9
    const-string v2, "msg.change.property.data.to.accessor.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1853
    .end local v0    # "isData":Z
    .end local v1    # "isAccessor":Z
    :cond_a
    const-string v0, "msg.change.enumerable.with.configurable.false"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 1850
    :cond_b
    const-string v0, "msg.change.configurable.false.to.true"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 1885
    :cond_c
    :goto_0
    return-void
.end method

.method protected checkPropertyDefinition(Lorg/mozilla/javascript/ScriptableObject;)V
    .locals 4
    .param p1, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1831
    const-string v0, "get"

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1832
    .local v0, "getter":Ljava/lang/Object;
    sget-object v1, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v0, v1, :cond_1

    instance-of v1, v0, Lorg/mozilla/javascript/Callable;

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1833
    :cond_0
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1835
    :cond_1
    :goto_0
    const-string/jumbo v1, "set"

    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1836
    .local v1, "setter":Ljava/lang/Object;
    sget-object v2, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v1, v2, :cond_3

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-eq v1, v2, :cond_3

    instance-of v2, v1, Lorg/mozilla/javascript/Callable;

    if-eqz v2, :cond_2

    goto :goto_1

    .line 1837
    :cond_2
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;)Ljava/lang/RuntimeException;

    move-result-object v2

    throw v2

    .line 1839
    :cond_3
    :goto_1
    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {p1}, Lorg/mozilla/javascript/ScriptableObject;->isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_2

    .line 1840
    :cond_4
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "msg.both.data.and.accessor.desc"

    invoke-static {v3, v2}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v2

    throw v2

    .line 1842
    :cond_5
    :goto_2
    return-void
.end method

.method public defineConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 447
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    const/16 v5, 0x8

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "start":Lorg/mozilla/javascript/Scriptable;
    .local v1, "name":Ljava/lang/String;
    .local v3, "start":Lorg/mozilla/javascript/Scriptable;
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->putConstImpl(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 449
    :cond_0
    if-eq v3, v0, :cond_2

    .line 450
    instance-of p1, v3, Lorg/mozilla/javascript/ConstProperties;

    if-eqz p1, :cond_1

    move-object p1, v3

    check-cast p1, Lorg/mozilla/javascript/ConstProperties;

    invoke-interface {p1, v1, v3}, Lorg/mozilla/javascript/ConstProperties;->defineConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)V

    .line 451
    :cond_1
    return-void

    .line 449
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1
.end method

.method public defineFunctionProperties([Ljava/lang/String;Ljava/lang/Class;I)V
    .locals 6
    .param p1, "names"    # [Ljava/lang/String;
    .param p3, "attributes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;I)V"
        }
    .end annotation

    .line 2023
    .local p2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p2}, Lorg/mozilla/javascript/FunctionObject;->getMethodList(Ljava/lang/Class;)[Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2024
    .local v0, "methods":[Ljava/lang/reflect/Method;
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 2025
    .local v3, "name":Ljava/lang/String;
    invoke-static {v0, v3}, Lorg/mozilla/javascript/FunctionObject;->findSingleMethod([Ljava/lang/reflect/Method;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 2026
    .local v4, "m":Ljava/lang/reflect/Method;
    if-eqz v4, :cond_0

    .line 2029
    new-instance v5, Lorg/mozilla/javascript/FunctionObject;

    invoke-direct {v5, v3, v4, p0}, Lorg/mozilla/javascript/FunctionObject;-><init>(Ljava/lang/String;Ljava/lang/reflect/Member;Lorg/mozilla/javascript/Scriptable;)V

    .line 2030
    .local v5, "f":Lorg/mozilla/javascript/FunctionObject;
    invoke-virtual {p0, v3, v5, p3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 2024
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "m":Ljava/lang/reflect/Method;
    .end local v5    # "f":Lorg/mozilla/javascript/FunctionObject;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2027
    .restart local v3    # "name":Ljava/lang/String;
    .restart local v4    # "m":Ljava/lang/reflect/Method;
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.method.not.found"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 2032
    .end local v3    # "name":Ljava/lang/String;
    .end local v4    # "m":Ljava/lang/reflect/Method;
    :cond_1
    return-void
.end method

.method public defineOwnProperties(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ScriptableObject;)V
    .locals 6
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "props"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1602
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v0

    .line 1603
    .local v0, "ids":[Ljava/lang/Object;
    array-length v1, v0

    new-array v1, v1, [Lorg/mozilla/javascript/ScriptableObject;

    .line 1604
    .local v1, "descs":[Lorg/mozilla/javascript/ScriptableObject;
    const/4 v2, 0x0

    .local v2, "i":I
    array-length v3, v0

    .local v3, "len":I
    :goto_0
    if-ge v2, v3, :cond_0

    .line 1605
    aget-object v4, v0, v2

    invoke-static {p2, v4, p1}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectElem(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v4

    .line 1606
    .local v4, "descObj":Ljava/lang/Object;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptableObject;->ensureScriptableObject(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v5

    .line 1607
    .local v5, "desc":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {p0, v5}, Lorg/mozilla/javascript/ScriptableObject;->checkPropertyDefinition(Lorg/mozilla/javascript/ScriptableObject;)V

    .line 1608
    aput-object v5, v1, v2

    .line 1604
    .end local v4    # "descObj":Ljava/lang/Object;
    .end local v5    # "desc":Lorg/mozilla/javascript/ScriptableObject;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1610
    .end local v2    # "i":I
    .end local v3    # "len":I
    :cond_0
    const/4 v2, 0x0

    .restart local v2    # "i":I
    array-length v3, v0

    .restart local v3    # "len":I
    :goto_1
    if-ge v2, v3, :cond_1

    .line 1611
    aget-object v4, v0, v2

    aget-object v5, v1, v2

    invoke-virtual {p0, p1, v4, v5}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)Z

    .line 1610
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1613
    .end local v2    # "i":I
    .end local v3    # "len":I
    :cond_1
    return-void
.end method

.method public defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;)Z
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;
    .param p3, "desc"    # Lorg/mozilla/javascript/ScriptableObject;

    .line 1623
    invoke-virtual {p0, p3}, Lorg/mozilla/javascript/ScriptableObject;->checkPropertyDefinition(Lorg/mozilla/javascript/ScriptableObject;)V

    .line 1624
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/ScriptableObject;->defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)Z

    move-result v0

    return v0
.end method

.method protected defineOwnProperty(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Z)Z
    .locals 15
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;
    .param p3, "desc"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p4, "checkValid"    # Z

    .line 1642
    move-object/from16 v4, p3

    const/4 v0, 0x0

    .line 1643
    .local v0, "key":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 1644
    .local v1, "index":I
    move-object/from16 v3, p2

    instance-of v2, v3, Lorg/mozilla/javascript/Symbol;

    if-eqz v2, :cond_0

    .line 1645
    move-object/from16 v0, p2

    move-object v12, v0

    move v13, v1

    goto :goto_0

    .line 1647
    :cond_0
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v2

    .line 1648
    .local v2, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v5, v2, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v5, :cond_1

    .line 1649
    iget v1, v2, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    move-object v12, v0

    move v13, v1

    goto :goto_0

    .line 1651
    :cond_1
    iget-object v0, v2, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    move-object v12, v0

    move v13, v1

    .line 1658
    .end local v0    # "key":Ljava/lang/Object;
    .end local v1    # "index":I
    .end local v2    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    .local v12, "key":Ljava/lang/Object;
    .local v13, "index":I
    :goto_0
    const-string v0, "enumerable"

    invoke-static {v4, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 1659
    .local v5, "enumerable":Ljava/lang/Object;
    const-string/jumbo v0, "writable"

    invoke-static {v4, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 1660
    .local v6, "writable":Ljava/lang/Object;
    const-string v0, "configurable"

    invoke-static {v4, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 1661
    .local v7, "configurable":Ljava/lang/Object;
    const-string v0, "get"

    invoke-static {v4, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 1662
    .local v9, "getter":Ljava/lang/Object;
    const-string/jumbo v0, "set"

    invoke-static {v4, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 1663
    .local v10, "setter":Ljava/lang/Object;
    const-string/jumbo v0, "value"

    invoke-static {v4, v0}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .line 1664
    .local v11, "value":Ljava/lang/Object;
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptableObject;->isAccessorDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v8

    .line 1668
    .local v8, "accessorDescriptor":Z
    iget-object v14, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    new-instance v0, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda0;

    move-object v1, p0

    move/from16 v2, p4

    invoke-direct/range {v0 .. v11}, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/javascript/ScriptableObject;ZLjava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v14, v12, v13, v0}, Lorg/mozilla/javascript/SlotMapContainer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;

    .line 1731
    const/4 v0, 0x1

    return v0
.end method

.method public defineProperty(Ljava/lang/String;Ljava/lang/Class;I)V
    .locals 12
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p3, "attributes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;I)V"
        }
    .end annotation

    .line 1438
    .local p2, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 1439
    .local v0, "length":I
    if-eqz v0, :cond_2

    .line 1440
    add-int/lit8 v1, v0, 0x3

    new-array v1, v1, [C

    .line 1441
    .local v1, "buf":[C
    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-virtual {p1, v2, v0, v1, v3}, Ljava/lang/String;->getChars(II[CI)V

    .line 1442
    aget-char v4, v1, v3

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    aput-char v4, v1, v3

    .line 1443
    const/16 v3, 0x67

    aput-char v3, v1, v2

    .line 1444
    const/16 v3, 0x65

    const/4 v4, 0x1

    aput-char v3, v1, v4

    .line 1445
    const/4 v3, 0x2

    const/16 v4, 0x74

    aput-char v4, v1, v3

    .line 1446
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    .line 1447
    .local v3, "getterName":Ljava/lang/String;
    const/16 v4, 0x73

    aput-char v4, v1, v2

    .line 1448
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([C)V

    .line 1450
    .local v2, "setterName":Ljava/lang/String;
    invoke-static {p2}, Lorg/mozilla/javascript/FunctionObject;->getMethodList(Ljava/lang/Class;)[Ljava/lang/reflect/Method;

    move-result-object v4

    .line 1451
    .local v4, "methods":[Ljava/lang/reflect/Method;
    invoke-static {v4, v3}, Lorg/mozilla/javascript/FunctionObject;->findSingleMethod([Ljava/lang/reflect/Method;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 1452
    .local v8, "getter":Ljava/lang/reflect/Method;
    invoke-static {v4, v2}, Lorg/mozilla/javascript/FunctionObject;->findSingleMethod([Ljava/lang/reflect/Method;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v11

    .line 1453
    .local v11, "setter":Ljava/lang/reflect/Method;
    if-nez v11, :cond_0

    or-int/lit8 p3, p3, 0x1

    :cond_0
    move v10, p3

    .line 1454
    .end local p3    # "attributes":I
    .local v10, "attributes":I
    if-nez v11, :cond_1

    const/4 p3, 0x0

    move-object v9, p3

    goto :goto_0

    :cond_1
    move-object v9, v11

    :goto_0
    const/4 v7, 0x0

    move-object v5, p0

    move-object v6, p1

    .end local p1    # "propertyName":Ljava/lang/String;
    .local v6, "propertyName":Ljava/lang/String;
    invoke-virtual/range {v5 .. v10}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;I)V

    .line 1455
    return-void

    .line 1439
    .end local v1    # "buf":[C
    .end local v2    # "setterName":Ljava/lang/String;
    .end local v3    # "getterName":Ljava/lang/String;
    .end local v4    # "methods":[Ljava/lang/reflect/Method;
    .end local v6    # "propertyName":Ljava/lang/String;
    .end local v8    # "getter":Ljava/lang/reflect/Method;
    .end local v10    # "attributes":I
    .end local v11    # "setter":Ljava/lang/reflect/Method;
    .restart local p1    # "propertyName":Ljava/lang/String;
    .restart local p3    # "attributes":I
    :cond_2
    move-object v6, p1

    .end local p1    # "propertyName":Ljava/lang/String;
    .restart local v6    # "propertyName":Ljava/lang/String;
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V
    .locals 1
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "attributes"    # I

    .line 1343
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 1344
    invoke-virtual {p0, p1, p0, p2}, Lorg/mozilla/javascript/ScriptableObject;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1345
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(Ljava/lang/String;I)V

    .line 1346
    return-void
.end method

.method public defineProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;I)V
    .locals 8
    .param p1, "propertyName"    # Ljava/lang/String;
    .param p2, "delegateTo"    # Ljava/lang/Object;
    .param p3, "getter"    # Ljava/lang/reflect/Method;
    .param p4, "setter"    # Ljava/lang/reflect/Method;
    .param p5, "attributes"    # I

    .line 1506
    const/4 v0, 0x0

    .line 1507
    .local v0, "getterBox":Lorg/mozilla/javascript/MemberBox;
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p3, :cond_8

    .line 1508
    new-instance v3, Lorg/mozilla/javascript/MemberBox;

    invoke-direct {v3, p3}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Method;)V

    move-object v0, v3

    .line 1511
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v3

    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1512
    if-eqz p2, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    .line 1513
    .local v3, "delegatedForm":Z
    :goto_0
    iput-object p2, v0, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    goto :goto_1

    .line 1515
    .end local v3    # "delegatedForm":Z
    :cond_1
    const/4 v3, 0x1

    .line 1518
    .restart local v3    # "delegatedForm":Z
    sget-object v4, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    iput-object v4, v0, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    .line 1521
    :goto_1
    const/4 v4, 0x0

    .line 1522
    .local v4, "errorId":Ljava/lang/String;
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 1523
    .local v5, "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v6, v5

    if-nez v6, :cond_2

    .line 1524
    if-eqz v3, :cond_6

    .line 1525
    const-string v4, "msg.obj.getter.parms"

    goto :goto_3

    .line 1527
    :cond_2
    array-length v6, v5

    if-ne v6, v1, :cond_5

    .line 1528
    aget-object v6, v5, v2

    .line 1530
    .local v6, "argType":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-eq v6, v7, :cond_3

    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableObjectClass:Ljava/lang/Class;

    if-eq v6, v7, :cond_3

    .line 1532
    const-string v4, "msg.bad.getter.parms"

    goto :goto_2

    .line 1533
    :cond_3
    if-nez v3, :cond_4

    .line 1534
    const-string v4, "msg.bad.getter.parms"

    .line 1536
    .end local v6    # "argType":Ljava/lang/Object;
    :cond_4
    :goto_2
    goto :goto_3

    .line 1537
    :cond_5
    const-string v4, "msg.bad.getter.parms"

    .line 1539
    :cond_6
    :goto_3
    if-nez v4, :cond_7

    goto :goto_4

    .line 1540
    :cond_7
    invoke-virtual {p3}, Ljava/lang/reflect/Method;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v4, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 1544
    .end local v3    # "delegatedForm":Z
    .end local v4    # "errorId":Ljava/lang/String;
    .end local v5    # "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_8
    :goto_4
    const/4 v3, 0x0

    .line 1545
    .local v3, "setterBox":Lorg/mozilla/javascript/MemberBox;
    if-eqz p4, :cond_12

    .line 1546
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v4

    sget-object v5, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_11

    .line 1549
    new-instance v4, Lorg/mozilla/javascript/MemberBox;

    invoke-direct {v4, p4}, Lorg/mozilla/javascript/MemberBox;-><init>(Ljava/lang/reflect/Method;)V

    move-object v3, v4

    .line 1552
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v4

    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v4

    if-nez v4, :cond_a

    .line 1553
    if-eqz p2, :cond_9

    move v4, v1

    goto :goto_5

    :cond_9
    move v4, v2

    .line 1554
    .local v4, "delegatedForm":Z
    :goto_5
    iput-object p2, v3, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    goto :goto_6

    .line 1556
    .end local v4    # "delegatedForm":Z
    :cond_a
    const/4 v4, 0x1

    .line 1559
    .restart local v4    # "delegatedForm":Z
    sget-object v5, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    iput-object v5, v3, Lorg/mozilla/javascript/MemberBox;->delegateTo:Ljava/lang/Object;

    .line 1562
    :goto_6
    const/4 v5, 0x0

    .line 1563
    .local v5, "errorId":Ljava/lang/String;
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 1564
    .local v6, "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    array-length v7, v6

    if-ne v7, v1, :cond_b

    .line 1565
    if-eqz v4, :cond_f

    .line 1566
    const-string v5, "msg.setter2.expected"

    goto :goto_8

    .line 1568
    :cond_b
    array-length v1, v6

    const/4 v7, 0x2

    if-ne v1, v7, :cond_e

    .line 1569
    aget-object v1, v6, v2

    .line 1571
    .local v1, "argType":Ljava/lang/Object;
    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableClass:Ljava/lang/Class;

    if-eq v1, v7, :cond_c

    sget-object v7, Lorg/mozilla/javascript/ScriptRuntime;->ScriptableObjectClass:Ljava/lang/Class;

    if-eq v1, v7, :cond_c

    .line 1573
    const-string v5, "msg.setter2.parms"

    goto :goto_7

    .line 1574
    :cond_c
    if-nez v4, :cond_d

    .line 1575
    const-string v5, "msg.setter1.parms"

    .line 1577
    .end local v1    # "argType":Ljava/lang/Object;
    :cond_d
    :goto_7
    goto :goto_8

    .line 1578
    :cond_e
    const-string v5, "msg.setter.parms"

    .line 1580
    :cond_f
    :goto_8
    if-nez v5, :cond_10

    goto :goto_9

    .line 1581
    :cond_10
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v5, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 1547
    .end local v4    # "delegatedForm":Z
    .end local v5    # "errorId":Ljava/lang/String;
    .end local v6    # "parmTypes":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    :cond_11
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "msg.setter.return"

    invoke-static {v2, v1}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v1

    throw v1

    .line 1585
    :cond_12
    :goto_9
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    new-instance v4, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda4;

    invoke-direct {v4}, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v1, p1, v2, v4}, Lorg/mozilla/javascript/SlotMapContainer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;

    move-result-object v1

    check-cast v1, Lorg/mozilla/javascript/AccessorSlot;

    .line 1586
    .local v1, "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    invoke-virtual {v1, p5}, Lorg/mozilla/javascript/AccessorSlot;->setAttributes(I)V

    .line 1587
    if-eqz v0, :cond_13

    .line 1588
    new-instance v2, Lorg/mozilla/javascript/AccessorSlot$MemberBoxGetter;

    invoke-direct {v2, v0}, Lorg/mozilla/javascript/AccessorSlot$MemberBoxGetter;-><init>(Lorg/mozilla/javascript/MemberBox;)V

    iput-object v2, v1, Lorg/mozilla/javascript/AccessorSlot;->getter:Lorg/mozilla/javascript/AccessorSlot$Getter;

    .line 1590
    :cond_13
    if-eqz v3, :cond_14

    .line 1591
    new-instance v2, Lorg/mozilla/javascript/AccessorSlot$MemberBoxSetter;

    invoke-direct {v2, v3}, Lorg/mozilla/javascript/AccessorSlot$MemberBoxSetter;-><init>(Lorg/mozilla/javascript/MemberBox;)V

    iput-object v2, v1, Lorg/mozilla/javascript/AccessorSlot;->setter:Lorg/mozilla/javascript/AccessorSlot$Setter;

    .line 1593
    :cond_14
    return-void
.end method

.method public defineProperty(Ljava/lang/String;Ljava/util/function/Supplier;Ljava/util/function/Consumer;I)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p4, "attributes"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    .line 1750
    .local p2, "getter":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/Object;>;"
    .local p3, "setter":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/lang/Object;>;"
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    new-instance v1, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda5;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Lorg/mozilla/javascript/SlotMapContainer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/LambdaSlot;

    .line 1751
    .local v0, "slot":Lorg/mozilla/javascript/LambdaSlot;
    invoke-virtual {v0, p4}, Lorg/mozilla/javascript/LambdaSlot;->setAttributes(I)V

    .line 1752
    iput-object p2, v0, Lorg/mozilla/javascript/LambdaSlot;->getter:Ljava/util/function/Supplier;

    .line 1753
    iput-object p3, v0, Lorg/mozilla/javascript/LambdaSlot;->setter:Ljava/util/function/Consumer;

    .line 1754
    return-void
.end method

.method public defineProperty(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/util/function/Function;Ljava/util/function/BiConsumer;I)V
    .locals 10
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

    .line 1780
    .local p3, "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local p4, "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    if-nez p3, :cond_1

    if-eqz p4, :cond_0

    goto :goto_0

    .line 1781
    :cond_0
    const-string v0, "at least one of {getter, setter} is required"

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->typeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v0

    throw v0

    .line 1783
    :cond_1
    :goto_0
    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .end local p4    # "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .end local p5    # "attributes":I
    .local v2, "name":Ljava/lang/String;
    .local v4, "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local v5, "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local v6, "attributes":I
    invoke-direct/range {v1 .. v6}, Lorg/mozilla/javascript/ScriptableObject;->createLambdaAccessorSlot(Ljava/lang/Object;ILjava/util/function/Function;Ljava/util/function/BiConsumer;I)Lorg/mozilla/javascript/LambdaAccessorSlot;

    move-result-object v8

    .line 1784
    move-object p2, v4

    move-object p3, v5

    move p4, v6

    .end local v4    # "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .end local v5    # "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .end local v6    # "attributes":I
    .local v8, "newSlot":Lorg/mozilla/javascript/LambdaAccessorSlot;
    .local p2, "getter":Ljava/util/function/Function;, "Ljava/util/function/Function<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local p3, "setter":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;>;"
    .local p4, "attributes":I
    invoke-virtual {v8, p1}, Lorg/mozilla/javascript/LambdaAccessorSlot;->buildPropertyDescriptor(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v9

    .line 1785
    .local v9, "newDesc":Lorg/mozilla/javascript/ScriptableObject;
    invoke-virtual {p0, v9}, Lorg/mozilla/javascript/ScriptableObject;->checkPropertyDefinition(Lorg/mozilla/javascript/ScriptableObject;)V

    .line 1786
    iget-object p5, v1, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    new-instance v4, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda3;

    move-object v6, p1

    move-object v5, v1

    move-object v7, v2

    .end local v2    # "name":Ljava/lang/String;
    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .local v6, "cx":Lorg/mozilla/javascript/Context;
    .local v7, "name":Ljava/lang/String;
    invoke-direct/range {v4 .. v9}, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Context;Ljava/lang/String;Lorg/mozilla/javascript/LambdaAccessorSlot;Lorg/mozilla/javascript/ScriptableObject;)V

    .end local v7    # "name":Ljava/lang/String;
    .restart local v2    # "name":Ljava/lang/String;
    const/4 p1, 0x0

    invoke-virtual {p5, v2, p1, v4}, Lorg/mozilla/javascript/SlotMapContainer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;

    .line 1799
    return-void
.end method

.method public defineProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;II)V
    .locals 1
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "target"    # Lorg/mozilla/javascript/Callable;
    .param p5, "attributes"    # I
    .param p6, "propertyAttributes"    # I

    .line 1400
    new-instance v0, Lorg/mozilla/javascript/LambdaFunction;

    invoke-direct {v0, p1, p2, p3, p4}, Lorg/mozilla/javascript/LambdaFunction;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;ILorg/mozilla/javascript/Callable;)V

    .line 1401
    .local v0, "f":Lorg/mozilla/javascript/LambdaFunction;
    invoke-virtual {v0, p6}, Lorg/mozilla/javascript/LambdaFunction;->setStandardPropertyAttributes(I)V

    .line 1402
    invoke-virtual {p0, p2, v0, p5}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1403
    return-void
.end method

.method public defineProperty(Lorg/mozilla/javascript/Symbol;Ljava/lang/Object;I)V
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "value"    # Ljava/lang/Object;
    .param p3, "attributes"    # I

    .line 1356
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 1357
    invoke-virtual {p0, p1, p0, p2}, Lorg/mozilla/javascript/ScriptableObject;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 1358
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(Lorg/mozilla/javascript/Symbol;I)V

    .line 1359
    return-void
.end method

.method public delete(I)V
    .locals 3
    .param p1, "index"    # I

    .line 399
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 400
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    new-instance v2, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, v0, p1, v2}, Lorg/mozilla/javascript/SlotMapContainer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;

    .line 401
    return-void
.end method

.method public delete(Ljava/lang/String;)V
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .line 386
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 387
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    new-instance v2, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, p1, v0, v2}, Lorg/mozilla/javascript/SlotMapContainer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;

    .line 388
    return-void
.end method

.method public delete(Lorg/mozilla/javascript/Symbol;)V
    .locals 3
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;

    .line 406
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 407
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    new-instance v2, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, p1, v0, v2}, Lorg/mozilla/javascript/SlotMapContainer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;

    .line 408
    return-void
.end method

.method protected equivalentValues(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "value"    # Ljava/lang/Object;

    .line 895
    if-ne p0, p1, :cond_0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    :goto_0
    return-object v0
.end method

.method public get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 259
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    if-eqz v0, :cond_1

    .line 260
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 261
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0, p1}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayElement(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 263
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v0

    .line 266
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 267
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_2

    .line 268
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v1

    .line 270
    :cond_2
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;

    .line 2954
    const/4 v0, 0x0

    .line 2955
    .local v0, "value":Ljava/lang/Object;
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 2956
    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1, p0}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 2957
    :cond_0
    instance-of v1, p1, Lorg/mozilla/javascript/Symbol;

    if-eqz v1, :cond_1

    .line 2958
    move-object v1, p1

    check-cast v1, Lorg/mozilla/javascript/Symbol;

    invoke-virtual {p0, v1, p0}, Lorg/mozilla/javascript/ScriptableObject;->get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 2959
    :cond_1
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_2

    .line 2960
    move-object v1, p1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v1, p0}, Lorg/mozilla/javascript/ScriptableObject;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    .line 2962
    :cond_2
    :goto_0
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v0, v1, :cond_5

    sget-object v1, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v0, v1, :cond_3

    goto :goto_1

    .line 2964
    :cond_3
    instance-of v1, v0, Lorg/mozilla/javascript/Wrapper;

    if-eqz v1, :cond_4

    .line 2965
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/Wrapper;

    invoke-interface {v1}, Lorg/mozilla/javascript/Wrapper;->unwrap()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 2967
    :cond_4
    return-object v0

    .line 2963
    :cond_5
    :goto_1
    const/4 v1, 0x0

    return-object v1
.end method

.method public get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 243
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 244
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_0

    .line 245
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v1

    .line 247
    :cond_0
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public get(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 276
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 277
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_0

    .line 278
    sget-object v1, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v1

    .line 280
    :cond_0
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->getValue(Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public getAllIds()[Ljava/lang/Object;
    .locals 2

    .line 789
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getAssociatedValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;

    .line 2643
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->associatedValues:Ljava/util/Map;

    .line 2644
    .local v0, "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Object;Ljava/lang/Object;>;"
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 2645
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public getAttributes(I)I
    .locals 1
    .param p1, "index"    # I

    .line 537
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributeSlot(Ljava/lang/String;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v0

    return v0
.end method

.method public final getAttributes(ILorg/mozilla/javascript/Scriptable;)I
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 483
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(I)I

    move-result v0

    return v0
.end method

.method public getAttributes(Ljava/lang/String;)I
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 521
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->getAttributeSlot(Ljava/lang/String;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v0

    return v0
.end method

.method public final getAttributes(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)I
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 474
    invoke-virtual {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributes(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getAttributes(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "sym"    # Lorg/mozilla/javascript/Symbol;

    .line 541
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getAttributeSlot(Lorg/mozilla/javascript/Symbol;)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v0

    return v0
.end method

.method public abstract getClassName()Ljava/lang/String;
.end method

.method public getDefaultValue(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 806
    .local p1, "typeHint":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p0, p1}, Lorg/mozilla/javascript/ScriptableObject;->getDefaultValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getExternalArrayData()Lorg/mozilla/javascript/ExternalArrayData;
    .locals 1

    .line 727
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    return-object v0
.end method

.method public getExternalArrayLength()Ljava/lang/Object;
    .locals 1

    .line 735
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getGetterOrSetter(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Z)Ljava/lang/Object;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "isSetter"    # Z

    .line 649
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 650
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 651
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_2

    const/4 v1, 0x0

    return-object v1

    .line 653
    :cond_2
    if-eqz p4, :cond_3

    .line 654
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/javascript/Slot;->getSetterFunction(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Function;

    move-result-object v1

    goto :goto_1

    .line 655
    :cond_3
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/javascript/Slot;->getGetterFunction(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Function;

    move-result-object v1

    :goto_1
    nop

    .line 656
    .local v1, "getterOrSetter":Lorg/mozilla/javascript/Function;
    if-nez v1, :cond_4

    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    goto :goto_2

    :cond_4
    move-object v2, v1

    :goto_2
    return-object v2
.end method

.method public getGetterOrSetter(Ljava/lang/String;IZ)Ljava/lang/Object;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "isSetter"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 674
    invoke-virtual {p0, p1, p2, p0, p3}, Lorg/mozilla/javascript/ScriptableObject;->getGetterOrSetter(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getIds()[Ljava/lang/Object;
    .locals 1

    .line 775
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lorg/mozilla/javascript/ScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getIds(ZZ)[Ljava/lang/Object;
    .locals 10
    .param p1, "getNonEnumerable"    # Z
    .param p2, "getSymbols"    # Z

    .line 2811
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    .line 2813
    .local v0, "externalLen":I
    :goto_0
    if-nez v0, :cond_1

    .line 2814
    sget-object v2, Lorg/mozilla/javascript/ScriptRuntime;->emptyArgs:[Ljava/lang/Object;

    .local v2, "a":[Ljava/lang/Object;
    goto :goto_2

    .line 2816
    .end local v2    # "a":[Ljava/lang/Object;
    :cond_1
    new-array v2, v0, [Ljava/lang/Object;

    .line 2817
    .restart local v2    # "a":[Ljava/lang/Object;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v0, :cond_2

    .line 2818
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    .line 2817
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2821
    .end local v3    # "i":I
    :cond_2
    :goto_2
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3}, Lorg/mozilla/javascript/SlotMapContainer;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2822
    return-object v2

    .line 2825
    :cond_3
    move v3, v0

    .line 2826
    .local v3, "c":I
    iget-object v4, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v4}, Lorg/mozilla/javascript/SlotMapContainer;->readLock()J

    move-result-wide v4

    .line 2828
    .local v4, "stamp":J
    :try_start_0
    iget-object v6, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v6}, Lorg/mozilla/javascript/SlotMapContainer;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/mozilla/javascript/Slot;

    .line 2829
    .local v7, "slot":Lorg/mozilla/javascript/Slot;
    if-nez p1, :cond_4

    invoke-virtual {v7}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v8

    and-int/lit8 v8, v8, 0x2

    if-nez v8, :cond_8

    :cond_4
    if-nez p2, :cond_5

    iget-object v8, v7, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    instance-of v8, v8, Lorg/mozilla/javascript/Symbol;

    if-nez v8, :cond_8

    .line 2831
    :cond_5
    if-ne v3, v0, :cond_6

    .line 2833
    move-object v8, v2

    .line 2834
    .local v8, "oldA":[Ljava/lang/Object;
    iget-object v9, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v9}, Lorg/mozilla/javascript/SlotMapContainer;->dirtySize()I

    move-result v9

    add-int/2addr v9, v0

    new-array v9, v9, [Ljava/lang/Object;

    move-object v2, v9

    .line 2835
    if-eqz v8, :cond_6

    .line 2836
    invoke-static {v8, v1, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2839
    .end local v8    # "oldA":[Ljava/lang/Object;
    :cond_6
    add-int/lit8 v8, v3, 0x1

    .end local v3    # "c":I
    .local v8, "c":I
    :try_start_1
    iget-object v9, v7, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    if-eqz v9, :cond_7

    iget-object v9, v7, Lorg/mozilla/javascript/Slot;->name:Ljava/lang/Object;

    goto :goto_4

    :cond_7
    iget v9, v7, Lorg/mozilla/javascript/Slot;->indexOrHash:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :goto_4
    aput-object v9, v2, v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v3, v8

    .line 2841
    .end local v7    # "slot":Lorg/mozilla/javascript/Slot;
    .end local v8    # "c":I
    .restart local v3    # "c":I
    :cond_8
    goto :goto_3

    .line 2843
    .end local v3    # "c":I
    .restart local v8    # "c":I
    :catchall_0
    move-exception v1

    move v3, v8

    goto :goto_6

    .end local v8    # "c":I
    .restart local v3    # "c":I
    :cond_9
    iget-object v6, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v6, v4, v5}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2844
    nop

    .line 2847
    array-length v6, v2

    add-int/2addr v6, v0

    if-ne v3, v6, :cond_a

    .line 2848
    move-object v1, v2

    .local v1, "result":[Ljava/lang/Object;
    goto :goto_5

    .line 2850
    .end local v1    # "result":[Ljava/lang/Object;
    :cond_a
    new-array v6, v3, [Ljava/lang/Object;

    .line 2851
    .local v6, "result":[Ljava/lang/Object;
    invoke-static {v2, v1, v6, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v6

    .line 2854
    .end local v6    # "result":[Ljava/lang/Object;
    .restart local v1    # "result":[Ljava/lang/Object;
    :goto_5
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v6

    .line 2855
    .local v6, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v6, :cond_b

    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 2857
    sget-object v7, Lorg/mozilla/javascript/ScriptableObject;->KEY_COMPARATOR:Ljava/util/Comparator;

    invoke-static {v1, v7}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 2860
    :cond_b
    return-object v1

    .line 2843
    .end local v1    # "result":[Ljava/lang/Object;
    .end local v6    # "cx":Lorg/mozilla/javascript/Context;
    :catchall_1
    move-exception v1

    :goto_6
    iget-object v6, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v6, v4, v5}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2844
    throw v1
.end method

.method protected getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;

    .line 2926
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->querySlot(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 2927
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 2928
    :cond_0
    invoke-virtual {v0, p1, p0}, Lorg/mozilla/javascript/Slot;->getPropertyDescriptor(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v1

    return-object v1
.end method

.method public getParentScope()Lorg/mozilla/javascript/Scriptable;
    .locals 1

    .line 753
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->parentScopeObject:Lorg/mozilla/javascript/Scriptable;

    return-object v0
.end method

.method public getPrototype()Lorg/mozilla/javascript/Scriptable;
    .locals 1

    .line 741
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->prototypeObject:Lorg/mozilla/javascript/Scriptable;

    return-object v0
.end method

.method public getTypeOf()Ljava/lang/String;
    .locals 1

    .line 187
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->avoidObjectDetection()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "undefined"

    goto :goto_0

    :cond_0
    const-string v0, "object"

    :goto_0
    return-object v0
.end method

.method public has(ILorg/mozilla/javascript/Scriptable;)Z
    .locals 4
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 220
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 221
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    if-ge p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1

    .line 223
    :cond_1
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, p1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1
.end method

.method public has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 208
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public has(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 2
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 229
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public hasInstance(Lorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "instance"    # Lorg/mozilla/javascript/Scriptable;

    .line 867
    invoke-static {p1, p0}, Lorg/mozilla/javascript/ScriptRuntime;->jsDelegatesTo(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0
.end method

.method public isConst(Ljava/lang/String;)Z
    .locals 4
    .param p1, "name"    # Ljava/lang/String;

    .line 461
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 462
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-nez v0, :cond_0

    .line 463
    return v1

    .line 465
    :cond_0
    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v2

    const/4 v3, 0x5

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public isEmpty()Z
    .locals 1

    .line 2950
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0}, Lorg/mozilla/javascript/SlotMapContainer;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isExtensible()Z
    .locals 1

    .line 2111
    iget-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    return v0
.end method

.method protected isGetterOrSetter(Ljava/lang/String;IZ)Z
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "index"    # I
    .param p3, "setter"    # Z

    .line 686
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 687
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Slot;->isSetterSlot()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final isSealed()Z
    .locals 1

    .line 2177
    iget-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    return v0
.end method

.method synthetic lambda$defineOwnProperty$0$org-mozilla-javascript-ScriptableObject(ZLjava/lang/Object;Lorg/mozilla/javascript/ScriptableObject;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/Slot;
    .locals 16
    .param p1, "checkValid"    # Z
    .param p2, "id"    # Ljava/lang/Object;
    .param p3, "desc"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p4, "enumerable"    # Ljava/lang/Object;
    .param p5, "writable"    # Ljava/lang/Object;
    .param p6, "configurable"    # Ljava/lang/Object;
    .param p7, "accessorDescriptor"    # Z
    .param p8, "getter"    # Ljava/lang/Object;
    .param p9, "setter"    # Ljava/lang/Object;
    .param p10, "value"    # Ljava/lang/Object;
    .param p11, "k"    # Ljava/lang/Object;
    .param p12, "ix"    # I
    .param p13, "existing"    # Lorg/mozilla/javascript/Slot;

    .line 1672
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object/from16 v6, p10

    move-object/from16 v7, p13

    if-eqz p1, :cond_0

    .line 1673
    move-object/from16 v8, p2

    move-object/from16 v9, p3

    invoke-virtual {v0, v8, v7, v9}, Lorg/mozilla/javascript/ScriptableObject;->checkPropertyChangeForSlot(Ljava/lang/Object;Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/ScriptableObject;)V

    goto :goto_0

    .line 1672
    :cond_0
    move-object/from16 v8, p2

    move-object/from16 v9, p3

    .line 1679
    :goto_0
    if-nez v7, :cond_1

    .line 1680
    new-instance v10, Lorg/mozilla/javascript/Slot;

    const/4 v11, 0x0

    move-object/from16 v12, p11

    move/from16 v13, p12

    invoke-direct {v10, v12, v13, v11}, Lorg/mozilla/javascript/Slot;-><init>(Ljava/lang/Object;II)V

    .line 1681
    .local v10, "slot":Lorg/mozilla/javascript/Slot;
    nop

    .line 1682
    const/4 v11, 0x7

    invoke-virtual {v0, v11, v1, v2, v3}, Lorg/mozilla/javascript/ScriptableObject;->applyDescriptorToAttributeBitset(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v11

    .local v11, "attributes":I
    goto :goto_1

    .line 1688
    .end local v10    # "slot":Lorg/mozilla/javascript/Slot;
    .end local v11    # "attributes":I
    :cond_1
    move-object/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v10, p13

    .line 1689
    .restart local v10    # "slot":Lorg/mozilla/javascript/Slot;
    nop

    .line 1691
    invoke-virtual {v7}, Lorg/mozilla/javascript/Slot;->getAttributes()I

    move-result v11

    .line 1690
    invoke-virtual {v0, v11, v1, v2, v3}, Lorg/mozilla/javascript/ScriptableObject;->applyDescriptorToAttributeBitset(ILjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v11

    .line 1697
    .restart local v11    # "attributes":I
    :goto_1
    if-eqz p7, :cond_5

    .line 1699
    instance-of v14, v10, Lorg/mozilla/javascript/AccessorSlot;

    if-eqz v14, :cond_2

    .line 1700
    move-object v14, v10

    check-cast v14, Lorg/mozilla/javascript/AccessorSlot;

    .local v14, "fslot":Lorg/mozilla/javascript/AccessorSlot;
    goto :goto_2

    .line 1702
    .end local v14    # "fslot":Lorg/mozilla/javascript/AccessorSlot;
    :cond_2
    new-instance v14, Lorg/mozilla/javascript/AccessorSlot;

    invoke-direct {v14, v10}, Lorg/mozilla/javascript/AccessorSlot;-><init>(Lorg/mozilla/javascript/Slot;)V

    .line 1703
    .restart local v14    # "fslot":Lorg/mozilla/javascript/AccessorSlot;
    move-object v10, v14

    .line 1705
    :goto_2
    sget-object v15, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v4, v15, :cond_3

    .line 1706
    new-instance v15, Lorg/mozilla/javascript/AccessorSlot$FunctionGetter;

    invoke-direct {v15, v4}, Lorg/mozilla/javascript/AccessorSlot$FunctionGetter;-><init>(Ljava/lang/Object;)V

    iput-object v15, v14, Lorg/mozilla/javascript/AccessorSlot;->getter:Lorg/mozilla/javascript/AccessorSlot$Getter;

    .line 1709
    :cond_3
    sget-object v15, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v5, v15, :cond_4

    .line 1710
    new-instance v15, Lorg/mozilla/javascript/AccessorSlot$FunctionSetter;

    invoke-direct {v15, v5}, Lorg/mozilla/javascript/AccessorSlot$FunctionSetter;-><init>(Ljava/lang/Object;)V

    iput-object v15, v14, Lorg/mozilla/javascript/AccessorSlot;->setter:Lorg/mozilla/javascript/AccessorSlot$Setter;

    .line 1712
    :cond_4
    sget-object v15, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    iput-object v15, v14, Lorg/mozilla/javascript/AccessorSlot;->value:Ljava/lang/Object;

    .line 1713
    .end local v14    # "fslot":Lorg/mozilla/javascript/AccessorSlot;
    goto :goto_3

    .line 1714
    :cond_5
    invoke-virtual {v10}, Lorg/mozilla/javascript/Slot;->isValueSlot()Z

    move-result v14

    if-nez v14, :cond_6

    invoke-static {v9}, Lorg/mozilla/javascript/ScriptableObject;->isDataDescriptor(Lorg/mozilla/javascript/ScriptableObject;)Z

    move-result v14

    if-eqz v14, :cond_6

    .line 1716
    new-instance v14, Lorg/mozilla/javascript/Slot;

    invoke-direct {v14, v10}, Lorg/mozilla/javascript/Slot;-><init>(Lorg/mozilla/javascript/Slot;)V

    move-object v10, v14

    .line 1719
    :cond_6
    sget-object v14, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-eq v6, v14, :cond_7

    .line 1720
    iput-object v6, v10, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    goto :goto_3

    .line 1721
    :cond_7
    if-nez v7, :cond_8

    .line 1723
    sget-object v14, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    iput-object v14, v10, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 1728
    :cond_8
    :goto_3
    invoke-virtual {v10, v11}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 1729
    return-object v10
.end method

.method synthetic lambda$defineProperty$1$org-mozilla-javascript-ScriptableObject(Lorg/mozilla/javascript/Context;Ljava/lang/String;Lorg/mozilla/javascript/LambdaAccessorSlot;Lorg/mozilla/javascript/ScriptableObject;Ljava/lang/Object;ILorg/mozilla/javascript/Slot;)Lorg/mozilla/javascript/LambdaAccessorSlot;
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "newSlot"    # Lorg/mozilla/javascript/LambdaAccessorSlot;
    .param p4, "newDesc"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p5, "id"    # Ljava/lang/Object;
    .param p6, "index"    # I
    .param p7, "existing"    # Lorg/mozilla/javascript/Slot;

    .line 1790
    if-eqz p7, :cond_0

    .line 1794
    invoke-direct {p0, p1, p2, p7, p3}, Lorg/mozilla/javascript/ScriptableObject;->replaceExistingLambdaSlot(Lorg/mozilla/javascript/Context;Ljava/lang/String;Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/LambdaAccessorSlot;)Lorg/mozilla/javascript/LambdaAccessorSlot;

    move-result-object v0

    return-object v0

    .line 1796
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0, p4}, Lorg/mozilla/javascript/ScriptableObject;->checkPropertyChangeForSlot(Ljava/lang/Object;Lorg/mozilla/javascript/Slot;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 1797
    return-object p3
.end method

.method public preventExtensions()Z
    .locals 1

    .line 2115
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/javascript/ScriptableObject;->isExtensible:Z

    .line 2116
    const/4 v0, 0x1

    return v0
.end method

.method public put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 4
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 324
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    if-eqz v0, :cond_1

    .line 325
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0}, Lorg/mozilla/javascript/ExternalArrayData;->getArrayLength()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 326
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    invoke-interface {v0, p1, p3}, Lorg/mozilla/javascript/ExternalArrayData;->setArrayElement(ILjava/lang/Object;)V

    .line 337
    return-void

    .line 328
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/JavaScriptException;

    .line 330
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v1

    sget-object v2, Lorg/mozilla/javascript/TopLevel$NativeErrors;->RangeError:Lorg/mozilla/javascript/TopLevel$NativeErrors;

    const-string v3, "External array index out of bounds "

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 329
    invoke-static {v1, p0, v2, v3}, Lorg/mozilla/javascript/ScriptRuntime;->newNativeError(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$NativeErrors;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lorg/mozilla/javascript/JavaScriptException;-><init>(Ljava/lang/Object;Ljava/lang/String;I)V

    throw v0

    .line 340
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Context;->isCurrentContextStrict()Z

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/ScriptableObject;->putOwnProperty(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 342
    :cond_2
    if-eq p2, p0, :cond_3

    .line 343
    invoke-interface {p2, p1, p2, p3}, Lorg/mozilla/javascript/Scriptable;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 344
    return-void

    .line 342
    :cond_3
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 297
    invoke-static {}, Lorg/mozilla/javascript/Context;->isCurrentContextStrict()Z

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/ScriptableObject;->putOwnProperty(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 299
    :cond_0
    if-eq p2, p0, :cond_1

    .line 300
    invoke-interface {p2, p1, p2, p3}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 301
    return-void

    .line 299
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 1
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 360
    invoke-static {}, Lorg/mozilla/javascript/Context;->isCurrentContextStrict()Z

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/mozilla/javascript/ScriptableObject;->putOwnProperty(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 362
    :cond_0
    if-eq p2, p0, :cond_1

    .line 363
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptableObject;->ensureSymbolScriptable(Ljava/lang/Object;)Lorg/mozilla/javascript/SymbolScriptable;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/javascript/SymbolScriptable;->put(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 364
    return-void

    .line 362
    :cond_1
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0
.end method

.method public putConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 437
    const/4 v2, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "start":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    .local v1, "name":Ljava/lang/String;
    .local v3, "start":Lorg/mozilla/javascript/Scriptable;
    .local v4, "value":Ljava/lang/Object;
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->putConstImpl(Ljava/lang/String;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;I)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 439
    :cond_0
    if-eq v3, v0, :cond_2

    .line 440
    instance-of p1, v3, Lorg/mozilla/javascript/ConstProperties;

    if-eqz p1, :cond_1

    .line 441
    move-object p1, v3

    check-cast p1, Lorg/mozilla/javascript/ConstProperties;

    invoke-interface {p1, v1, v3, v4}, Lorg/mozilla/javascript/ConstProperties;->putConst(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    goto :goto_0

    .line 442
    :cond_1
    invoke-interface {v3, v1, v3, v4}, Lorg/mozilla/javascript/Scriptable;->put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 443
    :goto_0
    return-void

    .line 439
    :cond_2
    invoke-static {}, Lorg/mozilla/javascript/Kit;->codeBug()Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1
.end method

.method protected putOwnProperty(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z
    .locals 6
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;
    .param p4, "isThrow"    # Z

    .line 354
    const/4 v1, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .end local p1    # "index":I
    .end local p2    # "start":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    .end local p4    # "isThrow":Z
    .local v2, "index":I
    .local v3, "start":Lorg/mozilla/javascript/Scriptable;
    .local v4, "value":Ljava/lang/Object;
    .local v5, "isThrow":Z
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z

    move-result p1

    return p1
.end method

.method protected putOwnProperty(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;
    .param p4, "isThrow"    # Z

    .line 311
    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "start":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    .end local p4    # "isThrow":Z
    .local v1, "name":Ljava/lang/String;
    .local v3, "start":Lorg/mozilla/javascript/Scriptable;
    .local v4, "value":Ljava/lang/Object;
    .local v5, "isThrow":Z
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z

    move-result p1

    return p1
.end method

.method protected putOwnProperty(Lorg/mozilla/javascript/Symbol;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z
    .locals 6
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;
    .param p4, "isThrow"    # Z

    .line 374
    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    .end local p1    # "key":Lorg/mozilla/javascript/Symbol;
    .end local p2    # "start":Lorg/mozilla/javascript/Scriptable;
    .end local p3    # "value":Ljava/lang/Object;
    .end local p4    # "isThrow":Z
    .local v1, "key":Lorg/mozilla/javascript/Symbol;
    .local v3, "start":Lorg/mozilla/javascript/Scriptable;
    .local v4, "value":Ljava/lang/Object;
    .local v5, "isThrow":Z
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/ScriptableObject;->putImpl(Ljava/lang/Object;ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;Z)Z

    move-result p1

    return p1
.end method

.method protected querySlot(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/Slot;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;

    .line 2932
    instance-of v0, p2, Lorg/mozilla/javascript/Symbol;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2933
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p2, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    return-object v0

    .line 2935
    :cond_0
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v0

    .line 2936
    .local v0, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v2, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 2937
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v2, 0x0

    iget v3, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-virtual {v1, v2, v3}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v1

    return-object v1

    .line 2939
    :cond_1
    iget-object v2, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    iget-object v3, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v1

    return-object v1
.end method

.method protected sameValue(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 8
    .param p1, "newValue"    # Ljava/lang/Object;
    .param p2, "currentValue"    # Ljava/lang/Object;

    .line 1903
    sget-object v0, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 1904
    return v1

    .line 1906
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/ScriptableObject;->NOT_FOUND:Ljava/lang/Object;

    if-ne p2, v0, :cond_1

    .line 1907
    sget-object p2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1911
    :cond_1
    instance-of v0, p2, Ljava/lang/Number;

    if-eqz v0, :cond_3

    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_3

    .line 1912
    move-object v0, p2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    .line 1913
    .local v2, "d1":D
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    .line 1914
    .local v4, "d2":D
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1915
    return v1

    .line 1917
    :cond_2
    const-wide/16 v0, 0x0

    cmpl-double v0, v2, v0

    if-nez v0, :cond_3

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v6

    cmp-long v0, v0, v6

    if-eqz v0, :cond_3

    .line 1918
    const/4 v0, 0x0

    return v0

    .line 1921
    .end local v2    # "d1":D
    .end local v4    # "d2":D
    :cond_3
    invoke-static {p2, p1}, Lorg/mozilla/javascript/ScriptRuntime;->shallowEq(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public sealObject()V
    .locals 7

    .line 2135
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2136
    .local v0, "toInitialize":Ljava/util/List;, "Ljava/util/List<Lorg/mozilla/javascript/Slot;>;"
    :goto_0
    iget-boolean v1, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z

    if-nez v1, :cond_5

    .line 2137
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/Slot;

    .line 2140
    .local v2, "slot":Lorg/mozilla/javascript/Slot;
    iget-object v3, v2, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 2141
    .local v3, "value":Ljava/lang/Object;
    instance-of v4, v3, Lorg/mozilla/javascript/LazilyLoadedCtor;

    if-eqz v4, :cond_0

    .line 2142
    move-object v4, v3

    check-cast v4, Lorg/mozilla/javascript/LazilyLoadedCtor;

    .line 2144
    .local v4, "initializer":Lorg/mozilla/javascript/LazilyLoadedCtor;
    :try_start_0
    invoke-virtual {v4}, Lorg/mozilla/javascript/LazilyLoadedCtor;->init()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2146
    invoke-virtual {v4}, Lorg/mozilla/javascript/LazilyLoadedCtor;->getValue()Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v2, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 2147
    goto :goto_2

    .line 2146
    :catchall_0
    move-exception v1

    invoke-virtual {v4}, Lorg/mozilla/javascript/LazilyLoadedCtor;->getValue()Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v2, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 2147
    throw v1

    .line 2149
    .end local v2    # "slot":Lorg/mozilla/javascript/Slot;
    .end local v3    # "value":Ljava/lang/Object;
    .end local v4    # "initializer":Lorg/mozilla/javascript/LazilyLoadedCtor;
    :cond_0
    :goto_2
    goto :goto_1

    .line 2150
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2152
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v1}, Lorg/mozilla/javascript/SlotMapContainer;->readLock()J

    move-result-wide v1

    .line 2154
    .local v1, "stamp":J
    :try_start_1
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3}, Lorg/mozilla/javascript/SlotMapContainer;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/mozilla/javascript/Slot;

    .line 2155
    .local v4, "slot":Lorg/mozilla/javascript/Slot;
    iget-object v5, v4, Lorg/mozilla/javascript/Slot;->value:Ljava/lang/Object;

    .line 2156
    .local v5, "value":Ljava/lang/Object;
    instance-of v6, v5, Lorg/mozilla/javascript/LazilyLoadedCtor;

    if-eqz v6, :cond_2

    .line 2157
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2159
    .end local v4    # "slot":Lorg/mozilla/javascript/Slot;
    .end local v5    # "value":Ljava/lang/Object;
    :cond_2
    goto :goto_3

    .line 2160
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 2161
    const/4 v3, 0x1

    iput-boolean v3, p0, Lorg/mozilla/javascript/ScriptableObject;->isSealed:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2164
    :cond_4
    iget-object v3, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v3, v1, v2}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2165
    nop

    .line 2166
    .end local v1    # "stamp":J
    goto :goto_0

    .line 2164
    .restart local v1    # "stamp":J
    :catchall_1
    move-exception v3

    iget-object v4, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v4, v1, v2}, Lorg/mozilla/javascript/SlotMapContainer;->unlockRead(J)V

    .line 2165
    throw v3

    .line 2167
    .end local v1    # "stamp":J
    :cond_5
    return-void
.end method

.method public setAttributes(II)V
    .locals 3
    .param p1, "index"    # I
    .param p2, "attributes"    # I

    .line 581
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 582
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, p1, v2}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 583
    .local v0, "attrSlot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 584
    return-void
.end method

.method public setAttributes(ILorg/mozilla/javascript/Scriptable;I)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "attributes"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 501
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(II)V

    .line 502
    return-void
.end method

.method public setAttributes(Ljava/lang/String;I)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "attributes"    # I

    .line 563
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 564
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v1, p1, v0, v0}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 565
    .local v0, "attrSlot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 566
    return-void
.end method

.method public final setAttributes(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;I)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "attributes"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 492
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/javascript/ScriptableObject;->setAttributes(Ljava/lang/String;I)V

    .line 493
    return-void
.end method

.method public setAttributes(Lorg/mozilla/javascript/Symbol;I)V
    .locals 2
    .param p1, "key"    # Lorg/mozilla/javascript/Symbol;
    .param p2, "attributes"    # I

    .line 588
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 589
    iget-object v1, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v1, p1, v0, v0}, Lorg/mozilla/javascript/SlotMapContainer;->modify(Ljava/lang/Object;II)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 590
    .local v0, "attrSlot":Lorg/mozilla/javascript/Slot;
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/Slot;->setAttributes(I)V

    .line 591
    return-void
.end method

.method protected setCommonDescriptorProperties(IZ)V
    .locals 4
    .param p1, "attributes"    # I
    .param p2, "defineWritable"    # Z

    .line 146
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 147
    and-int/lit8 v2, p1, 0x1

    if-nez v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string/jumbo v3, "writable"

    invoke-virtual {p0, v3, v2, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 149
    :cond_1
    and-int/lit8 v2, p1, 0x2

    if-nez v2, :cond_2

    move v2, v0

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "enumerable"

    invoke-virtual {p0, v3, v2, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 150
    and-int/lit8 v2, p1, 0x4

    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v2, "configurable"

    invoke-virtual {p0, v2, v0, v1}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 151
    return-void
.end method

.method public setExternalArrayData(Lorg/mozilla/javascript/ExternalArrayData;)V
    .locals 7
    .param p1, "array"    # Lorg/mozilla/javascript/ExternalArrayData;

    .line 710
    iput-object p1, p0, Lorg/mozilla/javascript/ScriptableObject;->externalData:Lorg/mozilla/javascript/ExternalArrayData;

    .line 712
    if-nez p1, :cond_0

    .line 713
    const-string v0, "length"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->delete(Ljava/lang/String;)V

    goto :goto_0

    .line 716
    :cond_0
    sget-object v4, Lorg/mozilla/javascript/ScriptableObject;->GET_ARRAY_LENGTH:Ljava/lang/reflect/Method;

    const/4 v5, 0x0

    const/4 v6, 0x3

    const-string v2, "length"

    const/4 v3, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;I)V

    .line 718
    :goto_0
    return-void
.end method

.method public setGetterOrSetter(Ljava/lang/Object;ILorg/mozilla/javascript/Callable;Z)V
    .locals 4
    .param p1, "name"    # Ljava/lang/Object;
    .param p2, "index"    # I
    .param p3, "getterOrSetter"    # Lorg/mozilla/javascript/Callable;
    .param p4, "isSetter"    # Z

    .line 596
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 597
    :cond_1
    :goto_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/javascript/ScriptableObject;->checkNotSealed(Ljava/lang/Object;I)V

    .line 600
    invoke-virtual {p0}, Lorg/mozilla/javascript/ScriptableObject;->isExtensible()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 602
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    new-instance v1, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/mozilla/javascript/ScriptableObject$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v0, p1, p2, v1}, Lorg/mozilla/javascript/SlotMapContainer;->compute(Ljava/lang/Object;ILorg/mozilla/javascript/SlotMap$SlotComputer;)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/AccessorSlot;

    .local v0, "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    goto :goto_1

    .line 604
    .end local v0    # "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    :cond_2
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/javascript/SlotMapContainer;->query(Ljava/lang/Object;I)Lorg/mozilla/javascript/Slot;

    move-result-object v0

    .line 605
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    instance-of v1, v0, Lorg/mozilla/javascript/AccessorSlot;

    if-eqz v1, :cond_7

    .line 606
    move-object v1, v0

    check-cast v1, Lorg/mozilla/javascript/AccessorSlot;

    move-object v0, v1

    .line 612
    .local v0, "aSlot":Lorg/mozilla/javascript/AccessorSlot;
    :goto_1
    invoke-virtual {v0}, Lorg/mozilla/javascript/AccessorSlot;->getAttributes()I

    move-result v1

    .line 613
    .local v1, "attributes":I
    and-int/lit8 v2, v1, 0x1

    if-nez v2, :cond_6

    .line 618
    const/4 v2, 0x0

    if-eqz p4, :cond_4

    .line 619
    instance-of v3, p3, Lorg/mozilla/javascript/Function;

    if-eqz v3, :cond_3

    .line 620
    new-instance v2, Lorg/mozilla/javascript/AccessorSlot$FunctionSetter;

    invoke-direct {v2, p3}, Lorg/mozilla/javascript/AccessorSlot$FunctionSetter;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lorg/mozilla/javascript/AccessorSlot;->setter:Lorg/mozilla/javascript/AccessorSlot$Setter;

    goto :goto_2

    .line 622
    :cond_3
    iput-object v2, v0, Lorg/mozilla/javascript/AccessorSlot;->setter:Lorg/mozilla/javascript/AccessorSlot$Setter;

    goto :goto_2

    .line 625
    :cond_4
    instance-of v3, p3, Lorg/mozilla/javascript/Function;

    if-eqz v3, :cond_5

    .line 626
    new-instance v2, Lorg/mozilla/javascript/AccessorSlot$FunctionGetter;

    invoke-direct {v2, p3}, Lorg/mozilla/javascript/AccessorSlot$FunctionGetter;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Lorg/mozilla/javascript/AccessorSlot;->getter:Lorg/mozilla/javascript/AccessorSlot$Getter;

    goto :goto_2

    .line 628
    :cond_5
    iput-object v2, v0, Lorg/mozilla/javascript/AccessorSlot;->getter:Lorg/mozilla/javascript/AccessorSlot$Getter;

    .line 632
    :goto_2
    sget-object v2, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    iput-object v2, v0, Lorg/mozilla/javascript/AccessorSlot;->value:Ljava/lang/Object;

    .line 633
    return-void

    .line 614
    :cond_6
    const-string v2, "msg.modify.readonly"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lorg/mozilla/javascript/Context;->reportRuntimeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v2

    throw v2

    .line 608
    .end local v1    # "attributes":I
    .local v0, "slot":Lorg/mozilla/javascript/Slot;
    :cond_7
    return-void
.end method

.method public setParentScope(Lorg/mozilla/javascript/Scriptable;)V
    .locals 0
    .param p1, "m"    # Lorg/mozilla/javascript/Scriptable;

    .line 759
    iput-object p1, p0, Lorg/mozilla/javascript/ScriptableObject;->parentScopeObject:Lorg/mozilla/javascript/Scriptable;

    .line 760
    return-void
.end method

.method public setPrototype(Lorg/mozilla/javascript/Scriptable;)V
    .locals 0
    .param p1, "m"    # Lorg/mozilla/javascript/Scriptable;

    .line 747
    iput-object p1, p0, Lorg/mozilla/javascript/ScriptableObject;->prototypeObject:Lorg/mozilla/javascript/Scriptable;

    .line 748
    return-void
.end method

.method public size()I
    .locals 1

    .line 2946
    iget-object v0, p0, Lorg/mozilla/javascript/ScriptableObject;->slotMap:Lorg/mozilla/javascript/SlotMapContainer;

    invoke-virtual {v0}, Lorg/mozilla/javascript/SlotMapContainer;->size()I

    move-result v0

    return v0
.end method
