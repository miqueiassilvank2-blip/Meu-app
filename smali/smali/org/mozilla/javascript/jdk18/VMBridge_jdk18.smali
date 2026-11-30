.class public Lorg/mozilla/javascript/jdk18/VMBridge_jdk18;
.super Lorg/mozilla/javascript/VMBridge;
.source "VMBridge_jdk18.java"


# static fields
.field private static final contextLocal:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/jdk18/VMBridge_jdk18;->contextLocal:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Lorg/mozilla/javascript/VMBridge;-><init>()V

    return-void
.end method


# virtual methods
.method protected getContext(Ljava/lang/Object;)Lorg/mozilla/javascript/Context;
    .locals 2
    .param p1, "contextHelper"    # Ljava/lang/Object;

    .line 45
    move-object v0, p1

    check-cast v0, [Ljava/lang/Object;

    .line 46
    .local v0, "storage":[Ljava/lang/Object;
    const/4 v1, 0x0

    aget-object v1, v0, v1

    check-cast v1, Lorg/mozilla/javascript/Context;

    return-object v1
.end method

.method protected getInterfaceProxyHelper(Lorg/mozilla/javascript/ContextFactory;[Ljava/lang/Class;)Ljava/lang/Object;
    .locals 4
    .param p1, "cf"    # Lorg/mozilla/javascript/ContextFactory;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/ContextFactory;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 69
    .local p2, "interfaces":[Ljava/lang/Class;, "[Ljava/lang/Class<*>;"
    const/4 v0, 0x0

    aget-object v0, p2, v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 70
    .local v0, "loader":Ljava/lang/ClassLoader;
    invoke-static {v0, p2}, Ljava/lang/reflect/Proxy;->getProxyClass(Ljava/lang/ClassLoader;[Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    .line 73
    .local v1, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_0
    const-class v2, Ljava/lang/reflect/InvocationHandler;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    .local v2, "c":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    nop

    .line 78
    return-object v2

    .line 74
    .end local v2    # "c":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    :catch_0
    move-exception v2

    .line 76
    .local v2, "ex":Ljava/lang/NoSuchMethodException;
    new-instance v3, Ljava/lang/IllegalStateException;

    invoke-direct {v3, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v3
.end method

.method protected getThreadContextHelper()Ljava/lang/Object;
    .locals 2

    .line 35
    sget-object v0, Lorg/mozilla/javascript/jdk18/VMBridge_jdk18;->contextLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 36
    .local v0, "storage":[Ljava/lang/Object;
    if-nez v0, :cond_0

    .line 37
    const/4 v1, 0x1

    new-array v0, v1, [Ljava/lang/Object;

    .line 38
    sget-object v1, Lorg/mozilla/javascript/jdk18/VMBridge_jdk18;->contextLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 40
    :cond_0
    return-object v0
.end method

.method protected newInterfaceProxy(Ljava/lang/Object;Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/InterfaceAdapter;Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 8
    .param p1, "proxyHelper"    # Ljava/lang/Object;
    .param p2, "cf"    # Lorg/mozilla/javascript/ContextFactory;
    .param p3, "adapter"    # Lorg/mozilla/javascript/InterfaceAdapter;
    .param p4, "target"    # Ljava/lang/Object;
    .param p5, "topScope"    # Lorg/mozilla/javascript/Scriptable;

    .line 88
    move-object v1, p1

    check-cast v1, Ljava/lang/reflect/Constructor;

    .line 90
    .local v1, "c":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    new-instance v2, Lorg/mozilla/javascript/jdk18/VMBridge_jdk18$1;

    move-object v3, p0

    move-object v6, p2

    move-object v5, p3

    move-object v4, p4

    move-object v7, p5

    .end local p2    # "cf":Lorg/mozilla/javascript/ContextFactory;
    .end local p3    # "adapter":Lorg/mozilla/javascript/InterfaceAdapter;
    .end local p4    # "target":Ljava/lang/Object;
    .end local p5    # "topScope":Lorg/mozilla/javascript/Scriptable;
    .local v4, "target":Ljava/lang/Object;
    .local v5, "adapter":Lorg/mozilla/javascript/InterfaceAdapter;
    .local v6, "cf":Lorg/mozilla/javascript/ContextFactory;
    .local v7, "topScope":Lorg/mozilla/javascript/Scriptable;
    invoke-direct/range {v2 .. v7}, Lorg/mozilla/javascript/jdk18/VMBridge_jdk18$1;-><init>(Lorg/mozilla/javascript/jdk18/VMBridge_jdk18;Ljava/lang/Object;Lorg/mozilla/javascript/InterfaceAdapter;Lorg/mozilla/javascript/ContextFactory;Lorg/mozilla/javascript/Scriptable;)V

    .line 119
    .local v2, "handler":Ljava/lang/reflect/InvocationHandler;
    :try_start_0
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    .local p2, "proxy":Ljava/lang/Object;
    nop

    .line 129
    return-object p2

    .line 125
    .end local p2    # "proxy":Ljava/lang/Object;
    :catch_0
    move-exception v0

    move-object p2, v0

    .line 127
    .local p2, "ex":Ljava/lang/InstantiationException;
    new-instance p3, Ljava/lang/IllegalStateException;

    invoke-direct {p3, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    .line 122
    .end local p2    # "ex":Ljava/lang/InstantiationException;
    :catch_1
    move-exception v0

    move-object p2, v0

    .line 124
    .local p2, "ex":Ljava/lang/IllegalAccessException;
    new-instance p3, Ljava/lang/IllegalStateException;

    invoke-direct {p3, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    .line 120
    .end local p2    # "ex":Ljava/lang/IllegalAccessException;
    :catch_2
    move-exception v0

    move-object p2, v0

    .line 121
    .local p2, "ex":Ljava/lang/reflect/InvocationTargetException;
    invoke-static {p2}, Lorg/mozilla/javascript/Context;->throwAsScriptRuntimeEx(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;

    move-result-object p3

    throw p3
.end method

.method protected setContext(Ljava/lang/Object;Lorg/mozilla/javascript/Context;)V
    .locals 2
    .param p1, "contextHelper"    # Ljava/lang/Object;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;

    .line 51
    move-object v0, p1

    check-cast v0, [Ljava/lang/Object;

    .line 52
    .local v0, "storage":[Ljava/lang/Object;
    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 53
    return-void
.end method

.method protected tryToMakeAccessible(Ljava/lang/reflect/AccessibleObject;)Z
    .locals 2
    .param p1, "accessible"    # Ljava/lang/reflect/AccessibleObject;

    .line 58
    invoke-virtual {p1}, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 59
    invoke-virtual {p1, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 61
    :cond_0
    return v1
.end method
