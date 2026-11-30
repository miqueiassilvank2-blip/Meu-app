.class public Lorg/mozilla/javascript/engine/RhinoScriptEngine;
.super Ljavax/script/AbstractScriptEngine;
.source "RhinoScriptEngine.java"

# interfaces
.implements Ljavax/script/Compilable;
.implements Ljavax/script/Invocable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;
    }
.end annotation


# static fields
.field private static final DEFAULT_DEBUG:Z = true

.field private static final DEFAULT_FILENAME:Ljava/lang/String; = "eval"

.field static final DEFAULT_LANGUAGE_VERSION:I = 0xc8

.field public static final INTERPRETED_MODE:Ljava/lang/String; = "org.mozilla.javascript.interpreted_mode"

.field public static final OPTIMIZATION_LEVEL:Ljava/lang/String; = "org.mozilla.javascript.optimization_level"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;


# instance fields
.field private final builtins:Lorg/mozilla/javascript/engine/Builtins;

.field private final factory:Lorg/mozilla/javascript/engine/RhinoScriptEngineFactory;

.field private topLevelScope:Lorg/mozilla/javascript/ScriptableObject;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 75
    new-instance v0, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;-><init>(Lorg/mozilla/javascript/engine/RhinoScriptEngine-IA;)V

    sput-object v0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/javascript/engine/RhinoScriptEngineFactory;)V
    .locals 1
    .param p1, "factory"    # Lorg/mozilla/javascript/engine/RhinoScriptEngineFactory;

    .line 81
    invoke-direct {p0}, Ljavax/script/AbstractScriptEngine;-><init>()V

    .line 79
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->topLevelScope:Lorg/mozilla/javascript/ScriptableObject;

    .line 82
    iput-object p1, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->factory:Lorg/mozilla/javascript/engine/RhinoScriptEngineFactory;

    .line 83
    new-instance v0, Lorg/mozilla/javascript/engine/Builtins;

    invoke-direct {v0}, Lorg/mozilla/javascript/engine/Builtins;-><init>()V

    iput-object v0, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->builtins:Lorg/mozilla/javascript/engine/Builtins;

    .line 84
    return-void
.end method

