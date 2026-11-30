.class final Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;
.super Lorg/mozilla/javascript/ContextFactory;
.source "RhinoScriptEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/javascript/engine/RhinoScriptEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CtxFactory"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 340
    invoke-direct {p0}, Lorg/mozilla/javascript/ContextFactory;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/javascript/engine/RhinoScriptEngine-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;-><init>()V

    return-void
.end method


# virtual methods
.method protected hasFeature(Lorg/mozilla/javascript/Context;I)Z
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "featureIndex"    # I

    .line 344
    const/16 v0, 0x12

    if-ne p2, v0, :cond_0

    .line 345
    const/4 v0, 0x1

    return v0

    .line 347
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/ContextFactory;->hasFeature(Lorg/mozilla/javascript/Context;I)Z

    move-result v0

    return v0
.end method

.method protected onContextCreated(Lorg/mozilla/javascript/Context;)V
    .locals 1
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;

    .line 352
    const/16 v0, 0xc8

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Context;->setLanguageVersion(I)V

    .line 353
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lorg/mozilla/javascript/Context;->setGeneratingDebug(Z)V

    .line 354
    return-void
.end method
