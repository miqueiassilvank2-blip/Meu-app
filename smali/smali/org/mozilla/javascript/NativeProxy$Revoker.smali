.class final Lorg/mozilla/javascript/NativeProxy$Revoker;
.super Ljava/lang/Object;
.source "NativeProxy.java"

# interfaces
.implements Lorg/mozilla/javascript/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/NativeProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Revoker"
.end annotation


# instance fields
.field private revocableProxy:Lorg/mozilla/javascript/NativeProxy;


# direct methods
.method public constructor <init>(Lorg/mozilla/javascript/NativeProxy;)V
    .locals 1
    .param p1, "proxy"    # Lorg/mozilla/javascript/NativeProxy;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/NativeProxy$Revoker;->revocableProxy:Lorg/mozilla/javascript/NativeProxy;

    .line 46
    iput-object p1, p0, Lorg/mozilla/javascript/NativeProxy$Revoker;->revocableProxy:Lorg/mozilla/javascript/NativeProxy;

    .line 47
    return-void
.end method


# virtual methods
.method public call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "args"    # [Ljava/lang/Object;

    .line 51
    iget-object v0, p0, Lorg/mozilla/javascript/NativeProxy$Revoker;->revocableProxy:Lorg/mozilla/javascript/NativeProxy;

    if-eqz v0, :cond_0

    .line 52
    iget-object v0, p0, Lorg/mozilla/javascript/NativeProxy$Revoker;->revocableProxy:Lorg/mozilla/javascript/NativeProxy;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeProxy;->-$$Nest$fputhandlerObj(Lorg/mozilla/javascript/NativeProxy;Lorg/mozilla/javascript/Scriptable;)V

    .line 53
    iget-object v0, p0, Lorg/mozilla/javascript/NativeProxy$Revoker;->revocableProxy:Lorg/mozilla/javascript/NativeProxy;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeProxy;->-$$Nest$fputtargetObj(Lorg/mozilla/javascript/NativeProxy;Lorg/mozilla/javascript/ScriptableObject;)V

    .line 54
    iput-object v1, p0, Lorg/mozilla/javascript/NativeProxy$Revoker;->revocableProxy:Lorg/mozilla/javascript/NativeProxy;

    .line 56
    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v0
.end method
