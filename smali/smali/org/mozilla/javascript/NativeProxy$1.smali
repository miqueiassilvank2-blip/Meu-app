.class Lorg/mozilla/javascript/NativeProxy$1;
.super Lorg/mozilla/javascript/LambdaConstructor;
.source "NativeProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/javascript/NativeProxy;->init(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;IILorg/mozilla/javascript/Constructable;)V
    .locals 0
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "length"    # I
    .param p4, "flags"    # I
    .param p5, "target"    # Lorg/mozilla/javascript/Constructable;

    .line 67
    invoke-direct/range {p0 .. p5}, Lorg/mozilla/javascript/LambdaConstructor;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;IILorg/mozilla/javascript/Constructable;)V

    return-void
.end method


# virtual methods
.method public construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 71
    nop

    .line 72
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeProxy$1;->getTargetConstructor()Lorg/mozilla/javascript/Constructable;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lorg/mozilla/javascript/Constructable;->construct(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/NativeProxy;

    .line 74
    .local v0, "obj":Lorg/mozilla/javascript/NativeProxy;
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeProxy$1;->getClassPrototype()Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeProxy;->-$$Nest$msetPrototypeDirect(Lorg/mozilla/javascript/NativeProxy;Lorg/mozilla/javascript/Scriptable;)V

    .line 75
    invoke-virtual {v0, p2}, Lorg/mozilla/javascript/NativeProxy;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 76
    return-object v0
.end method
