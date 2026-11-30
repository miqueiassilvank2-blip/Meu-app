.class public Lorg/mozilla/javascript/commonjs/module/provider/MultiModuleScriptProvider;
.super Ljava/lang/Object;
.source "MultiModuleScriptProvider.java"

# interfaces
.implements Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;


# instance fields
.field private final providers:[Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;


# direct methods
.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;",
            ">;)V"
        }
    .end annotation

    .line 28
    .local p1, "providers":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 30
    .local v0, "l":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;>;"
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;

    .line 31
    .local v2, "provider":Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 32
    .end local v2    # "provider":Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;
    goto :goto_0

    .line 33
    :cond_0
    const/4 v1, 0x0

    new-array v1, v1, [Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;

    iput-object v1, p0, Lorg/mozilla/javascript/commonjs/module/provider/MultiModuleScriptProvider;->providers:[Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;

    .line 34
    return-void
.end method


# virtual methods
.method public getModuleScript(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/net/URI;Ljava/net/URI;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/commonjs/module/ModuleScript;
    .locals 9
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "moduleId"    # Ljava/lang/String;
    .param p3, "uri"    # Ljava/net/URI;
    .param p4, "base"    # Ljava/net/URI;
    .param p5, "paths"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lorg/mozilla/javascript/commonjs/module/provider/MultiModuleScriptProvider;->providers:[Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 40
    .local v3, "provider":Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;
    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .end local p2    # "moduleId":Ljava/lang/String;
    .end local p3    # "uri":Ljava/net/URI;
    .end local p4    # "base":Ljava/net/URI;
    .end local p5    # "paths":Lorg/mozilla/javascript/Scriptable;
    .local v4, "cx":Lorg/mozilla/javascript/Context;
    .local v5, "moduleId":Ljava/lang/String;
    .local v6, "uri":Ljava/net/URI;
    .local v7, "base":Ljava/net/URI;
    .local v8, "paths":Lorg/mozilla/javascript/Scriptable;
    invoke-interface/range {v3 .. v8}, Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;->getModuleScript(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/net/URI;Ljava/net/URI;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/commonjs/module/ModuleScript;

    move-result-object p1

    .line 41
    .local p1, "script":Lorg/mozilla/javascript/commonjs/module/ModuleScript;
    if-eqz p1, :cond_0

    .line 42
    return-object p1

    .line 39
    .end local v3    # "provider":Lorg/mozilla/javascript/commonjs/module/ModuleScriptProvider;
    .end local p1    # "script":Lorg/mozilla/javascript/commonjs/module/ModuleScript;
    :cond_0
    add-int/lit8 v2, v2, 0x1

    move-object p1, v4

    move-object p2, v5

    move-object p3, v6

    move-object p4, v7

    move-object p5, v8

    goto :goto_0

    .line 45
    .end local v4    # "cx":Lorg/mozilla/javascript/Context;
    .end local v5    # "moduleId":Ljava/lang/String;
    .end local v6    # "uri":Ljava/net/URI;
    .end local v7    # "base":Ljava/net/URI;
    .end local v8    # "paths":Lorg/mozilla/javascript/Scriptable;
    .local p1, "cx":Lorg/mozilla/javascript/Context;
    .restart local p2    # "moduleId":Ljava/lang/String;
    .restart local p3    # "uri":Ljava/net/URI;
    .restart local p4    # "base":Ljava/net/URI;
    .restart local p5    # "paths":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    move-object v4, p1

    .end local p1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v4    # "cx":Lorg/mozilla/javascript/Context;
    const/4 p1, 0x0

    return-object p1
.end method