.method private configureContext(Lorg/mozilla/javascript/Context;)V
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;
        }
    .end annotation

    .line 280
    const-string v0, "javax.script.language_version"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 281
    .local v0, "lv":Ljava/lang/Object;
    if-eqz v0, :cond_0

    .line 282
    invoke-static {v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->parseInteger(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p1, v1}, Lorg/mozilla/javascript/Context;->setLanguageVersion(I)V

    .line 284
    :cond_0
    const-string v1, "org.mozilla.javascript.optimization_level"

    invoke-virtual {p0, v1}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 285
    .local v1, "ol":Ljava/lang/Object;
    if-eqz v1, :cond_1

    .line 287
    invoke-static {v1}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->parseInteger(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lorg/mozilla/javascript/Context;->setOptimizationLevel(I)V

    .line 289
    :cond_1
    const-string v2, "org.mozilla.javascript.interpreted_mode"

    invoke-virtual {p0, v2}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 290
    .local v2, "interpreted":Ljava/lang/Object;
    if-eqz v2, :cond_2

    .line 291
    invoke-static {v2}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->parseBoolean(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p1, v3}, Lorg/mozilla/javascript/Context;->setInterpretedMode(Z)V

    .line 293
    :cond_2
    return-void
.end method

.method private getFilename()Ljava/lang/String;
    .locals 2

    .line 320
    const-string v0, "javax.script.filename"

    invoke-virtual {p0, v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 321
    .local v0, "fn":Ljava/lang/Object;
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 322
    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 324
    :cond_0
    const-string v1, "eval"

    return-object v1
.end method

.method private initScope(Lorg/mozilla/javascript/Context;Ljavax/script/ScriptContext;)Lorg/mozilla/javascript/Scriptable;
    .locals 4
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "sc"    # Ljavax/script/ScriptContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;
        }
    .end annotation

    .line 87
    invoke-direct {p0, p1}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->configureContext(Lorg/mozilla/javascript/Context;)V

    .line 89
    iget-object v0, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->topLevelScope:Lorg/mozilla/javascript/ScriptableObject;

    if-nez v0, :cond_0

    .line 90
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->initStandardObjects()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->topLevelScope:Lorg/mozilla/javascript/ScriptableObject;

    .line 93
    iget-object v0, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->topLevelScope:Lorg/mozilla/javascript/ScriptableObject;

    sget-object v1, Lorg/mozilla/javascript/engine/Builtins;->BUILTIN_KEY:Ljava/lang/Object;

    iget-object v2, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->builtins:Lorg/mozilla/javascript/engine/Builtins;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/javascript/ScriptableObject;->associateValue(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    iget-object v0, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->builtins:Lorg/mozilla/javascript/engine/Builtins;

    iget-object v1, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->topLevelScope:Lorg/mozilla/javascript/ScriptableObject;

    invoke-virtual {v0, p1, v1, p2}, Lorg/mozilla/javascript/engine/Builtins;->register(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/ScriptableObject;Ljavax/script/ScriptContext;)V

    .line 97
    :cond_0
    new-instance v0, Lorg/mozilla/javascript/engine/BindingsObject;

    const/16 v1, 0x64

    invoke-interface {p2, v1}, Ljavax/script/ScriptContext;->getBindings(I)Ljavax/script/Bindings;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/engine/BindingsObject;-><init>(Ljavax/script/Bindings;)V

    .line 98
    .local v0, "engineScope":Lorg/mozilla/javascript/Scriptable;
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lorg/mozilla/javascript/Scriptable;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 99
    iget-object v2, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->topLevelScope:Lorg/mozilla/javascript/ScriptableObject;

    invoke-interface {v0, v2}, Lorg/mozilla/javascript/Scriptable;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 101
    const/16 v2, 0xc8

    invoke-interface {p2, v2}, Ljavax/script/ScriptContext;->getBindings(I)Ljavax/script/Bindings;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 102
    new-instance v3, Lorg/mozilla/javascript/engine/BindingsObject;

    invoke-interface {p2, v2}, Ljavax/script/ScriptContext;->getBindings(I)Ljavax/script/Bindings;

    move-result-object v2

    invoke-direct {v3, v2}, Lorg/mozilla/javascript/engine/BindingsObject;-><init>(Ljavax/script/Bindings;)V

    .line 103
    .local v3, "globalScope":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v3, v1}, Lorg/mozilla/javascript/Scriptable;->setParentScope(Lorg/mozilla/javascript/Scriptable;)V

    .line 104
    iget-object v1, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->topLevelScope:Lorg/mozilla/javascript/ScriptableObject;

    invoke-interface {v3, v1}, Lorg/mozilla/javascript/Scriptable;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 105
    invoke-interface {v0, v3}, Lorg/mozilla/javascript/Scriptable;->setPrototype(Lorg/mozilla/javascript/Scriptable;)V

    .line 108
    .end local v3    # "globalScope":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    return-object v0
.end method

.method private static methodsMissing(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Z
    .locals 7
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/javascript/Scriptable;",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 328
    .local p1, "clasz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 329
    .local v4, "m":Ljava/lang/reflect/Method;
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v5

    const-class v6, Ljava/lang/Object;

    if-ne v5, v6, :cond_0

    .line 330
    goto :goto_1

    .line 332
    :cond_0
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 333
    .local v5, "methodObj":Ljava/lang/Object;
    instance-of v6, v5, Lorg/mozilla/javascript/Callable;

    if-nez v6, :cond_1

    .line 334
    const/4 v0, 0x1

    return v0

    .line 328
    .end local v4    # "m":Ljava/lang/reflect/Method;
    .end local v5    # "methodObj":Ljava/lang/Object;
    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 337
    :cond_2
    return v2
.end method

.method private static parseBoolean(Ljava/lang/Object;)Z
    .locals 2
    .param p0, "v"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;
        }
    .end annotation

    .line 310
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 311
    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 313
    :cond_0
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    .line 314
    move-object v0, p0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 316
    :cond_1
    new-instance v0, Ljavax/script/ScriptException;

    const-string v1, "Value must be a string or boolean"

    invoke-direct {v0, v1}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static parseInteger(Ljava/lang/Object;)I
    .locals 5
    .param p0, "v"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;
        }
    .end annotation

    .line 296
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 298
    :try_start_0
    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 299
    :catch_0
    move-exception v0

    .line 300
    .local v0, "nfe":Ljava/lang/NumberFormatException;
    new-instance v1, Ljavax/script/ScriptException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid number "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 303
    .end local v0    # "nfe":Ljava/lang/NumberFormatException;
    :cond_0
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 304
    move-object v0, p0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 306
    :cond_1
    new-instance v0, Ljavax/script/ScriptException;

    const-string v1, "Value must be a string or number"

    invoke-direct {v0, v1}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public compile(Ljava/io/Reader;)Ljavax/script/CompiledScript;
    .locals 6
    .param p1, "script"    # Ljava/io/Reader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;
        }
    .end annotation

    .line 151
    :try_start_0
    sget-object v0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    invoke-virtual {v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;->enterContext()Lorg/mozilla/javascript/Context;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    :try_start_1
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->configureContext(Lorg/mozilla/javascript/Context;)V

    .line 153
    invoke-direct {p0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->getFilename()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v1, v2, v3}, Lorg/mozilla/javascript/Context;->compileReader(Ljava/io/Reader;Ljava/lang/String;ILjava/lang/Object;)Lorg/mozilla/javascript/Script;

    move-result-object v1

    .line 154
    .local v1, "s":Lorg/mozilla/javascript/Script;
    new-instance v2, Lorg/mozilla/javascript/engine/RhinoCompiledScript;

    invoke-direct {v2, p0, v1}, Lorg/mozilla/javascript/engine/RhinoCompiledScript;-><init>(Lorg/mozilla/javascript/engine/RhinoScriptEngine;Lorg/mozilla/javascript/Script;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 155
    if-eqz v0, :cond_0

    :try_start_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 154
    :cond_0
    return-object v2

    .line 151
    .end local v1    # "s":Lorg/mozilla/javascript/Script;
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    :try_start_3
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "script":Ljava/io/Reader;
    :cond_1
    :goto_0
    throw v1
    :try_end_4
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 158
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "script":Ljava/io/Reader;
    :catch_0
    move-exception v0

    .line 159
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v1, Ljavax/script/ScriptException;

    invoke-direct {v1, v0}, Ljavax/script/ScriptException;-><init>(Ljava/lang/Exception;)V

    throw v1

    .line 155
    .end local v0    # "ioe":Ljava/io/IOException;
    :catch_1
    move-exception v0

    .line 156
    .local v0, "re":Lorg/mozilla/javascript/RhinoException;
    new-instance v1, Ljavax/script/ScriptException;

    .line 157
    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->sourceName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result v4

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->columnNumber()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    throw v1
.end method

.method public compile(Ljava/lang/String;)Ljavax/script/CompiledScript;
    .locals 6
    .param p1, "script"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;
        }
    .end annotation

    .line 139
    :try_start_0
    sget-object v0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    invoke-virtual {v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;->enterContext()Lorg/mozilla/javascript/Context;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 140
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    :try_start_1
    invoke-direct {p0, v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->configureContext(Lorg/mozilla/javascript/Context;)V

    .line 141
    invoke-direct {p0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->getFilename()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v1, v2, v3}, Lorg/mozilla/javascript/Context;->compileString(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lorg/mozilla/javascript/Script;

    move-result-object v1

    .line 142
    .local v1, "s":Lorg/mozilla/javascript/Script;
    new-instance v2, Lorg/mozilla/javascript/engine/RhinoCompiledScript;

    invoke-direct {v2, p0, v1}, Lorg/mozilla/javascript/engine/RhinoCompiledScript;-><init>(Lorg/mozilla/javascript/engine/RhinoScriptEngine;Lorg/mozilla/javascript/Script;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 143
    if-eqz v0, :cond_0

    :try_start_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_0

    .line 142
    :cond_0
    return-object v2

    .line 139
    .end local v1    # "s":Lorg/mozilla/javascript/Script;
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    :try_start_3
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "script":Ljava/lang/String;
    :cond_1
    :goto_0
    throw v1
    :try_end_4
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_4 .. :try_end_4} :catch_0

    .line 143
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "script":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 144
    .local v0, "re":Lorg/mozilla/javascript/RhinoException;
    new-instance v1, Ljavax/script/ScriptException;

    .line 145
    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->sourceName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result v4

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->columnNumber()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    throw v1
.end method

.method public createBindings()Ljavax/script/Bindings;
    .locals 1

    .line 270
    new-instance v0, Ljavax/script/SimpleBindings;

    invoke-direct {v0}, Ljavax/script/SimpleBindings;-><init>()V

    return-object v0
.end method

.method public eval(Ljava/io/Reader;Ljavax/script/ScriptContext;)Ljava/lang/Object;
    .locals 7
    .param p1, "reader"    # Ljava/io/Reader;
    .param p2, "context"    # Ljavax/script/ScriptContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;
        }
    .end annotation

    .line 125
    :try_start_0
    sget-object v0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    invoke-virtual {v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;->enterContext()Lorg/mozilla/javascript/Context;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    move-object v1, v0

    .line 126
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    :try_start_1
    invoke-direct {p0, v1, p2}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->initScope(Lorg/mozilla/javascript/Context;Ljavax/script/ScriptContext;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 127
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-direct {p0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->getFilename()Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, p1

    .end local p1    # "reader":Ljava/io/Reader;
    .local v3, "reader":Ljava/io/Reader;
    :try_start_2
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/Context;->evaluateReader(Lorg/mozilla/javascript/Scriptable;Ljava/io/Reader;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 128
    .local p1, "ret":Ljava/lang/Object;
    const-class v0, Ljava/lang/Object;

    invoke-static {p1, v0}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 129
    if-eqz v1, :cond_0

    :try_start_3
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_3
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 128
    :cond_0
    return-object v0

    .line 125
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p1    # "ret":Ljava/lang/Object;
    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_0

    .end local v3    # "reader":Ljava/io/Reader;
    .local p1, "reader":Ljava/io/Reader;
    :catchall_1
    move-exception v0

    move-object v3, p1

    move-object p1, v0

    .end local p1    # "reader":Ljava/io/Reader;
    .restart local v3    # "reader":Ljava/io/Reader;
    :goto_0
    if-eqz v1, :cond_1

    :try_start_4
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    :try_start_5
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "reader":Ljava/io/Reader;
    .end local p2    # "context":Ljavax/script/ScriptContext;
    :cond_1
    :goto_1
    throw p1
    :try_end_5
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    .line 132
    .end local v1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v3    # "reader":Ljava/io/Reader;
    .restart local p2    # "context":Ljavax/script/ScriptContext;
    :catch_0
    move-exception v0

    move-object p1, v0

    goto :goto_2

    .line 129
    :catch_1
    move-exception v0

    move-object p1, v0

    goto :goto_3

    .line 132
    .end local v3    # "reader":Ljava/io/Reader;
    .restart local p1    # "reader":Ljava/io/Reader;
    :catch_2
    move-exception v0

    move-object v3, p1

    move-object p1, v0

    .line 133
    .restart local v3    # "reader":Ljava/io/Reader;
    .local p1, "ioe":Ljava/io/IOException;
    :goto_2
    new-instance v0, Ljavax/script/ScriptException;

    invoke-direct {v0, p1}, Ljavax/script/ScriptException;-><init>(Ljava/lang/Exception;)V

    throw v0

    .line 129
    .end local v3    # "reader":Ljava/io/Reader;
    .local p1, "reader":Ljava/io/Reader;
    :catch_3
    move-exception v0

    move-object v3, p1

    move-object p1, v0

    .line 130
    .restart local v3    # "reader":Ljava/io/Reader;
    .local p1, "re":Lorg/mozilla/javascript/RhinoException;
    :goto_3
    new-instance v0, Ljavax/script/ScriptException;

    .line 131
    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->sourceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result v4

    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->columnNumber()I

    move-result v5

    invoke-direct {v0, v1, v2, v4, v5}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    throw v0
.end method

.method public eval(Ljava/lang/String;Ljavax/script/ScriptContext;)Ljava/lang/Object;
    .locals 7
    .param p1, "script"    # Ljava/lang/String;
    .param p2, "context"    # Ljavax/script/ScriptContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;
        }
    .end annotation

    .line 113
    :try_start_0
    sget-object v0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    invoke-virtual {v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;->enterContext()Lorg/mozilla/javascript/Context;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v1, v0

    .line 114
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    :try_start_1
    invoke-direct {p0, v1, p2}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->initScope(Lorg/mozilla/javascript/Context;Ljavax/script/ScriptContext;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 115
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-direct {p0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->getFilename()Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, p1

    .end local p1    # "script":Ljava/lang/String;
    .local v3, "script":Ljava/lang/String;
    :try_start_2
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/Context;->evaluateString(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 116
    .local p1, "ret":Ljava/lang/Object;
    const-class v0, Ljava/lang/Object;

    invoke-static {p1, v0}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 117
    if-eqz v1, :cond_0

    :try_start_3
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_3
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_3 .. :try_end_3} :catch_0

    .line 116
    :cond_0
    return-object v0

    .line 113
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local p1    # "ret":Ljava/lang/Object;
    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_0

    .end local v3    # "script":Ljava/lang/String;
    .local p1, "script":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v3, p1

    move-object p1, v0

    .end local p1    # "script":Ljava/lang/String;
    .restart local v3    # "script":Ljava/lang/String;
    :goto_0
    if-eqz v1, :cond_1

    :try_start_4
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    :try_start_5
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v3    # "script":Ljava/lang/String;
    .end local p2    # "context":Ljavax/script/ScriptContext;
    :cond_1
    :goto_1
    throw p1
    :try_end_5
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_5 .. :try_end_5} :catch_0

    .line 117
    .end local v1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local v3    # "script":Ljava/lang/String;
    .restart local p2    # "context":Ljavax/script/ScriptContext;
    :catch_0
    move-exception v0

    move-object p1, v0

    goto :goto_2

    .end local v3    # "script":Ljava/lang/String;
    .restart local p1    # "script":Ljava/lang/String;
    :catch_1
    move-exception v0

    move-object v3, p1

    move-object p1, v0

    .line 118
    .restart local v3    # "script":Ljava/lang/String;
    .local p1, "re":Lorg/mozilla/javascript/RhinoException;
    :goto_2
    new-instance v0, Ljavax/script/ScriptException;

    .line 119
    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->sourceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result v4

    invoke-virtual {p1}, Lorg/mozilla/javascript/RhinoException;->columnNumber()I

    move-result v5

    invoke-direct {v0, v1, v2, v4, v5}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    throw v0
.end method

.method eval(Lorg/mozilla/javascript/Script;Ljavax/script/ScriptContext;)Ljava/lang/Object;
    .locals 6
    .param p1, "script"    # Lorg/mozilla/javascript/Script;
    .param p2, "sc"    # Ljavax/script/ScriptContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;
        }
    .end annotation

    .line 164
    :try_start_0
    sget-object v0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    invoke-virtual {v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;->enterContext()Lorg/mozilla/javascript/Context;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 165
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    :try_start_1
    invoke-direct {p0, v0, p2}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->initScope(Lorg/mozilla/javascript/Context;Ljavax/script/ScriptContext;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 166
    .local v1, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {p1, v0, v1}, Lorg/mozilla/javascript/Script;->exec(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v2

    .line 167
    .local v2, "ret":Ljava/lang/Object;
    const-class v3, Ljava/lang/Object;

    invoke-static {v2, v3}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 168
    if-eqz v0, :cond_0

    :try_start_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_0

    .line 167
    :cond_0
    return-object v3

    .line 164
    .end local v1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "ret":Ljava/lang/Object;
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    :try_start_3
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "script":Lorg/mozilla/javascript/Script;
    .end local p2    # "sc":Ljavax/script/ScriptContext;
    :cond_1
    :goto_0
    throw v1
    :try_end_4
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_4 .. :try_end_4} :catch_0

    .line 168
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "script":Lorg/mozilla/javascript/Script;
    .restart local p2    # "sc":Ljavax/script/ScriptContext;
    :catch_0
    move-exception v0

    .line 169
    .local v0, "re":Lorg/mozilla/javascript/RhinoException;
    new-instance v1, Ljavax/script/ScriptException;

    .line 170
    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->sourceName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result v4

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->columnNumber()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    throw v1
.end method

.method public getFactory()Ljavax/script/ScriptEngineFactory;
    .locals 1

    .line 275
    iget-object v0, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->factory:Lorg/mozilla/javascript/engine/RhinoScriptEngineFactory;

    return-object v0
.end method

.method public getInterface(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 228
    .local p1, "clasz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/Class;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 231
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    invoke-virtual {v1}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;->enterContext()Lorg/mozilla/javascript/Context;

    move-result-object v1
    :try_end_0
    .catch Ljavax/script/ScriptException; {:try_start_0 .. :try_end_0} :catch_0

    .line 232
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->context:Ljavax/script/ScriptContext;

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->initScope(Lorg/mozilla/javascript/Context;Ljavax/script/ScriptContext;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 233
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v2, p1}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->methodsMissing(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    .line 234
    nop

    .line 236
    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V

    .line 234
    :cond_0
    return-object v0

    .line 236
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_2
    .catch Ljavax/script/ScriptException; {:try_start_2 .. :try_end_2} :catch_0

    .line 238
    .end local v1    # "cx":Lorg/mozilla/javascript/Context;
    :cond_2
    nop

    .line 241
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    filled-new-array {p1}, [Ljava/lang/Class;

    move-result-object v2

    new-instance v3, Lorg/mozilla/javascript/engine/RhinoInvocationHandler;

    invoke-direct {v3, p0, v0}, Lorg/mozilla/javascript/engine/RhinoInvocationHandler;-><init>(Lorg/mozilla/javascript/engine/RhinoScriptEngine;Ljava/lang/Object;)V

    .line 240
    invoke-static {v1, v2, v3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    .line 239
    return-object v0

    .line 231
    .restart local v1    # "cx":Lorg/mozilla/javascript/Context;
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_3

    :try_start_3
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "clasz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :cond_3
    :goto_0
    throw v2
    :try_end_4
    .catch Ljavax/script/ScriptException; {:try_start_4 .. :try_end_4} :catch_0

    .line 236
    .end local v1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "clasz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :catch_0
    move-exception v1

    .line 237
    .local v1, "se":Ljavax/script/ScriptException;
    return-object v0

    .line 229
    .end local v1    # "se":Ljavax/script/ScriptException;
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Not an interface"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getInterface(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 5
    .param p1, "thiz"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 249
    .local p2, "clasz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/Class;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 252
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    invoke-virtual {v1}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;->enterContext()Lorg/mozilla/javascript/Context;

    move-result-object v1
    :try_end_0
    .catch Ljavax/script/ScriptException; {:try_start_0 .. :try_end_0} :catch_0

    .line 253
    .local v1, "cx":Lorg/mozilla/javascript/Context;
    :try_start_1
    iget-object v2, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->context:Ljavax/script/ScriptContext;

    invoke-direct {p0, v1, v2}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->initScope(Lorg/mozilla/javascript/Context;Ljavax/script/ScriptContext;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 254
    .local v2, "scope":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p1, v2}, Lorg/mozilla/javascript/Context;->toObject(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 255
    .local v3, "thisObj":Lorg/mozilla/javascript/Scriptable;
    invoke-static {v3, p2}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->methodsMissing(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Class;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_1

    .line 256
    nop

    .line 258
    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V

    .line 256
    :cond_0
    return-object v0

    .line 258
    .end local v2    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_2
    .catch Ljavax/script/ScriptException; {:try_start_2 .. :try_end_2} :catch_0

    .line 260
    .end local v1    # "cx":Lorg/mozilla/javascript/Context;
    :cond_2
    nop

    .line 263
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    filled-new-array {p2}, [Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lorg/mozilla/javascript/engine/RhinoInvocationHandler;

    invoke-direct {v2, p0, p1}, Lorg/mozilla/javascript/engine/RhinoInvocationHandler;-><init>(Lorg/mozilla/javascript/engine/RhinoScriptEngine;Ljava/lang/Object;)V

    .line 262
    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    .line 261
    return-object v0

    .line 252
    .restart local v1    # "cx":Lorg/mozilla/javascript/Context;
    :catchall_0
    move-exception v2

    if-eqz v1, :cond_3

    :try_start_3
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "thiz":Ljava/lang/Object;
    .end local p2    # "clasz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :cond_3
    :goto_0
    throw v2
    :try_end_4
    .catch Ljavax/script/ScriptException; {:try_start_4 .. :try_end_4} :catch_0

    .line 258
    .end local v1    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "thiz":Ljava/lang/Object;
    .restart local p2    # "clasz":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    :catch_0
    move-exception v1

    .line 259
    .local v1, "se":Ljavax/script/ScriptException;
    return-object v0

    .line 250
    .end local v1    # "se":Ljavax/script/ScriptException;
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Not an interface"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public varargs invokeFunction(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;,
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .line 177
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->invokeMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public varargs invokeMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "thiz"    # Ljava/lang/Object;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;,
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .line 183
    const-class v0, Ljava/lang/Object;

    invoke-virtual {p0, p1, p2, v0, p3}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->invokeMethodRaw(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method varargs invokeMethodRaw(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .param p1, "thiz"    # Ljava/lang/Object;
    .param p2, "name"    # Ljava/lang/String;
    .param p4, "args"    # [Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/script/ScriptException;,
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    .line 188
    .local p3, "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_0
    sget-object v0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->ctxFactory:Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;

    invoke-virtual {v0}, Lorg/mozilla/javascript/engine/RhinoScriptEngine$CtxFactory;->enterContext()Lorg/mozilla/javascript/Context;

    move-result-object v0
    :try_end_0
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 189
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    :try_start_1
    iget-object v1, p0, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->context:Ljavax/script/ScriptContext;

    invoke-direct {p0, v0, v1}, Lorg/mozilla/javascript/engine/RhinoScriptEngine;->initScope(Lorg/mozilla/javascript/Context;Ljavax/script/ScriptContext;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 192
    .local v1, "scope":Lorg/mozilla/javascript/Scriptable;
    if-nez p1, :cond_0

    .line 193
    move-object v2, v1

    .local v2, "localThis":Lorg/mozilla/javascript/Scriptable;
    goto :goto_0

    .line 195
    .end local v2    # "localThis":Lorg/mozilla/javascript/Scriptable;
    :cond_0
    invoke-static {p1, v1}, Lorg/mozilla/javascript/Context;->toObject(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v2

    .line 198
    .restart local v2    # "localThis":Lorg/mozilla/javascript/Scriptable;
    :goto_0
    invoke-static {v2, p2}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 199
    .local v3, "f":Ljava/lang/Object;
    sget-object v4, Lorg/mozilla/javascript/Scriptable;->NOT_FOUND:Ljava/lang/Object;

    if-eq v3, v4, :cond_6

    .line 202
    instance-of v4, v3, Lorg/mozilla/javascript/Callable;

    if-eqz v4, :cond_5

    .line 205
    move-object v4, v3

    check-cast v4, Lorg/mozilla/javascript/Callable;

    .line 207
    .local v4, "func":Lorg/mozilla/javascript/Callable;
    if-eqz p4, :cond_1

    .line 208
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    array-length v6, p4

    if-ge v5, v6, :cond_1

    .line 209
    aget-object v6, p4, v5

    invoke-static {v6, v1}, Lorg/mozilla/javascript/Context;->javaToJS(Ljava/lang/Object;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v6

    aput-object v6, p4, v5

    .line 208
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 213
    .end local v5    # "i":I
    :cond_1
    invoke-interface {v4, v0, v1, v2, p4}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 214
    .local v5, "ret":Ljava/lang/Object;
    sget-object v6, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p3, v6, :cond_3

    .line 215
    nop

    .line 219
    if-eqz v0, :cond_2

    :try_start_2
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_2
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_2 .. :try_end_2} :catch_0

    .line 215
    :cond_2
    const/4 v6, 0x0

    return-object v6

    .line 217
    :cond_3
    :try_start_3
    invoke-static {v5, p3}, Lorg/mozilla/javascript/Context;->jsToJava(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 219
    if-eqz v0, :cond_4

    :try_start_4
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_4
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_4 .. :try_end_4} :catch_0

    .line 217
    :cond_4
    return-object v6

    .line 203
    .end local v4    # "func":Lorg/mozilla/javascript/Callable;
    .end local v5    # "ret":Ljava/lang/Object;
    :cond_5
    :try_start_5
    new-instance v4, Ljavax/script/ScriptException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\" is not a function"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;)V

    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "thiz":Ljava/lang/Object;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p4    # "args":[Ljava/lang/Object;
    throw v4

    .line 200
    .restart local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "thiz":Ljava/lang/Object;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local p4    # "args":[Ljava/lang/Object;
    :cond_6
    new-instance v4, Ljava/lang/NoSuchMethodException;

    invoke-direct {v4, p2}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .end local p1    # "thiz":Ljava/lang/Object;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p4    # "args":[Ljava/lang/Object;
    throw v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 188
    .end local v1    # "scope":Lorg/mozilla/javascript/Scriptable;
    .end local v2    # "localThis":Lorg/mozilla/javascript/Scriptable;
    .end local v3    # "f":Ljava/lang/Object;
    .restart local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "thiz":Ljava/lang/Object;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local p4    # "args":[Ljava/lang/Object;
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_7

    :try_start_6
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    :try_start_7
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p1    # "thiz":Ljava/lang/Object;
    .end local p2    # "name":Ljava/lang/String;
    .end local p3    # "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p4    # "args":[Ljava/lang/Object;
    :cond_7
    :goto_2
    throw v1
    :try_end_7
    .catch Lorg/mozilla/javascript/RhinoException; {:try_start_7 .. :try_end_7} :catch_0

    .line 219
    .end local v0    # "cx":Lorg/mozilla/javascript/Context;
    .restart local p1    # "thiz":Ljava/lang/Object;
    .restart local p2    # "name":Ljava/lang/String;
    .restart local p3    # "returnType":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local p4    # "args":[Ljava/lang/Object;
    :catch_0
    move-exception v0

    .line 220
    .local v0, "re":Lorg/mozilla/javascript/RhinoException;
    new-instance v1, Ljavax/script/ScriptException;

    .line 221
    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->sourceName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->lineNumber()I

    move-result v4

    invoke-virtual {v0}, Lorg/mozilla/javascript/RhinoException;->columnNumber()I

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Ljavax/script/ScriptException;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    throw v1
.end method
