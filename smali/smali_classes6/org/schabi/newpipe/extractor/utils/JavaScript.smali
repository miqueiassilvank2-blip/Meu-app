.class public final Lorg/schabi/newpipe/extractor/utils/JavaScript;
.super Ljava/lang/Object;
.source "JavaScript.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    return-void
.end method

.method public static compileOrThrow(Ljava/lang/String;)V
    .locals 3
    .param p0, "function"    # Ljava/lang/String;

    .line 13
    invoke-static {}, Lorg/mozilla/javascript/Context;->enter()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 14
    .local v0, "context":Lorg/mozilla/javascript/Context;
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {v0, v1}, Lorg/mozilla/javascript/Context;->setInterpretedMode(Z)V

    .line 17
    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2, v1, v2}, Lorg/mozilla/javascript/Context;->compileString(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lorg/mozilla/javascript/Script;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V

    .line 19
    .end local v0    # "context":Lorg/mozilla/javascript/Context;
    :cond_0
    return-void

    .line 13
    .restart local v0    # "context":Lorg/mozilla/javascript/Context;
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    :try_start_1
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1
.end method

.method public static varargs run(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "function"    # Ljava/lang/String;
    .param p1, "functionName"    # Ljava/lang/String;
    .param p2, "parameters"    # [Ljava/lang/String;

    .line 24
    invoke-static {}, Lorg/mozilla/javascript/Context;->enter()Lorg/mozilla/javascript/Context;

    move-result-object v1

    .line 25
    .local v1, "context":Lorg/mozilla/javascript/Context;
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {v1, v0}, Lorg/mozilla/javascript/Context;->setInterpretedMode(Z)V

    .line 26
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->initSafeStandardObjects()Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 28
    .local v2, "scope":Lorg/mozilla/javascript/ScriptableObject;
    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v3, p0

    move-object v4, p1

    .end local p0    # "function":Ljava/lang/String;
    .end local p1    # "functionName":Ljava/lang/String;
    .local v3, "function":Ljava/lang/String;
    .local v4, "functionName":Ljava/lang/String;
    :try_start_1
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/Context;->evaluateString(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    .line 29
    invoke-virtual {v2, v4, v2}, Lorg/mozilla/javascript/ScriptableObject;->get(Ljava/lang/String;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/mozilla/javascript/Function;

    .line 30
    .local p0, "jsFunction":Lorg/mozilla/javascript/Function;
    invoke-interface {p0, v1, v2, v2, p2}, Lorg/mozilla/javascript/Function;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 31
    .local p1, "result":Ljava/lang/Object;
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 32
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V

    .line 31
    :cond_0
    return-object v0

    .line 24
    .end local v2    # "scope":Lorg/mozilla/javascript/ScriptableObject;
    .end local p0    # "jsFunction":Lorg/mozilla/javascript/Function;
    .end local p1    # "result":Ljava/lang/Object;
    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_0

    .end local v3    # "function":Ljava/lang/String;
    .end local v4    # "functionName":Ljava/lang/String;
    .local p0, "function":Ljava/lang/String;
    .local p1, "functionName":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v3, p0

    move-object v4, p1

    move-object p0, v0

    .end local p0    # "function":Ljava/lang/String;
    .end local p1    # "functionName":Ljava/lang/String;
    .restart local v3    # "function":Ljava/lang/String;
    .restart local v4    # "functionName":Ljava/lang/String;
    :goto_0
    if-eqz v1, :cond_1

    :try_start_2
    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw p0
.end method
