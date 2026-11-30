.class public Lorg/mozilla/javascript/engine/RhinoInvocationHandler;
.super Ljava/lang/Object;
.source "RhinoInvocationHandler.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field private final engine:Lorg/mozilla/javascript/engine/RhinoScriptEngine;

.field private final thiz:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/engine/RhinoScriptEngine;Ljava/lang/Object;)V
    .locals 0
    .param p1, "engine"    # Lorg/mozilla/javascript/engine/RhinoScriptEngine;
    .param p2, "thiz"    # Ljava/lang/Object;

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/mozilla/javascript/engine/RhinoInvocationHandler;->engine:Lorg/mozilla/javascript/engine/RhinoScriptEngine;

    .line 17
    iput-object p2, p0, Lorg/mozilla/javascript/engine/RhinoInvocationHandler;->thiz:Ljava/lang/Object;

    .line 18
    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "proxy"    # Ljava/lang/Object;
    .param p2, "method"    # Ljava/lang/reflect/Method;
    .param p3, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 22
    iget-object v0, p0, Lorg/mozilla/javascript/engine/RhinoInvocationHandler;->engine:Lorg/mozilla/javascript/engine/RhinoScriptEngine;

    iget-object v1, p0, Lorg/mozilla/javascript/engine/RhinoInvocationHandler;->thiz:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, p3}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->invokeMethodRaw(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
