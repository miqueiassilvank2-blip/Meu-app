.class Lorg/mozilla/javascript/DefaultErrorReporter;
.super Ljava/lang/Object;
.source "DefaultErrorReporter.java"

# interfaces
.implements Lorg/mozilla/javascript/ErrorReporter;


# static fields
.field static final instance:Lorg/mozilla/javascript/DefaultErrorReporter;


# instance fields
.field private chainedReporter:Lorg/mozilla/javascript/ErrorReporter;

.field private forEval:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Lorg/mozilla/javascript/DefaultErrorReporter;

    invoke-direct {v0}, Lorg/mozilla/javascript/DefaultErrorReporter;-><init>()V

    sput-object v0, Lorg/mozilla/javascript/DefaultErrorReporter;->instance:Lorg/mozilla/javascript/DefaultErrorReporter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static forEval(Lorg/mozilla/javascript/ErrorReporter;)Lorg/mozilla/javascript/ErrorReporter;
    .locals 2
    .param p0, "reporter"    # Lorg/mozilla/javascript/ErrorReporter;

    .line 23
    new-instance v0, Lorg/mozilla/javascript/DefaultErrorReporter;

    invoke-direct {v0}, Lorg/mozilla/javascript/DefaultErrorReporter;-><init>()V

    .line 24
    .local v0, "r":Lorg/mozilla/javascript/DefaultErrorReporter;
    const/4 v1, 0x1

    iput-boolean v1, v0, Lorg/mozilla/javascript/DefaultErrorReporter;->forEval:Z

    .line 25
    iput-object p0, v0, Lorg/mozilla/javascript/DefaultErrorReporter;->chainedReporter:Lorg/mozilla/javascript/ErrorReporter;

    .line 26
    return-object v0
.end method


