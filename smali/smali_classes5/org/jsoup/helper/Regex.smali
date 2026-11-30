.class public Lorg/jsoup/helper/Regex;
.super Ljava/lang/Object;
.source "Regex.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/jsoup/helper/Regex$JdkMatcher;,
        Lorg/jsoup/helper/Regex$Matcher;
    }
.end annotation


# static fields
.field private static final hasRe2j:Z


# instance fields
.field private final jdkPattern:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    invoke-static {}, Lorg/jsoup/helper/Regex;->hasRe2j()Z

    move-result v0

    sput-boolean v0, Lorg/jsoup/helper/Regex;->hasRe2j:Z

    return-void
.end method

.method constructor <init>(Ljava/util/regex/Pattern;)V
    .locals 0
    .param p1, "jdkPattern"    # Ljava/util/regex/Pattern;

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lorg/jsoup/helper/Regex;->jdkPattern:Ljava/util/regex/Pattern;

    .line 26
    return-void
.end method

.method public static compile(Ljava/lang/String;)Lorg/jsoup/helper/Regex;
    .locals 4
    .param p0, "regex"    # Ljava/lang/String;

    .line 36
    invoke-static {}, Lorg/jsoup/helper/Regex;->usingRe2j()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 37
    invoke-static {p0}, Lorg/jsoup/helper/Re2jRegex;->compile(Ljava/lang/String;)Lorg/jsoup/helper/Regex;

    move-result-object v0

    return-object v0

    .line 41
    :cond_0
    :try_start_0
    new-instance v0, Lorg/jsoup/helper/Regex;

    invoke-static {p0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jsoup/helper/Regex;-><init>(Ljava/util/regex/Pattern;)V
    :try_end_0
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 42
    :catch_0
    move-exception v0

    .line 43
    .local v0, "e":Ljava/util/regex/PatternSyntaxException;
    new-instance v1, Lorg/jsoup/helper/ValidationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pattern syntax error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/regex/PatternSyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/jsoup/helper/ValidationException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static fromPattern(Ljava/util/regex/Pattern;)Lorg/jsoup/helper/Regex;
    .locals 1
    .param p0, "pattern"    # Ljava/util/regex/Pattern;

    .line 49
    new-instance v0, Lorg/jsoup/helper/Regex;

    invoke-direct {v0, p0}, Lorg/jsoup/helper/Regex;-><init>(Ljava/util/regex/Pattern;)V

    return-object v0
.end method

.method static hasRe2j()Z
    .locals 9

    .line 70
    const-class v0, Lorg/jsoup/helper/Regex;

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "com.google.re2j.Pattern"

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-static {v2, v1, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1

    .line 75
    .local v2, "re2":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :try_start_1
    const-string v3, "java.lang.Module"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 76
    .local v3, "moduleCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v4, Ljava/lang/Class;

    const-string v5, "getModule"

    new-array v6, v1, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 77
    .local v4, "getModule":Ljava/lang/reflect/Method;
    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 78
    .local v0, "jsoupMod":Ljava/lang/Object;
    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 79
    .local v5, "re2Mod":Ljava/lang/Object;
    const-string v6, "canRead"

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    .line 80
    .local v6, "reads":Z
    if-nez v6, :cond_0

    const-string v7, "addReads"

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 83
    .end local v0    # "jsoupMod":Ljava/lang/Object;
    .end local v3    # "moduleCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "getModule":Ljava/lang/reflect/Method;
    .end local v5    # "re2Mod":Ljava/lang/Object;
    .end local v6    # "reads":Z
    :cond_0
    goto :goto_0

    .line 81
    :catch_0
    move-exception v0

    .line 84
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 87
    .end local v2    # "re2":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_1
    move-exception v0

    .line 89
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Warning: (bug? please report) couldn\'t access re2j from jsoup due to modules: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 90
    return v1

    .line 85
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :catch_2
    move-exception v0

    .line 86
    .local v0, "e":Ljava/lang/ClassNotFoundException;
    return v1
.end method

.method public static usingRe2j()Z
    .locals 1

    .line 57
    sget-boolean v0, Lorg/jsoup/helper/Regex;->hasRe2j:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/jsoup/helper/Regex;->wantsRe2j()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static wantsRe2j(Z)V
    .locals 2
    .param p0, "use"    # Z

    .line 65
    const-string v0, "jsoup.useRe2j"

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 66
    return-void
.end method

.method static wantsRe2j()Z
    .locals 2

    .line 61
    const-string v0, "jsoup.useRe2j"

    const-string v1, "true"

    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public matcher(Ljava/lang/CharSequence;)Lorg/jsoup/helper/Regex$Matcher;
    .locals 2
    .param p1, "input"    # Ljava/lang/CharSequence;

    .line 95
    new-instance v0, Lorg/jsoup/helper/Regex$JdkMatcher;

    iget-object v1, p0, Lorg/jsoup/helper/Regex;->jdkPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/jsoup/helper/Regex$JdkMatcher;-><init>(Ljava/util/regex/Matcher;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/jsoup/helper/Regex;->jdkPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0}, Ljava/util/regex/Pattern;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
