.class public Lorg/mozilla/javascript/engine/BindingsObject;
.super Lorg/mozilla/javascript/ScriptableObject;
.source "BindingsObject.java"


# instance fields
.field private final bindings:Ljavax/script/Bindings;


# direct methods
.method constructor <init>(Ljavax/script/Bindings;)V
    .locals 2
    .param p1, "bindings"    # Ljavax/script/Bindings;

    .line 19
    invoke-direct {p0}, Lorg/mozilla/javascript/ScriptableObject;-><init>()V

    .line 20
    if-eqz p1, :cond_0

    .line 23
    iput-object p1, p0, Lorg/mozilla/javascript/engine/BindingsObject;->bindings:Ljavax/script/Bindings;

    .line 24
    return-void

    .line 21
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bindings must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public delete(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 46
    iget-object v0, p0, Lorg/mozilla/javascript/engine/BindingsObject;->bindings:Ljavax/script/Bindings;

    invoke-interface {v0, p1}, Ljavax/script/Bindings;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    return-void
.end method

.method public get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 33
    iget-object v0, p0, Lorg/mozilla/javascript/engine/BindingsObject;->bindings:Ljavax/script/Bindings;

    invoke-interface {v0, p1}, Ljavax/script/Bindings;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 34
    sget-object v0, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    return-object v0

    .line 36
    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/engine/BindingsObject;->bindings:Ljavax/script/Bindings;

    invoke-interface {v0, p1}, Ljavax/script/Bindings;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 28
    const-string v0, "BindingsObject"

    return-object v0
.end method

.method public getIds()[Ljava/lang/Object;
    .locals 1

    .line 56
    iget-object v0, p0, Lorg/mozilla/javascript/engine/BindingsObject;->bindings:Ljavax/script/Bindings;

    invoke-interface {v0}, Ljavax/script/Bindings;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public has(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 51
    iget-object v0, p0, Lorg/mozilla/javascript/engine/BindingsObject;->bindings:Ljavax/script/Bindings;

    invoke-interface {v0, p1}, Ljavax/script/Bindings;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public put(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 41
    iget-object v0, p0, Lorg/mozilla/javascript/engine/BindingsObject;->bindings:Ljavax/script/Bindings;

    invoke-static {p3, p2}, Lorg/mozilla/javascript/Context;->javaToJS(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljavax/script/Bindings;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    return-void
.end method
