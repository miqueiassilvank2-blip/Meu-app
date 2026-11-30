.class public Lorg/mozilla/javascript/engine/Builtins;
.super Ljava/lang/Object;
.source "Builtins.java"


# static fields
.field static final BUILTIN_KEY:Ljava/lang/Object;


# instance fields
.field private stdout:Ljava/io/Writer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/engine/Builtins;->BUILTIN_KEY:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getSelf(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/engine/Builtins;
    .locals 1
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;

    .line 60
    sget-object v0, Lorg/mozilla/javascript/engine/Builtins;->BUILTIN_KEY:Ljava/lang/Object;

    invoke-static {p0, v0}, Lorg/mozilla/javascript/ScriptableObject;->getTopScopeValue(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/engine/Builtins;

    return-object v0
.end method

.method public static print(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;Lorg/mozilla/javascript/Function;)V
    .locals 6
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;
    .param p3, "f"    # Lorg/mozilla/javascript/Function;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    invoke-static {p1}, Lorg/mozilla/javascript/engine/Builtins;->getSelf(Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/engine/Builtins;

    move-result-object v0

    .line 48
    .local v0, "self":Lorg/mozilla/javascript/engine/Builtins;
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p2, v2

    .line 49
    .local v3, "arg":Ljava/lang/Object;
    iget-object v4, v0, Lorg/mozilla/javascript/engine/Builtins;->stdout:Ljava/io/Writer;

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 48
    .end local v3    # "arg":Ljava/lang/Object;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 51
    :cond_0
    iget-object v1, v0, Lorg/mozilla/javascript/engine/Builtins;->stdout:Ljava/io/Writer;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/io/Writer;->write(I)V

    .line 53
    iget-object v1, v0, Lorg/mozilla/javascript/engine/Builtins;->stdout:Ljava/io/Writer;

    invoke-virtual {v1}, Ljava/io/Writer;->flush()V

    .line 54
    return-void
.end method


# virtual methods
.method register(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ScriptableObject;Ljavax/script/ScriptContext;)V
    .locals 3
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/ScriptableObject;
    .param p3, "sc"    # Ljavax/script/ScriptContext;

    .line 33
    invoke-interface {p3}, Ljavax/script/ScriptContext;->getWriter()Ljava/io/Writer;

    move-result-object v0

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Ljava/io/OutputStreamWriter;

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    iput-object v0, p0, Lorg/mozilla/javascript/engine/Builtins;->stdout:Ljava/io/Writer;

    goto :goto_0

    .line 36
    :cond_0
    invoke-interface {p3}, Ljavax/script/ScriptContext;->getWriter()Ljava/io/Writer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/engine/Builtins;->stdout:Ljava/io/Writer;

    .line 39
    :goto_0
    const-string/jumbo v0, "print"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-class v1, Lorg/mozilla/javascript/engine/Builtins;

    const/4 v2, 0x6

    invoke-virtual {p2, v0, v1, v2}, Lorg/mozilla/javascript/ScriptableObject;->defineFunctionProperties([Ljava/lang/String;Ljava/lang/Class;I)V

    .line 43
    return-void
.end method