# virtual methods
.method public error(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
    .locals 8
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "sourceURI"    # Ljava/lang/String;
    .param p3, "line"    # I
    .param p4, "lineText"    # Ljava/lang/String;
    .param p5, "lineOffset"    # I

    .line 41
    iget-boolean v0, p0, Lorg/mozilla/javascript/DefaultErrorReporter;->forEval:Z

    if-nez v0, :cond_1

    .line 45
    iget-object v0, p0, Lorg/mozilla/javascript/DefaultErrorReporter;->chainedReporter:Lorg/mozilla/javascript/ErrorReporter;

    if-eqz v0, :cond_0

    .line 46
    iget-object v1, p0, Lorg/mozilla/javascript/DefaultErrorReporter;->chainedReporter:Lorg/mozilla/javascript/ErrorReporter;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    .end local p1    # "message":Ljava/lang/String;
    .end local p2    # "sourceURI":Ljava/lang/String;
    .end local p3    # "line":I
    .end local p4    # "lineText":Ljava/lang/String;
    .end local p5    # "lineOffset":I
    .local v2, "message":Ljava/lang/String;
    .local v3, "sourceURI":Ljava/lang/String;
    .local v4, "line":I
    .local v5, "lineText":Ljava/lang/String;
    .local v6, "lineOffset":I
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/ErrorReporter;->error(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    .line 50
    .end local v2    # "message":Ljava/lang/String;
    .end local v3    # "sourceURI":Ljava/lang/String;
    .end local v4    # "line":I
    .end local v5    # "lineText":Ljava/lang/String;
    .end local v6    # "lineOffset":I
    .restart local p1    # "message":Ljava/lang/String;
    .restart local p2    # "sourceURI":Ljava/lang/String;
    .restart local p3    # "line":I
    .restart local p4    # "lineText":Ljava/lang/String;
    .restart local p5    # "lineOffset":I
    return-void

    .line 48
    :cond_0
    invoke-virtual/range {p0 .. p5}, Lorg/mozilla/javascript/DefaultErrorReporter;->runtimeError(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object v0

    throw v0

    .line 42
    :cond_1
    const-string v2, "SyntaxError"

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move v7, p5

    .end local p1    # "message":Ljava/lang/String;
    .end local p2    # "sourceURI":Ljava/lang/String;
    .end local p3    # "line":I
    .end local p4    # "lineText":Ljava/lang/String;
    .end local p5    # "lineOffset":I
    .local v3, "message":Ljava/lang/String;
    .local v4, "sourceURI":Ljava/lang/String;
    .local v5, "line":I
    .local v6, "lineText":Ljava/lang/String;
    .local v7, "lineOffset":I
    invoke-static/range {v2 .. v7}, Lorg/mozilla/javascript/ScriptRuntime;->constructError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EcmaError;

    move-result-object p1

    move-object v2, v3

    .end local v3    # "message":Ljava/lang/String;
    .end local v4    # "sourceURI":Ljava/lang/String;
    .end local v5    # "line":I
    .end local v6    # "lineText":Ljava/lang/String;
    .end local v7    # "lineOffset":I
    .restart local v2    # "message":Ljava/lang/String;
    .restart local p2    # "sourceURI":Ljava/lang/String;
    .restart local p3    # "line":I
    .restart local p4    # "lineText":Ljava/lang/String;
    .restart local p5    # "lineOffset":I
    throw p1
.end method

.method public runtimeError(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EvaluatorException;
    .locals 7
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "sourceURI"    # Ljava/lang/String;
    .param p3, "line"    # I
    .param p4, "lineText"    # Ljava/lang/String;
    .param p5, "lineOffset"    # I

    .line 55
    iget-object v0, p0, Lorg/mozilla/javascript/DefaultErrorReporter;->chainedReporter:Lorg/mozilla/javascript/ErrorReporter;

    if-eqz v0, :cond_0

    .line 56
    iget-object v1, p0, Lorg/mozilla/javascript/DefaultErrorReporter;->chainedReporter:Lorg/mozilla/javascript/ErrorReporter;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    .end local p1    # "message":Ljava/lang/String;
    .end local p2    # "sourceURI":Ljava/lang/String;
    .end local p3    # "line":I
    .end local p4    # "lineText":Ljava/lang/String;
    .end local p5    # "lineOffset":I
    .local v2, "message":Ljava/lang/String;
    .local v3, "sourceURI":Ljava/lang/String;
    .local v4, "line":I
    .local v5, "lineText":Ljava/lang/String;
    .local v6, "lineOffset":I
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/ErrorReporter;->runtimeError(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)Lorg/mozilla/javascript/EvaluatorException;

    move-result-object p1

    move-object v1, v2

    move-object v2, v3

    move v3, v4

    move-object v4, v5

    move v5, v6

    .end local v6    # "lineOffset":I
    .local v1, "message":Ljava/lang/String;
    .local v2, "sourceURI":Ljava/lang/String;
    .local v3, "line":I
    .local v4, "lineText":Ljava/lang/String;
    .local v5, "lineOffset":I
    return-object p1

    .line 58
    .end local v1    # "message":Ljava/lang/String;
    .end local v2    # "sourceURI":Ljava/lang/String;
    .end local v3    # "line":I
    .end local v4    # "lineText":Ljava/lang/String;
    .end local v5    # "lineOffset":I
    .restart local p1    # "message":Ljava/lang/String;
    .restart local p2    # "sourceURI":Ljava/lang/String;
    .restart local p3    # "line":I
    .restart local p4    # "lineText":Ljava/lang/String;
    .restart local p5    # "lineOffset":I
    :cond_0
    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    .end local p1    # "message":Ljava/lang/String;
    .end local p2    # "sourceURI":Ljava/lang/String;
    .end local p3    # "line":I
    .end local p4    # "lineText":Ljava/lang/String;
    .end local p5    # "lineOffset":I
    .restart local v1    # "message":Ljava/lang/String;
    .restart local v2    # "sourceURI":Ljava/lang/String;
    .restart local v3    # "line":I
    .restart local v4    # "lineText":Ljava/lang/String;
    .restart local v5    # "lineOffset":I
    new-instance v0, Lorg/mozilla/javascript/EvaluatorException;

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/javascript/EvaluatorException;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    return-object v0
.end method

.method public warning(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V
    .locals 7
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "sourceURI"    # Ljava/lang/String;
    .param p3, "line"    # I
    .param p4, "lineText"    # Ljava/lang/String;
    .param p5, "lineOffset"    # I

    .line 32
    iget-object v0, p0, Lorg/mozilla/javascript/DefaultErrorReporter;->chainedReporter:Lorg/mozilla/javascript/ErrorReporter;

    if-eqz v0, :cond_0

    .line 33
    iget-object v1, p0, Lorg/mozilla/javascript/DefaultErrorReporter;->chainedReporter:Lorg/mozilla/javascript/ErrorReporter;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    .end local p1    # "message":Ljava/lang/String;
    .end local p2    # "sourceURI":Ljava/lang/String;
    .end local p3    # "line":I
    .end local p4    # "lineText":Ljava/lang/String;
    .end local p5    # "lineOffset":I
    .local v2, "message":Ljava/lang/String;
    .local v3, "sourceURI":Ljava/lang/String;
    .local v4, "line":I
    .local v5, "lineText":Ljava/lang/String;
    .local v6, "lineOffset":I
    invoke-interface/range {v1 .. v6}, Lorg/mozilla/javascript/ErrorReporter;->warning(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    goto :goto_0

    .line 32
    .end local v2    # "message":Ljava/lang/String;
    .end local v3    # "sourceURI":Ljava/lang/String;
    .end local v4    # "line":I
    .end local v5    # "lineText":Ljava/lang/String;
    .end local v6    # "lineOffset":I
    .restart local p1    # "message":Ljava/lang/String;
    .restart local p2    # "sourceURI":Ljava/lang/String;
    .restart local p3    # "line":I
    .restart local p4    # "lineText":Ljava/lang/String;
    .restart local p5    # "lineOffset":I
    :cond_0
    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    .line 37
    .end local p1    # "message":Ljava/lang/String;
    .end local p2    # "sourceURI":Ljava/lang/String;
    .end local p3    # "line":I
    .end local p4    # "lineText":Ljava/lang/String;
    .end local p5    # "lineOffset":I
    .restart local v2    # "message":Ljava/lang/String;
    .restart local v3    # "sourceURI":Ljava/lang/String;
    .restart local v4    # "line":I
    .restart local v5    # "lineText":Ljava/lang/String;
    .restart local v6    # "lineOffset":I
    :goto_0
    return-void
.end method
