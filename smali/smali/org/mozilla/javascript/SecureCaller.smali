.class public abstract Lorg/mozilla/javascript/SecureCaller;
.super Ljava/lang/Object;
.source "SecureCaller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/SecureCaller$SecureClassLoaderImpl;
    }
.end annotation


# static fields
.field private static final callers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/security/CodeSource;",
            "Ljava/util/Map<",
            "Ljava/lang/ClassLoader;",
            "Ljava/lang/ref/SoftReference<",
            "Lorg/mozilla/javascript/SecureCaller;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private static final secureCallerImplBytecode:[B


# direct methods
.method static bridge synthetic -$$Nest$sfgetsecureCallerImplBytecode()[B
    .locals 1

    sget-object v0, Lorg/mozilla/javascript/SecureCaller;->secureCallerImplBytecode:[B

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smloadBytecodePrivileged()[B
    .locals 1

    invoke-static {}, Lorg/mozilla/javascript/SecureCaller;->loadBytecodePrivileged()[B

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 26
    invoke-static {}, Lorg/mozilla/javascript/SecureCaller;->loadBytecode()[B

    move-result-object v0

    sput-object v0, Lorg/mozilla/javascript/SecureCaller;->secureCallerImplBytecode:[B

    .line 32
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/SecureCaller;->callers:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static callSecurely(Ljava/security/CodeSource;Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11
    .param p0, "codeSource"    # Ljava/security/CodeSource;
    .param p1, "callable"    # Lorg/mozilla/javascript/Callable;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 48
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    .line 51
    .local v1, "thread":Ljava/lang/Thread;
    new-instance v0, Lorg/mozilla/javascript/SecureCaller$1;

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/SecureCaller$1;-><init>(Ljava/lang/Thread;)V

    .line 53
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/ClassLoader;

    .line 61
    .local v2, "classLoader":Ljava/lang/ClassLoader;
    sget-object v3, Lorg/mozilla/javascript/SecureCaller;->callers:Ljava/util/Map;

    monitor-enter v3

    .line 62
    :try_start_0
    sget-object v0, Lorg/mozilla/javascript/SecureCaller;->callers:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 63
    .local v0, "classLoaderMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/ClassLoader;Ljava/lang/ref/SoftReference<Lorg/mozilla/javascript/SecureCaller;>;>;"
    if-nez v0, :cond_0

    .line 64
    new-instance v4, Ljava/util/WeakHashMap;

    invoke-direct {v4}, Ljava/util/WeakHashMap;-><init>()V

    move-object v0, v4

    .line 65
    sget-object v4, Lorg/mozilla/javascript/SecureCaller;->callers:Ljava/util/Map;

    invoke-interface {v4, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v4, v0

    goto :goto_0

    .line 63
    :cond_0
    move-object v4, v0

    .line 67
    .end local v0    # "classLoaderMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/ClassLoader;Ljava/lang/ref/SoftReference<Lorg/mozilla/javascript/SecureCaller;>;>;"
    .local v4, "classLoaderMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/ClassLoader;Ljava/lang/ref/SoftReference<Lorg/mozilla/javascript/SecureCaller;>;>;"
    :goto_0
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 69
    monitor-enter v4

    .line 70
    :try_start_1
    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/SoftReference;

    move-object v3, v0

    .line 71
    .local v3, "ref":Ljava/lang/ref/SoftReference;, "Ljava/lang/ref/SoftReference<Lorg/mozilla/javascript/SecureCaller;>;"
    if-eqz v3, :cond_1

    .line 72
    invoke-virtual {v3}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/SecureCaller;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v5, v0

    .local v0, "caller":Lorg/mozilla/javascript/SecureCaller;
    goto :goto_1

    .line 74
    .end local v0    # "caller":Lorg/mozilla/javascript/SecureCaller;
    :cond_1
    const/4 v0, 0x0

    move-object v5, v0

    .line 76
    .local v5, "caller":Lorg/mozilla/javascript/SecureCaller;
    :goto_1
    if-nez v5, :cond_2

    .line 80
    :try_start_2
    new-instance v0, Lorg/mozilla/javascript/SecureCaller$2;

    invoke-direct {v0, v2, p0}, Lorg/mozilla/javascript/SecureCaller$2;-><init>(Ljava/lang/ClassLoader;Ljava/security/CodeSource;)V

    .line 82
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/SecureCaller;

    move-object v5, v0

    .line 107
    new-instance v0, Ljava/lang/ref/SoftReference;

    invoke-direct {v0, v5}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v4, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/security/PrivilegedActionException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 110
    goto :goto_2

    .line 108
    :catch_0
    move-exception v0

    .line 109
    .local v0, "ex":Ljava/security/PrivilegedActionException;
    :try_start_3
    new-instance v6, Ljava/lang/reflect/UndeclaredThrowableException;

    invoke-virtual {v0}, Ljava/security/PrivilegedActionException;->getCause()Ljava/lang/Throwable;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/reflect/UndeclaredThrowableException;-><init>(Ljava/lang/Throwable;)V

    .end local v1    # "thread":Ljava/lang/Thread;
    .end local v2    # "classLoader":Ljava/lang/ClassLoader;
    .end local v4    # "classLoaderMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/ClassLoader;Ljava/lang/ref/SoftReference<Lorg/mozilla/javascript/SecureCaller;>;>;"
    .end local p0    # "codeSource":Ljava/security/CodeSource;
    .end local p1    # "callable":Lorg/mozilla/javascript/Callable;
    .end local p2    # "cx":Lorg/mozilla/javascript/Context;
    .end local p3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p4    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p5    # "args":[Ljava/lang/Object;
    throw v6

    .line 112
    .end local v0    # "ex":Ljava/security/PrivilegedActionException;
    .end local v3    # "ref":Ljava/lang/ref/SoftReference;, "Ljava/lang/ref/SoftReference<Lorg/mozilla/javascript/SecureCaller;>;"
    .restart local v1    # "thread":Ljava/lang/Thread;
    .restart local v2    # "classLoader":Ljava/lang/ClassLoader;
    .restart local v4    # "classLoaderMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/ClassLoader;Ljava/lang/ref/SoftReference<Lorg/mozilla/javascript/SecureCaller;>;>;"
    .restart local p0    # "codeSource":Ljava/security/CodeSource;
    .restart local p1    # "callable":Lorg/mozilla/javascript/Callable;
    .restart local p2    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p3    # "scope":Lorg/mozilla/javascript/Scriptable;
    .restart local p4    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .restart local p5    # "args":[Ljava/lang/Object;
    :cond_2
    :goto_2
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 113
    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    move-object v9, p4

    move-object/from16 v10, p5

    invoke-virtual/range {v5 .. v10}, Lorg/mozilla/javascript/SecureCaller;->call(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 112
    .end local v5    # "caller":Lorg/mozilla/javascript/SecureCaller;
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    .line 67
    .end local v4    # "classLoaderMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/ClassLoader;Ljava/lang/ref/SoftReference<Lorg/mozilla/javascript/SecureCaller;>;>;"
    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0
.end method

.method private static loadBytecode()[B
    .locals 1

    .line 129
    new-instance v0, Lorg/mozilla/javascript/SecureCaller$3;

    invoke-direct {v0}, Lorg/mozilla/javascript/SecureCaller$3;-><init>()V

    .line 130
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 129
    return-object v0
.end method

.method private static loadBytecodePrivileged()[B
    .locals 5

    .line 140
    const-class v0, Lorg/mozilla/javascript/SecureCaller;

    const-string v1, "SecureCallerImpl.clazz"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    .line 142
    .local v0, "url":Ljava/net/URL;
    :try_start_0
    invoke-virtual {v0}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    .local v1, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 145
    .local v2, "bout":Ljava/io/ByteArrayOutputStream;
    :goto_0
    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v3

    .line 146
    .local v3, "r":I
    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    .line 147
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 151
    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 147
    :cond_0
    return-object v4

    .line 149
    :cond_1
    :try_start_3
    invoke-virtual {v2, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 150
    .end local v3    # "r":I
    goto :goto_0

    .line 142
    .end local v2    # "bout":Ljava/io/ByteArrayOutputStream;
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_5
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "url":Ljava/net/URL;
    :cond_2
    :goto_1
    throw v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 152
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local v0    # "url":Ljava/net/URL;
    :catch_0
    move-exception v1

    .line 153
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Ljava/lang/reflect/UndeclaredThrowableException;

    invoke-direct {v2, v1}, Ljava/lang/reflect/UndeclaredThrowableException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method


# virtual methods
.method public abstract call(Lorg/mozilla/javascript/Callable;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
.end method
